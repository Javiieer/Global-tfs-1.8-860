const statusElement = document.getElementById('astra-status');
const setAstraStatus = (message) => {
  statusElement.textContent = message || '';
  if (window.AstraLauncher) AstraLauncher.status(message);
};

var Module = {
  canvas: document.getElementById('canvas'),
  arguments: /Android|iPhone|iPad|iPod/i.test(navigator.userAgent) ? ['-mobile'] : [],
  locateFile: (path) => new URL(path, self.location.href).href,
  print: (...values) => console.log(...values),
  printErr: (...values) => console.error(...values),
  setStatus: setAstraStatus,
  onAbort: (reason) => { setAstraStatus(`AstraClient stopped: ${reason}`); AstraLauncher.failed(String(reason)); },
  monitorRunDependencies: (left) => setAstraStatus(left ? `Loading resources (${left} remaining)…` : ''),

  astraResolveWebSocketUrl: AstraBrowser.resolveWebSocketUrl,
  astraResolveHttpUrl: AstraBrowser.resolveHttpUrl,
  astraResolveGenericWebSocketUrl: AstraBrowser.resolveGenericWebSocketUrl,
  astraShowError: (message) => { setAstraStatus(message); AstraLauncher.failed(message); },
  astraClientReady: () => { setAstraStatus(''); AstraLauncher.ready(); },
  astraFrameStats: (stats) => AstraLauncher.frameStats(stats),
  astraStartupStage: (stage) => AstraLauncher.status(stage),
  astraStartupPhase: (name, milliseconds) => AstraLauncher.phase(name, milliseconds),

  preRun: [() => {
    const fail = (message) => {
      setAstraStatus(message);
      throw new Error(message);
    };
    AstraBrowser.assertSecurePage();
    if (!self.crossOriginIsolated)
      fail('Cross-origin isolation is required. Serve with COOP: same-origin and COEP: require-corp.');
    if (!document.createElement('canvas').getContext('webgl2'))
      fail('This browser or GPU does not provide WebGL 2.');

    if (!FS.analyzePath('/user').exists) FS.mkdir('/user');
    FS.mount(IDBFS, {}, '/user');
    addRunDependency('astra-idbfs');
    const restoreStarted = performance.now();
    AstraLauncher.status('Restoring saved settings…');
    AstraBrowser.restorePersistence(FS, error => {
      if (error) {
        AstraLauncher.failed('Unable to securely restore browser settings. Clear this site\'s saved settings and retry.');
        return;
      }
      AstraLauncher.phase('idbfsRestore', performance.now() - restoreStarted);
      removeRunDependency('astra-idbfs');
    });
  }],

  onRuntimeInitialized: () => {
    Module.astraMountSprites = (bytes, files) => {
      const sprite = 'data/things/860/Tibia.spr';
      const assets = files ?? [{ path: sprite, start: 0, end: bytes.byteLength }];
      const battlePass = /^data\/images\/game\/battlepass\/map\/battlepass-background_[0-9]+\.png$/;
      if (!Array.isArray(assets) || assets[0]?.path !== sprite)
        throw new Error('Invalid game file index.');
      const names = new Set();
      let position = 0;
      for (const file of assets) {
        if (names.has(file.path) || (file.path !== sprite && !battlePass.test(file.path)) ||
            file.start !== position || !Number.isSafeInteger(file.end) || file.end <= position || file.end > bytes.byteLength)
          throw new Error('Invalid game file index.');
        names.add(file.path);
        position = file.end;
      }
      if (position !== bytes.byteLength) throw new Error('Incomplete game file index.');
      const view = new Uint8Array(bytes);
      // The Lua login checks for the SPR file, so mount it after the other art.
      for (const file of [...assets.slice(1), assets[0]]) {
        const slash = file.path.lastIndexOf('/');
        const directory = '/' + file.path.slice(0, slash);
        FS.mkdirTree(directory);
        if (!FS.analyzePath('/' + file.path).exists) {
          FS.createDataFile(directory, file.path.slice(slash + 1), view.subarray(file.start, file.end), true, false, true);
        }
      }
    };
    AstraLauncher.runtimeInitialized();
    setAstraStatus('');
    Module.canvas.focus();
    const persistence = AstraBrowser.createPersistence(FS, () => window.location.reload());
    Module.astraSyncUserData = persistence.sync;
    Module.astraReload = persistence.reload;
    if (Module.astraStopPersistence) Module.astraStopPersistence();
    Module.astraStopPersistence = AstraBrowser.installPersistenceHooks(persistence.sync);
  }
};

Module.canvas.addEventListener('webglcontextlost', (event) => {
  event.preventDefault();
  setAstraStatus('WebGL context lost. Reload the page to continue.');
});
Module.canvas.addEventListener('contextmenu', event => event.preventDefault());
