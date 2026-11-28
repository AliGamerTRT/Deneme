import chromium from "@sparticuz/chromium";
import puppeteer from "puppeteer-core";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
const ROOT = path.dirname(fileURLToPath(import.meta.url));
const args = process.argv.slice(2);
function arg(name, def){ const i=args.indexOf("--"+name); return i>=0? args[i+1] : def; }
const FPS = parseFloat(arg("fps","30"));
const OUT = arg("out","frames");
const TIMES = arg("times", null);
const FROM = parseFloat(arg("from","0"));
const TO = arg("to", null);
chromium.setGraphicsMode = false;
const systemChrome = process.env.CHROME_PATH || null;
const exe = systemChrome || await chromium.executablePath();
const libs = path.join(ROOT,"work/chromelibs/lib");
const browser = await puppeteer.launch({
  args: [...chromium.args, "--no-sandbox","--disable-gpu","--force-color-profile=srgb","--hide-scrollbars","--window-size=1080,1920"],
  executablePath: exe, headless: "shell",
  env: systemChrome ? {...process.env} : {...process.env, LD_LIBRARY_PATH: libs}
});
const page = await browser.newPage();
await page.setViewport({width:1080, height:1920, deviceScaleFactor:1});
await page.goto("file://"+path.join(ROOT,"index.html")+"?capture=1", {waitUntil:"load"});
await page.evaluate(async()=>{
  await Promise.all([
    document.fonts.load('100px Anton'), document.fonts.load('500 20px Oswald'),
    document.fonts.load('600 20px Oswald'), document.fonts.load('20px Archivo'),
    document.fonts.load('600 20px Archivo')
  ]);
  await document.fonts.ready;
});
await page.waitForFunction("window.__ready===true");
await new Promise(r=>setTimeout(r,600));
fs.mkdirSync(OUT,{recursive:true});
let jobs=[];
if(TIMES){ jobs = TIMES.split(",").map(Number).map((t,i)=>({t, name:`t${String(t).replace(".","_")}.png`})); }
else {
  const dur = 63.87;
  const last = TO!==null? Math.round(parseFloat(TO)*FPS) : Math.floor(dur*FPS);
  const first = Math.round(FROM*FPS);
  for(let f=first; f<=last; f++) jobs.push({t:f/FPS, name:`f${String(f).padStart(5,"0")}.png`, f});
}
const t0=Date.now();
for(let i=0;i<jobs.length;i++){
  const j=jobs[i];
  await page.evaluate((t)=>window.seek(t), j.t);
  await page.screenshot({path: path.join(OUT,j.name), type:"png"});
  if(i%60===0 || i===jobs.length-1) console.log(`[${i+1}/${jobs.length}] t=${j.t.toFixed(2)} ${(Date.now()-t0)/1000}s`);
}
await browser.close();
console.log("DONE", jobs.length, "frames in", (Date.now()-t0)/1000, "s ->", OUT);
