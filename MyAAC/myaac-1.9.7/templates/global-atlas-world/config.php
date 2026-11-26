<?php
defined('MYAAC') or die('Direct access not allowed!');

if (($_GET['atlas'] ?? null) === 'avisos'
    && parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH) === parse_url(getLink('news'), PHP_URL_PATH)) {
    require __DIR__ . '/partials/live.php';
    exit;
}

require __DIR__ . '/../kathrine/config.php';
require __DIR__ . '/locale.php';
