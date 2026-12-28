import arrowLeft from "@phosphor-icons/core/assets/regular/arrow-left.svg?raw";
import arrowRight from "@phosphor-icons/core/assets/regular/arrow-right.svg?raw";
import arrowUp from "@phosphor-icons/core/assets/regular/arrow-up.svg?raw";
import arrowUpRight from "@phosphor-icons/core/assets/regular/arrow-up-right.svg?raw";
import copy from "@phosphor-icons/core/assets/regular/copy.svg?raw";
import envelopeSimple from "@phosphor-icons/core/assets/regular/envelope-simple.svg?raw";
import githubLogo from "@phosphor-icons/core/assets/regular/github-logo.svg?raw";
import image from "@phosphor-icons/core/assets/regular/image.svg?raw";
import translate from "@phosphor-icons/core/assets/regular/translate.svg?raw";
import exportIcon from "@phosphor-icons/core/assets/regular/export.svg?raw";
import x from "@phosphor-icons/core/assets/regular/x.svg?raw";

export type Lang = "zh" | "en";

const icons: Record<string, string> = {
  "arrow-left": arrowLeft,
  "arrow-right": arrowRight,
  "arrow-up": arrowUp,
  "arrow-up-right": arrowUpRight,
  copy,
  "envelope-simple": envelopeSimple,
  "github-logo": githubLogo,
  image,
  export: exportIcon,
  x,
  translate,
};

/* Icons, the language switch and the mobile menu: the header behaviour shared by every page. */
export function mountShell(onLanguageChange?: (lang: Lang) => void) {
  const root = document.documentElement;

  for (const el of Array.from(document.querySelectorAll<HTMLElement>("[data-icon]"))) {
    el.innerHTML = icons[el.dataset.icon ?? ""] ?? "";
  }

  document.querySelector("#lang-toggle")?.addEventListener("click", () => {
    const next: Lang = root.dataset.lang === "en" ? "zh" : "en";
    root.dataset.lang = next;
    root.lang = next === "zh" ? "zh-CN" : "en";
    try {
      localStorage.setItem("lang", next);
    } catch {
      /* storage unavailable: the choice just won't persist */
    }
    onLanguageChange?.(next);
  });

  const menu = document.querySelector("#menu");
  const menuToggle = document.querySelector<HTMLButtonElement>("#menu-toggle");

  function setMenu(open: boolean) {
    menu?.classList.toggle("is-open", open);
    menuToggle?.setAttribute("aria-expanded", String(open));
    root.classList.toggle("menu-open", open);
  }

  menuToggle?.addEventListener("click", () => setMenu(menuToggle.getAttribute("aria-expanded") !== "true"));
  menu?.addEventListener("click", (e) => {
    if ((e.target as HTMLElement).closest("a")) setMenu(false);
  });
  window.addEventListener("keydown", (e) => {
    if (e.key === "Escape") setMenu(false);
  });
  window.matchMedia("(min-width: 768px)").addEventListener("change", (e) => {
    if (e.matches) setMenu(false);
  });
}
