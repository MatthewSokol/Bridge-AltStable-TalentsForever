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
