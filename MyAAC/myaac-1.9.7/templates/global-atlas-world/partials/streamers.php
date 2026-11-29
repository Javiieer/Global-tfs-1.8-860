<?php
defined('MYAAC') or die('Direct access not allowed!');
?>
<section class="wrap inner-page streams-page" aria-labelledby="streams-heading">
    <header class="section-heading streams-heading">
        <div>
            <h1 id="streams-heading"><?= $e($heading) ?></h1>
            <p><?= $e($t('Encuentra a la comunidad de Global en Twitch, Kick y Facebook.')) ?></p>
        </div>
        <a class="atlas-button primary" href="#stream-register"><?= $e($t('Añadir mi canal')) ?></a>
    </header>
    <?php if ($streamsAvailable): ?>
        <div class="stream-list" data-streamers data-feed="<?= $e(getLink('news') . '?atlas=stream-status') ?>"
            data-labels="<?= $e(json_encode($streamStatuses, JSON_THROW_ON_ERROR | JSON_UNESCAPED_UNICODE)) ?>">
            <?php foreach ($streamRows as $row): ?>
                <article class="stream-card" data-channel="<?= $e($row['id']) ?>" data-platform="<?= $e($row['platform']) ?>" data-state="<?= $e($row['state']) ?>">
                    <div class="stream-card-meta">
                        <p class="stream-platform"><?= $e(AtlasStreams::PLATFORMS[$row['platform']]) ?></p>
                        <span class="stream-pill" data-stream-state><?= $e($streamStatuses[$row['state']]) ?></span>
                    </div>
                    <h2><?= $e($row['label']) ?></h2>
                    <p class="stream-title" data-stream-title<?= $row['title'] === '' ? ' hidden' : '' ?>><?= $e($row['title']) ?></p>
                    <a class="atlas-button secondary" href="<?= $e($row['url']) ?>" target="_blank" rel="noopener noreferrer">
                        <?= $e($t('Abrir canal')) ?><span aria-hidden="true">↗</span>
                    </a>
                </article>
            <?php endforeach; ?>
            <div class="stream-empty" data-stream-empty<?= $streamRows ? ' hidden' : '' ?>>
                <p><?= $e($t('Todavía no hay canales registrados.')) ?></p>
            </div>
        </div>
    <?php endif; ?>

    <section class="stream-register" id="stream-register" aria-labelledby="stream-register-title">
        <h2 id="stream-register-title"><?= $e($t('Añadir mi canal')) ?></h2>
        <?php if ($streamMessage): ?><p class="stream-feedback" role="status"><?= $e($streamMessage) ?></p><?php endif; ?>
        <?php if ($streamError): ?><p class="stream-feedback" role="alert"><?= $e($streamError) ?></p><?php endif; ?>
        <?php if ($canRegisterStream && $streamsAvailable): ?>
            <p><?= $e($t('Pega el enlace de tu canal. Puedes actualizarlo o retirarlo desde aquí.')) ?></p>
            <div class="stream-form-list">
                <?php foreach (AtlasStreams::PLATFORMS as $platform => $network): ?>
                    <form method="post" action="<?= $streamsLink ?>#stream-register">
                        <input type="hidden" name="csrf_token" value="<?= $e(csrfToken()) ?>">
                        <input type="hidden" name="platform" value="<?= $platform ?>">
                        <label for="stream-<?= $platform ?>"><?= $network ?></label>
                        <div class="stream-form-controls">
                            <input id="stream-<?= $platform ?>" name="channel_url" type="url" required maxlength="320"
                                autocapitalize="none" spellcheck="false" placeholder="<?= [
                                    'twitch' => 'https://twitch.tv/channel',
                                    'kick' => 'https://kick.com/channel',
                                    'facebook' => 'https://facebook.com/page',
                                ][$platform] ?>" value="<?= $e($ownStreams[$platform]['url'] ?? '') ?>">
                            <button class="atlas-button primary" name="stream_action" value="save"><?= $e($t('Guardar enlace')) ?></button>
                            <?php if (isset($ownStreams[$platform])): ?>
                                <button class="atlas-button secondary" name="stream_action" value="remove" formnovalidate><?= $e($t('Retirar')) ?></button>
                            <?php endif; ?>
                        </div>
                    </form>
                <?php endforeach; ?>
            </div>
        <?php elseif (!$logged): ?>
            <p><?= $e($t('Inicia sesión con tu cuenta de Global para compartir tu canal.')) ?></p>
            <a class="atlas-button secondary" href="<?= $link('account/manage') ?>"><?= $e($t('Iniciar sesión')) ?></a>
        <?php elseif (!$canRegisterStream): ?>
            <p><?= $e($t('El registro de canales no está disponible para esta cuenta.')) ?></p>
        <?php endif; ?>
    </section>
</section>
