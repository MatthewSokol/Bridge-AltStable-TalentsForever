# CurseForge setup for Integration: AltStable + Talents Forever

## 1 Create the project (your account)

Created 2026-12-18, Project ID **1885633**. (CurseForge > Create Project > World of Warcraft > Addon.) It is in the TOC as `## X-Curse-Project-ID`, and goes in Integrations' library (`url` in its `Library.lua`) once the first Beta is published, so its Get buttons link here: until then the page isn't public, and `url = nil` makes the button say so. The project can stay unpublished until the first Beta.

| Field | Value |
| --- | --- |
| 1.1 Name | Integration: AltStable + Talents Forever |
| 1.2 Slug | integration-altstable-talents-forever (free: checked 2026-12-18) |
| 1.3 Summary | Shows each alt's Talents Forever plan in AltStable: on plan or not, the next talent, and a click to open the plan. |
| 1.4 Game version / flavor | WoW Forever (1.60.1, interface 16001) |
| 1.5 Primary category | Miscellaneous |
| 1.6 Other categories | Tooltip |
| 1.7 License | MIT |
| 1.8 Description | Paste `README.md` from the title down |
| 1.9 Logo | `docs/icon.png` (400x400), made from the prompt in section 3 |
| 1.10 Relations | Required dependencies: AltStable, Talents Forever. Optional: Integrations |

## 2 Why this name

- 2.1 **"Integration:" is the family name.** Every bridge starts with it, so the series reads as one set next to the Integrations hub, and a CurseForge search for "integration" lists them together. "Bridge" alone collides with an existing Forever addon called Bridge.
- 2.2 **Both addon names, spelled as their own pages spell them.** Players search for the addons they already have ("altstable talents"), and CurseForge's Relevancy sort favours words in the name. 40 characters, inside the 40 the listing guide aims for.
- 2.3 **" + " instead of "<>".** CurseForge strips angle brackets from slugs and may sanitize them in names, and "AltStable<>Talents" is one search token where "AltStable + Talents" is two. The in-game title in the AddOns list is the same.

## 3 Logo prompt for ChatGPT

Same badge as the Integrations icon, so the family matches. Send the Integrations icon (`docs/icon.png` in the Integrations repo) along with the prompt as the style reference.

```
Create a square game-addon icon for a World of Warcraft addon called "Integration: AltStable + Talents Forever". It connects an alt-tracking addon (a stable of your characters) with a talent-planning addon (a book of talent plans). Attached is the icon of its parent addon, Integrations: match its badge, rim, lighting and painting style exactly, so the two look like one family.

Subject: on the left, a horseshoe in warm gold; on the right, a small open spellbook in cool sky blue with three glowing talent nodes on its page, connected by short lines like a talent tree. Between them, a small gold-and-blue chain link (the Integrations motif) joins the two.
Style: World of Warcraft UI icon art. Painterly but clean, slightly embossed metal and leather, soft rim light, in the spirit of Blizzard's ability and item icons without copying any real one, and without copying either addon's own logo.
Composition: centered, bold silhouettes, fills about 80% of the frame. It must stay readable at 16x16 pixels, so no fine detail, no text, no letters, no logos.
Background: a dark charcoal-brown round badge with a thin bronze rim, on a fully transparent background.
Output: 1024x1024 PNG with an alpha channel, square, no drop shadow outside the badge.
```

Done 2026-12-18: `docs/icon-source.png` (the original), `docs/icon.png` (400x400, the CurseForge logo) and `Icon.tga` (64x64, the TOC's `IconTexture`, shown in the AddOns list).

## 4 Screenshots

Three images, each with its caption as the CurseForge image title. **Every alt name must be hidden:** AltStable lists your characters by name, so these come from a demo tour with made-up alts (section 5.2), or get blurred before they're committed.

| Id | Shot | Caption |
| --- | --- | --- |
| 4.1 | AltStable's roster, several alts, the Spec column showing a check, a question mark and a cross | See at a glance which alts follow their talent plan. |
| 4.2 | The Spec cell's tooltip: plan name, points per tree, spent now, next talent | The plan, the points spent and the next talent to take. |
| 4.3 | Talents Forever open on an alt's plan, outlined on the trees | Click an alt's spec to open its plan in Talents Forever. |

## 5 Later

- 5.1 A demo tour (`/astf demo`) with made-up alts, plus its shots mode, is needed for the screenshots and by the house rules; the bridge has none yet.
- 5.2 `## Category: Character` isn't one of Blizzard's AddOn List categories; "Other" is the closest real one.
