// Builds the serif webfonts for the essays: subsets of Noto Serif SC Variable that keep
// only the characters the pages actually show, so each stays far below the full 6.5 MB font.
// Run by `pnpm dev` and `pnpm build`; edit essay text and the subsets follow.
import { mkdir, readFile, readdir, writeFile } from "node:fs/promises";
import subsetFont from "subset-font";

const files = "node_modules/@fontsource-variable/noto-serif-sc/files/";
const cjk = await readFile(`${files}noto-serif-sc-chinese-simplified-wght-normal.woff2`);
const latin = await readFile(`${files}noto-serif-sc-latin-wght-normal.woff2`);

const plain = (html) => html.replace(/<[^>]+>/g, "");
const subset = async (source, characters) => {
  const font = await subsetFont(source, characters, { targetFormat: "woff2" });
  return [font, Math.round(font.length / 1024)];
};

const essays = (await readdir("essays")).map((slug) => `essays/${slug}/index.html`);
// Poster text is drawn on a canvas, so it is not in the HTML.
const body = (await Promise.all(essays.map((page) => readFile(page, "utf8")))).map(plain).join("") + "扫码阅读全文Scan to read the full essay";
const home = await readFile("index.html", "utf8");
const titles = [...home.matchAll(/class="essay-link__title">([\s\S]*?)<\/span><\/span>/g)].map((match) => match[1]).join("");

await mkdir("src/assets/fonts", { recursive: true });
for (const [name, text] of [["essay-body", body], ["essay-titles", titles]]) {
  const characters = [...new Set(plain(text))].join("");
  // The Chinese and the Latin glyphs ship in separate source files; the CSS declares both under one family.
  for (const [part, source] of [["", cjk], ["-latin", latin]]) {
    const [font, size] = await subset(source, characters);
    await writeFile(`src/assets/fonts/${name}${part}.woff2`, font);
    console.log(`${name}${part}: ${characters.length} characters asked, ${size} KB`);
  }
}
