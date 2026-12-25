# Anno screenshots

Real simulator screenshots of the unsigned release candidate, captured from CI — not mockups and not App Store screenshots.

## 2026-12-25 capture

- **Captured:** December 25, 2026
- **Source:** [Anno CI run 51863175920](https://github.com/wowthisiseasytoremember-stack/anno/actions/runs/51863175920), all 8 jobs green, on `main` at `387cd22` (the Dec 25 docs merge; app code unchanged from the Dec 13 candidate)
- **Device:** iPhone simulator (macOS CI runner), 1206×2622 PNGs
- **Language:** Vietnamese-first, as a new installation starts. The Today shot lands on December 25, so it shows the real Vietnamese Christmas reading ("Đại Lễ Giáng Sinh — Mừng Chúa Giáng Sinh"), not an English fallback.
- **Caveat:** simulator shots of an unsigned candidate. Signing, a physical-device pass, and native Vietnamese Catholic review still gate TestFlight; these are documentation evidence, not store assets.

| Welcome (Tiếng Việt preselected) | Today — Đại Lễ Giáng Sinh | Calendar — Tháng 12, 2026 | Pilgrimage — Đức Mẹ La Vang |
|---|---|---|---|
| ![Welcome](2026-12-25/welcome.png) | ![Today](2026-12-25/today.png) | ![Calendar](2026-12-25/calendar.png) | ![Pilgrimage](2026-12-25/map.png) |

### All files in `2026-12-25/`

| File | What it shows |
|---|---|
| `welcome.png` | First visit, "Xin chào!", Tiếng Việt preselected, "Đọc bài hôm nay" / "Hành hương" |
| `today.png` | Dec 25, 2026 reading: Đại Lễ Giáng Sinh, full Vietnamese text, sources, "Đã xác nhận" badge |
| `calendar.png` | December 2026 liturgical calendar, Dec 25 highlighted, feast markers |
| `map.png` | Đức Mẹ La Vang — Hành Hương Quận Cam (Orange County), stop 1 of 7, Garden Grove, Vietnamese prayer, check-in |
| `welcome-en.png` | Welcome screen in English |
| `welcome-large.png`, `today-large.png`, `calendar-large.png`, `map-large.png` | Same four screens at accessibility large text size |

## How to recapture

The screenshot job already exists; no local Mac needed:

1. GitHub → Actions → **Anno CI** → **Run workflow** on `main` (this dispatches `.github/workflows/ios-build.yml`; the macOS `native-build` job builds the app, boots an iPhone simulator, and captures Welcome / Today / Calendar / Pilgrimage, large-text variants, and English welcome).
2. When the run finishes, download the **`anno-visual-smoke`** artifact from the run page. Retention is 14 days, so download promptly.
3. File the PNGs under `docs/screenshots/<capture-date>/` and add a dated section above with the run URL, main SHA, and what each shot shows.

Note the Today shot shows whatever the capture date's reading is, so a recapture after Dec 31, 2026 will show the archive state until the 2027 decision (dated archive vs. rescoped repair vs. pause) is made.
