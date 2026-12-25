# Changelog

## [Unreleased]

## [1.0.2] - 2026-12-23

### Added
- **Back to your own plan:** after the bridge opens an alt's plan in Talents Forever, closing its window shows your own class and plan again, and a **Back to mine** button in its title bar does the same without closing it.
- **LagLens reports:** with LagLens installed, `/laglens` shows the time the bridge spends marking AltStable's Spec cells (the game counts it as AltStable's), how many rows it marked, and its slowest row of the last 30 to 60 seconds. Nothing changes without LagLens.

### Not tested in game yet
- Clicking an alt of your own class, then Stop: the outline goes and your plan is unchanged
- Shift-click links the plan in chat
- The right-click menu entries
- The chat logging dropdown keeps your choice after /reload
- The settings page in Esc > Options and in the Integrations tab, and Integrations recommending the bridge
- Load it says it's off in the tour
- Verbose logging prints each click

## [1.0.1] - 2026-12-22

### Fixed
- **An alt of another class opened an empty page:** clicking its Spec cell showed your own, usually empty, plan for that class with the alt's plan only as outlines. Now the alt's plan fills the trees (loaded as your plan for that class, which had no points). Its current talents are outlined over the plan, and Talents Forever counts the points they share. If you have your own plan for that class, the plan's outlines stay and chat says why.

## [1.0.0] - 2026-12-21

### Added
- **Demo tour:** `/astf demo` shows the bridge on four made-up alts in AltStable's own window: the plan marks, the tooltip, the plan opened in Talents Forever and the menu. Your alts come back when it ends, and nothing is saved.

### Fixed
- **A Spec cell click that opens nothing now says why** in chat (no plan, Talents Forever not ready, or a plan it couldn't read).

## [0.1.0] - 2026-12-19

### Changed
- **New name:** the bridge is now called "Integration: AltStable + Talents Forever" in the AddOns list and Esc > Options, the same name it uses on CurseForge. Settings are kept.
- **Settings in Esc > Options and Integrations:** the settings are now a page in Esc > Options > AddOns instead of a separate window. With the Integrations hub installed, `/astf` opens this bridge's tab there, and Integrations can recommend the bridge to players who have the two addons it connects.

### Added
- **Icon:** the bridge has its own icon in the AddOns list, a horseshoe chained to a talent book.
- **Plan status in AltStable:** a check, question mark or cross on each alt's Spec cell says whether its talents follow its Talents Forever plan, have points to spend, or went off plan.
- **Plan tooltip:** the Spec cell's tooltip shows the plan's name, its points per tree, free points and the next talent to take.
- **Open or link a plan:** click the Spec cell to open that alt's plan in Talents Forever, shift-click to link it in chat; the same two are in AltStable's right-click menu.

