<?php
defined('MYAAC') or die('Direct access not allowed!');

$atlasEndpoint = match ($_GET['atlas'] ?? null) {
    'avisos' => '/partials/live.php',
    'stream-status' => '/streams/status.php',
    'facebook-live' => '/streams/facebook.php',
    default => null,
};
if ($atlasEndpoint && parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) === parse_url(getLink('news'), PHP_URL_PATH)) {
    require __DIR__ . $atlasEndpoint;
    exit;
}

require __DIR__ . '/../kathrine/config.php';
require __DIR__ . '/locale.php';

if (($_GET['atlas'] ?? null) === 'streamers' && ($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST'
    && parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) === parse_url(getLink('news'), PHP_URL_PATH)) {
    // MyAAC routes news as GET-only. Process the form after native session authentication.
    $hooks->register('global-atlas-stream-registration', HOOK_STARTUP, static function () use ($t): void {
        global $logged, $account_logged;
        require __DIR__ . '/streams/post.php';
        exit;
    });
}
