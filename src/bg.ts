const STEP = 28;
const RADIUS = 160;

/* A fixed dot grid. Dots near the pointer swell and take the accent colour. */
export function mountBackground() {
  const canvas = document.createElement("canvas");
  canvas.className = "bg";
  canvas.setAttribute("aria-hidden", "true");
  document.body.prepend(canvas);

  const ctx = canvas.getContext("2d");
  if (!ctx) return;

  const css = getComputedStyle(document.documentElement);
  const ink = css.getPropertyValue("--ink").trim();
  const accent = css.getPropertyValue("--accent").trim();

  let w = 0;
  let h = 0;
  const pointer = { x: -9999, y: -9999, k: 0, goal: 0 };
  let frame = 0;

  function draw() {
    ctx!.clearRect(0, 0, w, h);
    ctx!.globalAlpha = 0.2;
    ctx!.fillStyle = ink;
    ctx!.beginPath();
    for (let y = STEP / 2; y < h; y += STEP) {
      for (let x = STEP / 2; x < w; x += STEP) {
        ctx!.moveTo(x + 1.2, y);
        ctx!.arc(x, y, 1.2, 0, Math.PI * 2);
      }
    }
    ctx!.fill();
    if (pointer.k <= 0.01) return;

    ctx!.fillStyle = accent;
    const { x: fx, y: fy, k } = pointer;
    const x0 = Math.max(STEP / 2, Math.floor((fx - RADIUS) / STEP) * STEP + STEP / 2);
    const y0 = Math.max(STEP / 2, Math.floor((fy - RADIUS) / STEP) * STEP + STEP / 2);
    for (let y = y0; y < Math.min(h, fy + RADIUS); y += STEP) {
      for (let x = x0; x < Math.min(w, fx + RADIUS); x += STEP) {
        const d = Math.hypot(x - fx, y - fy);
        if (d >= RADIUS) continue;
        const t = (1 - d / RADIUS) ** 2 * k;
        ctx!.globalAlpha = t * 0.55;
        ctx!.beginPath();
        ctx!.arc(x, y, 1.2 + t * 1.6, 0, Math.PI * 2);
        ctx!.fill();
      }
    }
  }

  function tick() {
    pointer.k += (pointer.goal - pointer.k) * 0.12;
    if (Math.abs(pointer.goal - pointer.k) < 0.01) pointer.k = pointer.goal;
    draw();
    frame = pointer.k === pointer.goal ? 0 : requestAnimationFrame(tick);
  }

  function wake() {
    if (!frame) frame = requestAnimationFrame(tick);
  }

  function resize() {
    const dpr = window.devicePixelRatio || 1;
    w = window.innerWidth;
    h = window.innerHeight;
    canvas.width = Math.round(w * dpr);
    canvas.height = Math.round(h * dpr);
    ctx!.setTransform(dpr, 0, 0, dpr, 0, 0);
    draw();
  }

  window.addEventListener("resize", resize);
  resize();

  if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) return;

  window.addEventListener("pointermove", (e) => {
    if (e.pointerType === "touch") return;
    pointer.x = e.clientX;
    pointer.y = e.clientY;
    pointer.goal = 1;
    wake();
  });
  document.documentElement.addEventListener("pointerleave", () => {
    pointer.goal = 0;
    wake();
  });
}
