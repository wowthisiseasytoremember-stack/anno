# Anno repo inventory — branches, PRs, issues, worktrees (2026-12-25)

**Repo:** wowthisiseasytoremember-stack/anno · **Main:** `569956c` (Dec 13, 2026, "Merge #59: record the Anno source checkpoint and pause point")
**Companion docs:** [2026-12-25 audit](2026-12-25-audit.md) · [2027 repair measurement](2026-12-25-2027-repair-measurement.md)

**Decision still pending (Jake, Dec 25, 2026):** ship Anno 2026 as a dated archive, approve the rescoped 2027 repair lane (pin USCCB ground truth + dry-run diff for approval first), or leave paused. Jake chose "measure first"; no repair, issue closure, or branch deletion has been approved. Everything in the "proposed action" columns below awaits his yes — none of it was executed by the docs PR that added this file.

**Method / caveats:** branch tips verified with `git ls-remote`; tip dates and ahead/behind computed from GitHub API commit lists (ahead = commits before the first ancestor shared with `main`; squash-merged branches therefore show large "ahead" counts even though their content landed — the verdict column, based on PR merge state, is the one to trust). Issues/PRs read via the GitHub API Dec 25, 2026. No repo code was executed locally; the Dec 13 CI-green claim rests on `docs/NATIVE_BUILD_RUNBOOK.md`'s record (see audit caveat).

## Headline counts

- **19 branches** (main + gh-pages + 17 others), **8 tags**, **1 open PR**, **13 open issues** (27 closed issues, 20 closed PRs of which 17 merged, 3 closed unmerged).
- Only **one branch carries an open PR** (#51, the Nov 19 eight-PR 2027-repair plan). Ten branches are pre-squash history of already-merged PRs. The genuinely unique, not-in-main work sits on: the two Dec stale-docs rescue branches (PRs #60/#61, closed unmerged), the privacy-review draft branch (never PR'd, not live), the La Vang critique branch (PR #29, closed unmerged, likely preserved via PR #26), and the #51 plan branch.

## Branches

| Branch | Tip date | Ahead/behind main | PR | What it is | Verdict |
|---|---|---|---|---|---|
| `main` | Dec 13, 2026 | — | — | Unsigned release candidate: 182 readings Jul 3–Dec 31, 2026, five routes, Vietnamese-first | Current truth |
| `gh-pages` | Aug 27, 2026 | orphan (1 commit) | none | Live privacy policy page (GitHub Pages root) | **Keep — it is the live page.** Content is stale vs. shipped behavior (see Privacy below); do not edit without a reviewed replacement |
| `plans/merge-publish-forward-20261119` | Nov 19, 2026 | 1 / 20 | **#51 open** | The eight-PR finish/merge/publish/2027-repair plan document | Unique, decision pending: execute at rescoped measured size, or close. Structure still right; defect estimates understated (see measurement) |
| `analysis/stale-docs-rescue-20261220` | Dec 21, 2026 | 1 / 0 | #60 closed unmerged Dec 23 | Stale docs/decisions extraction from 3 branches (20 docs) | Unique work not in main; closed record-only in consolidation. **At risk if branch deleted** — hold for Jake's verdict |
| `analysis/stale-docs-sanitized-20261223` | Dec 23, 2026 | 1 / 0 | #61 closed unmerged Dec 23 | Sanitized successor to #60 (privacy redactions) | Same as above; supersedes #60's branch as the cleaner copy |
| `recovery/ichabod/20261215/draft/anno-privacy-review-20261214` | Dec 14, 2026 | orphan-based (gh-pages + 1) | none | Draft privacy-policy rewrite: optional arrival location, local progress, search, explicit sharing | **Unique and valuable** — this is the fix for the stale live page, never PR'd or published. Review against shipped behavior before publishing; at risk if deleted |
| `docs/issue-28-la-vang-critique-integration-20261003` | Oct 3, 2026 | 4 / 30 | #29 closed unmerged | La Vang critique preservation + integration plan | Likely superseded: PR #26's branch carries "preserve La Vang critique research packet" commits and merged. Unique-check before any deletion |
| `feat/2027-full-fixture` | Nov 19, 2026 | 9 / 24 | none | First full-year 2027 fixture stack (research + fixture) | Superseded by `feat/2027-full-fixture-v2`, merged as PR #47 (same tip message). Pre-squash history only |
| `recovery/ichabod/20261117/feat/audit-tooling-20261116` | Nov 17, 2026 | 24 / 26 | none | Ichabod recovery snapshot of the audit-tooling branch, one day before it merged | Superseded by PR #39 (merged Nov 18). Preserve until a cleanup verdict |
| `docs/reconcile-20261119` | Nov 19, 2026 | 1 / 22 | #49 merged | Docs reconciliation with shipped coverage | Landed (squash); branch is redundant history |
| `feat/2028-pilot` | Nov 19, 2026 | 1 / 22 | #48 merged | 2028 January pilot, 31 researched days | Landed (squash) |
| `feat/2027-full-fixture-v2` | Nov 19, 2026 | 1 / 23 | #47 merged | Full-year 2027 fixture (365 days) + freshness gate — the fixture the measurement found defective | Landed (squash); content in main, unbundled in the app |
| `feat/2027-h2-research` | Nov 19, 2026 | 8 / 24 | #46 merged | Complete 2027 research corpus, 365 days | Landed (squash) |
| `feat/2027-driver-hardening` | Nov 18, 2026 | 1 / 25 | #45 merged | 2027 batch-driver hardening for Jul–Dec + 2028 | Landed (squash) |
| `feat/audit-tooling-20261116` | Nov 18, 2026 | 33 / 26 | #39 merged | 2026 liturgical audit tooling + 2027 coverage completion | Landed (squash); large ahead count is pre-squash history |
| `feat/july-fortnight-editorial-integrity-20261106` | Nov 7, 2026 | 10 / 27 | #37 merged | July 3–16 devotional corrections + source provenance | Landed (squash) |
| `feat/2026-major-feast-source-integrity-20261106` | Nov 7, 2026 | 17 / 28 | #35 merged | Four major 2026 feasts fixed + bilingual source gate | Landed (squash) |
| `feat/socal-exemplar-editorial-20261106` | Nov 7, 2026 | 15 / 29 | #34 merged | SoCal pilgrimage: all 8 stations audited/improved | Landed (squash) |
| `fix/v1-scope-alignment-20261003` | Oct 3, 2026 | 178 / 30 | #26 merged | The v1 scope reconciliation (narrowed product, SoCal exemplar, Apple-native staging) | Landed (squash of a long history — hence 178); branch preserves pre-squash history |

No branch deletions are proposed in this pass. If cleanup is approved later, the safe order is: merged-PR branches first (content in main), then superseded snapshots after a unique-content check, and never the rescue/privacy/plan branches without an explicit verdict on each.

## Tags (8)

- `v0.0.0-dryrun` (Aug 28, 2026) — the only release-style tag ever cut; points at the StoreKit/Fastlane/release-workflow commit. No GitHub Releases exist. Note the latent bug from the audit: `.github/workflows/ios-release.yml` gates steps with `==` against a tag glob, so dry-run/semver steps would never fire on a real tag.
- Seven `retired-2026-12-21/anno/*` tags preserve the tips of the Dec 14 merged PR branches after those branches were deleted: `fix/anno-native-rc-20261214` (PR #53, restore clean build), `fix/anno-civil-day-20261214` (PR #54, correct local reading), `fix/anno-reader-journey-20261214` (PR #55, offline reader + pilgrimage flow), `fix/anno-package-20261214` (PR #56, icon + unsigned release product), `docs/anno-candidate-20261214` (PR #57, candidate handoff docs), `feat/anno-first-visit-vi-20261214` (PR #58, Vietnamese-first first visit), `docs/anno-source-closeout-20261214` (PR #59, source checkpoint + pause). These are the audit trail for the release-candidate restoration; keep them.

## Pull requests

**Open (1):**
- **#51** (Nov 19, 2026) — "docs(plan): finish/merge/publish/advance execution plan (8 PRs) — audit requested", head `plans/merge-publish-forward-20261119`, 1 commit, 20 behind main. The 2027-repair blueprint. Dec 25 measurement verdict: sequencing and the dry-run-diff approval gate are right; defect estimates badly understate reality (expected 13 misranked Sundays, measured 43/52 wrong; prose regen ~15, measured ~53); publish lane obsolete after the Dec 13 build restoration. Proposed: Jake decides execute-rescoped vs. close; do not merge the plan doc as-is without that decision.

**Recently closed:**
- **#61** (closed unmerged Dec 23) — sanitized stale-docs rescue successor to #60. Branch retained (above).
- **#60** (closed unmerged Dec 23) — stale docs/decisions extraction. Branch retained.
- **#59–#53** (merged Dec 14) — the six-PR run that restored the build and produced the unsigned release candidate (closeout docs, Vietnamese-first, candidate handoff, packaging/icon, reader journey, civil-day fix, native RC). Heads preserved by the retired tags above.
- Earlier merged, branches still present: #49 docs reconcile, #48 2028 pilot, #47 2027 fixture v2, #46 2027 research corpus, #45 driver hardening, #39 audit tooling, #37 July fortnight, #35 major feasts, #34 SoCal exemplar, #26 v1 scope alignment.
- **#29** (closed unmerged Oct 3) — La Vang critique docs; see branch verdict above.

## Open issues (13) — triage and proposed actions

Proposed actions only; nothing below was executed. "Update" means add a comment with the Dec 13/25 evidence; "close with pointer" means close referencing the runbook/audit/measurement.

### Ship-blockers (keep open, update with December evidence)
- **#24** — Day-183+ content plan unspecified (182-day dataset ends Dec 31). The Dec 25 measurement is the answer document; the decision (archive vs. repair vs. pause) is pending. *Proposed: update with measurement link + decision framing; keep open until Jake decides.*
- **#20** — LLM-generated Catholic content, no human editorial gate. A trust decision no data fix touches. *Proposed: keep; needs Jake's editorial-gate standard (named reviewer / parish contact / ship with disclosure).*
- **#15** — KJV-derived code provenance unclear, App Store rejection risk. Audit finding: KJV references survive only in excluded-from-target files plus `docs/FROM_KJV_SPRINT_20260710.md`, not in the shipped app — but nobody recorded that verdict. *Proposed: update with that finding; keep open until the verdict is explicitly recorded/accepted.*
- **#28** — Make the Orange County La Vang pilgrimage the v1 exemplar. Remainder: physical field test + native Vietnamese Catholic review (the repo's hard TestFlight gate, still unsigned). *Proposed: update with Dec state; keep.*
- **#33** — Deferred device/server pass for Apple pilgrimage magic. Simulator journey passed in Dec 13 CI (per runbook); physical-device pass (location states, haptics, deep links, iPad, VoiceOver with Vietnamese) remains. *Proposed: update splitting done vs. remainder; keep.*
- **#10** — `repair_vi` fallback corrupts fields. Real, but misdescribed: measurement read the code and found it copies English into missing Vietnamese slots (the Jan 2–8, 2027 English-in-Vietnamese fingerprint), not Vietnamese into English. Must be fixed before any 2027 regeneration. *Proposed: update with corrected direction; keep as repair-lane prerequisite.*

### Later / expansion (keep, deferred)
- **#31** — Apple-native pilgrimage magic (Dynamic Island, Watch, AR, NFC, keepsakes), staged in `AppleSurfaces/`, not in the shipped target. *Keep deferred until core ships.*
- **#25** — No acquisition channel defined. Product question, not a code blocker. *Keep.*
- **#50** — Decide whether to scale 2028 from January pilot to full year. *Keep; defer until the 2027 decision — pinning 2028 ground truth alongside 2027 is the measurement's bluesky suggestion if repair proceeds.*

### Stale / superseded (propose update-then-close, with Jake's yes)
- **#38** — Nov 18 verification: fixture↔Swift contract broken, native build unverified. Fixed by the Dec 13–14 PR run. *Propose: close with pointer to runbook + audit.*
- **#40** — Nov 18 data-pipeline reconciliation (335 researched days without fixture, 2027 calendar values wrong, VI scope contradictions). Partly overtaken: the 2027 fixture landed Nov 19 and the build was restored Dec 13; the "2027 calendar values are wrong" core is now measured precisely (151/365 entries). *Propose: update with measurement, then close as superseded by the repair-lane decision (#24/#51), or keep as the repair tracker — Jake's call.*
- **#52** — External audit request for the eight-PR plan (same plan as PR #51). The Dec 25 measurement is effectively that audit's verdict: execute with rescoped numbers. *Propose: update with verdict; close once Jake decides execute vs. archive.*
- **#18** — Build reproducibility: XcodeGen-only project, no committed xcodeproj. CI now pins the macOS runner and generates the project; residual risk is minor. *Propose: update with Dec CI evidence; close or downgrade to a note — Jake's call.*

## Worktrees / local clones

- **This VM's workspace:** no Anno clone or worktree exists (only the audit/measurement documents). Audit clones were scratch and are not retained as worktrees.
- **Ichabod / local machines:** invisible from here — this inventory cannot claim no local worktrees exist. Evidence local work was pushed at least twice: the two `recovery/ichabod/*` branches (Nov 17 audit-tooling snapshot; Dec 15 privacy-review draft). The Oct 3 handoff's local-cleanup checklist still applies: a local agent should run read-only `git status --short --branch`, `git worktree list`, `git branch -vv`, and `git log --branches --not --remotes --oneline` before any cleanup, and nothing dirty/unpushed should be deleted until preserved.

## Privacy page staleness (documented, not fixed here)

The live page on `gh-pages` (Aug 27, 2026) describes location/MapKit as a future feature, SwiftData bookmarks, and StoreKit subscriptions. The shipped candidate has optional foreground arrival location, local-defaults progress state, no SwiftData bookmarks in target, and no payment in the tested flow; the runbook itself flags the mismatch, and support-URL ownership is unverified. A draft rewrite exists on `recovery/ichabod/20261215/draft/anno-privacy-review-20261214` but has never been reviewed, PR'd, or published. This docs PR deliberately does **not** touch `gh-pages`; publishing a corrected page needs its own reviewed change.
