(() => {
    "use strict";

    const root = document.querySelector("[data-atlas]");
    if (!root) return;

    const find = (selector) => root.querySelector(selector);
    const languageElement = find("[data-map-language]");
    const translations = languageElement ? JSON.parse(languageElement.textContent) : {};
    const locale = document.documentElement.lang === "es" ? "es-MX" : "en-US";
    const t = (phrase) => Object.hasOwn(translations, phrase) ? translations[phrase] : phrase;
    const manifestElement = find("[data-manifest]");
    const manifest = manifestElement ? JSON.parse(manifestElement.textContent) : null;
    const normalize = (value) => value.toLowerCase().normalize("NFD").replace(/[^a-z0-9]/g, "");
    const towns = manifest?.towns ?? [];
    const rashidList = find("[data-rashid]");
    const places = rashidList ? [...towns, ...(manifest?.npcs ?? [])] : towns;
    const featured = new Set(["rookgaard", "thais", "carlin"]);
    const townById = new Map(towns.map((town) => [town.id, town]));
    const townBySearch = new Map(places.flatMap((town) =>
        [town.id, town.name, ...(town.aliases ?? [])].map((name) => [normalize(name), town])));
    const viewport = find("[data-viewport]");
    const raster = find("[data-raster]");
    const markers = find("[data-markers]");
    const eventList = find("[data-events]");
    const floorSelect = find("[data-floor]");
    const floorButtons = [...root.querySelectorAll("[data-floor-step]")];
    const preview = root.dataset.view === "preview";
    const levels = manifest ? Object.keys(manifest.floors).map(Number).sort((a, b) => a - b) : [];
    const mainLevels = levels.filter((level) => manifest.floors[level].bounds);
    const surface = mainLevels.includes(7) ? 7 : mainLevels[0];
    const view = { floor: surface, area: null, x: 0, y: 0, scale: 1 };
    const shownTiles = new Map();
    const tilesByFloor = new Map();
    const pointers = new Map();
    const markerById = new Map();
    const quickButtons = [...root.querySelectorAll("[data-town]")];
    const npcButtons = [...root.querySelectorAll("[data-npc]")];
    let selection = null;
    let frame = 0;
    let initialized = false;
    let lastSnapshot = null;
    let liveEvents = [];
    let raidRecords = [];
    let raidStatus = null;
    let observedRaidState = null;
    let liveState = "demo";

    function scheduleDraw() {
        if (!frame && viewport) frame = requestAnimationFrame(draw);
    }

    function fitWorld() {
        const [left, top, right, bottom] = manifest.floors[surface].bounds;
        view.floor = surface;
        view.area = null;
        view.x = (left + right) / 2;
        view.y = (top + bottom) / 2;
        view.scale = Math.min(viewport.clientWidth / (right - left + 48), viewport.clientHeight / (bottom - top + 48));
        if (preview) view.scale *= viewport.clientWidth < 520 ? 1.08 : 1.24;
        selectTown(null);
        updateFloorControls();
        scheduleDraw();
    }

    function updateFloorControls() {
        if (!floorSelect) return;
        const allowed = view.area?.floors ?? mainLevels;
        for (const option of floorSelect.options) option.disabled = !allowed.includes(Number(option.value));
        floorSelect.value = String(view.floor);
        for (const button of floorButtons) {
            button.disabled = !allowed.includes(view.floor + Number(button.dataset.floorStep));
        }
    }

    function draw() {
        frame = 0;
        const width = viewport.clientWidth;
        const height = viewport.clientHeight;
        if (!width || !height) return;
        const floor = manifest.floors[view.floor];
        const left = view.x - width / (2 * view.scale);
        const top = view.y - height / (2 * view.scale);
        const availableSteps = Object.keys(floor.levels).map(Number).sort((a, b) => a - b);
        const step = availableSteps.find((value) => value * view.scale >= .76) ?? availableSteps.at(-1);
        const backgroundStep = availableSteps.at(-1);
        const needed = new Set();
        const steps = step === backgroundStep ? [step] : [backgroundStep, step];

        for (const tileStep of steps) {
            const source = manifest.tileSize * tileStep;
            const keyPrefix = `${view.floor}/${tileStep}`;
            if (!tilesByFloor.has(keyPrefix)) tilesByFloor.set(keyPrefix, new Set(floor.levels[tileStep]));
            const available = tilesByFloor.get(keyPrefix);
            const startX = Math.floor(left / source);
            const endX = Math.floor((left + width / view.scale) / source);
            const startY = Math.floor(top / source);
            const endY = Math.floor((top + height / view.scale) / source);
            for (let y = startY; y <= endY; y++) {
                for (let x = startX; x <= endX; x++) {
                    const tile = `${x}-${y}`;
                    if (!available.has(tile)) continue;
                    const key = `${keyPrefix}/${tile}`;
                    needed.add(key);
                    let image = shownTiles.get(key);
                    if (!image) {
                        image = new Image();
                        image.alt = "";
                        image.draggable = false;
                        image.decoding = "async";
                        image.src = `${root.dataset.tiles}/${manifest.revision}/${key}.png`;
                        raster.append(image);
                        shownTiles.set(key, image);
                    }
                    const px = Math.round((x * source - left) * view.scale);
                    const py = Math.round((y * source - top) * view.scale);
                    image.style.left = `${px}px`;
                    image.style.top = `${py}px`;
                    image.style.width = `${Math.round(((x + 1) * source - left) * view.scale) - px}px`;
                    image.style.height = `${Math.round(((y + 1) * source - top) * view.scale) - py}px`;
                    image.style.zIndex = tileStep === backgroundStep ? "0" : "1";
                }
            }
        }
        for (const [key, image] of shownTiles) {
            if (needed.has(key)) continue;
            image.remove();
            shownTiles.delete(key);
        }

        const displayTowns = [...places].sort((a, b) => {
            const priority = (town) => town.id === selection?.id ? 2 : Number(featured.has(town.id));
            return priority(b) - priority(a);
        });
        const placed = [];
        for (const town of displayTowns) {
            const button = markerById.get(town.id);
            const x = (town.x - left) * view.scale;
            const y = (town.y - top) * view.scale;
            const selected = town.id === selection?.id;
            const labelWidth = 18 + town.name.length * 7;
            const labelPosition = (west) => ({ left: west ? x - labelWidth : x, right: west ? x : x + labelWidth, y });
            const occluded = (position) => placed.some((other) => Math.abs(y - other.y) < 30
                && position.left < other.right && other.left < position.right);
            const east = labelPosition(false);
            const west = labelPosition(true);
            const labelWest = west.left >= 0 && (east.right > width || (occluded(east) && !occluded(west)));
            const position = labelWest ? west : east;
            button.hidden = town.z !== view.floor || x < 13 || y < 15 || x > width - 20 || y > height - 15
                || (!selected && occluded(position))
                || (town.kind === "npc" && !selected && !rashidList?.open)
                || (preview && !featured.has(town.id) && !selected && view.scale < .52);
            if (!button.hidden) {
                placed.push(position);
                button.classList.toggle("label-west", labelWest);
                button.style.left = `${x}px`;
                button.style.top = `${y}px`;
            }
        }
    }

    function selectTown(town, center = false) {
        selection = town;
        if (center && town) {
            view.x = town.x;
            view.y = town.y;
            view.floor = town.z;
            view.area = manifest.areas?.[town.area] ?? null;
            view.scale = view.area ? Math.max(1, Math.min(2.5, viewport.clientWidth / 175))
                : Math.max(view.scale, preview ? .78 : 1.27);
        }
        if (viewport) {
            find("[data-place-kind]").textContent = town?.kind === "npc" ? t("MERCADER ITINERANTE")
                : (town ? t("TEMPLO DE LA CIUDAD") : t("REGISTRO DEL ATLAS"));
            find("[data-place-name]").textContent = town?.name ?? t("Ciudades del Global");
            find("[data-place-copy]").textContent = town?.kind === "npc"
                ? t("Punto de aparición configurado en {city}. El mapa no confirma su presencia actual.")
                    .replace("{city}", townById.get(town.city)?.name ?? town.name.replace(/^Rashid · /, ""))
                : t(town?.description ?? "Selecciona una ciudad para ver su ficha en el atlas.");
            const floor = find("[data-place-floor]");
            floor.hidden = !town;
            floor.textContent = town?.kind === "npc" ? `${t("Piso")} ${town.z} · ${town.x}, ${town.y}` : (town ? `${t("Piso")} ${town.z}` : "");
            for (const button of [...markerById.values(), ...quickButtons, ...npcButtons]) {
                button.setAttribute("aria-pressed", String((button.dataset.town ?? button.dataset.npc) === town?.id));
            }
        }
        updateFloorControls();
        renderEvents();
        scheduleDraw();
    }

    function changeFloor(floor) {
        if (!(view.area?.floors ?? mainLevels).includes(floor)) return;
        view.floor = floor;
        updateFloorControls();
        scheduleDraw();
    }

    function moveView(x, y, newScale = view.scale, anchorX = x, anchorY = y) {
        const before = view.scale;
        const next = Math.max(.075, Math.min(5, newScale));
        const centerX = viewport.clientWidth / 2;
        const centerY = viewport.clientHeight / 2;
        view.x += (x - centerX) / before - (anchorX - centerX) / next;
        view.y += (y - centerY) / before - (anchorY - centerY) / next;
        view.scale = next;
        const [left, top, right, bottom] = view.area?.bounds ?? manifest.floors[surface].bounds;
        view.x = Math.max(left, Math.min(right, view.x));
        view.y = Math.max(top, Math.min(bottom, view.y));
        scheduleDraw();
    }

    function zoomBy(factor, x = viewport.clientWidth / 2, y = viewport.clientHeight / 2) {
        moveView(x, y, view.scale * factor);
    }

    function pointerPosition(event) {
        const box = viewport.getBoundingClientRect();
        return { x: event.clientX - box.left, y: event.clientY - box.top };
    }

    function midpoint() {
        const [a, b] = pointers.values();
        if (!b) return { ...a, span: 0 };
        return { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2, span: Math.hypot(a.x - b.x, a.y - b.y) };
    }

    function wireExplorer() {
        const form = find("[data-search]");
        const input = form.querySelector("input");
        const note = find("[data-search-message]");
        form.addEventListener("submit", (event) => {
            event.preventDefault();
            const query = normalize(input.value);
            if (query === "rashid" && rashidList) {
                note.hidden = true;
                rashidList.open = true;
                rashidList.scrollIntoView({ block: "nearest" });
                rashidList.querySelector("summary").focus({ preventScroll: true });
                return;
            }
            const town = townBySearch.get(query) ?? (query ? towns.find((place) => place.id.startsWith(query)) : null);
            note.hidden = Boolean(town);
            if (!town) {
                note.textContent = t("No encontramos ese lugar.");
                return;
            }
            selectTown(town, true);
            input.value = town.name;
        });
        input.addEventListener("input", () => { note.hidden = true; });
        floorSelect.addEventListener("change", () => changeFloor(Number(floorSelect.value)));
        for (const button of floorButtons) {
            button.addEventListener("click", () => changeFloor(view.floor + Number(button.dataset.floorStep)));
        }
        for (const button of root.querySelectorAll("[data-zoom]")) {
            button.addEventListener("click", () => zoomBy(1.45 ** Number(button.dataset.zoom)));
        }
        find("[data-reset]").addEventListener("click", fitWorld);

        viewport.addEventListener("pointerdown", (event) => {
            if (event.button !== 0 || event.target.closest("button") || pointers.size >= 2) return;
            pointers.set(event.pointerId, pointerPosition(event));
            viewport.setPointerCapture(event.pointerId);
            viewport.classList.add("is-dragging");
        });
        viewport.addEventListener("pointermove", (event) => {
            if (!pointers.has(event.pointerId)) return;
            const old = midpoint();
            pointers.set(event.pointerId, pointerPosition(event));
            const now = midpoint();
            const scale = old.span > 4 ? view.scale * now.span / old.span : view.scale;
            moveView(old.x, old.y, scale, now.x, now.y);
        });
        const release = (event) => {
            pointers.delete(event.pointerId);
            if (!pointers.size) viewport.classList.remove("is-dragging");
        };
        for (const type of ["pointerup", "pointercancel", "lostpointercapture"]) viewport.addEventListener(type, release);
        viewport.addEventListener("wheel", (event) => {
            event.preventDefault();
            const point = pointerPosition(event);
            zoomBy(event.deltaY < 0 ? 1.24 : 1 / 1.24, point.x, point.y);
        }, { passive: false });
        viewport.addEventListener("keydown", (event) => {
            if (event.target !== viewport) return;
            const movement = { ArrowUp: [0, -65], ArrowDown: [0, 65], ArrowLeft: [-65, 0], ArrowRight: [65, 0] }[event.key];
            if (movement) {
                const [x, y] = movement;
                moveView(x, y, view.scale, 0, 0);
            } else if (["+", "="].includes(event.key)) zoomBy(1.45);
            else if (event.key === "-") zoomBy(1 / 1.45);
            else if (event.key === "Home") fitWorld();
            else return;
            event.preventDefault();
        });
    }

    function renderEvents() {
        if (!eventList) return;
        eventList.hidden = liveState !== "live";
        eventList.replaceChildren();
        if (eventList.hidden) return;
        const selectionCity = selection?.city ?? selection?.id;
        const events = selection ? liveEvents.filter((event) => event.city === selectionCity || !event.city) : liveEvents;
        const heading = document.createElement("p");
        heading.className = "eyebrow";
        heading.textContent = t("AVISOS PÚBLICOS");
        eventList.append(heading);
        if (!events.length) {
            const empty = document.createElement("p");
            empty.textContent = t("No hay avisos públicos vigentes.");
            eventList.append(empty);
        } else {
            const list = document.createElement("ul");
            for (const event of events) {
                const item = document.createElement("li");
                const title = document.createElement("strong");
                const detail = document.createElement("p");
                const label = event.type === "raid" ? t("Incursión activa") : (event.city ? t("Aviso") : t("Aviso del mundo"));
                title.textContent = `${label} · ${t(event.title)}`;
                const city = townById.get(event.city);
                detail.textContent = city && !selection ? `${city.name} · ${t(event.description)}` : t(event.description);
                item.append(title, detail);
                list.append(item);
            }
            eventList.append(list);
        }

        const currentRaidState = observedRaidState === "unavailable" ? raidStatus : (observedRaidState ?? raidStatus);
        if (currentRaidState) {
            const raids = document.createElement("div");
            raids.className = "raid-records";
            const title = document.createElement("p");
            title.className = "eyebrow";
            title.textContent = t("INCURSIONES");
            const note = document.createElement("p");
            note.textContent = {
                offline: t("Global está sin conexión."),
                watching: t("Detectando la ejecución de Dragons Mountain."),
                unavailable: t("El estado de las incursiones activas no está disponible."),
            }[currentRaidState];
            raids.append(title, note);
            for (const record of raidRecords) {
                if (selection && selectionCity !== record.city) continue;
                const card = document.createElement("div");
                card.className = "raid-record";
                const name = document.createElement("button");
                name.type = "button";
                name.className = "raid-location";
                name.textContent = record.title;
                name.addEventListener("click", () => {
                    selectTown(townById.get(record.city), true);
                    viewport.scrollIntoView({ block: "nearest" });
                    viewport.focus({ preventScroll: true });
                });
                const date = document.createElement("time");
                date.dateTime = record.date.toISOString();
                date.textContent = `${t("Última aparición registrada")} · ${dateFormat.format(record.date)}`;
                const description = document.createElement("p");
                const creatures = /^(\d+) criaturas registradas en la incursión de dragones cerca de Pyre\.$/.exec(record.description);
                description.textContent = creatures
                    ? t("{count} criaturas registradas en la incursión de dragones cerca de Pyre.").replace("{count}", creatures[1])
                    : t(record.description);
                card.append(name, date, description);
                raids.append(card);
            }
            eventList.append(raids);
        }
    }

    const status = find("[data-live-state]");
    const liveLabel = find("[data-live-label]");
    const liveCaption = find("[data-live-caption]");
    const dateFormat = new Intl.DateTimeFormat(locale, { dateStyle: "short", timeStyle: "short", timeZone: "America/Mexico_City" });
    const boostDate = new Intl.DateTimeFormat(locale, { dateStyle: "medium", timeZone: "UTC" });
    const countFormat = new Intl.NumberFormat(locale);
    const boostScene = find("[data-boost-scene]");
    const boostOutfit = find("[data-boost-outfit]");
    const boostHealth = find("[data-boost-health]");
    const saveTime = find("[data-save-time]");
    const saveWindow = find("[data-save-window]");
    const saveStatus = find("[data-save-status]");
    let outfitSource = "";
    const saveCountdown = find("[data-save-countdown]");
    let lastSaveSchedule = null;
    let saveTarget = null;

    function tickServerSave() {
        saveCountdown.hidden = saveTarget === null;
        if (saveTarget === null) return;
        const seconds = Math.max(0, Math.ceil((saveTarget - Date.now()) / 1000));
        const value = [Math.floor(seconds / 3600), Math.floor(seconds / 60) % 60, seconds % 60]
            .map((part) => String(part).padStart(2, "0")).join(":");
        if (saveCountdown.textContent !== value) saveCountdown.textContent = value;
    }

    window.setInterval(tickServerSave, 1000);

    function setOutfitVisible(visible) {
        boostScene.dataset.outfit = visible ? "ready" : "";
        boostOutfit.hidden = !visible;
        boostHealth.hidden = !visible;
    }

    boostOutfit.addEventListener("load", () => {
        if (outfitSource && boostOutfit.currentSrc === outfitSource) {
            setOutfitVisible(boostOutfit.naturalWidth > 0);
        }
    });
    boostOutfit.addEventListener("error", () => setOutfitVisible(false));

    function updateBoostOutfit(name) {
        const slug = normalize(name);
        const source = slug ? new URL(`${slug}.gif`, boostOutfit.dataset.imageBase).href : "";
        if (source === outfitSource) return;
        outfitSource = source;
        setOutfitVisible(false);
        if (source) boostOutfit.src = source;
        else boostOutfit.removeAttribute("src");
    }

    function renderWorldFacts(world, boost) {
        const liveCount = world?.state === "online" && Number.isSafeInteger(world.players) && world.players >= 0;
        find("[data-world-count]").textContent = liveCount ? countFormat.format(world.players) : "—";
        find("[data-world-status]").textContent = liveCount ? t("Global en línea")
            : (world?.state === "offline" ? t("Global sin conexión") : t("Conteo sin confirmar"));
        const day = typeof boost?.date === "string" ? new Date(boost.date + "T00:00:00Z") : null;
        const savedBoost = boost?.state === "saved" && day && Number.isFinite(day.valueOf());
        const knownBoost = (boost?.state === "live" || savedBoost)
            && typeof boost.name === "string" && boost.name.trim();
        const name = knownBoost ? boost.name.trim().slice(0, 70) : "";
        find("[data-boost-name]").textContent = name || "—";
        updateBoostOutfit(name);
        find("[data-boost-status]").textContent = knownBoost
            ? (boost.state === "live" ? t("Confirmada por Global") : `${t("Última selección guardada")} · ${boostDate.format(day)} (UTC)`)
            : t("Selección sin confirmar");
    }

    function renderServerSave(schedule, worldState) {
        const next = typeof schedule?.nextAt === "string" ? Date.parse(schedule.nextAt) : NaN;
        let clock;
        if (Number.isFinite(next) && typeof schedule.timezone === "string") {
            try {
                clock = new Intl.DateTimeFormat(locale, {
                    timeZone: schedule.timezone, hour: "2-digit", minute: "2-digit", hourCycle: "h23",
                });
            } catch (error) {
                if (!(error instanceof RangeError)) throw error;
            }
        }
        if (!clock) {
            lastSaveSchedule = null;
            saveTarget = null;
            tickServerSave();
            saveTime.textContent = "—";
            saveTime.removeAttribute("datetime");
            saveWindow.textContent = t("Horario sin confirmar");
            saveStatus.textContent = "";
            return;
        }
        lastSaveSchedule = schedule;
        saveTarget = next;
        tickServerSave();
        saveTime.dateTime = schedule.nextAt;
        saveTime.textContent = clock.format(next);
        const zone = schedule.timezone === "America/Mexico_City" ? t("Hora de Ciudad de México") : t("Hora del servidor");
        const warning = typeof schedule.warningAt === "string" ? Date.parse(schedule.warningAt) : NaN;
        saveWindow.textContent = Number.isFinite(warning) ? `${t("Avisos desde las")} ${clock.format(warning)} · ${zone}` : zone;

        const message = worldState === "offline" ? "Global sin conexión" : "Horario programado";
        saveStatus.textContent = schedule.shutdown === true ? `${t(message)} · ${t("Apagado automático")}` : t(message);
    }

    function showState(nextState, caption) {
        liveState = nextState;
        status.dataset.liveState = nextState;
        liveLabel.textContent = { demo: "Demo", live: t("En vivo"), offline: t("Sin conexión") }[nextState];
        liveCaption.textContent = caption;
        const alertedCities = new Set(liveEvents.map((event) => event.city));
        for (const [id, marker] of markerById) {
            marker.classList.toggle("has-alert", liveState === "live" && alertedCities.has(id));
        }
        renderEvents();
    }

    function handleUnavailable() {
        renderWorldFacts(null, null);
        renderServerSave(lastSaveSchedule, "unavailable");
        liveEvents = [];
        raidRecords = [];
        raidStatus = null;
        if (lastSnapshot) showState("offline", `${t("Última actualización")}: ${dateFormat.format(lastSnapshot)}`);
        else showState("demo", t("Capa de avisos sin conexión"));
    }

    function acceptSnapshot(data) {
        const timestamp = typeof data?.updatedAt === "string" ? Date.parse(data.updatedAt) : NaN;
        const now = Date.now();
        if (data?.source !== "live" || !Array.isArray(data.events)
            || !Number.isFinite(timestamp) || timestamp > now + 15000 || now - timestamp > 90000
            || (lastSnapshot !== null && timestamp < lastSnapshot)) {
            throw new Error("Respuesta de avisos inválida o caducada");
        }
        liveEvents = [];
        for (const event of data.events.slice(0, 40)) {
            const city = typeof event?.city === "string" ? normalize(event.city) : null;
            const expiry = typeof event?.endsAt === "string" ? Date.parse(event.endsAt) : NaN;
            if (!["raid", "notice"].includes(event?.type) || !(expiry > now)
                || (city !== null ? !townById.has(city) : event.type === "raid" || event.city != null)
                || typeof event.title !== "string" || !event.title.trim() || typeof event.description !== "string") continue;
            liveEvents.push({ city, type: event.type, title: event.title.trim().slice(0, 96), description: event.description.trim().slice(0, 240) });
        }
        raidStatus = ["offline", "unavailable"].includes(data.raidStatus) ? data.raidStatus : null;
        raidRecords = [];
        if (Array.isArray(data.raidRecords)) {
            for (const record of data.raidRecords.slice(0, 8)) {
                if (typeof record?.city !== "string" || typeof record.title !== "string" || typeof record.description !== "string"
                    || typeof record.reportedAt !== "string") continue;
                const city = normalize(record.city);
                const date = new Date(record.reportedAt);
                if (!townById.has(city) || !Number.isFinite(date.valueOf()) || date.valueOf() > now + 15000) continue;
                raidRecords.push({ city, date, title: record.title.slice(0, 96), description: record.description.slice(0, 240) });
            }
        }
        lastSnapshot = timestamp;
        renderWorldFacts(data.world, data.boosted);
        renderServerSave(data.serverSave, data.world?.state);
        showState("live", liveEvents.length ? `${liveEvents.length} ${liveEvents.length === 1 ? t("aviso público") : t("avisos públicos")}` : t("Sin avisos públicos activos"));
    }

    if (viewport && manifest) {
        for (const town of places) {
            const button = document.createElement("button");
            button.className = "map-marker";
            if (town.kind === "npc") button.classList.add("npc-marker");
            button.type = "button";
            button.dataset.town = town.id;
            button.textContent = town.name;
            button.hidden = true;
            button.addEventListener("click", () => {
                selectTown(town);
                if (matchMedia("(max-width: 660px)").matches) find("[data-place]").scrollIntoView({ block: "nearest" });
            });
            markers.append(button);
            markerById.set(town.id, button);
        }
        for (const button of quickButtons) {
            button.disabled = !townById.has(button.dataset.town);
            button.addEventListener("click", () => selectTown(townById.get(button.dataset.town), true));
        }
        if (rashidList) {
            if (window.location.hash === "#rashid") rashidList.open = true;
            rashidList.addEventListener("toggle", scheduleDraw);
            for (const button of npcButtons) {
                const npc = townBySearch.get(normalize(button.dataset.npc));
                button.addEventListener("click", () => {
                    selectTown(npc, true);
                    viewport.scrollIntoView({ block: "nearest" });
                    viewport.focus({ preventScroll: true });
                });
            }
        }
        if (!preview) wireExplorer();
        new ResizeObserver(() => {
            if (!initialized && viewport.clientWidth && viewport.clientHeight) {
                initialized = true;
                fitWorld();
            } else scheduleDraw();
        }).observe(viewport);
        window.addEventListener("online", () => {
            for (const [key, image] of shownTiles) {
                if (image.complete && !image.naturalWidth) {
                    image.remove();
                    shownTiles.delete(key);
                }
            }
            scheduleDraw();
        });
    }

    if (root.dataset.raidFeed && townById.has("pyre")) {
        const beacon = find("[data-raid-beacon]");
        const phaseLabel = find("[data-raid-phase]");
        const pyreMarker = markerById.get("pyre");
        let phase = null;
        let expiryTimer = 0;
        let pollTimer = 0;
        let request = null;

        function updateRaid(state, currentPhase = null, remainingMs = 0) {
            const changed = observedRaidState !== state;
            observedRaidState = state;
            if (changed) renderEvents();
            if (phase !== currentPhase) {
                phase = currentPhase;
                beacon.hidden = !phase;
                beacon.dataset.phase = phase ?? "";
                phaseLabel.textContent = { announced: t("Incursión anunciada"), executing: t("Incursión en curso") }[phase] ?? "";
                pyreMarker.classList.toggle("has-raid", Boolean(phase));
            }
            clearTimeout(expiryTimer);
            if (phase) expiryTimer = setTimeout(() => updateRaid(observedRaidState), remainingMs);
        }

        async function pollRaid() {
            if (document.hidden || !navigator.onLine || request) return;
            clearTimeout(pollTimer);
            const controller = new AbortController();
            request = controller;
            const timeout = setTimeout(() => controller.abort(), 1600);
            try {
                const response = await fetch(root.dataset.raidFeed, {
                    cache: "no-store", credentials: "omit", redirect: "error", signal: controller.signal,
                });
                if (!response.ok) throw new Error("Incursiones no disponibles");
                const snapshot = await response.json();
                if (controller.signal.aborted || document.hidden || !navigator.onLine) return;
                const state = ["offline", "watching", "unavailable"].includes(snapshot?.state)
                    ? snapshot.state : "unavailable";
                const raid = snapshot?.raid;
                const valid = state === "watching" && ["announced", "executing"].includes(raid?.phase)
                    && Number.isInteger(raid.remainingMs) && raid.remainingMs > 0 && raid.remainingMs <= 8000;
                updateRaid(state, valid ? raid.phase : null, valid ? raid.remainingMs : 0);
            } catch {
                updateRaid("unavailable");
            } finally {
                clearTimeout(timeout);
                request = null;
                if (!document.hidden && navigator.onLine) pollTimer = setTimeout(pollRaid, 850);
            }
        }

        find("[data-raid-jump]").addEventListener("click", () => {
            selectTown(townById.get("pyre"), true);
            viewport.focus({ preventScroll: true });
        });
        window.addEventListener("online", pollRaid);
        const stop = () => {
            request?.abort();
            clearTimeout(pollTimer);
            updateRaid("unavailable");
        };
        window.addEventListener("offline", stop);
        document.addEventListener("visibilitychange", () => {
            if (document.hidden) stop();
            else pollRaid();
        });
        pollRaid();
    }

    if (root.dataset.feed) {
        let request = null;
        let timer = 0;
        async function poll() {
            if (!navigator.onLine || request) return;
            clearTimeout(timer);
            const controller = new AbortController();
            request = controller;
            const timeout = setTimeout(() => controller.abort(), 5000);
            try {
                const response = await fetch(root.dataset.feed, {
                    cache: "no-store", credentials: "omit", redirect: "error",
                    headers: { Accept: "application/json" }, signal: controller.signal,
                });
                if (!response.ok || !response.headers.get("content-type")?.includes("application/json")) {
                    throw new Error("Servicio de avisos no disponible");
                }
                const snapshot = await response.json();
                if (!navigator.onLine) return;
                acceptSnapshot(snapshot);
            } catch {
                handleUnavailable();
            } finally {
                clearTimeout(timeout);
                request = null;
                timer = setTimeout(poll, 15000);
            }
        }
        window.addEventListener("offline", () => {
            request?.abort();
            handleUnavailable();
        });
        window.addEventListener("online", poll);
        document.addEventListener("visibilitychange", () => {
            if (!document.hidden) {
                if (lastSnapshot && Date.now() - lastSnapshot > 90000) handleUnavailable();
                poll();
            }
        });
        poll();
    }
})();
