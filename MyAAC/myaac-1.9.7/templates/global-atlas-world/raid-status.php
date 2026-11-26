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

require __DIR__ . '/partials/observation.php';
$now = (int) round(microtime(true) * 1000);
$snapshot = atlasObservation($now);
if (!$snapshot) {
    echo '{"state":"unavailable","raid":null}';
    exit;
}
$state = $snapshot['state'];

$raid = null;
if ($state === 'watching') {
    $phase = $snapshot['raid']['phase'] ?? null;
    $expiresAt = $snapshot['raid']['expiresAt'] ?? null;
    if (in_array($phase, ['announced', 'executing'], true) && is_int($expiresAt)
        && $expiresAt > $now && $expiresAt <= $snapshot['observedAt'] + 8000) {
        $raid = ['phase' => $phase, 'remainingMs' => min(8000, $expiresAt - $now)];
    }
}
echo json_encode(['state' => $state, 'raid' => $raid], JSON_THROW_ON_ERROR);
