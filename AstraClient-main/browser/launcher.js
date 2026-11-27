/* First screen only. Does not change game input, DPI, credentials or packets. */
(() => {
  'use strict';
  const el = id => document.getElementById(id);
  const api = AstraAssetCache;
  let manifest, sprites, store, current = 'checking', running = false, engineStarted = false;
  let spritesRequest;
  let finishStartup, cancelSplashFade, clientReady = false, startupFailed = false;
  let releasePreload, engineScript;
  const repairKey = `astra-full-verify:${location.pathname}`;
  let fullVerify = true; // Denied sessionStorage conservatively verifies each handoff.
  try { fullVerify = sessionStorage.getItem(repairKey) === 'on'; } catch (_) {}
  const verifySprites = fullVerify;
  const closeStore = () => {
    if (store) { const previous = store; store = null; previous.close(); }
  };
  const clearEngineCallbacks = () => {
    if (engineScript) { engineScript.onload = engineScript.onerror = null; engineScript = null; }
  };
  const started = performance.now();
  const telemetry = { launcherMs: 0, downloadBytes: 0, cacheVerifiedBytes: 0, startupMs: null };
  let performanceEnabled = window.ASTRA_CONFIG.performance === true;
  const preferenceKey = `astra-performance:${location.pathname}`;
  try {
    const saved = localStorage.getItem(preferenceKey);
    if (saved === 'on' || saved === 'off') performanceEnabled = saved === 'on';
  } catch (_) {} // Private mode can deny localStorage, too.
  window.ASTRA_CONFIG.performance = performanceEnabled;
  el('launcher-performance-toggle').checked = performanceEnabled;
  const report = () => {
    el('astra-performance').hidden = !performanceEnabled;
    if (!performanceEnabled) return;
    el('astra-performance-values').textContent = JSON.stringify(telemetry, null, 2);
  };
  el('launcher-performance-toggle').addEventListener('change', event => {
    performanceEnabled = event.target.checked;
    window.ASTRA_CONFIG.performance = performanceEnabled;
    try { localStorage.setItem(preferenceKey, performanceEnabled ? 'on' : 'off'); } catch (_) {}
    report();
  });
  el('astra-web-options-button').addEventListener('click', () => {
    const panel = el('astra-web-options-panel');
    panel.hidden = !panel.hidden;
    el('astra-web-options-button').setAttribute('aria-expanded', String(!panel.hidden));
  });
  el('astra-performance-close').addEventListener('click', () => {
    el('launcher-performance-toggle').checked = false;
    el('launcher-performance-toggle').dispatchEvent(new Event('change'));
  });
  function message(text, error = false) {
    el('launcher-message').textContent = text;
    el('launcher-message').classList.toggle('error', error);
    el('splash-message').textContent = text;
  }
  function mode(value) {
    el('astra-launcher').setAttribute('data-mode', value);
    el('astra-launcher').setAttribute('aria-busy', String(value === 'loading'));
    el('launcher-splash').hidden = value === 'manage';
    el('launcher-splash').setAttribute('aria-busy', String(value === 'loading'));
    el('splash-title').textContent = value === 'error' ? 'Unable to open Astra Client' : 'Loading Astra Client';
    el('splash-progress').hidden = value === 'error';
    el('splash-progress').removeAttribute('value');
  }
  function dismissSplash() {
    const overlay = el('astra-launcher');
    const hide = () => { overlay.hidden = true; el('canvas').focus(); };
    if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      hide(); return;
    }
    let fallback;
    const complete = () => {
      if (!cancelSplashFade) return;
      cancelSplashFade();
      if (!startupFailed) hide();
    };
    const onEnd = event => {
      if (event.target === overlay && event.propertyName === 'opacity' && !event.pseudoElement) complete();
    };
    cancelSplashFade = () => {
      clearTimeout(fallback);
      overlay.removeEventListener('transitionend', onEnd);
      overlay.removeAttribute('data-fading');
      cancelSplashFade = null;
    };
    overlay.addEventListener('transitionend', onEnd);
    overlay.setAttribute('data-fading', '');
    // Visual cleanup only: startup has already reached its first rendered frame.
    fallback = setTimeout(complete, 500);
  }
  function update() {
    const labels = { checking: 'Checking game data', missing: 'Not installed', installed: 'Ready to Play',
      outdated: 'Update available', unavailable: 'Storage unavailable', error: 'Repair required', starting: 'Opening client' };
    el('launcher-state').textContent = labels[current];
    if (manifest) {
      const installed = current === 'installed';
      const size = manifest.size + (installed ? sprites?.size ?? 0 : 0);
      const caption = installed ? 'cached in your browser' : sprites ? 'startup data before compression' : 'game data package';
      el('launcher-size').textContent = `${(size / 1048576).toFixed(1)} MiB · ${caption}`;
    }
    el('launcher-state').className = current === 'installed' ? 'ready' : current === 'error' ? 'error' : '';
    el('launcher-install').disabled = running || !store || current === 'installed';
    el('launcher-update').disabled = running || !store;
    el('launcher-uninstall').disabled = running || !store || current === 'missing';
    el('launcher-play').disabled = running || !manifest;
    el('launcher-card').setAttribute('aria-busy', String(running));
  }
  function progress(bytes, total) {
    const bar = el('launcher-progress');
    bar.hidden = false; bar.max = total; bar.value = bytes;
    message(`${running === 'verify' ? 'Verifying' : 'Installing'} game data · ${(bytes / 1048576).toFixed(1)} / ${(total / 1048576).toFixed(1)} MiB`);
  }
  async function loadManifest() {
    const response = await fetch('asset-manifest.json', { cache: 'no-store', credentials: 'same-origin' });
    if (!response.ok) throw new Error('Game data manifest is missing. Rebuild the browser bundle.');
    manifest = api.validateManifest(await response.json());
    sprites = manifest.sprites ? api.validateManifest(manifest.sprites, 'tibia-860-sprites.data') : null;
    el('launcher-version').textContent = manifest.version;
  }
  const fetchAsset = (pack, signal) => fetch(pack.file, { cache: 'no-cache', credentials: 'same-origin', signal });
  async function withSpriteStore(operation) {
    const run = async () => {
      let disk;
      try {
        try { disk = await api.openStore(window.indexedDB, location.pathname, sprites.packageName); } catch (_) {}
        return await operation(disk);
      } finally { disk?.close(); }
    };
    if (navigator.locks) return navigator.locks.request(`astra-preload:${location.pathname}:${sprites.packageName}`, run);
    return run();
  }
  async function prepareSprites() {
    if (!sprites || spritesRequest) return;
    const request = new AbortController();
    spritesRequest = request;
    const start = performance.now();
    const panel = el('astra-sprite-progress');
    const note = el('astra-sprite-message');
    const bar = el('astra-sprite-bar');
    const retry = el('astra-sprite-retry');
    panel.hidden = false; retry.hidden = true; bar.hidden = false;
    note.textContent = 'Preparing game sprites…';
    bar.max = sprites.size; bar.value = 0;
    try {
      await withSpriteStore(async disk => {
        let data;
        let lastPaint = 0;
        const showProgress = bytes => {
          const now = performance.now();
          if (bytes === sprites.size || now - lastPaint >= 100) {
            bar.value = bytes;
            lastPaint = now;
          }
        };
        if (disk) {
          try { data = await api.readPackage(disk, sprites, showProgress, { fullVerify: verifySprites }); } catch (_) {}
        }
        if (request.signal.aborted) return;
        telemetry.spriteCacheHit = !!data;
        if (!data) {
          note.textContent = 'Downloading game sprites…';
          bar.value = 0;
          const download = performance.now();
          data = await api.fetchPackage(disk, sprites, () => fetchAsset(sprites, request.signal), showProgress, () => {});
          telemetry.spriteDownloadMs = Math.round(performance.now() - download);
        }
        if (!request.signal.aborted) Module.astraMountSprites(data, sprites.files);
      });
      if (request.signal.aborted) return;
      telemetry.spriteReadyMs = Math.round(performance.now() - start);
      telemetry.playToSpritesMs = Math.round(performance.now() - started) - telemetry.playClickedAtMs;
      panel.hidden = true;
    } catch (_) {
      note.textContent = 'Game sprites could not be loaded. Retry to enter the world.';
      bar.hidden = true; retry.hidden = false;
    } finally { spritesRequest = null; report(); }
  }
  el('astra-sprite-retry').addEventListener('click', prepareSprites);
  async function download() {
    if (!store) throw new Error('Persistent storage is unavailable. Use Play to load without installation.');
    running = 'install'; update();
    const total = manifest.size + (sprites?.size ?? 0);
    await api.install(store, manifest, () => fetchAsset(manifest),
      bytes => { telemetry.downloadBytes = bytes; progress(bytes, total); });
    if (sprites) await withSpriteStore(async disk => {
      if (!disk) throw new Error('Persistent storage is unavailable. Use Play to load without installation.');
      await api.install(disk, sprites, () => fetchAsset(sprites), bytes => progress(manifest.size + bytes, total));
    });
    current = 'installed';
    message('Game data installed successfully. Your adventure is ready.');
  }
  async function task(callback) {
    if (running || engineStarted) return;
    running = true; update(); el('launcher-confirm').hidden = true;
    try {
      // Serialize install/remove/Play across this deployment's launcher tabs.
      // Hold the Play lock until the SDK has consumed its preload package.
      if (navigator.locks && manifest) {
        const name = `astra-preload:${location.pathname}:${manifest.packageName}`;
        await navigator.locks.request(name, { ifAvailable: true }, async lock => {
          if (lock) return callback();
          message('Waiting for another Astra tab to finish preparing game data…');
          return navigator.locks.request(name, callback);
        });
      }
      else await callback();
    }
    catch (error) {
      if (releasePreload) releasePreload();
      if (engineStarted) { window.AstraLauncher.failed(error.message || String(error)); return; }
      current = 'error'; message(error.message || String(error), true);
      mode('error'); el('launcher-reload').hidden = false;
    }
    finally { if (!engineStarted) { running = false; el('launcher-progress').hidden = true; update(); } report(); }
  }
  el('launcher-install').addEventListener('click', () => task(download));
  el('launcher-update').addEventListener('click', () => task(async () => {
    const previous = manifest.packageName;
    await loadManifest();
    if (manifest.packageName !== previous) {
      closeStore(); store = await api.openStore(window.indexedDB, location.pathname, manifest.packageName);
    }
    await download();
  }));
  el('launcher-uninstall').addEventListener('click', () => {
    if (!running && !engineStarted) el('launcher-confirm').hidden = false;
  });
  el('launcher-cancel-remove').addEventListener('click', () => { el('launcher-confirm').hidden = true; });
  el('launcher-confirm-remove').addEventListener('click', () => task(async () => {
    await store.remove();
    if (sprites) await withSpriteStore(disk => disk?.remove());
    current = 'missing'; message('Game data removed. Your saved settings were kept.');
  }));
  el('launcher-play').addEventListener('click', () => {
    if (running || engineStarted) return;
    mode('loading'); message('Preparing game data…');
    telemetry.playClickedAtMs = Math.round(performance.now() - started);
    return task(async () => {
    message('Preparing game data…');
    if (!self.crossOriginIsolated) throw new Error('This site needs COOP/COEP headers. Start it with browser/serve.py.');
    if (!document.createElement('canvas').getContext('webgl2')) throw new Error('WebGL 2 is unavailable in this browser.');
    const readStarted = performance.now();
    let data = null;
    if (store) {
      running = 'verify'; update();
      try { data = await api.readPackage(store, manifest, (bytes, total) => {
        telemetry.cacheReadBytes = bytes;
        if (telemetry.cacheIntegrityMode === 'full-verify') telemetry.cacheVerifiedBytes = bytes;
        const bar = el('splash-progress'); bar.max = total; bar.value = bytes;
        message(`Preparing game data · ${(bytes / 1048576).toFixed(1)} / ${(total / 1048576).toFixed(1)} MiB`);
      }, { fullVerify, diagnostics: performanceEnabled ? telemetry : null }); } catch (_) { closeStore(); }
    }
    telemetry.cacheReadMs = Math.round(performance.now() - readStarted);
    telemetry.cacheHit = !!data;
    if (!data) {
      running = 'install'; update();
      telemetry.cacheIntegrityMode = 'download';
      const downloadStarted = performance.now();
      data = await api.fetchPackage(store, manifest,
        () => fetchAsset(manifest),
        (bytes, total) => {
          telemetry.downloadBytes = bytes;
          const bar = el('splash-progress'); bar.max = total; bar.value = bytes;
          message(`Downloading game data · ${(bytes / 1048576).toFixed(1)} / ${(total / 1048576).toFixed(1)} MiB`);
        },
        () => { telemetry.persistentCacheUnavailable = true; });
      telemetry.downloadMs = Math.round(performance.now() - downloadStarted);
    }
    // Clear the request only after hashing the cached package or a fresh download.
    try { sessionStorage.removeItem(repairKey); } catch (_) {}
    fullVerify = false;
    telemetry.preloadedPackageMiB = data.byteLength / 1048576;
    Module.getPreloadedPackage = (url, size) => {
      const expected = new URL(manifest.file, location.href).href;
      if (!data || new URL(url, location.href).href !== expected || size !== data.byteLength)
        throw new Error('Browser engine/package mismatch. Refresh the deployment.');
      const result = data;
      data = null; // FS owns views into this buffer after the SDK consumes it.
      return result;
    };
    releasePreload = () => { data = null; Module.getPreloadedPackage = null; releasePreload = null; };
    // Keep the canvas full-size underneath the launcher. Hiding/resizing it
    // during initialization would regress the known-good DPI and mouse path.
    running = true; current = 'starting'; update();
    el('launcher-progress').hidden = true;
    el('splash-progress').removeAttribute('value');
    message(store ? 'Opening Astra Web…' : 'Loading without persistent storage. Game data will be downloaded for this session.');
    const source = el('astra-engine').content.querySelector('script[src]');
    if (!source) throw new Error('Browser engine script is missing. Rebuild the bundle.');
    const script = document.createElement('script');
    engineScript = script;
    script.src = source.src;
    script.onload = () => {
      clearEngineCallbacks();
      if (!startupFailed) window.AstraLauncher.phase('engineScriptFetchLoad', performance.now() - engineStart);
    };
    script.onerror = () => window.AstraLauncher.failed('Unable to load the browser engine. Refresh to retry.');
    engineStarted = true;
    telemetry.engineStartAtMs = Math.round(performance.now() - started);
    const engineStart = performance.now();
    telemetry.engineClockMs = engineStart;
    const ready = new Promise(resolve => { finishStartup = resolve; });
    document.body.appendChild(script);
    await ready;
    });
  });
  window.AstraLauncher = {
    status(text) { if (engineStarted && !clientReady && !startupFailed && text) message(text); },
    phase(name, milliseconds) {
      if (!performanceEnabled) return;
      if (!telemetry.stages) telemetry.stages = {};
      telemetry.stages[name] = Math.round(milliseconds * 100) / 100;
      report();
    },
    failed(text) {
      if (startupFailed) return;
      startupFailed = true; mode('error');
      spritesRequest?.abort();
      if (cancelSplashFade) cancelSplashFade();
      current = 'error'; message(text, true);
      if (releasePreload) releasePreload();
      clearEngineCallbacks();
      closeStore();
      update();
      // A partially initialized engine must not be instantiated twice.
      el('launcher-reload').hidden = false;
      el('astra-launcher').hidden = false;
      if (finishStartup) { finishStartup(); finishStartup = null; }
    },
    ready() {
      if (clientReady || startupFailed) return;
      clientReady = true;
      telemetry.startupMs = Math.round(performance.now() - telemetry.engineClockMs);
      telemetry.clientInitMs = telemetry.startupMs - telemetry.wasmReadyMs;
      telemetry.firstFrameMs = Math.round(performance.now() - started);
      telemetry.playToFirstFrameMs = telemetry.firstFrameMs - telemetry.playClickedAtMs;
      delete telemetry.engineClockMs;
      if (releasePreload) releasePreload();
      clearEngineCallbacks();
      dismissSplash();
      closeStore();
      if (finishStartup) { finishStartup(); finishStartup = null; }
      report();
      void prepareSprites();
    },
    runtimeInitialized() {
      if (startupFailed || clientReady) return;
      telemetry.wasmReadyMs = Math.round(performance.now() - telemetry.engineClockMs);
      message('Loading client resources…');
      report();
    },
    frameStats(stats) { telemetry.render = stats; report(); }
  };
  el('launcher-reload').addEventListener('click', () => {
    try { sessionStorage.setItem(repairKey, 'on'); } catch (_) {}
    window.location.reload();
  });
  window.addEventListener('pagehide', () => {
    spritesRequest?.abort();
    closeStore();
    if (cancelSplashFade) cancelSplashFade();
    if (clientReady && !startupFailed) el('astra-launcher').hidden = true;
  });
  window.addEventListener('pageshow', event => {
    // bfcache restores this JS state, but pagehide already closed its cache handle.
    // Start a fresh launcher instead of reusing closed storage or a suspended engine.
    if (event.persisted) window.location.reload();
  });
  (async () => {
    try {
      await loadManifest();
      try {
        store = await api.openStore(window.indexedDB, location.pathname, manifest.packageName);
        current = await api.state(store, manifest);
        if (current === 'installed' && sprites) {
          current = await withSpriteStore(disk => disk ? api.state(disk, sprites) : 'unavailable');
          if (current === 'missing') current = 'outdated';
        }
        message(current === 'installed' ? 'Game data installed successfully.' : 'Install once. Return to your world in a click.');
      } catch (_) {
        current = 'unavailable';
        message('Browser storage is unavailable. Play can load game data for this session.');
      }
    } catch (error) { current = 'error'; message(error.message || String(error), true); }
    telemetry.launcherMs = Math.round(performance.now() - started);
    update(); report();
  })();
})();
