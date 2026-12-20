# Backlog

Work to pick from. One line per item: `- [ ] P<n> **Title:** what and why (source)`. Levels P0 to P5 (untagged counts as P3).

## Inbox

- [ ] P1 **Bug: clicking the Spec cell doesn't open the plan** (screenshot sitting 2026-12-20, B7.3): no Lua error, nothing opens. `ns.OpenPlan` (UI.lua) returns silently when `TalentsForeverBook.OpenLink`/`Encode` is missing, and `TF.OpenLink` returns false silently when `TF.Decode` rejects the path; or the click never reaches the hooked cell tip. Check with `/astf log verbose`, then the right-click menu's Open plan; add a chat line for each silent return. Blocks the plan screenshot (patch) Diagnostics in feature/demo-tour (each silent return prints; verbose logs the click); tour step 3 opens the plan without a click, so it tells which half fails.

## Next

- [ ] P1 **First screenshots** #screenshot-retake: 3 shots, waiting for the demo tour: the 2026-12-20 real-UI takes showed real alt names (painting the Name and Guild columns left black blocks) and the click bug stopped the plan shot. Reshoot all three from `/astf demo shots`. They block the Beta (house rule: a feature that shows on screen ships with its first screenshot). (screenshot sweep 2026-12-19; level: none)
  - [ ] Shared setup: only AltStable, AltStableRoster, TalentsForeverBook, Bridge_AltStable_TalentsForever, !BugGrabber and BugSack on; log in on an alt with a Talents Forever plan (marks show only for alts with a plan whose talents Roster has read, at login on that alt); indoors or facing a wall. Real alt names, realms and guilds get painted out of the crops. Afterwards: addons, window positions and Auto Loot back
  - [ ] `docs/screenshots/roster.png`: AltStable with plan marks. Staging: `/alts`, Account Summary tab, mouse off the window. Must show the whole window and at least two different marks (check, question mark, cross) in the Spec column
  - [ ] `docs/screenshots/tooltip.png`: the plan tooltip. Staging: hover the Spec cell of an alt with a question mark or a cross. Must show the window plus the tooltip (plan name, points per tree, spent now, next talent)
  - [ ] `docs/screenshots/plan.png`: the plan in Talents Forever. Staging: click that same Spec cell, leave the Load it / Stop note showing. Must show Talents Forever on that plan, planned talents outlined in gold
- [ ] P2 **Welcome and What's new popups:** once after install or upgrade, with Take the tour (house rule).
- [ ] P2 **Promote workflow:** port AudioFlip's promote.yml and tools/cf-promote.js, so a Beta can become a Release without a rebuild.
- [ ] P2 **Integrations link:** once the first Beta is public, set this bridge's `url` in Integrations' Library.lua to its CurseForge page (Integrations repo).

## Later

- [ ] P3 **TOC category:** `## Category: Character` isn't one of the game's AddOn List categories; switch to Other.

## Done

- [x] P1 **Demo tour:** `/astf demo` with made-up alts and plans, plus its screenshot mode (feature/demo-tour, 2026-12-20).
