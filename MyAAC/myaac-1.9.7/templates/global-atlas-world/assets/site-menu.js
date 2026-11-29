(() => {
    "use strict";
    const header = document.querySelector("[data-site-header]");
    if (!header) return;
    const toggle = header.querySelector("[data-menu-toggle]");
    const menu = header.querySelector("[data-site-menu]");
    const smallScreen = window.matchMedia("(max-width: 760px)");

    function setMenu(open) {
        toggle.setAttribute("aria-expanded", String(open));
        menu.hidden = !open;
    }

    function updateLayout() {
        toggle.hidden = !smallScreen.matches;
        setMenu(!smallScreen.matches);
    }

    toggle.addEventListener("click", () => setMenu(menu.hidden));
    header.addEventListener("keydown", (event) => {
        if (event.key !== "Escape" || !smallScreen.matches || menu.hidden) return;
        setMenu(false);
        toggle.focus();
    });
    smallScreen.addEventListener("change", updateLayout);
    updateLayout();
})();
