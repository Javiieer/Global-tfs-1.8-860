<?php
defined('MYAAC') or die('Direct access not allowed!');

$e = static fn ($value): string => htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
$link = static fn (string $page): string => $e(getLink($page));
$assets = $e(BASE_URL . $template_path);
$crest = BASE_URL . $template_path . '/assets/global-860-crest.webp';
$flags = $e(BASE_URL . 'images/flags/');
setting(['core.meta_favicon', $crest]);
$section = PAGE === 'news' ? ($_GET['atlas'] ?? '') : '';
$mapPage = $section === 'mapa';
$playPage = $section === 'jugar';
$browserPage = $section === 'astra';
$streamsPage = $section === 'streamers';
$home = PAGE === 'news' && !$mapPage && !$playPage && !$browserPage && !$streamsPage;
$worldPage = $home || $mapPage;
$mapLink = $link('news') . '?atlas=mapa';
$playLink = $link('news') . '?atlas=jugar';
$browserLink = $link('news') . '?atlas=astra';
$streamsLink = $link('news') . '?atlas=streamers';
if ($streamsPage) require __DIR__ . '/streams/manage.php';
$siteHost = parse_url(BASE_URL, PHP_URL_HOST) ?: '';
$tailnet = parse_url(BASE_URL, PHP_URL_SCHEME) === 'https' && str_ends_with($siteHost, '.ts.net');
$astraReady = $browserPage && ($tailnet || in_array($siteHost, ['127.0.0.1', 'localhost'], true))
    && @file_get_contents('http://127.0.0.1:8097/health', false, stream_context_create([
        'http' => ['timeout' => 0.25, 'follow_location' => 0],
    ])) === 'astra-ready';
$astraUrl = ($tailnet ? '' : 'http://127.0.0.1:8097') . '/astra/astraclient.html?lang=' . $atlasLanguage;
$feed = getenv('GLOBAL_ATLAS_LIVE_PATH') ?: '';
if (!preg_match('~^/[a-zA-Z0-9_./-]+$~D', $feed) || str_starts_with($feed, '//')) {
    $feed = getLink('news') . '?atlas=avisos';
}
$labels = [
    'news' => $t('Noticias'), 'news/archive' => $t('Noticias'), 'change-log' => $t('Historial de cambios'),
    'account/manage' => $logged ? $t('Mi cuenta') : $t('Iniciar sesión'),
    'account/create' => $t('Crear cuenta'), 'account/lost' => $t('Recuperar cuenta'),
    'rules' => $t('Reglas'), 'downloads' => $t('Descargas'), 'characters' => $t('Personajes'),
    'online' => $t('Jugadores en línea'), 'highscores' => $t('Rankings'), 'last-kills' => $t('Últimas muertes'),
    'houses' => $t('Casas'), 'guilds' => $t('Gremios'), 'bans' => $t('Sanciones'), 'forum' => $t('Foro'),
    'team' => $t('Equipo'), 'monsters' => $t('Monstruos'), 'spells' => $t('Hechizos'), 'ots-info' => $t('Rates y versión'),
    'commands' => $t('Comandos'), 'exp-stages' => $t('Etapas de experiencia'), 'gallery' => $t('Galería'),
    'exp-table' => $t('Tabla de experiencia'), 'faq' => $t('Preguntas frecuentes'),
    'points' => $t('Comprar puntos'), 'gifts' => $t('Tienda'), 'gifts/history' => $t('Historial de compras'),
];
$heading = match (true) {
    $home => $t('Tierras del Global'),
    $mapPage => $t('Atlas del mundo'),
    $playPage => $t('Cómo jugar'),
    $browserPage => $t('Astra en el navegador'),
    $streamsPage => 'Streamers',
    str_starts_with(PAGE, 'news/archive') => $t('Noticias'),
    default => $labels[PAGE] ?? $title ?? 'Global',
};
$title_full = $home ? $heading : $heading . ' | Global';
$navigation = [
    [$t('Inicio'), $link('news'), $home],
    [$t('Mapa'), $mapLink, $mapPage],
    [$t('Cómo jugar'), $playLink, $playPage || $browserPage],
    [$t('Noticias'), $link('news/archive'), str_starts_with(PAGE, 'news/')],
    [$t('Rankings'), $link('highscores'), PAGE === 'highscores'],
    ['Streamers', $streamsLink, $streamsPage],
];
$menus = get_template_menus();
if (!$menus) {
    foreach ($config['menus'] as $categoryId => $entries) {
        foreach ($entries as $name => $route) {
            $menus[$categoryId][] = ['name' => $name, 'link' => $route, 'link_full' => getLink($route)];
        }
    }
}
$archive = $link('news/archive');
?>
<!doctype html>
<html lang="<?= $atlasLanguage ?>">
<head>
    <meta charset="utf-8">
    <?= template_place_holder('head_start') ?>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#151b16">
    <?php if (!$worldPage && !$playPage && !$browserPage && !$streamsPage): ?>
        <link rel="stylesheet" href="<?= $e(BASE_URL . 'templates/kathrine/style.css') ?>">
    <?php endif; ?>
    <link rel="stylesheet" href="<?= $assets ?>/assets/atlas.css?v=7">
    <script src="<?= $e(BASE_URL . 'tools/basic.js') ?>"></script>
    <script src="<?= $assets ?>/assets/site-menu.js" defer></script>
    <?php if ($worldPage): ?>
        <script src="<?= $assets ?>/assets/atlas-map.js?v=4" defer></script>
    <?php elseif ($streamsPage): ?>
        <script src="<?= $assets ?>/assets/streamers.js" defer></script>
    <?php elseif (!$playPage && !$browserPage): ?>
        <script src="<?= $assets ?>/assets/portal-language.js?v=1" defer></script>
    <?php endif; ?>
    <?= template_place_holder('head_end') ?>
</head>
<body class="world-portal">
    <?= template_place_holder('body_start') ?>
    <a class="skip-link" href="#contenido"><?= $t('Ir al contenido') ?></a>
    <header class="site-header" data-site-header>
        <div class="wrap header-inner">
            <a class="brand" href="<?= $link('news') ?>">
                <img class="brand-crest" src="<?= $e($crest) ?>" alt="" width="52" height="52">
                <span class="brand-wordmark">Global <small>8.60</small></span>
            </a>
            <div class="header-actions">
                <a class="account-link" href="<?= $link('account/manage') ?>"><span><?= $logged ? $t('Mi cuenta') : $t('Entrar') ?></span></a>
                <button class="menu-toggle" type="button" aria-expanded="false" aria-controls="site-menu"
                    aria-label="<?= $e($t('Menú')) ?>" data-menu-toggle hidden>
                    <span class="menu-icon" aria-hidden="true"></span><span class="menu-label"><?= $t('Menú') ?></span>
                </button>
            </div>
        </div>
        <div class="header-lower" id="site-menu" data-site-menu>
            <div class="wrap menu-inner">
                <nav class="site-nav" aria-label="<?= $e($t('Navegación principal')) ?>">
                    <?php foreach ($navigation as [$label, $href, $active]): ?>
                        <a href="<?= $href ?>"<?= $active ? ' aria-current="page"' : '' ?>><?= $label ?></a>
                    <?php endforeach; ?>
                </nav>
                <nav class="language-switch" aria-label="<?= $e($t('Idioma')) ?>">
                    <?php foreach (['en' => ['English', 'us'], 'es' => ['Español', 'mx']] as $code => [$languageName, $country]): ?>
                        <a href="<?= $e($languageLink($code)) ?>" lang="<?= $code ?>" hreflang="<?= $code ?>"
                            aria-label="<?= $e($languageName) ?>" title="<?= $e($languageName) ?>"<?= $atlasLanguage === $code ? ' aria-current="true"' : '' ?>>
                            <img src="<?= $flags . $country ?>.gif" alt="" width="24" height="16">
                        </a>
                    <?php endforeach; ?>
                </nav>
            </div>
        </div>
    </header>

    <main id="contenido">
        <?php if ($home): ?>
            <section class="world-hero" aria-labelledby="world-title">
                <img class="hero-art" src="<?= $assets ?>/assets/citadel-by-moonlight.webp" alt="" width="1680" height="700" fetchpriority="high">
                <div class="hero-trim" aria-hidden="true"></div>
                <div class="wrap hero-inner">
                    <div class="hero-copy">
                        <p class="eyebrow"><?= $t('EL MUNDO CLÁSICO') ?></p>
                        <h1 id="world-title"><?= $atlasLanguage === 'es' ? 'Tierras del' : 'Lands of' ?><br>Global</h1>
                        <p><?= $t('De las costas de Thais a los bosques de Carlin. Abre el atlas o prepara tu primera aventura.') ?></p>
                        <div class="actions">
                            <a class="atlas-button primary" href="<?= $playLink ?>"><?= $t('Cómo jugar') ?></a>
                            <a class="atlas-button secondary" href="<?= $mapLink ?>"><?= $t('Explorar el mapa') ?></a>
                        </div>
                    </div>
                </div>
            </section>
        <?php endif; ?>

        <?php if ($worldPage): ?>
            <div class="wrap">
                <?= template_place_holder('center_top') ?>
                <?php require __DIR__ . '/partials/map.php'; ?>
                <?php if ($home): ?>
                    <?php require __DIR__ . '/partials/community.php'; ?>
                    <?php require __DIR__ . '/partials/news.php'; ?>
                <?php endif; ?>
            </div>
        <?php elseif ($playPage): ?>
            <div class="wrap inner-page play-page">
                <header class="section-heading">
                    <h1><?= $heading ?></h1>
                    <p><?= $t('Prepara tu cuenta, instala el cliente y entra al mundo.') ?></p>
                </header>
                <?= template_place_holder('center_top') ?>
                <ol class="play-steps">
                    <li><h2><?= $t('Prepara tu cuenta') ?></h2><p><?= $t('Crea una cuenta o inicia sesión para gestionar tus personajes.') ?></p><div class="actions">
                        <?php if (!$logged): ?><a class="atlas-button primary" href="<?= $link('account/create') ?>"><?= $t('Crear cuenta') ?></a><?php endif; ?>
                        <a class="atlas-button <?= $logged ? 'primary' : 'secondary' ?>" href="<?= $link('account/manage') ?>"><?= $logged ? $t('Gestionar personajes') : $t('Iniciar sesión') ?></a>
                    </div></li>
                    <li><h2><?= $t('Jugar en el navegador') ?></h2><p><?= $t('Juega desde el navegador con tu cuenta de Global.') ?></p><a class="atlas-button primary" href="<?= $browserLink ?>"><?= $t('Abrir Astra') ?></a></li>
                    <li><h2><?= $t('Descarga el cliente') ?></h2><p><?= $t('Consulta las descargas y las instrucciones de conexión del servidor.') ?></p><a class="atlas-button secondary" href="<?= $link('downloads') ?>"><?= $t('Ir a descargas') ?></a></li>
                    <li><h2><?= $t('Entra al mundo') ?></h2><p><?= $t('Abre el cliente, inicia sesión y elige tu personaje. Consulta las reglas antes de jugar.') ?></p><a class="atlas-button secondary" href="<?= $link('rules') ?>"><?= $t('Leer las reglas') ?></a></li>
                </ol>
                <p class="inline-links"><a href="<?= $link('ots-info') ?>"><?= $t('Rates y versión') ?></a><a href="<?= $link('exp-stages') ?>"><?= $t('Etapas de experiencia') ?></a><a href="<?= $mapLink ?>"><?= $t('Atlas del mundo') ?></a></p>
            </div>
        <?php elseif ($streamsPage): ?>
            <?php require __DIR__ . '/partials/streamers.php'; ?>
        <?php elseif ($browserPage): ?>
            <section class="wrap inner-page browser-page" aria-labelledby="page-title">
                <header class="section-heading">
                    <h1 id="page-title"><?= $e($heading) ?></h1>
                    <p><?= $t('Juega desde el navegador con tu cuenta de Global.') ?></p>
                </header>
                <div class="native-content browser-card">
                    <?php if ($astraReady): ?>
                        <?php $astraListener = @fsockopen('127.0.0.1', 7471, $astraErrno, $astraError, 0.15); ?>
                        <?php if ($astraListener): fclose($astraListener); else: ?>
                            <p role="status"><?= $t('El mundo Global está sin conexión.') ?></p>
                        <?php endif; ?>
                        <a class="atlas-button primary" href="<?= $e($astraUrl) ?>"><?= $t('Abrir Astra') ?></a>
                    <?php else: ?>
                        <p role="status"><?= $t('El cliente web aún no está disponible en esta vista.') ?></p>
                    <?php endif; ?>
                    <a class="text-link" href="<?= $playLink ?>"><?= $t('Volver a Cómo jugar') ?></a>
                </div>
            </section>
        <?php else: ?>
            <section class="wrap inner-page" aria-labelledby="page-title">
                <header class="section-heading"><h1 id="page-title"><?= $e($heading) ?></h1></header>
                <div class="Content native-content" id="ContentHelper">
                    <?= template_place_holder('center_top') ?>
                    <?php if (PAGE === 'account/lost' && !setting('core.mail_enabled')): ?>
                        <p><?= $t('La recuperación por correo está deshabilitada. Contacta al equipo del servidor para recuperar el acceso.') ?></p>
                        <a href="<?= $link('team') ?>"><?= $t('Equipo del servidor') ?></a>
                    <?php else: ?>
                        <?= $content ?>
                    <?php endif; ?>
                </div>
            </section>
        <?php endif; ?>
    </main>

    <?php if (!$worldPage && !$playPage && !$browserPage && !$streamsPage): ?>
        <script type="application/json" id="atlas-portal-language"><?= json_encode(
            array_replace(
                $atlasLanguage === 'es'
                    ? json_decode(file_get_contents(__DIR__ . '/locale/myaac-es.json'), true, 512, JSON_THROW_ON_ERROR)
                    : $atlasPhrases,
                $localizedPublicPhrases,
            ),
            JSON_HEX_TAG | JSON_INVALID_UTF8_SUBSTITUTE | JSON_UNESCAPED_UNICODE,
        ) ?></script>
    <?php endif; ?>

    <footer class="site-footer">
        <div class="wrap">
            <div class="footer-top">
                <a class="footer-brand" href="<?= $link('news') ?>">
                    <img class="brand-crest" src="<?= $e($crest) ?>" alt="" width="30" height="30">
                    <span>Global 8.60</span>
                </a>
                <div class="inline-links">
                    <a href="<?= $link('downloads') ?>"><?= $t('Descargas') ?></a>
                    <a href="<?= $link('rules') ?>"><?= $t('Reglas') ?></a>
                    <a href="<?= $link('ots-info') ?>"><?= $t('Rates y versión') ?></a>
                    <a href="<?= $link('team') ?>"><?= $t('Soporte') ?></a>
                </div>
            </div>
            <details class="footer-directory">
                <summary><?= $t('Más enlaces del mundo') ?></summary>
                <div class="directory-grid">
                    <?php foreach ($config['menu_categories'] as $categoryId => $category):
                        if (empty($menus[$categoryId]) || ($categoryId === MENU_CATEGORY_SHOP && !setting('core.gifts_system'))) continue; ?>
                        <ul>
                            <?php foreach ($menus[$categoryId] as $entry): ?>
                                <li><a href="<?= $e($entry['link_full']) ?>"<?= !empty($entry['target_blank']) ? ' target="_blank" rel="noopener noreferrer"' : '' ?>><?= $e($labels[$entry['link']] ?? $entry['name']) ?></a></li>
                            <?php endforeach; ?>
                        </ul>
                    <?php endforeach; ?>
                </div>
            </details>
        </div>
    </footer>
    <?= template_place_holder('body_end') ?>
</body>
</html>
