# Anno: unsigned 2026 collection

**Paused · December 14, 2026.** [Main at `66872b8`](https://github.com/wowthisiseasytoremember-stack/anno/commit/66872b8fca2a0012e69c0ad61f039e6a5eaeb460) is the accepted **unsigned source candidate**, not a TestFlight build. No further design or feature work is underway. Visual polish is parked until explicitly resumed. [Proposal #51](https://github.com/wowthisiseasytoremember-stack/anno/pull/51) is not part of this handoff.

The app bundles 182 offline readings (July 3 through December 31, 2026), five pilgrimage routes and 27 stops. Each reading has at least two distinct source URLs (385 references total); this does not establish accuracy or live availability. The later research fixtures are not in the app. No prayers or reading data changed in this pass.

## Try the candidate

From the repository root on a Mac with Xcode and XcodeGen, use a clean checkout of `main` or the pinned source commit above:

~~~sh
cd Anno
xcodegen generate
open Anno.xcodeproj
~~~

Choose the Anno scheme and a fresh iPhone simulator. Run to read; Test drives the cold-install journey. Do not erase an installation with real visits. On first launch choose **Tiếng Việt** or **English**, then:

- **Đọc bài hôm nay / Read today’s entry:** expand the text, open Sources or choose another date in Calendar. Outside the collection the reader opens a clearly labeled archive. Larger text switches the month grid to a list.
- **Hành hương / Pilgrimage:** open the La Vang guide, mark a stop and relaunch. Language and visits persist locally. No account, map or location permission is required. External sources and map details may need a connection.

## Verify the exact ref you intend to test

Run **Actions → Anno CI → Run workflow** on that branch. Do not create a version tag; release tags use a separate distribution workflow. Normal pull-request CI skips the native jobs. The manual jobs use no signing identity or account credentials:

- **Native iOS build** checks the local date, midnight rollover, archive boundaries, language formatting and image eligibility against the production Swift models. It installs the app and captures Welcome, Today, Calendar and Pilgrimage at standard and accessibility text sizes, plus the English welcome. The map.png filename now shows the manual pilgrimage guide.
- **Cold install, reading and manual pilgrimage** exercises the Release client with XCTest, not screenshot flags. It switches the Vietnamese welcome to English, opens sources, chooses a day, expands the entry, records a visit and returns to Vietnamese. It checks the language and visit on relaunch, then reopens the first visit at an accessibility text size and takes the pilgrimage button directly.
- **Verify unsigned iPhone and iPad Release bundle** builds for the device SDK. It checks the executable, icon catalog, URL scheme, location disclosure, privacy manifest and hashes of the ten shipping data files. No archive or installable signed binary is uploaded.

## Vietnamese first visit: what to verify in person

Start an older Vietnamese-speaking reader on a fresh simulator or a spare test device. Do not explain the buttons first. Can they find **Tiếng Việt**, tell which language is selected without relying on color, read today’s entry and return to that day after opening another? On December 14, 2026, for example, the text is English. The alternative names December 13; the selected date must visibly change only after a tap. The 149 dates with distinct text are **not** proof of translation quality.

On a second first visit, try **Hành hương**. The Orange County route should show the first stop, its address and prayer, allow a manual visit, and advance without a map or location request. Confirm the map and the official information link are easy to distinguish. Verify larger text and VoiceOver on hardware, including English names, date pronunciation, checkmarks, longer stop names and code-switching. Check an existing English installation as well as a fresh one.

A native Vietnamese-speaking Catholic reviewer still needs to check plain-language comprehension, the distinction between devotional readings and liturgical readings, terms for prayer and stops, the La Vang material and the 33 English fallbacks. Review the existing prayers, stations and sources separately; this UI change does not translate or approve them. Keep the [TestFlight sign-off](VIETNAMESE_REVIEW_SIGNOFF.md) false until its full review is complete. Do not treat simulator results or machine checks as reader feedback.

## Merged work and evidence

| PR | Main commit | Result | Checks |
| --- | --- | --- | --- |
| [#53](https://github.com/wowthisiseasytoremember-stack/anno/pull/53) | [`4463db9`](https://github.com/wowthisiseasytoremember-stack/anno/commit/4463db99c61c200d30d890b20b08fd8055a59a36) | Restored XcodeGen source selection, Swift compilation, bundle metadata and launch. Location updates require an explicit request. | [Run](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49215992056) |
| [#54](https://github.com/wowthisiseasytoremember-stack/anno/pull/54) | [`9c8fe1f`](https://github.com/wowthisiseasytoremember-stack/anno/commit/9c8fe1fa65e96d1d468f5bf0d98b0267ec463dab) | Fixed local civil dates, midnight rollover and archive boundaries. Placeholder art is neither fetched nor zoomable. | [Run](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49217153895) |
| [#55](https://github.com/wowthisiseasytoremember-stack/anno/pull/55) | [`d331c08`](https://github.com/wowthisiseasytoremember-stack/anno/commit/d331c08a8225c28fdf84ee4c174101208db4b58f) | Connected full readings, sources, calendar selection, manual visits and saved language. | [Run](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49217750530) |
| [#56](https://github.com/wowthisiseasytoremember-stack/anno/pull/56) | [`1601294`](https://github.com/wowthisiseasytoremember-stack/anno/commit/1601294b7f904c15d26c6a51c04c8070a47a71a7) | Packaged the icon and verified the unsigned iPhone/iPad device product and resource hashes. | [Run](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49218432841) |
| [#57](https://github.com/wowthisiseasytoremember-stack/anno/pull/57) | [`808c4b1`](https://github.com/wowthisiseasytoremember-stack/anno/commit/808c4b1e1dfc45ac1617b205557d31e2884b804c) | Corrected tester instructions and dated collection claims. | [Run](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49219491312) |
| [#58](https://github.com/wowthisiseasytoremember-stack/anno/pull/58) | [`66872b8`](https://github.com/wowthisiseasytoremember-stack/anno/commit/66872b8fca2a0012e69c0ad61f039e6a5eaeb460) | Made Vietnamese the first-visit default, added dated alternatives and a manual-first guide, and adapted controls for larger text. | [Run](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49221823393) |

**Final verification:** [All eight jobs](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49221823393) passed on `7a23a2f`. Only README and this guide differed at `66872b8`; the app, workflows and tests matched byte for byte. [Post-merge CI](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49223039071) passed. The [Release simulator test](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49221823393/job/151424960321) exercised both paths, relaunch persistence and the dated alternative at Accessibility Large. The [unsigned device build](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/49221823393/job/151424960277) confirms packaging, not physical-device behavior.

## Before distribution

1. **Content and rights:** The 2026 liturgical audit and native decode are distinct from editorial signoff. The offline advisory validator currently reports 98 findings: 40 schema expectations (14 producer markers, 25 memorial labels and one commemoration) and 58 one-sentence summary fields. Preserve those signals; do not weaken the validator or activate 2027 research as an expedient. Resolve the existing editorial and inherited-code review questions in [#20](https://github.com/wowthisiseasytoremember-stack/anno/issues/20) and [#15](https://github.com/wowthisiseasytoremember-stack/anno/issues/15). Native-language review is required before TestFlight. English fallback appears on 33 dates.
2. **Store and privacy:** Verify an owned support URL and marketing destination before using stored metadata. The live privacy page describes location as future functionality. The app now has optional foreground arrival assistance, works manually without permission, and keeps preferences, session and visit state in app-local defaults. Review the disclosure against these behaviors and Apple Maps, Spotlight, sharing and outbound source links before publishing any change.
3. **Hardware and distribution:** Verify a physical iPhone with location denied, allowed, then stopped, marker deep links and haptics; check iPad layout and accessibility. Confirm signing, App Store Connect ownership and the exact candidate SHA separately. Do not infer authorization from successful unsigned CI.

## Restore a checkpoint

To reproduce the accepted app without changing a shared branch, use a separate worktree at `66872b8`. To undo the Vietnamese-first change, branch from current main and review `git revert -m 1 66872b8` in a PR. Its reverse patch restored the exact `808c4b1` tree in an isolated index. For a broader rollback, account for later documentation edits and revert the listed merges newest first, each against its first parent. Never reset shared main. No data migration or removal of saved progress is needed.

---

<details>
<summary>Historical pre-build notes, superseded. Do not execute these older instructions.</summary>

# Anno — Native iOS Build Runbook (Mac-Gated)

**Why this file exists:** ichabod (Linux) cannot compile Swift/Xcode or run the iOS
simulator. Every step below REQUIRES macOS + Xcode 15+ + a paid/hobby Apple Developer
account. They are staged here so the work is finished on a Mac without re-deriving it.

---

## Open Defects (server-side, doable now — not Mac-gated)

1. **Sources gap (45/59 unified entries have <2 sources).** Fortnight (Jul 3-16) and
   August (all 31) fixtures have 0 sources; Engine B (Jul 17-30) has 2-3. `validate_mock_content.py`
   correctly fails the fortnight on this. Fix: add `sources[]` to fortnight/August entries
   (USCCB daily readings URL pattern: `https://bible.usccb.org/bible/readings/MMDDYY`),
   OR relax the source-count requirement in the validator if 0-source is acceptable for
   preview/build fixtures.
2. **Engine B `place.name` missing** on all 14 Engine B dates (place object has
   lat/long/source_url but no `name`). Non-blocking — Swift `SacredPlace` is optional
   (`SacredPlace?`) — but the `validate_engine_b_output.py` gate flags it. Either add a
   `name` to each Engine B place, or downgrade that check from FAIL to WARN.
3. **Remaining liturgical year not generated** (Sep 2026 → mid-2027). Engine A JSONL
   covers 2026-2029 conversions, but devotional research (Engine B) only done through
   Aug 31. Generate the rest with `tools/fire_engine_b.py` (edit its `dates` range) + VN pass.

Status of each step as of 2026-08-19 (server-side prep done unless noted):

| Step | Mac required? | Server prep done? | Status |
|------|---------------|-------------------|--------|
| Xcode project scaffold (`Anno.xcodeproj`) | YES | content fixtures ready | ⛔ BLOCKED — do on Mac |
| Wire SwiftUI views (Today/Calendar/Saved) | YES | EN+VI fixtures exist | ⛔ BLOCKED |
| StoreKit 2 subscription scaffolding | YES | copy written | ⛔ BLOCKED (v2 scope per MVP) |
| String Catalogs (vi.lproj) | YES | `Localizable.strings` EN/VI 100% | ⛔ BLOCKED (import only) |
| MapKit sacred-place view | YES | removed from MVP scope | ⛔ CUT (v2) |
| Build + simulator launch (`Cmd+B`) | YES | n/a | ⛔ BLOCKED |
| TestFlight upload | YES | privacy policy + metadata ready | ⛔ BLOCKED |
| **Server-side (ichabod) — DONE** | | | |
| August 2026 VN pass (217 `*_vi`) | NO | ✅ | done |
| Fortnight VN pass | NO | ✅ (already filled) | done |
| Engine B batch 07-17→07-30 | NO | ✅ (API run) | done |
| Validators fixed (`validate_engine_b_output`) | NO | ✅ | done |
| Localization EN/VI 100% coverage | NO | ✅ | done |

---

## On-Mac Execution Checklist (Sprint 1 from MVP_PLAN_FINAL.md)

1. **Scaffold.** Xcode → New Project → App → "Anno", SwiftUI, iOS 17+, dark mode default.
   Bundle ID `com.anno.app`.
2. **Add kept files to target** (compile as-is after bookmark fixes):
   - `AnnoApp.swift`, `RootView.swift`
   - `Today/TodayView.swift`, `Today/ConfidenceBadge.swift`
   - `Calendar/MonthCalendarView.swift`
   - `Sources/SourceSheet.swift`, `Sources/SourceRow.swift`
   - `Settings/SettingsView.swift`
   - `Models/AnnoEntry.swift`, `Models/Bookmark.swift`
   - `Services/FixtureStore.swift`, `Services/BookmarkActions.swift`
   - `Localization/LanguageMode.swift`, `Localization/LocalizedEntryText.swift`
   - `Design/AnnoTheme.swift`
   - `Services/NotificationService.swift`, `Services/SearchHistory.swift`
   - `Utilities/Haptics.swift`
3. **Delete (per MMR review):** `Map/` folder, `Paywall/` folder, `Components/GlassCard.swift`,
   `ShareCard.swift`, `ShareableImage.swift`, `VerseActionBar.swift`, `Design/Typography.swift`,
   `AppRouter.swift`, `Services/DevotionalProvider.swift`, `DailyDevotionalLoader.swift`,
   `AnnoDevotionalLoader.swift`.
4. **Fix `Bookmark.swift`** — strip `VerseReference`, add `title`/`date` fields; rewire
   `BookmarkActions.swift` for `AnnoEntry.ID`; add `.modelContainer(for: Bookmark.self)` in
   `AnnoApp.swift`.
5. **`FixtureStore` error guard** — catch file-not-found + JSON decode errors, fall back to
   preview (prevents the crash noted in MMR).
6. **Bundle resources** — copy `Anno/Resources/*.json` (incl. regenerated `AnnoMockData.swift`
   content) into Copy Bundle Resources. Add `PrivacyInfo.xcprivacy`.
7. **String Catalogs** — import `localization/en` + `localization/vi`; Xcode auto-builds
   `vi.lproj`. Confirm both languages render in simulator (device language toggle).
8. **Build & launch** — `Cmd+B` zero errors, simulator shows Today with preview entry,
   Calendar month grid, dark mode default, zero "KJV" strings in codebase.

## Content-pipeline integration note (DECISION REQUIRED)
There are three content tracks with mismatched schemas:
- `data/mock/anno_fortnight_2026-07-03_2026-07-16.json` (14 entries, EN+VI, **0 sources**,
  IDs `anno-YYYY-MM-DD`, consumed by `export_swift_fixture.py`)
- `data/research_results/2026-07-{17..30}_result_en.json` (Engine B, has sources, IDs like
  `2026-07-18-bvm-saturday`, `primary.type` holds a rank not a type)
- `data/mock/anno_august_2026.json` (31 entries, EN-only→now EN+VI, 0 sources)

Before the app ships real content the fixture exporter must consume ONE normalized schema.
The `validate_engine_b_output.py` gate (fixed) documents the required shape:
`id=anno-YYYY-MM-DD`, `primary.type ∈ {saint,feast,liturgical_day,...}`,
`liturgical.color` lowercase, `sources>=2`. **Reconcile these three tracks into a single
normalized fixture and re-point `export_swift_fixture.py` at it — this is server-doable but
needs a normalization decision (which track wins for overlapping dates, how to map Engine B
ranks/types).** Flagged, not silently done.

## Pre-TestFlight (Sprint 6)
- AppIcon 1024pt (gold cross) in `Assets.xcassets`.
- Host `Docs/privacy-policy.md` (GitHub Pages) → working URL.
- App Store description EN+VI in `Docs/app-store-metadata.md`.
- Simulator screenshots (Today/Calendar/Saved), 3 per size.
- **Theological review** — human signs off 3-5 entries.
- Archive + upload to App Store Connect → TestFlight → "Waiting for Review".

</details>
