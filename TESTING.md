# Release testing checklist

A standing checklist: each unit of work adds its group under 2, so it always holds everything the next release needs tested. Every row starts with an outline id. `auto executed` rows Claude runs; untagged rows are yours, in game. A problem written on a row is a failed test and blocks the release unless you defer it.

**Waiting since the last release** (none yet: the first will be 0.1.0): **3 changes, 18 rows.**

## 1 Automated · 0 / 1

- [x] 1.1 `pipeline.js loop` passes (bracket check, `node tools/test.js`, install, installed copy verified) `auto executed · after each change` [beta] [P1] (sitting 7, 2026-12-20)

## 2 Plan on AltStable's Spec cell (#1, #2) · 0 / 9

- [x] 2.1 After a full game restart, `/astf status` says AltStable, Talents Forever and the Roster are ready or loaded, with no red lines and no Lua errors [beta] [P1] (2026-12-20)
- [x] 2.2 In AltStable's Account Summary, an alt whose talents follow its Talents Forever plan shows a green check after its spec [beta] [P1] (sitting 7, 2026-12-20)
- [x] 2.3 Hovering that Spec cell shows "Talents Forever plan" with the plan's name, points per tree and status under AltStable's own lines [release] [P2] (sitting 7, 2026-12-20)
- [ ] 2.4 Clicking the Spec cell of an alt of your own class opens Talents Forever with that plan outlined in gold next to yours; Stop takes the outline off and your plan is unchanged [backlog] [P3]
- [x] 2.5 Clicking the Spec cell of an alt of another class switches Talents Forever to that class and outlines the plan [release] [P2] (2026-12-22, loads the plan and outlines its talents now)
- [ ] 2.6 Shift-clicking a Spec cell with a plan puts a Talents Forever link in the chat box (don't send it) [backlog] [P3]
- [ ] 2.7 Right-clicking an alt shows "Open plan in Talents Forever" and "Link plan in chat" above Forget, and both work; on an alt with no plan they're greyed out with the reason [backlog] [P3]
- [x] 2.8 An alt with unspent talent points shows a yellow question mark, and its tooltip names the next talent to take [release] [P2] (sitting 7, 2026-12-20)
- [ ] 2.9 `/astf` opens the settings; the chat logging dropdown keeps the choice after `/reload` [backlog] [P3]

## 3 Settings in Esc > Options and Integrations · 0 / 4

- [ ] 3.1 After a full game restart, Esc > Options > AddOns lists "Integration: AltStable + Talents Forever" with the Chat logging dropdown and the status lines; a choice there sticks after `/reload` [backlog] [P3]
- [ ] 3.2 With Integrations installed, `/astf` and `/astf settings` open Integrations on this bridge's tab, showing the same page [backlog] [P3]
- [ ] 3.3 With Integrations disabled, `/astf settings` opens Esc > Options on this bridge's page [backlog] [P3]
- [ ] 3.4 With this bridge disabled but both its addons enabled, Integrations' Recommended tab lists it under Ready to connect [backlog] [P3]

## 4 Demo tour and click messages · 0 / 4

- [x] 4.1 `/astf demo` opens AltStable on Account Summary with four made-up alts (check, question mark, cross, one without a mark), the DEMO label and the tour panel; your own alts are hidden [beta] [P1] (sitting 7, 2026-12-20)
- [ ] 4.2 Step 3 (Next twice, or `/astf demo open`) opens Talents Forever on the first alt's plan, outlined in gold; Load it says it's off in the tour [backlog] [P3]
- [x] 4.3 End tour (or `/reload` mid-tour) brings your own alts back, and AltStable lists no Demo or Sample alt afterwards [beta] [P1] (sitting 7, 2026-12-20)
- [ ] 4.4 Clicking a Spec cell either opens the plan or says in chat why not; with `/astf log verbose` each click prints "Spec cell clicked" [backlog] [P3]

