<?php
declare(strict_types=1);

// Router del servidor de desarrollo en loopback. El sitio instalado usa su configuración habitual.
$root = $_SERVER['DOCUMENT_ROOT'];
$path = rawurldecode(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH) ?: '/');
if (preg_match('~(?:^|/)\.{1,2}(?:/|$)|[\\\\\x00-\x1f]~', $path)) {
    http_response_code(404);
    return;
}
if (preg_match('~^/(?:images|templates|tools|system/(?:css|js|images))/[a-z0-9_./ -]+\.(?:avif|css|eot|gif|ico|jpe?g|js|mp3|ogg|png|svg|ttf|webp|woff2?)$~i', $path)
    && is_file($root . $path)) {
    return false;
}
if (in_array($path, ['/tools/validate.php', '/tools/generate_account_number.php',
        '/templates/global-atlas-world/raid-status.php'], true)) {
    $entry = $path;
} elseif (preg_match('~^(?:/index\.php)?(/characters/[a-z0-9 +_\[\]\x27-]+)$~iD', $path, $matches)
    || preg_match('~^(?:/index\.php)?((?:/[a-z0-9_-]+)*/?)$~iD', $path, $matches)) {
    $entry = '/index.php';
    $_SERVER['PATH_INFO'] = $matches[1];
    if (!str_starts_with($path, '/index.php') && $path !== '/') {
        // MyAAC distingue rutas amigables y PATH_INFO según su instalación.
        unset($_SERVER['PATH_INFO']);
    }
} else {
    http_response_code(404);
    return;
}
$_SERVER['SCRIPT_NAME'] = $entry;
$_SERVER['PHP_SELF'] = $entry;
$_SERVER['SCRIPT_FILENAME'] = $root . $entry;
chdir(dirname($_SERVER['SCRIPT_FILENAME']));
require $_SERVER['SCRIPT_FILENAME'];
