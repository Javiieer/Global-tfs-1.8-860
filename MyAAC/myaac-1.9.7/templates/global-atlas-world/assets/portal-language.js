(() => {
    "use strict";
    const content = document.querySelector(".native-content, body[data-atlas-language]");
    const catalog = document.querySelector("#atlas-portal-language");
    if (!content || !catalog) return;
    const phrases = JSON.parse(catalog.textContent);
    const excluded = "script, style, textarea, code, pre, [contenteditable], [translate='no'], a[href*='/characters/'], a[href*='name=']";
    const slots = "[title], [aria-label], [placeholder], img[alt], input[type=submit], input[type=reset], input[type=button]";
    const regions = document.documentElement.lang === "es" && typeof Intl.DisplayNames === "function"
        ? new Intl.DisplayNames(["es"], { type: "region", fallback: "none" }) : null;

    function translate(value) {
        const text = value.trim();
        const phrase = text.replace(/\s+/g, " ");
        if (Object.hasOwn(phrases, phrase)) return value.replace(text, () => phrases[phrase]);
        if (!document.body.hasAttribute("data-atlas-language")) return value;
        const size = /^([0-9.]+ MiB) · (.+)$/.exec(phrase);
        const progress = /^(.+) · ([0-9.]+ \/ [0-9.]+ MiB)$/.exec(phrase);
        if (size && Object.hasOwn(phrases, size[2])) return `${size[1]} · ${phrases[size[2]]}`;
        if (progress && Object.hasOwn(phrases, progress[1])) return `${phrases[progress[1]]} · ${progress[2]}`;
        return value;
    }

    function translateText(node) {
        const parent = node.parentElement;
        if (!parent || parent.closest(excluded)) return;
        const code = parent.matches("select[name=country] option") ? parent.value.toUpperCase() : "";
        const country = regions && /^[A-Z]{2}$/.test(code) ? regions.of(code) : undefined;
        const translated = country ?? translate(node.data);
        if (translated !== node.data) node.data = translated;
    }

    function translateAttributes(element) {
        if (element.closest(excluded)) return;
        for (const attribute of ["title", "aria-label", "placeholder", "alt"]) {
            const value = element.getAttribute(attribute);
            if (value) element.setAttribute(attribute, translate(value));
        }
        if (element.matches("input[type=submit], input[type=reset], input[type=button]")) {
            element.value = translate(element.value);
        }
    }

    function translateNode(node) {
        if (node.nodeType === Node.TEXT_NODE) translateText(node);
        if (node.nodeType !== Node.ELEMENT_NODE || node.closest(excluded)) return;
        const walker = document.createTreeWalker(node, NodeFilter.SHOW_TEXT);
        while (walker.nextNode()) translateText(walker.currentNode);
        if (node.matches(slots)) translateAttributes(node);
        node.querySelectorAll(slots).forEach(translateAttributes);
    }

    translateNode(content);
    new MutationObserver((records) => {
        for (const record of records) {
            if (record.type === "characterData") translateText(record.target);
            else record.addedNodes.forEach(translateNode);
        }
    }).observe(content, { subtree: true, childList: true, characterData: true });
})();
