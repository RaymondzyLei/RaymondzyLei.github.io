import QRCode from "qrcode";

export type Poster = {
  title: string;
  paragraph: string;
  image: HTMLImageElement | null;
  url: string;
  zh: boolean;
};

const WIDTH = 1080;
const PAD = 80;
const MIN_HEIGHT = 1440;
const QR_CARD = 220;
const SANS = '"Geist Variable", "Noto Sans SC Variable", system-ui, sans-serif';
const SERIF = '"Essay Serif", "Noto Serif SC", "Noto Serif CJK SC", "Source Han Serif SC", "Songti SC", serif';
const CLOSERS = "，。、；：！？）》」』”’,.;:!?)]}";

type Ctx = CanvasRenderingContext2D;

/* Breaks between any two CJK characters, inside Latin words only at spaces, and never
   before closing punctuation. */
function wrap(ctx: Ctx, font: string, text: string, width: number): string[] {
  ctx.font = font;
  const lines: string[] = [];
  let line = "";
  for (const token of text.match(/[A-Za-z0-9]+(?:[.'’%-][A-Za-z0-9]+)*|\s+|./gu) ?? []) {
    if (line && ctx.measureText(line + token).width > width && !CLOSERS.includes(token)) {
      lines.push(line.trimEnd());
      line = token.trimStart();
    } else {
      line += token;
    }
  }
  if (line.trim()) lines.push(line.trimEnd());
  return lines;
}

function drawLines(ctx: Ctx, lines: string[], x: number, y: number, leading: number): number {
  ctx.textBaseline = "top";
  lines.forEach((text, i) => ctx.fillText(text, x, y + i * leading));
  return y + lines.length * leading;
}

/* A share card in the site's own colours: a paragraph in the serif face, an optional
   picture, and a QR code of the essay. The height grows with the text; the width is fixed. */
export async function renderPoster(canvas: HTMLCanvasElement, poster: Poster): Promise<void> {
  await document.fonts.ready;
  const content = WIDTH - PAD * 2;
  const ctx = canvas.getContext("2d")!;

  const titleFont = `600 64px ${SERIF}`;
  const titleLines = wrap(ctx, titleFont, poster.title, content);
  const length = Array.from(poster.paragraph).length;
  const quoteSize = length > 240 ? 32 : length > 150 ? 36 : 40;
  const quoteLeading = Math.round(quoteSize * 1.8);
  const quoteFont = `400 ${quoteSize}px ${SERIF}`;
  const quoteLines = wrap(ctx, quoteFont, poster.paragraph, content);

  let imageWidth = 0;
  let imageHeight = 0;
  if (poster.image) {
    const scale = Math.min(content / poster.image.naturalWidth, 560 / poster.image.naturalHeight);
    imageWidth = Math.round(poster.image.naturalWidth * scale);
    imageHeight = Math.round(poster.image.naturalHeight * scale);
  }

  const height = Math.max(
    MIN_HEIGHT,
    PAD + 36 + 56 + titleLines.length * 80 + 56 + 6 + 48 + quoteLines.length * quoteLeading +
      (poster.image ? 56 + imageHeight + 32 : 0) + 80 + QR_CARD + PAD,
  );
  canvas.width = WIDTH;
  canvas.height = height;

  /* Paper: the site's light background with its dot grid. */
  ctx.fillStyle = "#f7f8fa";
  ctx.fillRect(0, 0, WIDTH, height);
  ctx.fillStyle = "rgba(17, 20, 24, 0.09)";
  for (let y = 24; y < height; y += 32) {
    for (let x = 24; x < WIDTH; x += 32) {
      ctx.beginPath();
      ctx.arc(x, y, 1.6, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  let y = PAD;
  ctx.textBaseline = "top";
  ctx.fillStyle = "#111418";
  ctx.font = `600 28px ${SANS}`;
  ctx.fillText("Raymond Lei", PAD, y);
  const brand = ctx.measureText("Raymond Lei").width;
  ctx.fillStyle = "#5c6370";
  ctx.font = `400 28px ${SANS}`;
  ctx.fillText(poster.zh ? " · 随笔" : " · Essays", PAD + brand, y);
  y += 36 + 56;

  ctx.fillStyle = "#111418";
  ctx.font = titleFont;
  y = drawLines(ctx, titleLines, PAD, y, 80) + 56;

  ctx.fillStyle = "#1d3a8a";
  ctx.fillRect(PAD, y, 56, 6);
  y += 6 + 48;

  ctx.fillStyle = "#111418";
  ctx.font = quoteFont;
  y = drawLines(ctx, quoteLines, PAD, y, quoteLeading);

  if (poster.image) {
    y += 56;
    const x = Math.round((WIDTH - imageWidth) / 2);
    ctx.fillStyle = "#ffffff";
    ctx.strokeStyle = "#dce0e7";
    ctx.beginPath();
    ctx.roundRect(x - 16, y - 16, imageWidth + 32, imageHeight + 32, 20);
    ctx.fill();
    ctx.stroke();
    ctx.save();
    ctx.beginPath();
    ctx.roundRect(x, y, imageWidth, imageHeight, 12);
    ctx.clip();
    ctx.drawImage(poster.image, x, y, imageWidth, imageHeight);
    ctx.restore();
    y += imageHeight + 32;
  }

  const qr = document.createElement("canvas");
  await QRCode.toCanvas(qr, poster.url, {
    margin: 0,
    width: 328,
    errorCorrectionLevel: "M",
    color: { dark: "#1d3a8a", light: "#ffffff" },
  });
  const qrX = WIDTH - PAD - QR_CARD;
  const qrY = height - PAD - QR_CARD;
  ctx.fillStyle = "#ffffff";
  ctx.strokeStyle = "#dce0e7";
  ctx.beginPath();
  ctx.roundRect(qrX, qrY, QR_CARD, QR_CARD, 16);
  ctx.fill();
  ctx.stroke();
  ctx.drawImage(qr, qrX + 28, qrY + 28, 164, 164);

  ctx.textBaseline = "top";
  ctx.fillStyle = "#111418";
  ctx.font = `600 32px ${SANS}`;
  ctx.fillText(poster.zh ? "扫码阅读全文" : "Scan to read the full essay", PAD, qrY + 44);
  ctx.fillStyle = "#5c6370";
  ctx.font = `400 26px ${SANS}`;
  ctx.fillText(poster.url.replace(/^https?:\/\//, ""), PAD, qrY + 100);
}
