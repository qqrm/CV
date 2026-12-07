// Match the CV's stored theme and keep all content available without JavaScript.
(function () {
    function storedTheme() {
        try {
            const theme = window.localStorage.getItem("cv-theme");
            return theme === "dark" || theme === "light" ? theme : null;
        } catch (_) {
            return null;
        }
    }

    const initialTheme = storedTheme();
    if (initialTheme) {
        document.documentElement.setAttribute("data-theme", initialTheme);
    }

    function setupThemeControls() {
        const controls = document.querySelectorAll("[data-theme-toggle]");
        if (!controls.length) return;

        function render(theme) {
            document.documentElement.setAttribute("data-theme", theme);
            controls.forEach((control) => {
                const dark = theme === "dark";
                const label = dark ? control.dataset.darkLabel : control.dataset.lightLabel;
                control.querySelector(".theme-control-label").textContent = label;
                control.querySelector("img").src = dark ? "/CV/sun.svg" : "/CV/moon.svg";
                control.setAttribute("aria-label", label);
                control.hidden = false;
            });
        }

        render(document.documentElement.getAttribute("data-theme") === "dark" ? "dark" : "light");
        controls.forEach((control) => {
            control.addEventListener("click", () => {
                const theme = document.documentElement.getAttribute("data-theme") === "dark" ? "light" : "dark";
                render(theme);
                try {
                    window.localStorage.setItem("cv-theme", theme);
                } catch (_) {}
            });
        });
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", setupThemeControls, { once: true });
    } else {
        setupThemeControls();
    }
})();
