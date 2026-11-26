<?php
defined('MYAAC') or die('Direct access not allowed!');

$e = static fn ($value): string => htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
$link = static fn (string $page): string => $e(getLink($page));
$assets = $e(BASE_URL . $template_path);
$section = PAGE === 'news' ? ($_GET['atlas'] ?? '') : '';
$mapPage = $section === 'mapa';
$playPage = $section === 'jugar';
$home = PAGE === 'news' && !$mapPage && !$playPage;
$worldPage = $home || $mapPage;
$mapLink = $link('news') . '?atlas=mapa';
$playLink = $link('news') . '?atlas=jugar';
$feed = getenv('GLOBAL_ATLAS_LIVE_PATH') ?: '';
if (!preg_match('~^/[a-zA-Z0-9_./-]+$~D', $feed) || str_starts_with($feed, '//')) {
    $feed = getLink('news') . '?atlas=avisos';
}
$labels = [
    'news' => 'Noticias', 'news/archive' => 'Noticias', 'change-log' => 'Historial de cambios',
    'account/manage' => $logged ? 'Mi cuenta' : 'Iniciar sesión',
    'account/create' => 'Crear cuenta', 'account/lost' => 'Recuperar cuenta',
    'rules' => 'Reglas', 'downloads' => 'Descargas', 'characters' => 'Personajes',
    'online' => 'Jugadores en línea', 'highscores' => 'Rankings', 'last-kills' => 'Últimas muertes',
    'houses' => 'Casas', 'guilds' => 'Gremios', 'bans' => 'Sanciones', 'forum' => 'Foro',
    'team' => 'Equipo', 'monsters' => 'Monstruos', 'spells' => 'Hechizos', 'ots-info' => 'Rates y versión',
    'commands' => 'Comandos', 'exp-stages' => 'Etapas de experiencia', 'gallery' => 'Galería',
    'exp-table' => 'Tabla de experiencia', 'faq' => 'Preguntas frecuentes',
    'points' => 'Comprar puntos', 'gifts' => 'Tienda', 'gifts/history' => 'Historial de compras',
];
$heading = match (true) {
    $home => 'Tierras del Global',
    $mapPage => 'Atlas del mundo',
    $playPage => 'Cómo jugar',
    str_starts_with(PAGE, 'news/archive') => 'Noticias',
    default => $labels[PAGE] ?? $title ?? 'Global',
};
$title_full = $home ? $heading : $heading . ' | Global';
$navigation = [
    ['Inicio', $link('news'), $home],
    ['Mapa', $mapLink, $mapPage],
    ['Cómo jugar', $playLink, $playPage],
    ['Noticias', $link('news/archive'), str_starts_with(PAGE, 'news/')],
    ['Rankings', $link('highscores'), PAGE === 'highscores'],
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
<html lang="es">
<head>
    <?= template_place_holder('head_start') ?>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#101526">
    <link rel="icon" type="image/webp" href="<?= $assets ?>/assets/sello.webp">
    <?php if (!$worldPage && !$playPage): ?>
        <link rel="stylesheet" href="<?= $e(BASE_URL . 'templates/kathrine/style.css') ?>">
    <?php endif; ?>
    <link rel="stylesheet" href="<?= $assets ?>/assets/atlas.css?v=3">
    <script src="<?= $e(BASE_URL . 'tools/basic.js') ?>"></script>
    <?php if ($worldPage): ?>
        <script src="<?= $assets ?>/assets/atlas-map.js?v=3" defer></script>
    <?php endif; ?>
    <?= template_place_holder('head_end') ?>
</head>
<body class="world-portal">
    <?= template_place_holder('body_start') ?>
    <a class="skip-link" href="#contenido">Ir al contenido</a>
    <header class="site-header">
        <div class="wrap header-inner">
            <a class="brand" href="<?= $link('news') ?>">
                <img src="<?= $assets ?>/assets/sello.webp" alt="" width="44" height="44">
                <span>Global <small>EL ATLAS DEL REINO</small></span>
            </a>
            <nav class="site-nav" aria-label="Navegación principal">
                <?php foreach ($navigation as [$label, $href, $active]): ?>
                    <a href="<?= $href ?>"<?= $active ? ' aria-current="page"' : '' ?>><?= $label ?></a>
                <?php endforeach; ?>
            </nav>
            <a class="account-link" href="<?= $link('account/manage') ?>"><?= $logged ? 'Mi cuenta' : 'Entrar' ?></a>
        </div>
    </header>

    <main id="contenido">
        <?php if ($home): ?>
            <section class="world-hero" aria-labelledby="world-title">
                <img class="hero-art" src="<?= $assets ?>/assets/fortaleza-del-atlas.webp" alt="" width="1680" height="700" fetchpriority="high">
                <div class="wrap hero-inner">
                    <div class="hero-copy">
                        <p class="eyebrow">EL MUNDO CLÁSICO</p>
                        <h1 id="world-title">Tierras del<br>Global</h1>
                        <p>De las costas de Thais a los bosques de Carlin. Abre el atlas o prepara tu primera aventura.</p>
                        <div class="actions">
                            <a class="atlas-button primary" href="<?= $playLink ?>">Cómo jugar</a>
                            <a class="atlas-button secondary" href="<?= $mapLink ?>">Explorar el mapa</a>
                        </div>
                    </div>
                </div>
            </section>
        <?php endif; ?>

        <?php if ($worldPage): ?>
            <div class="wrap">
                <?= template_place_holder('center_top') ?>
                <?php require __DIR__ . '/partials/map.php'; ?>
                <?php if ($home) require __DIR__ . '/partials/news.php'; ?>
            </div>
        <?php elseif ($playPage): ?>
            <div class="wrap inner-page play-page">
                <header class="section-heading">
                    <h1><?= $heading ?></h1>
                    <p>Prepara tu cuenta, instala el cliente y entra al mundo.</p>
                </header>
                <?= template_place_holder('center_top') ?>
                <ol class="play-steps">
                    <li><h2>Prepara tu cuenta</h2><p>Crea una cuenta o inicia sesión para gestionar tus personajes.</p><div class="actions">
                        <?php if (!$logged): ?><a class="atlas-button primary" href="<?= $link('account/create') ?>">Crear cuenta</a><?php endif; ?>
                        <a class="atlas-button <?= $logged ? 'primary' : 'secondary' ?>" href="<?= $link('account/manage') ?>"><?= $logged ? 'Gestionar personajes' : 'Iniciar sesión' ?></a>
                    </div></li>
                    <li><h2>Descarga el cliente</h2><p>Consulta las descargas y las instrucciones de conexión del servidor.</p><a class="atlas-button secondary" href="<?= $link('downloads') ?>">Ir a descargas</a></li>
                    <li><h2>Entra al mundo</h2><p>Abre el cliente, inicia sesión y elige tu personaje. Consulta las reglas antes de jugar.</p><a class="atlas-button secondary" href="<?= $link('rules') ?>">Leer las reglas</a></li>
                </ol>
                <p class="inline-links"><a href="<?= $link('ots-info') ?>">Rates y versión</a><a href="<?= $link('exp-stages') ?>">Etapas de experiencia</a><a href="<?= $mapLink ?>">Atlas del mundo</a></p>
            </div>
        <?php else: ?>
            <section class="wrap inner-page" aria-labelledby="page-title">
                <header class="section-heading"><h1 id="page-title"><?= $e($heading) ?></h1></header>
                <div class="Content native-content" id="ContentHelper">
                    <?= template_place_holder('center_top') ?>
                    <?php if (PAGE === 'account/lost' && !setting('core.mail_enabled')): ?>
                        <p>La recuperación por correo está deshabilitada. Contacta al equipo del servidor para recuperar el acceso.</p>
                        <a href="<?= $link('team') ?>">Equipo del servidor</a>
                    <?php else: ?>
                        <?= $content ?>
                    <?php endif; ?>
                </div>
            </section>
        <?php endif; ?>
    </main>

    <footer class="site-footer">
        <div class="wrap">
            <div class="footer-top">
                <a class="footer-brand" href="<?= $link('news') ?>">Global</a>
                <div class="inline-links">
                    <a href="<?= $link('downloads') ?>">Descargas</a>
                    <a href="<?= $link('rules') ?>">Reglas</a>
                    <a href="<?= $link('ots-info') ?>">Rates y versión</a>
                    <a href="<?= $link('team') ?>">Soporte</a>
                </div>
            </div>
            <details class="footer-directory">
                <summary>Más enlaces del mundo</summary>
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
