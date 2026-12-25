# CurseForge audit

Every change made to this project's CurseForge pages through the browser: the plan, the backup, the approvals, what was done and the review. Append only; entries are kept at least 2 weeks (wow-mod-seo `references/curseforge-ui.md` §5).

## 2026-12-20: GitHub social link and source (plan section 16)

- **Plan:** CurseForge update plan page, section 16 "GitHub links" (project 1885633): General → Social Links → Add Socials → Github: https://github.com/MatthewSokol/Bridge-AltStable-TalentsForever; Source → Source Code: GitHub, https://github.com/MatthewSokol/Bridge-AltStable-TalentsForever; Automatic Packaging stays "No automatic packaging". The repo was private; it was made public 2026-12-20 on the user's go-ahead in chat ("Yes, make public"), after a privacy scan of its files, full history, issues, PRs and every committed image (Windows OCR) found no real names, emails, paths or secrets.
- **Approved:** all 15 rows of section 16 ticked and "Proceed with UI driven update" clicked 2026-12-20 17:58 UTC (ticked content matched each row's hash).
- **Backup:** `docs/curseforge-backup/2026-12-20/links.json`: social links and source settings as read at 17:58 UTC, before the change (no social links; source not public).
- **Done (2026-12-20, finished by 18:07 UTC):** sign-in checked first; social link added and General saved ("Changes saved successfully"); source set to GitHub with the repo URL and saved. Read back: social link GitHub (type 13) https://github.com/MatthewSokol/Bridge-AltStable-TalentsForever; source host GitHub, https://github.com/MatthewSokol/Bridge-AltStable-TalentsForever, no automatic packaging.
- **Not done:** nothing.
- **Validation:** pending: the validation page, checked in incognito.

## 2026-12-21: gallery, Beta to Release (project 1885633)
- Plan: https://claude.ai/artifact/AKztPmijBYMZfBAPYGAats, rows 1.1-1.3 (access checked 2026-12-21T02:00Z: signed in, project 1885633, gallery empty)
- Approved: rows 1.1, 1.2 and 1.3 ticked with their shown content (hashes 58b8e033, c49e25f0, 4af4045b) and Proceed clicked at 2026-12-21T02:02:09Z
- Backup: docs/curseforge-backup/2026-12-21/ (gallery empty, both files' names, types and status)
- Done:
  - 1.1 tooltip.png uploaded (attachment 2448171), title and description set, featured; read back from the server: position 1, featured
  - 1.2 plan.png uploaded (attachment 2448172), title and description set; CurseForge marked the new upload featured by default, so Feature Media was switched off to match the approved "Featured: No"; read back: position 2, not featured
  - 1.3 (done about 03:05Z) file 10491435 approved by CurseForge, then promoted on its Edit Project File page: Release Type Beta to Release, display name "Integration: AltStable + Talents Forever 1.0.0" ("(Beta)" dropped), changelog gained a "Not tested in game yet" list of the 11 unticked release rows (2.4-2.7, 2.9, 3.1-3.4, 4.2, 4.4). Backup first: docs/curseforge-backup/2026-12-21/file-10491435-before-promote.md. Read back from the server after a reload: releaseType 1 (Release), status 4 (Approved), the new name, and the changelog rendered as headings and lists. GitHub release v1.0.0 changed from pre-release to full release (latest)
- Validation: https://claude.ai/artifact/SNGY5aW9RTVeykwkeFDFzs (1.1.a, 1.2.a and the 1.3 rows proved from the server pre-ticked; the public gallery was still empty at 02:05Z)

## 2026-12-22: relations (project 1885633)
- Plan: https://claude.ai/artifact/T36c69997qn5MXXtNxk3eb, rows 1.1-1.4 (default relations) and 2.1-2.3 (file 10491435). The user pointed out the missing relations in chat (2026-12-21): the bridge needs AltStable and Talents Forever, and Integrations is optional
- Approved: all 7 rows ticked with their shown content (hashes ed95dabb, 2f1d5cb8, c49e687a, a102427b, 565165bf, 47415bf0, 2a74ff3c) and Proceed clicked at 2026-12-22T04:11:37Z
- Backup: docs/curseforge-backup/2026-12-21/relations-before.md (no default relations, no relations on file 10491435); rechecked empty and signed in right before the change
- Done:
  - 1.1-1.4 Default Relations: AltStable (1708797) Required, Talents Forever (1700435) Required, Integrations (1885182) Optional, LagLens (1888231) Optional; each found by project id, saved, read back after a reload
  - 2.1-2.3 file 10491435: AltStable Required, Talents Forever Required, Integrations Optional added and submitted ("Project file updated successfully"). The changelog editor had opened in Markdown mode, so it was switched to WYSIWYG before the save; its HTML was compared before and after the save and is unchanged
  - Surprise, stopped: read back after a reload, file 10491435 also lists LagLens (Optional Dependency), which was not added by hand: CurseForge seems to merge the default relations into a file when it is saved. The plan said 1.0.0 should not list LagLens. Not removed: waiting for the user
  - Follow-up, approved in chat ("Yes, remove it", 2026-12-22): LagLens removed from file 10491435 (the row's X shows only on hover, at a wide window), submitted ("Project file updated successfully"), read back after a reload: AltStable Required, Talents Forever Required, Integrations Optional; the changelog HTML unchanged. Lesson: saving a file merges the project's default relations into it, so set default relations last, or check each file's list after a save
- Validation: https://claude.ai/artifact/SNGY5aW9RTVeykwkeFDFzs (rows 2.x)

## 2026-12-25: 1.0.2 promoted to Release (project 1885633, file 10537890)

- Approved in chat: "Promote now", asked as "Promote 1.0.2 to Release now, with the 10 untested rows listed as known issues?"
- Done through the upload API (promote.yml, run 51866020357), not the author UI: changelog with "Not tested in game yet" first, then type Release and the name without "(Beta)".
- Before: Beta, "... 1.0.2 (Beta)", the same changelog without the known issues (the v1.0.2 tag's CHANGELOG entry).
- Read back on the author site: Release, the new name, the known issues in the changelog, relations unchanged (AltStable and Talents Forever Required; Integrations and LagLens Optional).
