<?php
defined('MYAAC') or die('Direct access not allowed!');

$latestNews = $db->query('SELECT n.id, n.title, n.body, n.date FROM '
    . $db->tableName(TABLE_PREFIX . 'news') . ' AS n LEFT JOIN '
    . $db->tableName(TABLE_PREFIX . 'news_categories') . ' AS c ON c.id = n.category'
    . ' WHERE n.type = ' . (int) NEWS . ' AND n.hide != 1 AND (c.hide IS NULL OR c.hide != 1)'
    . ' ORDER BY n.date DESC, n.id DESC LIMIT 3')->fetchAll();
$formatDate = new IntlDateFormatter($atlasLanguage === 'es' ? 'es_MX' : 'en_US', IntlDateFormatter::MEDIUM, IntlDateFormatter::NONE, 'America/Mexico_City');
?>
<section class="news-section" aria-labelledby="news-title">
    <header class="section-heading split-heading">
        <div><h2 id="news-title"><?= $t('Últimas noticias') ?></h2></div>
        <a class="text-link" href="<?= $archive ?>"><?= $t('Ver todas las noticias') ?></a>
    </header>
    <?php if ($latestNews): ?>
        <div class="news-grid">
            <?php foreach ($latestNews as $item):
                $body = preg_replace('~<(?:br|/p|/div)\b[^>]*>~i', ' ', $item['body']);
                $plain = trim(preg_replace('/\s+/u', ' ', html_entity_decode(strip_tags($body), ENT_QUOTES, 'UTF-8')) ?? '');
                $summary = mb_strimwidth($publicText($plain), 0, 152, '…', 'UTF-8');
                $date = (int) $item['date'];
                ?>
                <article class="news-card">
                    <time datetime="<?= date('c', $date) ?>"><?= $e($formatDate->format($date)) ?></time>
                    <h3><a href="<?= $archive . '/' . (int) $item['id'] ?>"><?= $e($publicText(stripslashes($item['title']))) ?></a></h3>
                    <?php if ($summary !== ''): ?><p><?= $e($summary) ?></p><?php endif; ?>
                </article>
            <?php endforeach; ?>
        </div>
    <?php else: ?>
        <p class="empty-news"><?= $t('Aún no hay noticias publicadas.') ?></p>
    <?php endif; ?>
</section>
