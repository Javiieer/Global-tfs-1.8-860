<?php
use MyAAC\Models\Player;

defined('MYAAC') or die('Direct access not allowed!');

$latest = null;
$podium = [];
$unavailable = false;
try {
    $visibleCharacters = Player::query()
        ->select('name', 'level')
        ->notDeleted()
        ->where('group_id', '<', setting('core.highscores_groups_hidden'))
        ->whereNotIn('id', setting('core.highscores_ids_hidden'))
        ->where('account_id', '!=', 1);
    $samples = array_filter((array) config('character_samples'), 'is_string');
    if ($samples) $visibleCharacters->whereNotIn('name', $samples);

    $recent = clone $visibleCharacters;
    // Native registrations can leave MyAAC's optional creation timestamp unset.
    if ($db->hasColumn('players', 'created')) {
        $recent->addSelect('created');
    }
    $latest = $recent->orderByDesc('id')->first();
    $podium = $visibleCharacters->orderByDesc('level')->orderByDesc('experience')->orderBy('id')
        ->limit(3)->get()->all();
} catch (Throwable) {
    $unavailable = true;
}

$characterUrl = static fn (string $name): string => getLink('characters', urlencode($name));
$creationTime = (int) ($latest?->created ?? 0);
$date = $creationTime > 0 ? new IntlDateFormatter(
    $atlasLanguage === 'es' ? 'es_MX' : 'en_US',
    IntlDateFormatter::MEDIUM,
    IntlDateFormatter::NONE,
    'America/Mexico_City',
) : null;
$ranks = [1 => 'Primer puesto', 2 => 'Segundo puesto', 3 => 'Tercer puesto'];
?>
<section class="community-section" aria-labelledby="community-heading">
    <header class="section-heading split-heading">
        <div><h2 id="community-heading"><?= $e($t('Personajes del Global')) ?></h2></div>
        <a class="text-link" href="<?= $link('highscores') ?>"><?= $e($t('Ver rankings')) ?></a>
    </header>
    <?php if ($unavailable): ?>
        <p class="records-empty"><?= $e($t('Los registros de personajes no están disponibles por ahora.')) ?></p>
    <?php else: ?>
        <div class="community-grid">
            <article class="recent-character" aria-labelledby="recent-heading">
                <h3 id="recent-heading"><?= $e($t('Último personaje registrado')) ?></h3>
                <?php if ($latest): ?>
                    <a href="<?= $e($characterUrl($latest->name)) ?>"><?= $e($latest->name) ?></a>
                    <p><?= $e($t('Nivel')) ?> <?= (int) $latest->level ?>
                        <?php if ($date): ?>
                            <span aria-hidden="true">·</span> <time datetime="<?= gmdate('c', $creationTime) ?>"><?= $e($date->format($creationTime)) ?></time>
                        <?php endif; ?>
                    </p>
                <?php else: ?>
                    <p><?= $e($t('Aún no hay personajes registrados.')) ?></p>
                <?php endif; ?>
            </article>
            <section class="level-board" aria-labelledby="level-heading">
                <h3 id="level-heading"><?= $e($t('Podio de nivel')) ?></h3>
                <?php if ($podium): ?>
                    <ol class="level-podium" reversed start="<?= count($podium) ?>" role="list">
                        <?php foreach (array_reverse($podium, true) as $index => $player):
                            $rank = $index + 1; ?>
                            <li class="podium-place" data-rank="<?= $rank ?>">
                                <span class="rank-medal" aria-hidden="true"><?= $rank ?></span>
                                <span class="visually-hidden"><?= $e($t($ranks[$rank])) ?></span>
                                <a href="<?= $e($characterUrl($player->name)) ?>"><?= $e($player->name) ?></a>
                                <p><?= $e($t('Nivel')) ?> <?= (int) $player->level ?></p>
                            </li>
                        <?php endforeach; ?>
                    </ol>
                <?php else: ?>
                    <p><?= $e($t('Aún no hay personajes clasificados.')) ?></p>
                <?php endif; ?>
            </section>
        </div>
    <?php endif; ?>
</section>
