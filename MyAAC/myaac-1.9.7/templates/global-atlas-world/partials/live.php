<?php
defined('MYAAC') or die('Direct access not allowed!');

function atlasPlainText(string $html, int $length): string
{
    $html = preg_replace('~<(?:br\b[^>]*|/(?:p|div|li))>~i', ' ', $html);
    $text = html_entity_decode(strip_tags($html), ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    $text = trim(preg_replace('/\s+/u', ' ', $text) ?? '');
    return mb_strimwidth($text, 0, $length, '…', 'UTF-8');
}

function atlasLocation(string $text, array $places): array
{
    if (preg_match('/^\[([^\]]{1,36})\]\s*/u', $text, $match)) {
        $location = mb_strtolower(trim($match[1]), 'UTF-8');
        if (isset($places[$location])) {
            return [$places[$location], trim(substr($text, strlen($match[0])))];
        }
    }
    return [null, $text];
}

function atlasAnnouncements($db, array $places, int $now): array
{
    $seconds = 7 * 24 * 60 * 60;
    $query = $db->prepare('SELECT n.title, n.body, n.type, n.date FROM '
        . $db->tableName(TABLE_PREFIX . 'news') . ' AS n LEFT JOIN '
        . $db->tableName(TABLE_PREFIX . 'news_categories') . ' AS c ON c.id = n.category'
        . ' WHERE n.hide = 0 AND (c.id IS NULL OR c.hide = 0) AND n.type IN (' . NEWS . ', ' . TICKER . ')'
        . ' AND n.date > :since AND n.date <= :now ORDER BY n.date DESC, n.id DESC LIMIT 12');
    $query->execute(['since' => $now - $seconds, 'now' => $now]);
    $events = [];
    foreach ($query as $row) {
        [$city, $title] = atlasLocation(atlasPlainText($row['title'], 100), $places);
        [$bodyCity, $body] = atlasLocation(atlasPlainText($row['body'], 240), $places);
        $title = $title !== '' ? $title : ((int) $row['type'] === TICKER ? 'Aviso del servidor' : '');
        if ($title === '' || ($body === '' && (int) $row['type'] === TICKER)) {
            continue;
        }
        $events[] = [
            'type' => 'notice',
            'city' => $city ?? $bodyCity,
            'title' => $title,
            'description' => $body,
            'endsAt' => gmdate('c', (int) $row['date'] + $seconds),
        ];
    }
    return $events;
}

function atlasRecordedDragons(string $serverPath, string $logDirectory, int $now): ?array
{
    if ($logDirectory === '' || !is_dir($logDirectory)) {
        return null;
    }
    $spawn = rtrim($serverPath, '/\\') . '/data/raids/dragonsMountainSpawn.xml';
    if (!is_file($spawn)) {
        return null;
    }
    $size = @filesize($spawn);
    $recordedAt = @filemtime($spawn);
    if (!$size || $size > 1024 * 1024 || !$recordedAt || $recordedAt > $now + 15) {
        return null;
    }
    $xml = @simplexml_load_file($spawn, SimpleXMLElement::class, LIBXML_NONET | LIBXML_NOERROR | LIBXML_NOWARNING);
    $monsters = $xml ? count($xml->xpath('/spawns/spawn/monster') ?: []) : 0;
    if (!$monsters) {
        return null;
    }

    $directory = rtrim($logDirectory, '/\\');
    $paths = glob($directory . '/tfs-restart-*.out.log') ?: [];
    $paths[] = $directory . '/tfs.out.log';
    $candidates = [];
    foreach ($paths as $path) {
        if (!preg_match('/^tfs(?:-restart-\d{8}-\d{6})?\.out\.log$/D', basename($path)) || !is_file($path)) {
            continue;
        }
        $modified = @filemtime($path);
        if ($modified && $modified >= $recordedAt) {
            $candidates[$path] = $modified;
        }
    }
    arsort($candidates);
    foreach (array_slice(array_keys($candidates), 0, 6) as $path) {
        $handle = @fopen($path, 'rb');
        if (!$handle) {
            continue;
        }
        $length = fstat($handle)['size'] ?? 0;
        $offset = max(0, $length - 512 * 1024);
        $tail = stream_get_contents($handle, 512 * 1024, $offset);
        fclose($handle);
        if ($tail === false) {
            continue;
        }
        $announced = strrpos($tail, '> Broadcasted message: "Dragons are attacking in Dragons Mountain!".');
        if ($announced === false) {
            continue;
        }
        $afterAnnouncement = substr($tail, $announced);
        $completion = '~\[Raid\] Saved (\d+) generated monsters in \d+ spawn blocks to [^\r\n]*[/\\\\]dragonsMountainSpawn\.xml[ \t]*\r?$~m';
        if (preg_match($completion, $afterAnnouncement, $matches) && (int) $matches[1] === $monsters) {
            return [
                'city' => 'pyre',
                'title' => 'Dragons Mountain',
                'description' => $monsters . ' criaturas registradas en la incursión de dragones cerca de Pyre.',
                'reportedAt' => gmdate('c', $recordedAt),
            ];
        }
    }
    return null;
}

function atlasRaidStatus(array $lua): string
{
    if (!setting('core.status_enabled')) {
        return 'unavailable';
    }
    $host = setting('core.status_ip') ?: ($lua['ip'] ?? '127.0.0.1');
    $port = (int) (setting('core.status_port') ?: ($lua['statusProtocolPort'] ?? $lua['status_port'] ?? $lua['statusPort'] ?? 7171));
    if (filter_var($host, FILTER_VALIDATE_IP, FILTER_FLAG_IPV6)) {
        $host = '[' . $host . ']';
    } elseif (!preg_match('/^[A-Za-z0-9.-]+$/D', $host)) {
        return 'unavailable';
    }
    if ($port < 1 || $port > 65535) {
        return 'unavailable';
    }
    $socket = @stream_socket_client("tcp://$host:$port", $errno, $error, 0.35);
    if (!$socket) {
        return 'offline';
    }
    fclose($socket);
    return 'unavailable';
}

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');
$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';
if (!in_array($method, ['GET', 'HEAD'], true)) {
    header('Allow: GET, HEAD');
    http_response_code(405);
    echo '{"error":"method_not_allowed"}';
    return;
}

try {
    $manifestPath = __DIR__ . '/../tiles/manifest.json';
    $atlas = is_file($manifestPath) ? json_decode(file_get_contents($manifestPath), true, 512, JSON_THROW_ON_ERROR) : [];
    $places = [];
    foreach ($atlas['towns'] ?? [] as $place) {
        foreach ([$place['name'], $place['id'], ...($place['aliases'] ?? [])] as $name) {
            $places[mb_strtolower($name, 'UTF-8')] = $place['id'];
        }
    }
    $now = time();
    $events = atlasAnnouncements($db, $places, $now);
    $raid = isset($places['pyre']) ? atlasRecordedDragons(
        $config['server_path'],
        getenv('GLOBAL_ATLAS_RAID_LOG_DIR') ?: '',
        $now
    ) : null;
    $response = [
        'source' => 'live',
        'updatedAt' => gmdate('c', $now),
        'events' => $events,
        'raidStatus' => atlasRaidStatus($config['lua']),
        'raidRecords' => $raid ? [$raid] : [],
    ];
    echo json_encode($response, JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR);
} catch (Throwable $error) {
    http_response_code(503);
    echo '{"error":"feed_unavailable"}';
}
