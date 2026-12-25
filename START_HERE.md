# START HERE — Anno

**Current truth date:** 2026-12-25 (supersedes the 2026-10-03 orientation; product decisions from October that December evidence did not change are retained below)

Anno is a **Catholic-first native iOS devotional + pilgrimage app**. The current v1 is intentionally narrower than much of the historical research and prototype material still preserved in this repository.

## Read in this order

1. `README.md` — product and repository orientation.
2. `ROADMAP.md` — current shipped/active/deferred state.
3. `docs/HANDOFF_2026-10-03.md` — exact pause state and next actions.
4. `docs/EXEMPLAR_SOCAL_LA_VANG_RED_TEAM_SPEC.md` — Orange County exemplar product spec.
5. `docs/APPLE_NATIVE_SACRED_POLISH_ROADMAP.md` — visual/motion system.
6. `docs/APPLE_PILGRIMAGE_MAGIC_ROADMAP.md` — Apple-native pilgrimage capabilities.
7. `docs/NATIVE_BUILD_RUNBOOK.md` — Mac/Xcode/device validation.
8. `docs/audits/2026-12-25-audit.md` — what is actually built vs. left.
9. `docs/audits/2026-12-25-2027-repair-measurement.md` — why the 2027 fixture must not ship as-is, and what repair costs.
10. `docs/audits/2026-12-25-repo-inventory.md` — branches/PRs/issues/worktrees and proposed issue actions.

## Canonical v1 decisions

- Native SwiftUI, iOS-first.
- Today + Calendar + Map are the active core surfaces.
- Orange County / Our Lady of La Vang is the **featured, physically testable pilgrimage exemplar**.
- St. Barbara remains a core stop.
- Five flagship route packs remain available; the SoCal exemplar is featured.
- No account or payment in the tested build. Free + Premium $49.99/year was the October direction and remains **unbuilt** (paywall excluded; StoreKit entitlement code is compiled but unreferenced). Monetization is a pending decision; do not resurrect old monthly/multi-tier plans by default.
- **Vietnamese-first:** new installations start in Vietnamese; English remains the source language. 149/182 readings have distinct Vietnamese; 33 dates fall back to an English notice with a dated Vietnamese alternative. Native Vietnamese Catholic review is **unsigned** (`vi_review_complete: false`) and is the repo's hard gate before TestFlight.
- The shipped collection is **July 3–December 31, 2026 only** (182 readings, five routes), an unsigned release candidate — not TestFlight/App Store. Signing/App Store Connect ownership is unconfirmed (empty `DEVELOPMENT_TEAM`).
- A 365-entry 2027 fixture exists in-repo but is **not bundled** and must not ship as-is: measured against USCCB 2027 ground truth, 151/365 entries need touching (wrong Easter spine: Apr 4 vs. real Mar 28). Decision pending: ship 2026 as dated archive, approve the rescoped repair lane, or pause.
- AR, Watch, Dynamic Island, Vision, NFC, beacon, Image Playground/Genmoji and visionOS work are **Apple-native expansion lanes**, not reasons to destabilize the iPhone v1.
- No mandatory GPS. Manual **I'm Here** always works.
- No XP, leaderboards, or gamified martyrdom.
- Do not embed volatile Mass/confession/tour schedules into durable devotional prose.
- Do not treat archived docs, old 18-route/72-sanctuary catalogs, or old SwiftData plans as current product authority.

## Current active GitHub issues

Ship-blockers / decision: **#24** day-183+ content (decision pending), **#20** LLM-content editorial gate, **#15** KJV provenance sign-off, **#28** La Vang exemplar (field test + Vietnamese review), **#33** physical-device pass remainder, **#10** `repair_vi` English-into-Vietnamese fallback (fix before any regeneration).
Later: **#31** Apple-native pilgrimage magic, **#25** acquisition channel, **#50** 2028 scale decision.
Stale/superseded, proposed update-then-close awaiting Jake's yes: **#38**, **#40**, **#52**, **#18**. Full triage: `docs/audits/2026-12-25-repo-inventory.md`.

## Historical material

Superseded root plans are preserved under:

`docs/archive/legacy-plans/`

They are context, not instructions.
