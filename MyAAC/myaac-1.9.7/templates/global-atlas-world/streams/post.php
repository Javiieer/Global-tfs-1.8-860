<?php
defined('MYAAC') or die('Direct access not allowed!');
require_once __DIR__ . '/store.php';

$closed = false;
if ((fetchDatabaseConfig('site_closed', $closed) && $closed == 1 && !admin())
    || !$logged || !$account_logged || $account_logged->isBanned()
    || !is_string($_POST['csrf_token'] ?? null) || !isValidToken()) {
    http_response_code(403);
    header('Content-Type: text/plain; charset=utf-8');
    echo $t('Inicia sesión o recarga esta página para continuar.');
    return;
}

$platform = $_POST['platform'] ?? null;
$action = $_POST['stream_action'] ?? null;
$url = $_POST['channel_url'] ?? '';
$message = null;
$error = null;
if (!is_string($platform) || !isset(AtlasStreams::PLATFORMS[$platform])
    || !in_array($action, ['save', 'remove'], true) || !is_string($url)) {
    $error = 'Revisa el enlace del canal e inténtalo otra vez.';
} else {
    $channel = $action === 'save' ? AtlasStreams::channel($url) : null;
    if ($action === 'save' && (!$channel || $channel['platform'] !== $platform)) {
        $error = 'Pega un enlace HTTPS válido de la plataforma indicada.';
    } else {
        try {
            AtlasStreams::register((int) $account_logged->getId(), $platform, $channel);
            $message = $action === 'remove' ? 'Canal retirado.' : 'Canal guardado.';
        } catch (Throwable) {
            $error = 'El directorio de streamers no está disponible en este momento.';
        }
    }
}
setSession('atlas_stream_flash', ['message' => $message, 'error' => $error]);
header('Location: ' . getLink('news') . '?atlas=streamers#stream-register', true, 303);
