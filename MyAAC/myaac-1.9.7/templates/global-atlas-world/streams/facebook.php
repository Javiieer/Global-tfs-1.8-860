<?php
defined('MYAAC') or die('Direct access not allowed!');
require_once __DIR__ . '/store.php';

header('Cache-Control: no-store');
header('Content-Type: text/plain; charset=utf-8');
$secret = getenv('GLOBAL_ATLAS_FACEBOOK_APP_SECRET') ?: '';
$verifyToken = getenv('GLOBAL_ATLAS_FACEBOOK_VERIFY_TOKEN') ?: '';
$allowedPages = array_map('strval', array_values(AtlasStreams::facebookPages()));
if (!$secret || !$verifyToken || !$allowedPages) {
    http_response_code(404);
    return;
}
$method = $_SERVER['REQUEST_METHOD'] ?? '';
if ($method === 'GET') {
    $token = $_GET['hub_verify_token'] ?? null;
    $challenge = $_GET['hub_challenge'] ?? null;
    if (($_GET['hub_mode'] ?? null) === 'subscribe' && is_string($token) && hash_equals($verifyToken, $token)
        && is_string($challenge) && preg_match('/^[0-9]{1,30}$/D', $challenge)) {
        echo $challenge;
    } else {
        http_response_code(403);
    }
    return;
}
if ($method !== 'POST') {
    header('Allow: GET, POST');
    http_response_code(405);
    return;
}
$body = file_get_contents('php://input', false, null, 0, 262145);
if ($body === false || strlen($body) > 262144) {
    http_response_code(413);
    return;
}
$expected = 'sha256=' . hash_hmac('sha256', $body, $secret);
if (!hash_equals($expected, $_SERVER['HTTP_X_HUB_SIGNATURE_256'] ?? '')) {
    http_response_code(403);
    return;
}
$event = json_decode($body, true, 512, JSON_BIGINT_AS_STRING);
$now = time();
$updates = [];
if (($event['object'] ?? null) === 'page' && is_array($event['entry'] ?? null)) {
    foreach ($event['entry'] as $entry) {
        $page = $entry['id'] ?? null;
        $time = filter_var($entry['time'] ?? null, FILTER_VALIDATE_INT);
        if (!AtlasStreams::facebookId($page) || !in_array((string) $page, $allowedPages, true)
            || $time === false || $time > $now + 30 || $time < $now - 28800) continue;
        foreach ($entry['changes'] ?? [] as $change) {
            if (($change['field'] ?? '') !== 'live_videos') continue;
            $video = $change['value']['id'] ?? null;
            $state = match ($change['value']['status'] ?? null) {
                'LIVE', 'LIVE_NOW' => 'live',
                'LIVE_STOPPED', 'VOD', 'PROCESSING', 'UNPUBLISHED', 'SCHEDULED_UNPUBLISHED', 'SCHEDULED_LIVE',
                'SCHEDULED_CANCELED', 'SCHEDULED_EXPIRED' => 'offline',
                default => null,
            };
            if (AtlasStreams::facebookId($video) && $state !== null) {
                $updates[] = ['id' => 'video:' . $video, 'page' => (string) $page, 'at' => $time, 'state' => $state];
            }
        }
    }
}
try {
    if ($updates) AtlasStreams::update('facebook', static function (array $current) use ($updates, $now): array {
        $current = array_filter($current, static fn (array $item): bool => $item['at'] >= $now - 28800);
        foreach ($updates as $update) {
            $id = $update['id'];
            unset($update['id']);
            $old = $current[$id] ?? [];
            if ($update['at'] > ($old['at'] ?? 0)
                || ($update['at'] === ($old['at'] ?? 0) && $update['state'] === 'offline')) {
                $current[$id] = $update;
            }
        }
        return $current;
    });
    http_response_code(200);
} catch (Throwable) {
    http_response_code(503);
}
