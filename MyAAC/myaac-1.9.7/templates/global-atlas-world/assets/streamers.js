(() => {
    "use strict";
    const directory = document.querySelector("[data-streamers]");
    if (!directory) return;
    const cards = new Map([...directory.querySelectorAll("[data-channel]")].map((card) => [card.dataset.channel, card]));
    if (!cards.size) return;
    const labels = JSON.parse(directory.dataset.labels);
    const empty = directory.querySelector("[data-stream-empty]");
    let pending;

    function display(card, state, title) {
        card.dataset.state = state;
        card.querySelector("[data-stream-state]").textContent = labels[state];
        const description = card.querySelector("[data-stream-title]");
        description.hidden = !title;
        description.textContent = title;
    }

    function reset() {
        for (const card of cards.values()) display(card, "unknown", "");
    }

    async function refresh() {
        if (pending || document.hidden || !navigator.onLine) return;
        const request = new AbortController();
        pending = request;
        const timeout = setTimeout(() => request.abort(), 5000);
        try {
            const response = await fetch(directory.dataset.feed, {
                cache: "no-store", credentials: "omit", redirect: "error", signal: request.signal,
            });
            if (!response.ok) throw new Error();
            const state = await response.json();
            if (!Array.isArray(state)) throw new Error();
            if (!navigator.onLine) return;
            const seen = new Set();
            let cursor = directory.firstElementChild;
            for (const row of state) {
                const card = cards.get(row?.id);
                if (!card || !Object.hasOwn(labels, row.state)) continue;
                const title = row.state === "live" && typeof row.title === "string" ? row.title.slice(0, 140) : "";
                seen.add(row.id);
                card.hidden = false;
                display(card, row.state, title);
                if (cursor !== card) cursor.before(card);
                cursor = card.nextElementSibling;
            }
            for (const [id, card] of cards) card.hidden = !seen.has(id);
            empty.hidden = seen.size > 0;
        } catch {
            reset();
        } finally {
            clearTimeout(timeout);
            pending = null;
        }
    }

    setInterval(refresh, 30000);
    window.addEventListener("online", refresh);
    window.addEventListener("offline", () => {
        pending?.abort();
        reset();
    });
    document.addEventListener("visibilitychange", refresh);
})();
