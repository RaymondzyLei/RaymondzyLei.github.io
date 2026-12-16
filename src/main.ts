import "@fontsource-variable/geist";
import "@fontsource-variable/noto-sans-sc";
import "@fontsource/berkshire-swash/latin-400.css";
import "@fontsource/great-vibes/latin-400.css";
import "@fontsource/lobster/latin-400.css";
import "@fontsource/monoton/latin-400.css";
import "@fontsource/yeseva-one/latin-400.css";
import "./style.css";

import arrowUp from "@phosphor-icons/core/assets/regular/arrow-up.svg?raw";
import arrowUpRight from "@phosphor-icons/core/assets/regular/arrow-up-right.svg?raw";
import copy from "@phosphor-icons/core/assets/regular/copy.svg?raw";
import envelopeSimple from "@phosphor-icons/core/assets/regular/envelope-simple.svg?raw";
import githubLogo from "@phosphor-icons/core/assets/regular/github-logo.svg?raw";
import translate from "@phosphor-icons/core/assets/regular/translate.svg?raw";
import { mountBackground } from "./bg";
import { quotes } from "./quotes";

const root = document.documentElement;
const $ = <T extends HTMLElement>(sel: string) => document.querySelector<T>(sel);
const $$ = <T extends HTMLElement>(sel: string) => Array.from(document.querySelectorAll<T>(sel));

/* Keep each choice stable across language changes, but fresh on reload. */
function pickForVisit(key: string, options: string[]) {
  const pick = (items: string[]) => items[Math.floor(Math.random() * items.length)];
  try {
    const previous = sessionStorage.getItem(key);
    const next = pick(options.filter((item) => item !== previous));
    sessionStorage.setItem(key, next);
    return next;
  } catch {
    return pick(options);
  }
}

$(".hero__name")!.dataset.face = pickForVisit("nameFace", ["swash", "calligraphy", "brush", "outline", "serif"]);

/* Icons ─────────────────────────────────────────── */
const icons: Record<string, string> = {
  "arrow-up": arrowUp,
  "arrow-up-right": arrowUpRight,
  copy,
  "envelope-simple": envelopeSimple,
  "github-logo": githubLogo,
  translate,
};
for (const el of $$("[data-icon]")) {
  el.innerHTML = icons[el.dataset.icon ?? ""] ?? "";
}

/* Language ──────────────────────────────────────── */
$("#lang-toggle")?.addEventListener("click", () => {
  const next = root.dataset.lang === "en" ? "zh" : "en";
  root.dataset.lang = next;
  root.lang = next === "zh" ? "zh-CN" : "en";
  try {
    localStorage.setItem("lang", next);
  } catch {
    /* storage unavailable: the choice just won't persist */
  }
});

/* Mobile menu ───────────────────────────────────── */
const menu = $("#menu");
const menuToggle = $<HTMLButtonElement>("#menu-toggle");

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

/* Current section in the nav ────────────────────── */
const navLinks = $$<HTMLAnchorElement>(".nav__links a");
const sectionObserver = new IntersectionObserver(
  (entries) => {
    for (const entry of entries) {
      if (!entry.isIntersecting) continue;
      const hash = entry.target.id === "top" ? "" : `#${entry.target.id}`;
      for (const link of navLinks) {
        if (link.hash === hash) link.setAttribute("aria-current", "true");
        else link.removeAttribute("aria-current");
      }
    }
  },
  { rootMargin: "-40% 0px -55% 0px" },
);
for (const id of ["top", "about", "projects", "research", "awards", "certificates", "notes", "contact"]) {
  const section = document.getElementById(id);
  if (section) sectionObserver.observe(section);
}

/* Local time in Hefei ───────────────────────────── */
const clock = $<HTMLTimeElement>("#clock");
if (clock) {
  const fmt = new Intl.DateTimeFormat("en-GB", {
    timeZone: "Asia/Shanghai",
    hour: "2-digit",
    minute: "2-digit",
    hour12: false,
  });
  const tick = () => {
    const now = new Date();
    clock.textContent = fmt.format(now);
    clock.dateTime = now.toISOString();
  };
  tick();
  window.setInterval(tick, 15_000);
}

/* Select one bilingual quotation before setting up the word reveal. */
const tagline = $("#tagline");
if (tagline) {
  const quote = quotes[pickForVisit("quote", Object.keys(quotes))];
  const caption = $("#quote-author")!;
  if (quote.author) {
    caption.querySelector("[lang='zh-CN']")!.textContent = quote.author.zh;
    caption.querySelector("[lang='en']")!.textContent = quote.author.en;
  } else {
    caption.remove();
  }

  const words: HTMLElement[] = [];
  for (const span of Array.from(tagline.querySelectorAll<HTMLElement>(":scope > [lang]"))) {
    const isZh = span.lang.startsWith("zh");
    const text = isZh ? quote.zh : quote.en;
    const tokens = isZh ? Array.from(text) : text.split(/(\s+)/);
    for (const token of tokens) {
      if (!token.trim()) {
        span.append(token);
        continue;
      }
      const w = document.createElement("span");
      w.className = "w";
      w.textContent = token;
      span.append(w);
      words.push(w);
    }
  }

  const wordObserver = new IntersectionObserver(
    (entries) => {
      const ready = entries
        .filter((e) => e.isIntersecting || e.boundingClientRect.top < 0)
        .sort((a, b) => (a.target.compareDocumentPosition(b.target) & Node.DOCUMENT_POSITION_FOLLOWING ? -1 : 1));
      ready.forEach((entry, k) => {
        const el = entry.target as HTMLElement;
        el.style.transitionDelay = `${Math.min(k * 30, 400)}ms`;
        el.classList.add("is-on");
        wordObserver.unobserve(el);
      });
    },
    { rootMargin: "0px 0px -35% 0px" },
  );
  for (const w of words) wordObserver.observe(w);
}

/* Projects and awards: hover or focus an item to change its preview ── */
for (const showcase of $$(".showcase")) {
  const slides = Array.from(showcase.querySelectorAll<HTMLElement>(".slide"));
  const setSlide = (i: number) => {
    for (const slide of slides) slide.classList.toggle("is-active", Number(slide.dataset.i) === i);
  };
  for (const row of Array.from(showcase.querySelectorAll<HTMLElement>(".row"))) {
    const i = Number(row.dataset.i);
    row.addEventListener("mouseenter", () => setSlide(i));
    row.addEventListener("focus", () => setSlide(i));
  }
  setSlide(0);
}

/* Certificates: keep full-size originals behind links, load only the selected preview. */
const certificateGroups = $(".certificate-groups")!;
const certificateImage = $<HTMLImageElement>(".certificate-frame img")!;
let currentCertificate: HTMLAnchorElement | null = null;

function previewCertificate(link: HTMLAnchorElement | null) {
  if (link === currentCertificate) return;
  currentCertificate?.classList.remove("is-active");
  currentCertificate = link;
  if (!link) return;
  link.classList.add("is-active");
  const file = link.pathname.split("/").pop()!.replace(/\.(png|pdf)$/, ".webp");
  certificateImage.src = `/img/certificates/${file}`;
}

for (const group of certificateGroups.querySelectorAll("details")) {
  group.addEventListener("toggle", () => {
    if (group.open) previewCertificate(group.querySelector("a"));
    else if (group.contains(currentCertificate)) {
      previewCertificate(certificateGroups.querySelector("details[open] a"));
    }
  });
  for (const link of group.querySelectorAll("a")) {
    link.addEventListener("mouseenter", () => previewCertificate(link));
    link.addEventListener("focus", () => previewCertificate(link));
  }
}
previewCertificate(certificateGroups.querySelector("details[open] a"));

/* A small generals.io board for the bot preview ──── */
const board = $("#board");
if (board) {
  const rows = [
    ". . m . . . . . .",
    ". . . . c40 . . m .",
    "m . . . . . . . .",
    ". . . m . . o2 o5 .",
    ". c24 . . . o7 o23 o3 .",
    ". . . . . . . o9 o2",
  ];
  for (const token of rows.join(" ").split(" ")) {
    const cell = document.createElement("i");
    const kind = token[0];
    if (kind === "m" || kind === "c" || kind === "o") cell.className = kind;
    cell.textContent = kind === "c" || kind === "o" ? token.slice(1) : "";
    board.append(cell);
  }
}

/* Copy email ────────────────────────────────────── */
const copyButton = $<HTMLButtonElement>("#copy-email");
const copyStatus = $("#copy-status");
const mail = $<HTMLAnchorElement>("#mail-primary");
let statusTimer = 0;
copyButton?.addEventListener("click", async () => {
  if (!mail || !copyStatus) return;
  const zh = root.dataset.lang !== "en";
  try {
    await navigator.clipboard.writeText(mail.href.replace("mailto:", ""));
    copyStatus.textContent = zh ? "邮箱已复制" : "Email copied";
  } catch {
    copyStatus.textContent = zh ? "复制失败，请手动选中邮箱地址" : "Copy failed. Select the address and copy it manually.";
  }
  window.clearTimeout(statusTimer);
  statusTimer = window.setTimeout(() => (copyStatus.textContent = ""), 2800);
});

/* Background ────────────────────────────────────── */
mountBackground();
