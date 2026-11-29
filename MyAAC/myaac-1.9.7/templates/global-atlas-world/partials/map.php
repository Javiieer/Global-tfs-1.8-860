<?php
defined('MYAAC') or die('Direct access not allowed!');

$manifest = __DIR__ . '/../tiles/manifest.json';
$manifestJson = is_file($manifest) ? file_get_contents($manifest) : false;
$atlas = $manifestJson ? json_decode($manifestJson, true) : null;
$mapPhrases = $atlasLanguage === 'en' ? array_replace(
    $atlasPhrases, json_decode(file_get_contents(__DIR__ . '/../locale/map.json'), true, 512, JSON_THROW_ON_ERROR)
) : [];
?>
<section class="atlas-section<?= $mapPage ? ' full-atlas' : '' ?>" aria-labelledby="atlas-heading"
    data-atlas data-view="<?= $mapPage ? 'full' : 'preview' ?>"
    data-tiles="<?= $assets ?>/tiles" data-feed="<?= $e($feed) ?>"
    <?php if ($mapPage): ?>data-raid-feed="<?= $assets ?>/raid-status.php"<?php endif; ?>>
    <script type="application/json" data-map-language><?= json_encode(
        array_replace($mapPhrases, $localizedPublicPhrases),
        JSON_HEX_TAG | JSON_INVALID_UTF8_SUBSTITUTE | JSON_UNESCAPED_UNICODE,
    ) ?></script>
    <header class="section-heading split-heading">
        <div>
            <p class="eyebrow"><?= $t('CARTOGRAFÍA DEL REINO') ?></p>
            <?php if ($mapPage): ?>
                <h1 id="atlas-heading"><?= $t('Atlas del mundo') ?></h1>
            <?php else: ?>
                <h2 id="atlas-heading"><?= $t('Atlas del mundo') ?></h2>
            <?php endif; ?>
            <p><?= $t('Encuentra ciudades y recorre los pisos del mapa Global.') ?></p>
        </div>
        <div class="live-summary" data-live-state="demo" role="status">
            <span class="live-pill" data-live-label>Demo</span>
            <span data-live-caption><?= $t('Capa de avisos sin conexión') ?></span>
        </div>
    </header>
    <div class="world-facts">
        <div class="world-fact count-fact">
            <p class="eyebrow"><?= $t('JUGADORES EN LÍNEA') ?></p>
            <strong data-world-count>—</strong>
            <p data-world-status><?= $t('Consultando Global') ?></p>
        </div>
        <div class="world-fact boost-fact">
            <div class="boost-copy">
                <p class="eyebrow"><?= $t('CRIATURA POTENCIADA') ?></p>
                <p data-boost-status><?= $t('Consultando el último registro') ?></p>
            </div>
            <div class="boost-scene" data-boost-scene>
                <strong data-boost-name>—</strong>
                <span class="boost-health" data-boost-health role="img" aria-label="<?= $t('Barra de vida de muestra al 100 %') ?>" hidden></span>
                <img class="boost-outfit" data-boost-outfit
                    data-image-base="<?= $e(BASE_URL . 'images/monsters/') ?>"
                    alt="" width="64" height="64" decoding="async" hidden>
            </div>
        </div>
        <div class="world-fact save-fact">
            <p class="eyebrow">SERVER SAVE</p>
            <strong><time data-save-time>—</time></strong>
            <span class="save-countdown" data-save-countdown role="timer" aria-label="<?= $e($t('Próximo guardado programado')) ?>" hidden></span>
            <p data-save-window><?= $t('Consultando el horario') ?></p>
            <p class="save-status" data-save-status></p>
        </div>
    </div>
    <?php if ($atlas): ?>
        <script type="application/json" data-manifest><?= json_encode($atlas, JSON_HEX_TAG | JSON_HEX_AMP | JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?></script>
        <div class="atlas-frame">
            <?php if ($mapPage): ?>
                <div class="map-toolbar">
                    <form class="map-search" data-search>
                        <label for="city-search"><?= $t('Buscar ciudad') ?></label>
                        <div class="search-row">
                            <input id="city-search" type="search" list="atlas-cities" placeholder="<?= $t('Ej. Rookgaard') ?>" autocomplete="off" required>
                            <datalist id="atlas-cities">
                                <?php foreach ($atlas['towns'] as $town): ?>
                                    <option value="<?= $e($town['name']) ?>"></option>
                                    <?php foreach ($town['aliases'] ?? [] as $alias): ?><option value="<?= $e($alias) ?>"></option><?php endforeach; ?>
                                <?php endforeach; ?>
                                <?php if (!empty($atlas['npcs'])): ?>
                                    <option value="Rashid"></option>
                                    <?php foreach ($atlas['npcs'] as $npc): ?><option value="<?= $e($npc['name']) ?>"></option><?php endforeach; ?>
                                <?php endif; ?>
                            </datalist>
                            <button type="submit"><?= $t('Buscar') ?></button>
                        </div>
                        <span class="search-message" data-search-message role="status" hidden></span>
                    </form>
                    <div class="floor-controls">
                        <label for="atlas-floor"><?= $t('Piso') ?></label>
                        <div class="floor-row">
                            <button type="button" data-floor-step="-1" aria-label="<?= $t('Subir un piso') ?>">↑</button>
                            <select id="atlas-floor" data-floor>
                                <?php foreach (array_keys($atlas['floors']) as $floor): ?>
                                    <option value="<?= (int) $floor ?>"<?= $floor === 7 ? ' selected' : '' ?>><?= $floor === 7 ? $t('7 · Superficie') : (int) $floor ?></option>
                                <?php endforeach; ?>
                            </select>
                            <button type="button" data-floor-step="1" aria-label="<?= $t('Bajar un piso') ?>">↓</button>
                        </div>
                    </div>
                </div>
            <?php endif; ?>
            <div class="map-layout">
                <div class="map-viewport" data-viewport<?= $mapPage ? ' tabindex="0"' : '' ?> role="region"
                    aria-label="<?= $mapPage ? $t('Mapa del mundo. Usa las flechas para mover y los signos más y menos para acercar o alejar.') : $t('Vista previa del mapa del mundo') ?>">
                    <div class="map-layer" data-raster aria-hidden="true"></div>
                    <div class="map-layer marker-layer" data-markers></div>
                    <div class="map-compass" aria-hidden="true"><span>N</span><b>✧</b></div>
                    <?php if ($mapPage): ?>
                        <div class="raid-beacon" data-raid-beacon hidden>
                            <div role="status"><strong data-raid-phase></strong><span><?= $t('Dragons Mountain') ?></span></div>
                            <button type="button" data-raid-jump><?= $t('Ver en el mapa') ?></button>
                        </div>
                        <div class="zoom-controls">
                            <button type="button" data-zoom="1" aria-label="<?= $t('Acercar') ?>">+</button>
                            <button type="button" data-zoom="-1" aria-label="<?= $t('Alejar') ?>">−</button>
                            <button type="button" data-reset aria-label="<?= $t('Volver a la vista del mundo') ?>" title="<?= $t('Vista del mundo') ?>">⌾</button>
                        </div>
                    <?php endif; ?>
                </div>
                <aside class="map-aside" aria-label="<?= $t('Guía del mapa') ?>">
                    <div data-place aria-live="polite">
                        <p class="eyebrow" data-place-kind><?= $t('REGISTRO DEL ATLAS') ?></p>
                        <h3 data-place-name><?= $t('Ciudades del Global') ?></h3>
                        <p data-place-copy><?= $t('Selecciona una ciudad para ver su ficha en el atlas.') ?></p>
                        <p class="place-floor" data-place-floor hidden></p>
                    </div>
                    <div class="quick-cities" aria-label="<?= $t('Ciudades destacadas') ?>">
                        <?php foreach (['Rookgaard', 'Thais', 'Carlin'] as $town): ?>
                            <button type="button" data-town="<?= strtolower($town) ?>"><?= $town ?></button>
                        <?php endforeach; ?>
                    </div>
                    <?php if ($mapPage): ?>
                        <?php if (!empty($atlas['npcs'])): ?>
                            <details class="rashid-list" id="rashid" data-rashid>
                                <summary>Rashid <span>· <?= count($atlas['npcs']) ?> <?= $t('ubicaciones') ?></span></summary>
                                <p><?= $t('Puntos de aparición configurados en Global.') ?></p>
                                <ul>
                                    <?php foreach ($atlas['npcs'] as $npc): ?>
                                        <li><button type="button" data-npc="<?= $e($npc['id']) ?>"><?= $e(str_replace('Rashid · ', '', $npc['name'])) ?> <small><?= $t('Piso') ?> <?= (int) $npc['z'] ?></small></button></li>
                                    <?php endforeach; ?>
                                </ul>
                            </details>
                        <?php endif; ?>
                        <div class="city-events" data-events hidden></div>
                    <?php else: ?>
                        <a class="atlas-button secondary map-open" href="<?= $mapLink ?>"><?= $t('Abrir atlas') ?></a>
                    <?php endif; ?>
                </aside>
            </div>
            <p class="map-credit"><span class="legend-symbol" aria-hidden="true"></span> <?= $t('Templo de la ciudad') ?> <span>·</span> <?= $t('Mapa base del servidor') ?></p>
        </div>
        <noscript><p><?= $t('Activa JavaScript para explorar el mapa interactivo.') ?></p></noscript>
    <?php else: ?>
        <p class="empty-news"><?= $t('El mapa base aún no está disponible en esta instalación.') ?></p>
    <?php endif; ?>
</section>
