import "@fontsource-variable/geist";
import "@fontsource-variable/noto-sans-sc";
import "./style.css";
import "./essay.css";
import { mountBackground } from "./bg";
import { mountShell } from "./shell";
import { renderPoster } from "./poster";

/* Reading time and the document title follow the UI language, like every other label.
   The reading time comes from the essay's own length, so it stays right when the text changes. */
function refreshLabels() {
  const zh = document.documentElement.dataset.lang !== "en";
  const text = Array.from(document.querySelectorAll(".essay-text"), (el) => el.textContent).join("");
  const minutes = Math.max(1, Math.round(Array.from(text.replace(/\s+/g, "")).length / 400));
  const label = zh ? `阅读约 ${minutes} 分钟` : `${minutes} min read`;
  for (const el of document.querySelectorAll<HTMLElement>("[data-reading-time]")) el.textContent = label;

  const title = document.querySelector(`.essay-page__title [lang="${zh ? "zh-CN" : "en"}"]`)?.textContent;
  document.title = title ? `${title} · Raymond Lei` : "Raymond Lei";
}

mountShell(refreshLabels);
refreshLabels();

for (const link of document.querySelectorAll<HTMLAnchorElement>(".nav__links a, .menu a")) {
  if (link.hash === "#notes") link.setAttribute("aria-current", "true");
}

/* Each figure sits beside the paragraphs it belongs to. On narrow screens it moves to the
   gallery after the text instead, and returns to its block when the screen grows again. */
const gallery = document.querySelector<HTMLElement>(".essay-figures")!;
const figures = Array.from(document.querySelectorAll<HTMLElement>(".essay-figure"));
const homes = figures.map((figure) => figure.parentElement!);
const desktop = window.matchMedia("(min-width: 1024px)");

function placeFigures() {
  if (desktop.matches) figures.forEach((figure, i) => homes[i].prepend(figure));
  else gallery.append(...figures);
}

desktop.addEventListener("change", placeFigures);
placeFigures();

/* Manuscript pages: every image in src/assets/manuscripts is a sheet. On each load the
   sheets are shuffled and dealt between the strips in the text, so no two visits look alike. */
const thumbs = import.meta.glob<string>("./assets/manuscripts/*-thumb.webp", { eager: true, import: "default" });
const fulls = import.meta.glob<string>("./assets/manuscripts/*-full.webp", { eager: true, import: "default" });
const sheets = Object.keys(thumbs)
  .sort()
  .map((path) => ({ thumb: thumbs[path], full: fulls[path.replace("-thumb.webp", "-full.webp")] }));

for (let i = sheets.length - 1; i > 0; i--) {
  const j = Math.floor(Math.random() * (i + 1));
  [sheets[i], sheets[j]] = [sheets[j], sheets[i]];
}

const strips = document.querySelectorAll<HTMLElement>("[data-manuscripts]");
const deal = Math.ceil(sheets.length / strips.length);
strips.forEach((strip, s) => {
  for (const sheet of sheets.slice(s * deal, (s + 1) * deal)) {
    const button = document.createElement("button");
    button.type = "button";
    button.className = "essay-sheet";
    button.dataset.full = sheet.full;
    button.dataset.caption = "物理竞赛手稿选页";
    button.setAttribute("aria-label", "放大图片 · Enlarge");
    const img = new Image();
    img.src = sheet.thumb;
    img.alt = "手稿选页：手写的物理公式与推导";
    img.loading = "lazy";
    img.width = 400;
    img.height = 566;
    button.append(img);
    strip.append(button);
  }
});

/* A click on a figure, a sheet or a highlighted phrase opens it full size. The side
   buttons, the arrow keys and a click on the image move through every image in reading
   order; Escape or a click on the backdrop closes it. */
const lightbox = document.querySelector<HTMLDialogElement>(".essay-lightbox")!;
const lightboxImage = lightbox.querySelector("img")!;
const previous = lightbox.querySelector<HTMLButtonElement>(".essay-lightbox__nav--prev")!;
const next = lightbox.querySelector<HTMLButtonElement>(".essay-lightbox__nav--next")!;
const counter = lightbox.querySelector<HTMLElement>(".essay-lightbox__count")!;
const lightboxCaption = lightbox.querySelector<HTMLElement>(".essay-lightbox__caption")!;
let items: HTMLButtonElement[] = [];
let current = 0;
for (const figure of document.querySelectorAll<HTMLElement>(".essay-figure")) {
  figure.querySelector<HTMLButtonElement>(".essay-figure__zoom")!.dataset.caption = figure.querySelector("figcaption")!.textContent ?? "";
}

function showItem(index: number) {
  current = index;
  const source = items[index].querySelector("img")!;
  lightboxImage.src = items[index].dataset.full ?? source.currentSrc ?? source.src;
  lightboxImage.alt = source.alt;
  const caption = items[index].dataset.caption ?? "";
  lightboxCaption.textContent = caption;
  lightboxCaption.hidden = caption === "";
  counter.textContent = `${index + 1} / ${items.length}`;
  previous.disabled = index === 0;
  next.disabled = index === items.length - 1;
}

function step(delta: number) {
  const target = current + delta;
  if (target >= 0 && target < items.length) showItem(target);
}

function openLightbox(button: HTMLButtonElement) {
  items = Array.from(document.querySelectorAll<HTMLButtonElement>(".essay-figure__zoom, .essay-sheet"));
  showItem(items.indexOf(button));
  lightbox.showModal();
}

for (const button of document.querySelectorAll<HTMLButtonElement>(".essay-figure__zoom, .essay-sheet")) {
  button.addEventListener("click", () => openLightbox(button));
}
previous.addEventListener("click", () => step(-1));
next.addEventListener("click", () => step(1));
lightbox.addEventListener("keydown", (e) => {
  if (e.key === "ArrowLeft") step(-1);
  if (e.key === "ArrowRight") step(1);
});
lightbox.addEventListener("click", (e) => {
  if (e.target === lightbox) lightbox.close();
  else if (e.target === lightboxImage) step(1);
});

/* A highlighted phrase stands for the figure it names: hovering either lights up both,
   and a click on the phrase opens that figure. */
for (const ref of document.querySelectorAll<HTMLButtonElement>(".essay-ref")) {
  const figure = document.querySelector<HTMLElement>(`.essay-figure[data-figure="${ref.dataset.figure}"]`)!;
  const zoom = figure.querySelector<HTMLButtonElement>(".essay-figure__zoom")!;
  const link = (on: boolean) => {
    ref.classList.toggle("is-linked", on);
    figure.classList.toggle("is-linked", on);
  };
  ref.addEventListener("click", () => openLightbox(zoom));
  ref.addEventListener("focus", () => link(true));
  ref.addEventListener("blur", () => link(false));
  for (const element of [ref, figure]) {
    element.addEventListener("mouseenter", () => link(true));
    element.addEventListener("mouseleave", () => link(false));
  }
}

/* Share poster: the maker draws a chosen paragraph, an optional picture and a QR code of
   this page onto a canvas. */
const poster = document.querySelector<HTMLDialogElement>(".poster")!;
const posterParagraphs = poster.querySelector<HTMLSelectElement>(".poster__paragraphs")!;
const posterImages = poster.querySelector<HTMLElement>(".poster__images")!;
const posterCanvas = poster.querySelector<HTMLCanvasElement>(".poster__canvas")!;
const paragraphs = Array.from(document.querySelectorAll(".essay-text > p:not(.essay-strip__hint)"), (p) => p.textContent?.trim() ?? "");
const pictures = Array.from(document.querySelectorAll<HTMLButtonElement>(".essay-figure__zoom, .essay-sheet"), (button) => {
  const img = button.querySelector("img")!;
  return { thumb: img.src, full: button.dataset.full ?? img.src, alt: img.alt };
});
let posterRun = 0;

async function drawPoster() {
  const run = ++posterRun;
  const choice = poster.querySelector<HTMLInputElement>(".poster__images input:checked")!;
  const picture = pictures[Number(choice.value)];
  let image: HTMLImageElement | null = null;
  if (picture) {
    image = new Image();
    image.src = picture.full;
    await image.decode().catch(() => undefined);
    if (!image.naturalWidth) image = null;
  }
  if (run !== posterRun) return;
  const zh = document.documentElement.dataset.lang !== "en";
  const title = document.querySelector(`.essay-page__title [lang="${zh ? "zh-CN" : "en"}"]`)?.textContent ?? "";
  await renderPoster(posterCanvas, { title, paragraph: paragraphs[Number(posterParagraphs.value)], image, url: location.href, zh });
}

paragraphs.forEach((text, i) => posterParagraphs.append(new Option(text.slice(0, 18) + "…", String(i))));
pictures.forEach((picture, i) => {
  const label = document.createElement("label");
  label.className = "poster__choice";
  const input = document.createElement("input");
  input.type = "radio";
  input.name = "poster-picture";
  input.value = String(i);
  const img = new Image();
  img.src = picture.thumb;
  img.alt = picture.alt;
  img.loading = "lazy";
  label.append(input, img);
  posterImages.append(label);
});

document.querySelector<HTMLButtonElement>(".essay-page__share")!.addEventListener("click", async () => {
  poster.showModal();
  await drawPoster();
});
poster.addEventListener("change", () => void drawPoster());
poster.querySelector<HTMLButtonElement>(".poster__close")!.addEventListener("click", () => poster.close());
poster.addEventListener("click", (e) => {
  if (e.target === poster) poster.close();
});
poster.querySelector<HTMLButtonElement>(".poster__download")!.addEventListener("click", () => {
  posterCanvas.toBlob((blob) => {
    if (!blob) return;
    const link = document.createElement("a");
    link.href = URL.createObjectURL(blob);
    link.download = `${document.title.split(" · ")[0]}-poster.png`;
    link.click();
    setTimeout(() => URL.revokeObjectURL(link.href), 1000);
  }, "image/png");
});

mountBackground();
