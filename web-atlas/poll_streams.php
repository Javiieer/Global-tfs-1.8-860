<?php
declare(strict_types=1);

if (PHP_SAPI !== 'cli') exit;
require_once __DIR__ . '/../MyAAC/myaac-1.9.7/templates/global-atlas-world/streams/store.php';

final class AtlasStreamPoller
{
    private array $tokens = [];

    public function __construct(private ?Closure $request = null)
    {
        $this->request ??= self::request(...);
    }

    public function collect(array $channels, int $now): array
    {
        $snapshots = [];
        foreach (['twitch', 'kick'] as $platform) {
            $pending = array_filter($channels, static fn (array $channel): bool => $channel['platform'] === $platform);
            if (!$pending) continue;
            $prefix = 'GLOBAL_ATLAS_' . strtoupper($platform);
            $clientId = getenv($prefix . '_CLIENT_ID') ?: '';
            $secret = getenv($prefix . '_CLIENT_SECRET') ?: '';
            if (!$clientId || !$secret) continue;
            $token = $this->token($platform, $clientId, $secret, $now);
            if (!$token) continue;

            $headers = ['Authorization: Bearer ' . $token];
            if ($platform === 'twitch') $headers[] = 'Client-Id: ' . $clientId;
            foreach (array_chunk($pending, 50, true) as $batch) {
                $logins = array_column($batch, 'key');
                $parameter = $platform === 'twitch' ? 'user_login' : 'slug';
                $query = implode('&', array_map(static fn (string $slug): string => $parameter . '=' . rawurlencode($slug), $logins));
                $endpoint = $platform === 'twitch'
                    ? 'https://api.twitch.tv/helix/streams?first=100&' : 'https://api.kick.com/public/v1/channels?';
                [$code, $response] = ($this->request)($endpoint . $query, $headers, null);
                if ($code === 401) {
                    unset($this->tokens[$platform]);
                    break;
                }
                if ($code !== 200 || !is_array($response['data'] ?? null)) break;

                if ($platform === 'twitch') {
                    foreach ($batch as $id => $row) $snapshots[$id] = self::status($now, false, '');
                }
                foreach ($response['data'] as $item) {
                    $slug = $item[$platform === 'twitch' ? 'user_login' : 'slug'] ?? null;
                    if (!is_string($slug)) continue;
                    $id = $platform . ':' . strtolower($slug);
                    if (!isset($batch[$id])) continue;
                    $live = $platform === 'twitch' ? ($item['type'] ?? '') === 'live' : ($item['stream']['is_live'] ?? null);
                    if (!is_bool($live)) continue;
                    $title = $item[$platform === 'twitch' ? 'title' : 'stream_title'] ?? '';
                    $snapshots[$id] = self::status($now, $live, is_string($title) ? $title : '');
                }
            }
        }
        return $snapshots;
    }

    private static function status(int $now, bool $live, string $title): array
    {
        return ['at' => $now, 'state' => $live ? 'live' : 'offline', 'title' => $live ? mb_substr(trim($title), 0, 140) : ''];
    }

    private function token(string $platform, string $clientId, string $secret, int $now): ?string
    {
        $cached = $this->tokens[$platform] ?? [];
        if (($cached['until'] ?? 0) > $now + 60) return $cached['value'];
        $url = $platform === 'twitch' ? 'https://id.twitch.tv/oauth2/token' : 'https://id.kick.com/oauth/token';
        [$code, $response] = ($this->request)($url, [], [
            'client_id' => $clientId, 'client_secret' => $secret, 'grant_type' => 'client_credentials',
        ]);
        $value = $response['access_token'] ?? null;
        if ($code !== 200 || !is_string($value) || !preg_match('~^[a-zA-Z0-9._/+=-]{1,4096}$~D', $value)) return null;
        $expires = filter_var($response['expires_in'] ?? null, FILTER_VALIDATE_INT) ?: 0;
        $this->tokens[$platform] = ['value' => $value, 'until' => $now + $expires];
        return $value;
    }

    private static function request(string $url, array $headers, ?array $form): array
    {
        $curl = curl_init($url);
        $body = '';
        $headers[] = 'Accept: application/json';
        if ($form !== null) {
            $headers[] = 'Content-Type: application/x-www-form-urlencoded';
            curl_setopt($curl, CURLOPT_POSTFIELDS, http_build_query($form, '', '&', PHP_QUERY_RFC3986));
        }
        curl_setopt_array($curl, [
            CURLOPT_HTTPHEADER => $headers,
            CURLOPT_PROTOCOLS_STR => 'HTTPS',
            CURLOPT_FOLLOWLOCATION => false,
            CURLOPT_CONNECTTIMEOUT => 4,
            CURLOPT_TIMEOUT => 10,
            CURLOPT_WRITEFUNCTION => static function ($handle, string $data) use (&$body): int {
                if (strlen($body) + strlen($data) > 2097152) return 0;
                $body .= $data;
                return strlen($data);
            },
        ]);
        $ok = curl_exec($curl);
        $code = curl_getinfo($curl, CURLINFO_RESPONSE_CODE);
        return [$ok ? $code : 0, $ok ? json_decode($body, true) : null];
    }
}

if (realpath($_SERVER['SCRIPT_FILENAME'] ?? '') === __FILE__) {
    $poller = new AtlasStreamPoller();
    $watch = in_array('--watch', $argv, true);
    do {
        try {
            $channels = AtlasStreams::uniqueChannels(AtlasStreams::read('channels'));
            $states = $poller->collect($channels, time());
            AtlasStreams::update('polls', static fn (): array => $states);
            printf("%d channels, %d platform statuses refreshed.\n", count($channels), count($states));
        } catch (Throwable) {
            fwrite(STDERR, "The streamer refresh failed.\n");
            if (!$watch) exit(1);
        }
        if ($watch) sleep(AtlasStreams::POLL_SECONDS);
    } while ($watch);
}
