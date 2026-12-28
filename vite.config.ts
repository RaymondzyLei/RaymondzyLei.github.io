import { readdirSync, readFileSync } from "node:fs";
import { resolve } from "node:path";
import { defineConfig, type Plugin } from "vite";

const root = process.cwd();

/* <!--@include path--> pulls a shared partial into a page. {{base}} keeps the partial's
   links on the page for the home page and pointing back home from every other page. */
const includes: Plugin = {
  name: "site:includes",
  transformIndexHtml(html, ctx) {
    const base = ctx.path.replace(/^\.?\//, "") === "index.html" ? "" : "/";
    return html
      .replace(/^[ \t]*<!--@include (\S+?)\s*-->[ \t]*\n/gm, (_, file: string) => readFileSync(resolve(root, file), "utf8"))
      .replaceAll("{{base}}", base);
  },
};

/* Every essays/<slug>/index.html is a page of its own. */
const essays = readdirSync(resolve(root, "essays"), { withFileTypes: true })
  .filter((entry) => entry.isDirectory())
  .map((entry) => [entry.name, resolve(root, "essays", entry.name, "index.html")] as const);

export default defineConfig({
  plugins: [includes],
  build: {
    rollupOptions: {
      input: Object.fromEntries([["home", resolve(root, "index.html")], ...essays]),
    },
  },
});
