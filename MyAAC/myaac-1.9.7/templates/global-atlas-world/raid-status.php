<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');

if (!in_array($_SERVER['REQUEST_METHOD'] ?? 'GET', ['GET', 'HEAD'], true)) {
    header('Allow: GET, HEAD');
    http_response_code(405);
    echo '{"error":"method_not_allowed"}';
    exit;
}

$stack = (getenv('LOCALAPPDATA') ?: sys_get_temp_dir()) . '/Server860Stack';
$path = getenv('GLOBAL_ATLAS_RAID_STATE') ?: $stack . '/atlas-web/raid-status.json';
$raw = @file_get_contents($path, false, null, 0, 2048);
$snapshot = $raw === false ? null : json_decode($raw, true);
$now = (int) round(microtime(true) * 1000);
$observedAt = $snapshot['observedAt'] ?? null;
$state = $snapshot['state'] ?? null;
if (!is_int($observedAt) || $observedAt > $now + 1000 || $observedAt < $now - 3000
    || !in_array($state, ['offline', 'unavailable', 'watching'], true)) {
    echo '{"state":"unavailable","raid":null}';
    exit;
}

$raid = null;
if ($state === 'watching') {
    $phase = $snapshot['raid']['phase'] ?? null;
    $expiresAt = $snapshot['raid']['expiresAt'] ?? null;
    if (in_array($phase, ['announced', 'executing'], true) && is_int($expiresAt)
        && $expiresAt > $now && $expiresAt <= $observedAt + 8000) {
        $raid = ['phase' => $phase, 'remainingMs' => min(8000, $expiresAt - $now)];
    }
}
echo json_encode(['state' => $state, 'raid' => $raid], JSON_THROW_ON_ERROR);
