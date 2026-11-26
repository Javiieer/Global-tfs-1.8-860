<?php
defined('MYAAC') or die('Direct access not allowed!');

$requestedLanguage = $_GET['lang'] ?? null;
$chooseLanguage = in_array($requestedLanguage, ['en', 'es'], true);
$atlasLanguage = $chooseLanguage ? $requestedLanguage : ($_COOKIE['global_atlas_lang'] ?? 'en');
if (!in_array($atlasLanguage, ['en', 'es'], true)) $atlasLanguage = 'en';
if ($chooseLanguage && !headers_sent()) {
    setcookie('global_atlas_lang', $atlasLanguage, [
        'expires' => time() + 365 * 86400,
        'path' => parse_url(BASE_URL, PHP_URL_PATH) ?: '/',
        'secure' => parse_url(BASE_URL, PHP_URL_SCHEME) === 'https',
        'httponly' => true,
        'samesite' => 'Lax',
    ]);
}
header('Content-Language: ' . $atlasLanguage);
header('Vary: Cookie', false);

$atlasPhrases = json_decode(file_get_contents(__DIR__ . '/locale/atlas.json'), true, 512, JSON_THROW_ON_ERROR);
$t = static fn (string $phrase): string => $atlasLanguage === 'en' ? ($atlasPhrases[$phrase] ?? $phrase) : $phrase;
$publicPhrases = json_decode(file_get_contents(__DIR__ . '/locale/content.json'), true, 512, JSON_THROW_ON_ERROR);
$localizedPublicPhrases = $atlasLanguage === 'en' ? $publicPhrases : array_flip($publicPhrases);
$publicText = static fn (string $phrase): string => $localizedPublicPhrases[$phrase] ?? $phrase;
$languageLink = static function (string $language): string {
    $path = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';
    if (!preg_match('~^/(?!/)[a-zA-Z0-9_./%-]*$~D', $path)) $path = '/';
    $query = array_intersect_key($_GET, array_flip([
        'subtopic', 'atlas', 'vocation', 'list', 'page', 'category', 'world', 'profession', 'skill',
    ]));
    $query['lang'] = $language;
    return $path . '?' . http_build_query($query, '', '&', PHP_QUERY_RFC3986);
};
