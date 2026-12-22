# Integration: AltStable + Talents Forever

WoW **Forever** addon (interface 16001). The addon lives in `Bridge_AltStable_TalentsForever/`; `README.md` documents it.

Bridges between two addons are named `Integration: A + B` (TOC title, and the CurseForge name); the folder stays `Bridge_A_B`, since folder names can't hold `:` and renaming the folder would lose saved settings.

Bridges follow the Integrations pattern (`C:\Users\Matt\code\Integrations`, README "For bridge authors"): `## X-Bridge` names the two folders, `## X-Bridge-Command` the slash command, the settings are an Esc > Options page named exactly after the TOC title (registered at PLAYER_LOGIN), and `/astf settings` calls `Integrations.Open(<folder>)` when Integrations is loaded. `tools/test.js` checks it.

## Workflow

Follow the `wow-mod-dev` skill after every edit. Debug: `/astf log verbose`, `/astf status`.

Pipeline: `.devroutine/pipeline.json`, run with the dev-routine skill.

## Rules

- Read the other addons' data and call their own functions only. Never write to `AltStableDB`, `AltStableRosterDB` or `TalentsForeverBookDB`, and never use `AltStable._test`.
  - One exception, the user's choice (2026-12-22): clicking an alt of another class presses Talents Forever's own Load it (`TF.TrialKeep`) when the player's plan for that class has no points, so the alt's plan fills the trees. Talents Forever saves that itself; with points, the bridge never loads over them.
- Every hook checks that the function it wraps exists, and `/astf status` says when one is missing.
- No real character, guild or realm names anywhere in the repo.

## Demo

`/astf demo` (Demo.lua for the made-up alts, Tour.lua for the steps, DemoShots.lua for the dev-only screenshot mode). AltStable has no demo of its own and its window reads AltStableDB directly, so the tour adds four made-up alts to AltStableDB in memory, hides the player's own (IsCharacterHidden), and removes them on End tour, PLAYER_LEAVING_WORLD and PLAYER_LOGOUT, before the game saves (the user chose this over a separate preview window, 2026-12-20). Meanwhile AltStable's "ALTSTABLE" addon messages and live sync are blocked, so no other account gets the made-up alts, and Talents Forever's Load it is refused. The plans are each class's #1 popular build from Talents Forever's own list. Only the alt of the player's own class opens in Talents Forever: another class would make TF.SetClass save a plan.

| Step | Shows | Screenshot |
| --- | --- | --- |
| marks | Account Summary with check, question mark and cross, one alt without a plan | shown in docs/screenshots/tooltip.png |
| tooltip | Hover the question-mark alt's Spec cell: plan, points, free points, next talent | docs/screenshots/tooltip.png |
| open | The own-class alt's plan opened in Talents Forever, outlined in gold | docs/screenshots/plan.png |
| menu | Right-click and shift-click | none |
| done | How to start for real | none |

