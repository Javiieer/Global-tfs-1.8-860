<?php
defined('MYAAC') or die('Direct access not allowed!');
require_once __DIR__ . '/store.php';

$streamAccount = $logged && $account_logged ? (int) $account_logged->getId() : 0;
$canRegisterStream = $streamAccount > 0 && !$account_logged->isBanned();
$flash = getSession('atlas_stream_flash') ?: [];
unsetSession('atlas_stream_flash');
$streamMessage = isset($flash['message']) ? $t($flash['message']) : null;
$streamError = isset($flash['error']) ? $t($flash['error']) : null;
$ownStreams = [];
$streamRows = [];
$streamsAvailable = true;
$streamStatuses = ['live' => $t('En vivo'), 'offline' => $t('Sin directo'), 'unknown' => $t('Estado sin verificar')];

try {
    $streamAccounts = AtlasStreams::read('channels');
    $ownStreams = $streamAccounts[$streamAccount] ?? [];
    $streamRows = AtlasStreams::directoryRows($streamAccounts);
} catch (Throwable) {
    $streamsAvailable = false;
    http_response_code(503);
    $streamError = $t('El directorio de streamers no está disponible en este momento.');
}
