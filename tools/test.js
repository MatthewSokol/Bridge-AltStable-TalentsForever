// Repo tests (pipeline stage "test"), runnable without the game or a Lua interpreter:
//   1. every file the TOC lists exists, and every .lua file is listed;
//   2. the bridge never writes the other addons' saved data or uses AltStable's test hooks;
//   3. the demo tour's made-up alts stay in memory and screenshot mode stays out of the release.
const fs = require("fs");
const path = require("path");

const dir = path.join(__dirname, "..", "Bridge_AltStable_TalentsForever");
let failed = 0;
const test = (name, fn) => {
  try { fn(); console.log("  ok   " + name); } catch (e) { failed++; console.log("  FAIL " + name + ": " + e.message); }
};

const toc = fs.readFileSync(path.join(dir, "Bridge_AltStable_TalentsForever.toc"), "utf8");
const listed = toc.split(/\r?\n/).map((l) => l.trim()).filter((l) => l && !l.startsWith("#"));
const lua = fs.readdirSync(dir).filter((f) => f.endsWith(".lua"));

test("TOC lists only files that exist", () => {
  for (const f of listed) if (!fs.existsSync(path.join(dir, f))) throw new Error(f + " is missing");
});
test("every .lua file is in the TOC", () => {
  for (const f of lua) if (!listed.includes(f)) throw new Error(f + " is not listed");
});
test("no writes to other addons' data, no test hooks (outside the tour)", () => {
  const bad = /(AltStableDB|AltStableRosterDB|TalentsForeverBookDB)\b[^\n=]*[^=~<>]=[^=]|AltStable\._test/;
  for (const f of lua.filter((f) => f !== "Demo.lua")) { // Demo.lua: its own test below
    fs.readFileSync(path.join(dir, f), "utf8").split(/\r?\n/).forEach((line, i) => {
      if (!line.trim().startsWith("--") && bad.test(line)) throw new Error(`${f}:${i + 1}: ${line.trim()}`);
    });
  }
});

test("the tour writes AltStableDB only for its made-up alts, and takes them out before a save", () => {
  const demo = fs.readFileSync(path.join(dir, "Demo.lua"), "utf8");
  if (/AltStableRosterDB|TalentsForeverBookDB|AltStable\._test/.test(demo)) throw new Error("Demo.lua touches other saved data");
  const writes = demo.split(/\r?\n/).filter((l) => !l.trim().startsWith("--") && /AltStableDB\[[^\]]+\]\s*=[^=]/.test(l));
  const ok = [/AltStableDB\[a\.guid\] = a\.rec/, /AltStableDB\[guid\] = nil/];
  for (const l of writes) if (!ok.some((r) => r.test(l))) throw new Error("unexpected write: " + l.trim());
  if (!/for guid in pairs\(ns\.demo\.byGuid\)/.test(demo)) throw new Error("DemoDataOff doesn't remove the made-up alts");
  for (const e of ["PLAYER_LEAVING_WORLD", "PLAYER_LOGOUT"]) if (!demo.includes('RegisterEvent("' + e + '")')) throw new Error("no cleanup on " + e);
});
test("screenshot mode is dev only", () => {
  if (!/#@do-not-package@\r?\nDemoShots\.lua\r?\n#@end-do-not-package@/.test(toc)) throw new Error("DemoShots.lua isn't in a do-not-package block");
  const pkg = fs.readFileSync(path.join(__dirname, "..", "package.ps1"), "utf8");
  if (!pkg.includes('$devOnly = @("DemoShots.lua")')) throw new Error("package.ps1 doesn't leave DemoShots.lua out");
});

test("follows the Integrations bridge pattern", () => {
  const field = (k) => (toc.match(new RegExp("^## " + k + ": *(.+?)\\s*$", "m")) || [])[1];
  const title = field("Title");
  if (!/^Integration: .+ \+ .+$/.test(title || "")) throw new Error("Title isn't Integration: A + B");
  const bridged = (field("X-Bridge") || "").split(/\s*,\s*/).filter(Boolean);
  const deps = (field("Dependencies") || "").split(/\s*,\s*/).filter(Boolean);
  if (bridged.length !== 2 || bridged.some((f) => !deps.includes(f))) throw new Error("X-Bridge must name the two Dependencies");
  if (!/^\/\w+$/.test(field("X-Bridge-Command") || "")) throw new Error("X-Bridge-Command is missing");
  const core = fs.readFileSync(path.join(dir, "Core.lua"), "utf8");
  if (!core.includes('local TITLE = "' + title + '"')) throw new Error("the Options page isn't named after the Title");
  if (!/RegisterCanvasLayoutCategory\(f, TITLE\)/.test(core)) throw new Error("no Options page registered");
  if (!core.includes("Integrations.Open(ADDON_NAME)")) throw new Error("settings don't open the Integrations tab");
});

console.log(failed ? `${failed} failed` : "all passed");
process.exit(failed ? 1 : 0);
