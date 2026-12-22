// scripts/shoot.mjs
// Usage: node scripts/shoot.mjs
// Requires: npm i -D playwright && npx playwright install chromium
import { chromium } from "playwright";
import fs from "fs";
import path from "path";

const OUT = path.resolve("screenshots");
fs.mkdirSync(OUT, { recursive: true });

const shots = [
  ["cover", "01-cover.png"],
  ["grid", "02-grid.png"],
  ["drift", "03-drift.png"],
  ["finish", "04-finish.png"],
];

const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 1280, height: 720 }, deviceScaleFactor: 1 });

for (const [mode, file] of shots) {
  const url = "file://" + path.resolve("game/index.html") + "?shot=" + mode;
  await page.goto(url, { waitUntil: "load" });
  await page.waitForTimeout(350);
  const buf = await page.screenshot({ type: "png" });
  // compress until <= 256 KiB
  let out = buf;
  let quality = 1;
  if (out.length > 262144) {
    // convert to JPEG with decreasing quality
    for (let q = 0.92; q >= 0.4; q -= 0.06) {
      const jpg = await page.screenshot({ type: "jpeg", quality: q });
      if (jpg.length <= 262144) { out = jpg; quality = q; break; }
      out = jpg;
    }
  }
  const target = path.join(OUT, file.replace(".png", out === buf ? ".png" : ".jpg"));
  fs.writeFileSync(target, out);
  console.log(target, out.length, "bytes", "quality", quality);
}

await browser.close();
