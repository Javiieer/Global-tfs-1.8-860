<?php
defined('MYAAC') or die('Direct access not allowed!');

require_once __DIR__ . '/observation.php';

function atlasWorldStatus(array $lua): array
{
    $unknown = ['state' => 'unavailable', 'players' => null];
    if (!setting('core.status_enabled')) {
        return $unknown;
    }
    $host = setting('core.status_ip') ?: ($lua['ip'] ?? '127.0.0.1');
    $port = (int) (setting('core.status_port') ?: ($lua['statusProtocolPort'] ?? $lua['status_port'] ?? $lua['statusPort'] ?? 7171));
    if (filter_var($host, FILTER_VALIDATE_IP, FILTER_FLAG_IPV6)) {
        $host = '[' . $host . ']';
    } elseif (!preg_match('/^[A-Za-z0-9.-]+$/D', $host)) {
        return $unknown;
    }
    if ($port < 1 || $port > 65535) {
        return $unknown;
    }
    $socket = @stream_socket_client("tcp://$host:$port", $errno, $error, 0.35);
    if (!$socket) {
        return ['state' => 'offline', 'players' => null];
    }
    try {
        stream_set_timeout($socket, 0, 450000);
        // TFS binary status. Ask only for world identity and aggregate player counts.
        $request = pack('vCCv', 4, 0xff, 0x01, (1 << 0) | (1 << 3));
        $packet = fwrite($socket, $request) === strlen($request) ? stream_get_contents($socket, 1026) : false;
    } finally {
        fclose($socket);
    }
    if ($packet === false || strlen($packet) < 22
        || unpack('v', $packet)[1] !== strlen($packet) - 2 || ord($packet[2]) !== 0x10) {
        return $unknown;
    }
    $position = 3;
    $worldName = '';
    for ($field = 0; $field < 3; $field++) {
        if ($position + 2 > strlen($packet)) {
            return $unknown;
        }
        $length = unpack('v', $packet, $position)[1];
        $position += 2;
        if ($position + $length > strlen($packet)) {
            return $unknown;
        }
        if ($field === 0) {
            $worldName = substr($packet, $position, $length);
        }
        $position += $length;
    }
    if ($worldName !== ($lua['serverName'] ?? null)
        || strlen($packet) - $position !== 13 || ord($packet[$position]) !== 0x20) {
        return $unknown;
    }
    return ['state' => 'online', 'players' => unpack('V', $packet, $position + 1)[1]];
}

function atlasBoostedCreature($db, string $serverPath, bool $online, int $now): ?array
{
    $file = rtrim($serverPath, '/\\') . '/data/lib/functions/boosted_list.lua';
    $list = @file_get_contents($file, false, null, 0, 8192);
    if ($list === false || !preg_match_all('/^\s*"([A-Za-z][A-Za-z \'-]{0,63})"\s*,?\s*$/m', $list, $matches)) {
        return null;
    }
    $today = intdiv($now, 86400);
    $snapshot = $online ? atlasObservation((int) round(microtime(true) * 1000)) : null;
    $boost = $snapshot['boosted'] ?? null;
    $source = $boost['source'] ?? null;
    $fromServer = $source === 'server' && $snapshot['state'] !== 'offline';
    $fromLog = ($snapshot['state'] ?? null) === 'watching'
        && ($source === 'log' || ($source === null && ($boost['day'] ?? null) === $today));
    if (($fromServer || $fromLog) && in_array($boost['name'] ?? null, $matches[1], true)) {
        return ['state' => 'live', 'name' => $boost['name']];
    }

    if (!$db->hasTable('game_storage')) {
        return null;
    }
    $saved = $db->query('SELECT ' . $db->fieldName('key') . ', value FROM '
        . $db->tableName('game_storage') . ' WHERE ' . $db->fieldName('key') . ' IN (90001, 90002)')
        ->fetchAll(PDO::FETCH_KEY_PAIR);
    $name = $matches[1][(int) ($saved[90001] ?? 0) - 1] ?? null;
    $day = (int) ($saved[90002] ?? 0);
    if (!$name || $day < 1 || $day > $today) {
        return null;
    }
    return ['state' => 'saved', 'name' => $name, 'date' => gmdate('Y-m-d', $day * 86400)];
}

function atlasServerSaveSchedule(string $serverPath, array $lua, int $now): ?array
{
    $path = rtrim($serverPath, '/\\') . '/data/scripts/globalevents/serversave.lua';
    $script = @file_get_contents($path, false, null, 0, 16384);
    if ($script === false || !preg_match('/^[ \t]*time\s*=\s*["\']([01]\d|2[0-3]):([0-5]\d):([0-5]\d)["\']/m', $script, $time)) {
        return null;
    }
    $noticeMinutes = filter_var($lua['serverSaveNotifyDuration'] ?? 5, FILTER_VALIDATE_INT);
    if ($noticeMinutes === false || $noticeMinutes < 0) {
        return null;
    }
    try {
        $timezone = new DateTimeZone(getenv('GLOBAL_ATLAS_SERVER_TIMEZONE') ?: 'America/Mexico_City');
    } catch (Exception $error) {
        return null;
    }
    $start = (new DateTimeImmutable('@' . $now))->setTimezone($timezone)
        ->setTime((int) $time[1], (int) $time[2], (int) $time[3]);
    $delay = new DateInterval('PT' . $noticeMinutes . 'M');
    $save = $start->add($delay);
    if ($save->getTimestamp() <= $now) {
        $start = $start->modify('+1 day');
        $save = $start->add($delay);
    }
    return [
        'nextAt' => $save->format(DATE_ATOM),
        'warningAt' => getBoolean($lua['serverSaveNotifyMessage'] ?? true) ? $start->format(DATE_ATOM) : null,
        'timezone' => $timezone->getName(),
        'shutdown' => getBoolean($lua['serverSaveShutdown'] ?? true),
    ];
}
