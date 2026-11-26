<?php
defined('MYAAC') or die('Direct access not allowed!');
require_once __DIR__ . '/store.php';

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'GET') {
    http_response_code(405);
    header('Allow: GET');
    return;
}
try {
    $channels = AtlasStreams::directoryRows(AtlasStreams::read('channels'));
    $states = array_map(static fn (array $row): array => [
        'id' => $row['id'], 'state' => $row['state'], 'title' => $row['title'],
    ], $channels);
    echo json_encode($states, JSON_THROW_ON_ERROR | JSON_INVALID_UTF8_SUBSTITUTE);
} catch (Throwable) {
    http_response_code(503);
    echo '{"error":"stream_directory_unavailable"}';
}
