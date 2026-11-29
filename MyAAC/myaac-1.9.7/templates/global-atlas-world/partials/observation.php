<?php
function atlasObservation(int $now): ?array
{
    $stack = (getenv('LOCALAPPDATA') ?: sys_get_temp_dir()) . '/Server860Stack';
    $path = getenv('GLOBAL_ATLAS_RAID_STATE') ?: $stack . '/atlas-web/raid-status.json';
    $raw = @file_get_contents($path, false, null, 0, 2048);
    $snapshot = $raw === false ? null : json_decode($raw, true);
    $observedAt = $snapshot['observedAt'] ?? null;
    if (!is_int($observedAt) || $observedAt > $now + 1000 || $observedAt < $now - 3000
        || !in_array($snapshot['state'] ?? null, ['offline', 'unavailable', 'watching'], true)) {
        return null;
    }
    return $snapshot;
}
