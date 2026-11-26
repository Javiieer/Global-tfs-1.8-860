<?php
declare(strict_types=1);

final class AtlasStreams
{
    public const PLATFORMS = ['twitch' => 'Twitch', 'kick' => 'Kick', 'facebook' => 'Facebook'];
    public const POLL_SECONDS = 60;
    private const STATUS_TTL = 180;
    private const FACEBOOK_TTL = 28800;

    public static function channel(string $input): ?array
    {
        $input = trim($input);
        if (strlen($input) > 320 || preg_match('/[\x00-\x20\x7f\\\\]/', $input)) return null;
        $url = parse_url($input);
        if (strtolower($url['scheme'] ?? '') !== 'https' || isset($url['port'])
            || isset($url['user']) || isset($url['pass'])) return null;
        $host = strtolower($url['host'] ?? '');
        $path = trim($url['path'] ?? '', '/');
        $platform = match ($host) {
            'twitch.tv', 'www.twitch.tv', 'm.twitch.tv' => 'twitch',
            'kick.com', 'www.kick.com' => 'kick',
            'facebook.com', 'www.facebook.com', 'm.facebook.com', 'fb.gg' => 'facebook',
            default => null,
        };
        if ($platform === null) return null;

        if ($platform === 'facebook') {
            parse_str($url['query'] ?? '', $query);
            if (($path === 'watch' || $path === 'video.php') && self::facebookId($query['v'] ?? null)) {
                $id = $query['v'];
                return self::record($platform, 'video:' . $id, $id, 'https://www.facebook.com/watch/?v=' . $id);
            }
            if ($path === 'profile.php' && self::facebookId($query['id'] ?? null)) {
                $id = $query['id'];
                return self::record($platform, 'page:' . $id, $id, 'https://www.facebook.com/profile.php?id=' . $id);
            }
            if (preg_match('~^(?:[a-zA-Z0-9.]{1,75}/)?(?:videos|live)/(\d{5,25})$~D', $path, $parts)) {
                $id = $parts[1];
                return self::record($platform, 'video:' . $id, $id, 'https://www.facebook.com/watch/?v=' . $id);
            }
            $path = preg_replace('~^(?:gaming/)?([^/]+)(?:/live)?$~D', '$1', $path);
            $slug = strtolower($path);
            if (!preg_match('/^[a-z0-9][a-z0-9.]{0,74}$/D', $slug) || str_contains($slug, '..')
                || in_array($slug, ['gaming', 'watch', 'live', 'videos', 'login', 'share', 'help', 'profile.php', 'video.php', 'reel', 'reels', 'groups'], true)) {
                return null;
            }
            return self::record($platform, 'page:' . $slug, $slug, 'https://www.facebook.com/' . $slug);
        }

        $slug = strtolower($path);
        $validSlug = $platform === 'twitch' ? '/^[a-z0-9_]{1,25}$/D' : '/^[a-z0-9_-]{1,25}$/D';
        if (!preg_match($validSlug, $slug) || in_array(
            $slug, ['browse', 'categories', 'clips', 'directory', 'downloads', 'following', 'login', 'search', 'settings', 'signup', 'subscriptions', 'videos'], true
        )) return null;
        $base = $platform === 'twitch' ? 'https://www.twitch.tv/' : 'https://kick.com/';
        return self::record($platform, $slug, $slug, $base . $slug);
    }

    public static function facebookId(mixed $value): bool
    {
        return (is_string($value) || is_int($value)) && preg_match('/^[0-9]{5,25}$/D', (string) $value) === 1;
    }

    private static function record(string $platform, string $key, string $label, string $url): array
    {
        return ['id' => $platform . ':' . $key, 'platform' => $platform, 'key' => $key, 'label' => $label, 'url' => $url];
    }

    private static function directory(): string
    {
        $directory = getenv('GLOBAL_ATLAS_STREAMS_DIR') ?: '';
        if ($directory !== '') return rtrim($directory, '/\\');
        $local = getenv('LOCALAPPDATA') ?: '';
        if ($local === '') throw new RuntimeException('Stream storage is not configured.');
        return $local . '/GlobalAtlasWeb/streams';
    }

    public static function read(string $name): array
    {
        $path = self::directory() . '/' . $name . '.json';
        if (!is_file($path)) return [];
        $data = file_get_contents($path);
        if ($data === false) throw new RuntimeException('Stream storage cannot be read.');
        $result = json_decode($data, true, 512, JSON_THROW_ON_ERROR);
        if (!is_array($result)) throw new RuntimeException('Invalid stream storage.');
        return $result;
    }

    public static function update(string $name, callable $change): void
    {
        $dir = self::directory();
        if (!is_dir($dir) && !@mkdir($dir, 0700, true) && !is_dir($dir)) {
            throw new RuntimeException('Stream storage cannot be created.');
        }
        $resolved = realpath($dir);
        $root = realpath($_SERVER['DOCUMENT_ROOT'] ?? '');
        if ($root && !empty($_SERVER['DOCUMENT_ROOT']) && $resolved) {
            $domainPath = strtolower(str_replace('\\', '/', $root)) . '/';
            $statePath = strtolower(str_replace('\\', '/', $resolved)) . '/';
            if (str_starts_with($statePath, $domainPath)) throw new RuntimeException('Stream storage must be private.');
        }
        $lock = fopen($dir . '/' . $name . '.lock', 'c');
        if (!$lock) throw new RuntimeException('Cannot open stream lock.');
        $temp = null;
        try {
            if (!flock($lock, LOCK_EX)) throw new RuntimeException('Cannot acquire stream lock.');
            $current = self::read($name);
            $next = $change($current);
            if ($next === $current) return;
            $temp = tempnam($dir, 'stream-');
            $json = json_encode($next, JSON_THROW_ON_ERROR | JSON_UNESCAPED_SLASHES | JSON_INVALID_UTF8_SUBSTITUTE);
            if (!$temp || file_put_contents($temp, $json) !== strlen($json) || !rename($temp, $dir . '/' . $name . '.json')) {
                throw new RuntimeException('Cannot save stream storage.');
            }
        } finally {
            if ($temp && is_file($temp)) unlink($temp);
            fclose($lock);
        }
    }

    public static function register(int $account, string $platform, ?array $channel): void
    {
        if ($account <= 0 || !isset(self::PLATFORMS[$platform]) || ($channel && $channel['platform'] !== $platform)) {
            throw new InvalidArgumentException('Invalid stream registration.');
        }
        self::update('channels', static function (array $rows) use ($account, $platform, $channel): array {
            if ($channel) {
                $rows[$account][$platform] = $channel;
            } else {
                unset($rows[$account][$platform]);
                if (empty($rows[$account])) unset($rows[$account]);
            }
            return $rows;
        });
    }

    public static function uniqueChannels(array $accounts): array
    {
        $channels = [];
        foreach ($accounts as $rows) {
            foreach ($rows as $channel) {
                $channels[$channel['id']] = $channel;
            }
        }
        return $channels;
    }

    public static function facebookPages(): array
    {
        $pages = json_decode(getenv('GLOBAL_ATLAS_FACEBOOK_PAGES') ?: '{}', true);
        return is_array($pages) ? array_filter($pages, self::facebookId(...)) : [];
    }

    public static function directoryRows(array $accounts): array
    {
        $channels = self::uniqueChannels($accounts);
        if (!$channels) return [];
        $polls = self::read('polls');
        $facebook = self::read('facebook');
        $pages = array_map('strval', self::facebookPages());
        $authorizedPages = array_fill_keys(array_values($pages), true);
        $now = time();
        $pageStates = [];
        foreach ($facebook as $video) {
            if (!isset($authorizedPages[$video['page']])) continue;
            $age = $now - $video['at'];
            if ($age < -30 || $age >= self::FACEBOOK_TTL) continue;
            $page = $video['page'];
            $last = $pageStates[$page] ?? [];
            if (!$last || ($video['state'] === 'live' && $last['state'] !== 'live')
                || ($video['state'] === $last['state'] && $video['at'] > $last['at'])) {
                $pageStates[$page] = $video;
            }
        }
        foreach ($channels as &$row) {
            $platform = $row['platform'];
            $latest = $polls[$row['id']] ?? [];
            $maxAge = self::STATUS_TTL;
            if ($platform === 'facebook') {
                $key = $row['key'];
                if (str_starts_with($key, 'page:')) {
                    $handle = substr($key, 5);
                    $latest = $pageStates[$pages[$handle] ?? $handle] ?? [];
                } else {
                    $latest = $facebook[$key] ?? [];
                    if (!isset($authorizedPages[$latest['page'] ?? ''])) $latest = [];
                }
                $maxAge = self::FACEBOOK_TTL;
            }
            $age = $now - ($latest['at'] ?? 0);
            $row['state'] = $age >= -30 && $age < $maxAge ? ($latest['state'] ?? 'unknown') : 'unknown';
            $row['title'] = $row['state'] === 'live' ? ($latest['title'] ?? '') : '';
        }
        unset($row);
        $order = ['live' => 0, 'offline' => 1, 'unknown' => 2];
        usort($channels, static fn (array $a, array $b): int => [$order[$a['state']], $a['label'], $a['platform']]
            <=> [$order[$b['state']], $b['label'], $b['platform']]);
        return $channels;
    }
}
