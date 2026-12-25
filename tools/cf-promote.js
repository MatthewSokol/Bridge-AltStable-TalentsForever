// Promotes an uploaded CurseForge file to Release: the same file and version, no rebuild. Used by
// .github/workflows/promote.yml:
//   node tools/cf-promote.js --file-id <id> --version <X.Y.Z> [--changelog <md>] [--dry-run]
// Env: CF_API_KEY (a GitHub secret). --dry-run only checks the token and changes nothing.
// --changelog replaces the file's changelog (the release notes with their known issues). It also renames the file:
// a Beta upload is named "... (Beta)", and changing the type alone keeps that name. Ported from AudioFlip.
// CurseForge's upload API: POST /api/projects/<project>/update-file with a multipart "metadata" field.
const fs = require("fs"), path = require("path");
const args = process.argv.slice(2);
const opt = (k) => { const i = args.indexOf(k); return i >= 0 ? args[i + 1] : undefined; };
const fail = (m) => { console.error("cf-promote: " + m); process.exit(1); };
const fileId = Number(opt("--file-id")), dry = args.includes("--dry-run");
const version = (opt("--version") || "").replace(/^v/, "");
if (!Number.isInteger(fileId) || fileId <= 0 || !/^\d+\.\d+\.\d+$/.test(version))
  fail("usage: node tools/cf-promote.js --file-id <id> --version <X.Y.Z> [--changelog <md>] [--dry-run]");
const addon = { folder: "Bridge_AltStable_TalentsForever", title: "Integration: AltStable + Talents Forever" };
const displayName = `${addon.title} ${version}`;
const changelogFile = opt("--changelog");
if (changelogFile && !fs.existsSync(changelogFile)) fail(`no changelog file ${changelogFile}`);
const changelog = changelogFile && fs.readFileSync(changelogFile, "utf8").trim();
const toc = fs.readFileSync(path.join(__dirname, "..", addon.folder, addon.folder + ".toc"), "utf8");
const project = (toc.match(/^## X-Curse-Project-ID:\s*(\d+)/m) || [])[1];
if (!project) fail("the TOC has no ## X-Curse-Project-ID");
const token = process.env.CF_API_KEY;
if (!token) fail("CF_API_KEY is not set (GitHub: Settings > Secrets and variables > Actions > Secrets)");
const API = "https://wow.curseforge.com/api", headers = { "X-Api-Token": token };

(async () => {
  const r = await fetch(API + "/game/version-types", { headers });
  if (!r.ok) fail(`the token doesn't work: ${r.status} ${(await r.text()).slice(0, 300)}`);
  console.log(`Project ${project}, CurseForge file ${fileId}: token OK. Release name: ${displayName}`);
  if (changelog) console.log(`Changelog to send (${changelog.length} characters):\n${changelog}`);
  if (dry) { console.log("Dry run: nothing changed."); return; }
  const update = async (what, fields) => {
    const form = new FormData();
    form.append("metadata", JSON.stringify({ fileID: fileId, ...fields }));
    const u = await fetch(`${API}/projects/${project}/update-file`, { method: "POST", headers, body: form });
    const body = await u.text();
    if (!u.ok) fail(`update-file (${what}): ${u.status} ${body.slice(0, 500)}`);
    console.log(`${what}: ${u.status} ${body.trim().slice(0, 200)}`);
  };
  // Two updates, the type last: with a changelog in the same update, CurseForge answered 200 but kept AudioFlip a Beta.
  if (changelog) {
    await update("changelog", { changelog, changelogType: "markdown" });
    await new Promise((r) => setTimeout(r, 30000));
  }
  await update("type and name", { releaseType: "release", displayName });
  console.log(`Asked CurseForge to make file ${fileId} a Release named "${displayName}". Check it on the site: a 200 isn't proof.`);
})().catch((e) => fail(e.stack || String(e)));
