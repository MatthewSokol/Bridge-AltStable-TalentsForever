# Integration: AltStable + Talents Forever

WoW **Forever** addon (interface 16001). The addon lives in `Bridge_AltStable_TalentsForever/`; `README.md` documents it.

Bridges between two addons are named `Integration: A + B` (TOC title, and the CurseForge name); the folder stays `Bridge_A_B`, since folder names can't hold `:` and renaming the folder would lose saved settings.

Bridges follow the Integrations pattern (`C:\Users\Matt\code\Integrations`, README "For bridge authors"): `## X-Bridge` names the two folders, `## X-Bridge-Command` the slash command, the settings are an Esc > Options page named exactly after the TOC title (registered at PLAYER_LOGIN), and `/astf settings` calls `Integrations.Open(<folder>)` when Integrations is loaded. `tools/test.js` checks it.

## Workflow

Follow the `wow-mod-dev` skill after every edit. Debug: `/astf log verbose`, `/astf status`.

Pipeline: `.devroutine/pipeline.json`, run with the dev-routine skill.

## Rules

- Read the other addons' data and call their own functions only. Never write to `AltStableDB`, `AltStableRosterDB` or `TalentsForeverBookDB`, and never use `AltStable._test`.
- Every hook checks that the function it wraps exists, and `/astf status` says when one is missing.
- No real character, guild or realm names anywhere in the repo.
