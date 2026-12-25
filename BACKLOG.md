# Backlog

Work to pick from. One line per item: `- [ ] P<n> **Title:** what and why (source)`. Levels P0 to P5 (untagged counts as P3).

## Inbox


## Next

- [ ] P2 **Welcome and What's new popups:** once after install or upgrade, with Take the tour (house rule).
- [ ] P2 **Integrations link:** once the first Beta is public, set this bridge's `url` in Integrations' Library.lua to its CurseForge page (Integrations repo).

## Later

- [ ] P3 **Back to mine button style:** it uses the game's standard red button, which doesn't match Talents Forever's own art; restyle it to look like Talents Forever's title-bar buttons (user, 2026-12-22: "looks ok and is functional").
- [ ] P3 **TOC category:** `## Category: Character` isn't one of the game's AddOn List categories; switch to Other.

## Done

- [x] P2 **Ship the LagLens reports as 1.0.2:** PR #8. Played 2026-12-22 (no Lua errors, `/laglens api` lists the bridge) and merged. Shipped as the 1.0.2 Beta with Back to mine (2026-12-23); the Beta deadline is 2026-12-30. After a few days, if LagLens shows no performance problems from the bridge (no snapshots triggered by it or listing it in cpu.top, a low ownMaxMs in its watchLog, no Lua errors), promote it to Release without asking (LagLens session, 2026-12-21). Promoted to Release 2026-12-25 on the user's go-ahead.
- [x] P2 **Promote workflow:** port AudioFlip's promote.yml and tools/cf-promote.js, so a Beta can become a Release without a rebuild. Done in PR #11; promoted 1.0.2 with it (2026-12-25).
- [x] P1 **Back to mine screenshot:** the first screenshot of the Back to mine button in Talents Forever's title bar (PR #10), needed before 1.0.2 ships as a Beta (house rule: a feature on screen needs its screenshot). Taken 2026-12-22: `docs/screenshots/back-to-mine.png`.
- [x] P1 **Click on an alt of another class opens an empty page:** in 1.0.0, clicking the Spec cell of an alt of another class switches Talents Forever to that class with your own (usually empty) plan for it, and shows the alt's plan only as gold outlines, so it reads as an empty spec page, with neither the alt's plan nor its current spec (user, 2026-12-22; screenshot pending). TESTING 2.5. Fixed in PR #9: the plan loads when your plan for that class is empty, with its current talents outlined (2026-12-22).
- [x] P1 **Bug: clicking the Spec cell doesn't open the plan:** the click is hooked before anything that can fail, and Talents Forever's hidden listener errors reach chat; confirmed opening in game (sitting 7, 2026-12-20).
- [x] P1 **First screenshots:** `docs/screenshots/tooltip.png` (the tour's roster with all three marks and the plan tooltip, so it covers roster.png too) and `docs/screenshots/plan.png`, from `/astf demo` (sitting 7, 2026-12-20).
- [x] P1 **Demo tour:** `/astf demo` with made-up alts and plans, plus its screenshot mode (feature/demo-tour, 2026-12-20).
