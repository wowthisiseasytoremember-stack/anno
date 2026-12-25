# Anno 2027 repair — measurement (Dec 25, 2026)

**Repo:** wowthisiseasytoremember-stack/anno, main `569956c` (Dec 13, 2026). **Read-only re GitHub at time of writing, filed into the repo Dec 25, 2026; no repo code executed** (the clone tripped the same execution-risk check as the Dec 25 audit — all numbers below are my own scripts over the JSON data, static file reading, and the USCCB PDF). Fixture measured: `Anno/Resources/anno_unified_2027.json` (365 entries, generated 2026-11-19 per its `.meta.json`, 1.63 MB vs 0.86 MB for 2026).

## Verdict first

**The repair is LARGE, not a patch — but it is concentrated, and the back half of the year is mostly sound.** The fixture was generated against a wrong movable-feast spine: it puts Palm Sunday on Mar 28 and Easter on Apr 4, when USCCB 2027 Easter is **Mar 28**. Everything downstream of that error (Lent, Holy Week, Easter season, Pentecost, Trinity, Corpus Christi, Sacred Heart, Ordinary Time week numbers) is displaced by a week or scrambled, and the Christmas season is mislabeled as Ordinary Time. By my union measure (rank, color, season, or identity disagreement with ground truth), **151 of 365 entries (41%) need touching** — 110 of 150 in Feb–Jun, 18 of 31 in January, but only 23 of 184 in Jul–Dec. Identity-level errors (the entry is about the wrong day) number **~53**. This is not "fix Epiphany and Baptism and ship"; those two are merely the first visible symptoms. It is also not "regenerate everything": fixed-date saints/feasts in the second half are largely correct, bodies are individually written (no duplicate body text anywhere), and the schema already decodes.

## 1. Ground truth

**Source fetched and parsed:** USCCB *Liturgical Calendar for the Dioceses of the United States of America 2027* (first printing Apr 2025, emendation Feb 2026), PDF at `http://ccc.usccb.org/resources/2027cal.pdf`, sha256 `d7997b57…8074ce`, parsed with my own script into 365 dated rows (no gaps). The repo has no 2027 ground-truth file yet — only `data/liturgical_groundtruth_2026.json` (from `https://www.usccb.org/resources/2026cal.pdf`) — which is exactly PR #51's PR-A gap. The repo's `data/assets/liturgical_computus_2026_2030.json` does have correct 2027 movable dates (Easter Mar 28, Ash Wednesday Feb 10, Pentecost May 16), so the fixture contradicts the repo's own computus.

**The 2027 spine (USCCB, weekdays computed):**
- Fri Jan 1: Mary, Mother of God (Solemnity, holyday of obligation). **Sun Jan 3: Epiphany** (US Sunday transfer). Wed Jan 6: Christmas Weekday (optional St André Bessette). **Sun Jan 10: Baptism of the Lord** (Feast); Christmas season ends; Ordinary Time begins Mon Jan 11 (Week 1). Sundays Jan 17/24/31, Feb 7 = 2nd–5th in Ordinary Time.
- **Wed Feb 10: Ash Wednesday.** Lent Sundays Feb 14–Mar 14 (1st–5th). **Sun Mar 21: Palm Sunday.** Thu Mar 25: Holy Thursday — therefore the **Annunciation is transferred to Mon Apr 5**. Fri Mar 26 Good Friday, Sat Mar 27 Holy Saturday/Vigil, **Sun Mar 28: Easter Sunday**. Divine Mercy Apr 4; Easter Sundays through May 9 (7th).
- **Ascension: Thu May 6** (obligation) in Boston/Hartford/New York/Omaha/Philadelphia provinces; **Sun May 9 in all other US provinces** (incl. California), with Thu May 6 an Easter weekday there. *This is a real product choice the fixture never made — it puts Ascension Thu May 13, which is correct nowhere.*
- **Sun May 16: Pentecost. Sun May 23: Trinity. Sun May 30: Corpus Christi** (US Sunday). Fri Jun 4: Sacred Heart. OT resumes at 10th Sunday Jun 6 (weeks 6–9 are absorbed by Easter season — there is no 6th–9th OT Sunday in 2027).
- Fixed solemnities: St Joseph Fri Mar 19; Nativity of John the Baptist Thu Jun 24; Peter & Paul Tue Jun 29; **Assumption Sun Aug 15** (falls on Sunday, displaces 20th OT); **All Saints Mon Nov 1 — obligation abrogated this year** (Monday rule, stated in the calendar); Christ the King Sun Nov 21; **Immaculate Conception Wed Dec 8 (obligation, US patronal)**; **Christmas Sat Dec 25 (obligation)**; Holy Family Sun Dec 26 (displaces St Stephen).
- **Sun Dec 12 is the 3rd Sunday of Advent; Our Lady of Guadalupe is omitted in 2027** (may be honored in homily/prayers or a weekday votive Mass).
- Advent begins Sun Nov 28; Advent Sundays Nov 28, Dec 5, 12, 19. Sunday cycle Year B (Nov 29, 2026–Nov 21, 2027), then Year C. Weekday cycle I.
- Holydays of obligation in 2027 (mainland US): Jan 1, Ascension (Thu provinces only), Dec 8, Dec 25. Assumption is a Sunday; All Saints obligation abrogated (Monday). Hawaii: only Christmas + Immaculate Conception.

## 2. Defect census (fixture vs ground truth)

### 2a. Sundays: 43 of 52 wrong in identity or number; only 9 exact
Exact-title Sundays: Jan 17, 24, 31, Feb 7, Jun 13, 20, 27, Aug 15 (Assumption), Nov 21 (Christ the King) — and even 6 of those carry the wrong rank ("Solemnity" for Ordinary Time Sundays, "Feria" for Feb 7). The rest: Epiphany/Baptism Sundays labeled "Second Sunday in Ordinary Time" (the same wrong title three times: Jan 3, Jan 10, and correctly Jan 17); every Lent/Easter/Pentecost/Trinity/Corpus Sunday displaced one week (Feb 14 called "Tenth Sunday in Ordinary Time," Mar 28 Easter called Palm Sunday, May 16 Pentecost called 7th Sunday of Easter, Jun 6 called Corpus Christi); Jul–Nov OT Sundays numbered **two low** ("Week 12" for the 14th Sunday, "Week 31" for the 33rd) or displaced entirely by saints (St Benedict Jul 11, St James Jul 25, St Alphonsus Aug 1, St Dominic Aug 8, Queenship Aug 22, Passion of John the Baptist Aug 29, St Ignatius Oct 17 — all memorials/feasts that do not displace a Sunday); Advent Sundays Nov 28/Dec 5/Dec 19 titled "Advent Weekday," Dec 12 titled Our Lady of Guadalupe (omitted this year), Dec 26 titled St Stephen instead of Holy Family. Full table: Appendix A.

### 2b. Solemnities/Feasts: 12 of 40 on the wrong day or missing; 1 rank-only
USCCB lists 17 Solemnity days + 23 Feast days in 2027. Identity-wrong in fixture: Epiphany (Jan 3; fixture Jan 6), Baptism (Jan 10; absent everywhere), Chair of Peter (Feb 22; fixture calls it a Lent Monday), Easter (Mar 28; fixture Palm Sunday), Annunciation (transferred Apr 5; fixture keeps Mar 25 = Holy Thursday and calls Apr 5 "Monday of Week 26 in Ordinary Time"), Ascension (May 6/9; fixture May 13), St Matthias (May 14; fixture an OT Friday), Pentecost (May 16), Trinity (May 23), Corpus Christi (May 30), Sacred Heart (Jun 4; fixture Jun 11, displacing St Barnabas), Holy Family (Dec 26). Rank-only: Sts Philip & James May 3 (fixture Memorial, should be Feast). The other 27 — mostly fixed-date — are correct in identity and rank. Full table: Appendix B. Conversely the fixture invents/misdates Solemnity/Feast rank on 25 days where USCCB has neither (OT Sundays inflated to Solemnity ×11, Easter-season Sundays to Feast/Solemnity, Annunciation on Holy Thursday, Triduum a week late Apr 1–3, Ascension May 13, Corpus Jun 6, Sacred Heart Jun 11, St James displacing a Sunday Jul 25, All Souls as Feast Nov 2 — it is not ranked Feast; it is a commemoration with proper readings).

### 2c. Rank: 76 of 365 disagree
Largest classes: GT Memorial → fixture Feria ×17 (memorials dropped, see 2e); Sunday → Solemnity ×11; Sunday → Feast ×6; Sunday → Memorial ×6; Solemnity → Feria ×4 (Epiphany, Annunciation, Ascension, Sacred Heart); Feast → Feria ×3 (Baptism, Chair of Peter, Matthias); Feria → Memorial/Optional Memorial ×7 (optional memorials promoted over the weekday, e.g. St Vincent Jan 22/23 twice, St Angela Merici Jan 27, St Martina Jan 30). Note the fixture has no "Sunday" discipline: its rank vocabulary mixes Sunday (15), Solemnity (29!), Feast (27), Memorial (47), Optional Memorial (7), Feria (240) with no consistent rule — compare the shipped 2026 fixture (Solemnity 5, Sunday 23 in 182 days).

### 2d. Season: 54 entries' titles name the wrong season; color wrong on 114
Season-keyword mismatch (title says Ordinary Time during Lent ×24, Christmas ×8, Easter ×9; Lent during Easter ×4; Triduum during Easter octave ×3; Easter during OT ×3; etc.) — Appendix C. The fixture has **no season field at all** (liturgical block is only rank/color/title_en/title_vi), so season lives only in prose titles — every season fix is a title+body fix, not a field flip. Color: 114 mismatches vs USCCB primary color (violet→purple mapped), worst classes white→green ×47 (Christmas/Easter/memorial days shown green) and purple→green ×34 (Lent shown green). A user glancing at the calendar tab sees green through Lent and Easter.

### 2e. Memorials: 19 of 56 absent; some saints duplicated/misplaced
19 USCCB obligatory Memorials have no fixture identity (Basil/Gregory Jan 2, Elizabeth Ann Seton Jan 4, John Neumann Jan 5, Agatha Feb 5, Paul Miki Feb 6, John Baptist de la Salle Apr 7, Mary Mother of the Church May 17, Philip Neri May 26, Justin Jun 1, Charles Lwanga Jun 3, Barnabas Jun 11, Aloysius Jun 21, Irenaeus Jun 28, Kateri Tekakwitha Jul 14 — fixture has Camillus, the universal optional, instead of the US memorial — Bonaventure Jul 15, Martha/Mary/Lazarus Jul 29, Andrew Kim/Paul Chŏng Sep 20, Vincent de Paul Sep 27, Frances Cabrini Nov 13). Appendix E. Duplicates: St Vincent of Saragossa appears Jan 22 *and* Jan 23; generic titles repeat wildly ("Advent Weekday" ×20, "Thursday of the Fifth Week in Ordinary Time" ×5, "Second Sunday in Ordinary Time" ×3). Aug 29's primary title ("19th Sunday in Ordinary Time (Year C)") contradicts its own liturgical title and is wrong on number and cycle (2027 is Year B until Nov 28).

### 2f. Internal inconsistency
`primary.title_en` ≠ `liturgical.title_en` on 94 entries; VI titles differ between blocks on 85. Most are benign abbreviation, but a subset are different days entirely (Feb 5: liturgical OT Friday vs primary St Agatha; Jul 11: liturgical St Benedict vs primary 15th OT Sunday — primary is right; Jul 29: liturgical OT Thursday vs primary Martha/Mary/Lazarus; Sep 26 primary is the Nativity of Mary, three weeks late; Dec 12 primary/body are Gaudete-correct while liturgical title says Guadalupe). Any repair must overwrite both blocks (PR #51 already knew this) — and the Swift UI reads primary for the reading, so "which block is wrong" varies by date.

### 2g. Vietnamese intersection
- The 7 non-distinct-VI dates (Swift `hasVietnameseReading` logic) are **Jan 2–8**: title/summary/body VI are distinct, but `hero_line_vi` and `prayer_prompt_vi` are English copies. (Audit said 358/365 distinct; this is why.)
- Jan 2–8 VI primary titles are Gospel-scene titles ("Chúa Giêsu gọi ông Lê-vi" — Jesus calls Levi), not translations of the EN identity; EN and VI are describing different days. Ironically the VI *liturgical* titles in early January are closer to truth than EN ("Thứ Hai trong Mùa Giáng Sinh" = Monday in Christmas season, where EN says Ordinary Time; Jan 3 VI says Epiphany where EN says 2nd OT Sunday).
- Every identity-changed entry (~53) needs its VI title/summary/body re-drafted or re-aligned, on top of the still-unsigned native VI Catholic review that gates TestFlight regardless. VI work is not a side quest; it is roughly half the repair by entry count.
- Issue #10 (the `repair_vi` bug in the 2027 batch driver) is real but misdescribed: reading the code, the fallback copies **EN into missing VI** fields (creating silent English-in-VI slots — the Jan 2–8 prayer/hero copies are its fingerprint), not VI into EN as the issue states. It must be fixed before any regeneration, or the repair re-creates the defect.

### 2h. Non-liturgical quality
- **Sources:** every entry has ≥2 (304×2, 52×3, 9×4; 800 refs, 547 distinct URLs). But 83 entries cite the New Advent Catholic Encyclopedia *homepage* (`newadvent.org/cathen/`) and 157 cite at least one shallow/section-index URL. Source *types* are unreliable (436 labeled `liturgical_calendar`, including encyclopedia links). No empty URLs/labels.
- **Bodies:** individually written, zero duplicate EN or VI bodies. But thin: EN median 562 chars / 92 words (2026 shipped fixture median ~771 chars), 153 entries under 500 chars, 14 under 50 words. 3 duplicate EN summaries. This is PR #51's "ferial thinness" — real, but a quality issue, not a correctness blocker.
- **Artwork:** 365/365 `placeholder_only` (same as 2026; correctly never fetched). **Place:** null on all 365 (2026 has 36 with places) — pilgrimage hooks absent, by design or omission.
- **Calendar-engine fields:** clean. Julian = date−13 on all 365; weekday field correct on all 365; Hebrew/Islamic/Coptic/Ethiopian strings all distinct, no adjacent dupes; spot values sane (Jan 1 = 22 Tevet 5787 / 23 Rajab 1448 / 23 Koiak 1743). The interfaith layer needs no repair.
- **Schema/bundle compatibility:** 2027 fixture key-for-key matches what `AnnoEntry`/`FixtureStore` decode (all required fields present on all 365; extra top-level `confidence*` on 45 entries and one `correction_note` are ignored by Codable). It would decode today. Bundling needs: (1) add the file to `Anno/project.yml` resources (one line, mirroring the 2026 entry); (2) change `FixtureStore.loadBundled()` from the hard-coded `"anno_unified_2026"` to load/merge both years (small Swift change; entries are date-keyed strings, `todayEntry`/archive logic already handles ranges — merging 182+365 entries is the clean path so Dec 2026 doesn't vanish); (3) a CI decode gate already exists for 2027 (advisory). No schema migration. **Code is not the blocker; content is.**
- No holyday-of-obligation data anywhere in the fixture (the word appears only in prose) — if the app ever wants to surface obligation, that's new data, and 2027's Monday-All-Saints abrogation is exactly the case a naive rule gets wrong.

## 3. Repair shape by defect class

| Class | Entries | Fix type | Existing tooling |
|---|---|---|---|
| Identity overwrite (rank/color/title EN+VI, both blocks) from pinned USCCB ground truth | ~151 touched, ~53 identity-level | Mechanical once ground truth is pinned (PR #51 PRs A/C/D) | `tools/parse_usccb_calendar.py` exists (made the 2026 file; PR #51 verified both PDFs fetch); `apply_liturgical_groundtruth.py` does **not** exist yet — it's PR C, to be written |
| Subject-mismatch prose (body/summary about the wrong day: Jan 3, Mar 28, Apr 5, Dec 26 verified by reading bodies) | ~53 identity entries, minus cases where prose already matches GT (Dec 12) | Editorial regeneration EN + VI draft, human spot-check | `batch_engine_b_2027_gap.py` exists but uses the seed as liturgical authority and carries the `repair_vi` EN→VI copy bug (#10) — must be hardened first (PR #51 PR D) |
| VI re-alignment for identity-changed days + Jan 2–8 hero/prayer | ~53 + 7 | Translation draft (agent) + native review (human, already the hard gate) | `data/liturgical_vi_pinned_2026.json` shows the pinned-VI pattern; no 2027 lexicon yet (PR C) |
| Citations (homepage/shallow URLs, source types) | 83–157 | Mechanical backfill (USCCB readings URL by date) | `tools/backfill_citations.py`, `validate_engine_b_output.py` exist; PR #51 PR F |
| Ferial thinness | ~234 post-repair ferial days | Deterministic composer (PR G) or accept thin | `ferial_composer.py` does not exist yet |
| Bundle + multi-year loader | 2 files | Small Swift/YAML change | CI decode gates exist (advisory for 2027) |

**PR #51 assessment:** the eight-PR plan (A pin ground truth+measure, B year-aware advisory audit, C repair tooling+dry-run diff, D identity overwrite, E prose regen, F citations, G ferial composer, H guards/docs) still matches reality in structure — none of A–H has been executed (no `liturgical_groundtruth_2027.json`, no `apply_liturgical_groundtruth.py`, no `ferial_composer.py` in the repo at `569956c`), so nothing is obsolete except its publish lane (it assumed the app had never compiled in CI; Dec 13–14 changed that) and its defect estimates, which **understate** the problem: PR #51 expected "13 misranked Sundays, 1 misdated Solemnity, 1 missing Feast." Measured: 43/52 Sundays wrong in identity/number, 12/40 Solemnity/Feast days identity-wrong, 54 season mislabels, 114 color errors. The plan's sequencing and its operator gate before the overwrite (PR C dry-run → approval → PR D) are exactly right and should be kept; its PR E scope (~15 prose regens) should be re-estimated to ~53, and PR G (ferial composer) is optional polish that should not gate shipping. Issue #52 is the same plan filed for external audit — verdict: execute with the rescoped numbers. Issue #24 (day-183+ content plan: the 182-day dataset ends Dec 31 with no ops strategy) is what this whole measurement answers; issue #20 (LLM Catholic content, no human editorial gate) remains untouched by any of this and is a trust decision, not a data fix.

## 4. Costed options (effort = estimate, agent sessions ≈ focused work blocks)

**(A) Minimal January bridge.** Fix Jan 1–31 only (18/31 entries touched; identity fixes: Epiphany Jan 3, Baptism Jan 10, Christmas-season labels Jan 2–9, dropped memorials Jan 2/4/5, OT week numbers Jan 11–16, rank inflation Jan 17/24/31, Jan 2–8 VI hero/prayer), bundle 2027 with the multi-year loader, ship rolling and repair Feb+ before it arrives. *Cost:* ~1 agent session for data+loader, plus VI drafts for ~10 entries. *Risk:* creates a hard monthly deadline treadmill; Feb 10 Ash Wednesday is the next cliff and Feb–Jun is the worst stretch (110/150 touched) — the bridge buys 31 days and lands you in the hardest repair under time pressure. Does not solve VI signoff or signing; TestFlight still waits on those, which likely eats the January the bridge was meant to save.

**(B) Full-year repair, then bundle (PR #51 A–F + H, G optional).** Pin ground truth, dry-run diff for Jake's approval, identity overwrite (~151 entries), prose regen (~53 EN + VI drafts), citation backfill (83–157), loader change. *Cost:* estimate 4–7 agent sessions spread over days (A+B+C mechanical; D gated on Jake reading the diff; E is the long pole — 53 regenerations with validation and spot-checks), plus native VI review of changed entries folded into the existing signoff. *Risk:* the 365-file overwrite (mitigated by PR C's committed dry-run + revert check); regenerated prose quality (#20 editorial gate still open). *Does not solve:* VI signoff, signing/App Store Connect, physical-device pass.

**(C) Regenerate 2027 from ground truth, reusing valid bodies.** Same as B but treat the fixture as a body library: keep bodies whose identity was already correct (~312 entries), regenerate the ~53 identity entries fresh against ground truth, rebuild identity fields for all 365 from the pinned calendar. *Cost:* similar to B, maybe one session less in overwrite-risk management, one more in reassembly validation. *Risk:* loses any hand-tuned 2027-specific prose in touched entries; research-results sidecars (`data/research_results/2027-*`) diverge from fixture unless regenerated too. In practice B and C converge — B's overwrite + E's regen *is* C with better provenance. Recommend B's shape.

> **Decision pending (Dec 25, 2026):** the recommendation below has not been approved. Jake asked for the measurement and documentation first; executing the repair lane, shipping the 2026 archive, or pausing remains his call.

## Recommendation

**Option B, rescoped, with PR G (ferial composer) explicitly deferred** — and start with PR A+C's dry-run diff, because that diff *is* the decision document: Jake approves the exact 151-entry change list before anything is overwritten. Do not ship the January bridge unless TestFlight signing + VI review are already unblocked, because the bridge's value expires before its prerequisites land. If neither B nor the archive framing is acceptable, pause is honest — the fixture as-is would tell Vietnamese parish users that Easter is Palm Sunday.

**The single decision Jake needs to make:** approve executing PR #51's lane at the measured scope (~151 entries touched, ~53 prose regenerations, VI drafts pending native review) — or ship Anno 2026 as a dated archive and let 2027 wait. Everything else (Ascension Thu-vs-Sun province choice — recommend Sunday May 9 for a California audience, with Thursday noted; obligation surfacing; ferial thinness) can be decided inside the lane.

**Least-confident point:** body-level subject mismatch count (~53 inferred from title identity; I read bodies for the worst cases, not all 53 — some may already match ground truth like Dec 12, a few "correct-title" entries may have wrong-day bodies). The PR C dry-run should include a body-keyword check to firm this number before PR E is scoped.

**Bluesky improvement:** pin ground truth for 2027 *and* 2028 in PR A (the parser already handles a year argument, and PR #51 planned both) and add a CI assertion that fixture Sundays match ground truth — then this class of error (wrong Easter spine) becomes impossible to reintroduce silently, and the 2028 volume starts from truth instead of another measurement like this one.

---
## Appendix A — All 52 Sundays: ground truth vs fixture

| Date | USCCB 2027 | Fixture liturgical title (rank) |
|---|---|---|
| 2027-01-03 | USA: THE EPIPHANY OF THE LORD | Second Sunday in Ordinary Time (Feria) |
| 2027-01-10 | THE BAPTISM OF THE LORD | Second Sunday in Ordinary Time (Feria) |
| 2027-01-17 | SECOND SUNDAY IN ORDINARY TIME | Second Sunday in Ordinary Time (Solemnity) |
| 2027-01-24 | THIRD SUNDAY IN ORDINARY TIME | Third Sunday in Ordinary Time (Solemnity) |
| 2027-01-31 | FOURTH SUNDAY IN ORDINARY TIME | Fourth Sunday in Ordinary Time (Solemnity) |
| 2027-02-07 | FIFTH SUNDAY IN ORDINARY TIME | Fifth Sunday in Ordinary Time (Feria) |
| 2027-02-14 | FIRST SUNDAY OF LENT | Tenth Sunday in Ordinary Time (Solemnity) |
| 2027-02-21 | SECOND SUNDAY OF LENT | First Sunday of Lent (Feria) |
| 2027-02-28 | THIRD SUNDAY OF LENT | Second Sunday of Lent (Feast) |
| 2027-03-07 | FOURTH SUNDAY OF LENT 2 Chr 36:14-16, 19-23/Eph 2:4-10/Jn 3:14-21 (32) | Third Sunday of Lent (Year B) (Feast) |
| 2027-03-14 | FIFTH SUNDAY OF LENT Jer 31:31-34/Heb 5:7-9/Jn 12:20-33 (35) | Fourth Sunday of Lent (Laetare Sunday) (Feria) |
| 2027-03-21 | PALM SUNDAY OF THE PASSION OF THE LORD | Fifth Sunday of Lent (Feria) |
| 2027-03-28 | EASTER SUNDAY OF THE RESURRECTION OF THE LORD | Palm Sunday of the Passion of the Lord (Solemnity) |
| 2027-04-04 | SECOND SUNDAY OF EASTER (OR SUNDAY OF DIVINE MERCY) | Easter Sunday (Resurrection of the Lord) (Solemnity) |
| 2027-04-11 | THIRD SUNDAY OF EASTER | Second Sunday of Easter (Divine Mercy Sunday) (Feast) |
| 2027-04-18 | FOURTH SUNDAY OF EASTER | Third Sunday of Easter (Feast) |
| 2027-04-25 | FIFTH SUNDAY OF EASTER | Fourth Sunday of Easter (Good Shepherd Sunday) (Feast) |
| 2027-05-02 | SIXTH SUNDAY OF EASTER11 | Fifth Sunday of Easter (Solemnity) |
| 2027-05-09 | SEVENTH SUNDAY OF EASTER | Sixth Sunday of Easter (Solemnity) |
| 2027-05-16 | PENTECOST SUNDAY | Seventh Sunday of Easter (Solemnity) |
| 2027-05-23 | THE MOST HOLY TRINITY | Pentecost Sunday (Solemnity) |
| 2027-05-30 | USA: THE MOST HOLY BODY AND BLOOD OF CHRIST (Corpus Christi) | The Solemnity of the Most Holy Trinity (Solemnity) |
| 2027-06-06 | TENTH SUNDAY IN ORDINARY TIME | Solemnity of the Most Holy Body and Blood of Christ (Solemnity) |
| 2027-06-13 | ELEVENTH SUNDAY IN ORDINARY TIME | Eleventh Sunday in Ordinary Time (Solemnity) |
| 2027-06-20 | TWELFTH SUNDAY IN ORDINARY TIME | Twelfth Sunday in Ordinary Time (Solemnity) |
| 2027-06-27 | THIRTEENTH SUNDAY IN ORDINARY TIME | Thirteenth Sunday in Ordinary Time (Solemnity) |
| 2027-07-04 | FOURTEENTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 12 (Sunday) |
| 2027-07-11 | FIFTEENTH SUNDAY IN ORDINARY TIME | St. Benedict, Abbot (Memorial) |
| 2027-07-18 | SIXTEENTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 14 (Sunday) |
| 2027-07-25 | SEVENTEENTH SUNDAY IN ORDINARY TIME | St. James the Apostle (Feast) |
| 2027-08-01 | EIGHTEENTH SUNDAY IN ORDINARY TIME | St. Alphonsus Liguori, Bishop and Doctor (Memorial) |
| 2027-08-08 | NINETEENTH SUNDAY IN ORDINARY TIME | St. Dominic, Priest (Memorial) |
| 2027-08-15 | THE ASSUMPTION OF THE BLESSED VIRGIN MARY | The Assumption of the Blessed Virgin Mary (Solemnity) |
| 2027-08-22 | TWENTY-FIRST SUNDAY IN ORDINARY TIME | The Queenship of the Blessed Virgin Mary (Memorial) |
| 2027-08-29 | TWENTY-SECOND SUNDAY IN ORDINARY TIME | The Passion of St. John the Baptist (Memorial) |
| 2027-09-05 | TWENTY-THIRD SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 21 (Sunday) |
| 2027-09-12 | TWENTY-FOURTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 22 (Sunday) |
| 2027-09-19 | TWENTY-FIFTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 23 (Sunday) |
| 2027-09-26 | TWENTY-SIXTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 24 (Sunday) |
| 2027-10-03 | TWENTY-SEVENTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 25 (Sunday) |
| 2027-10-10 | TWENTY-EIGHTH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 26 (Sunday) |
| 2027-10-17 | TWENTY-NINTH SUNDAY IN ORDINARY TIME | St. Ignatius of Antioch, Bishop and Martyr (Memorial) |
| 2027-10-24 | THIRTIETH SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 28 (Sunday) |
| 2027-10-31 | THIRTY-FIRST SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 29 (Sunday) |
| 2027-11-07 | THIRTY-SECOND SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 30 (Sunday) |
| 2027-11-14 | THIRTY-THIRD SUNDAY IN ORDINARY TIME | Sunday of Ordinary Time, Week 31 (Sunday) |
| 2027-11-21 | OUR LORD JESUS CHRIST, KING OF THE UNIVERSE | Solemnity of Our Lord Jesus Christ, King of the Universe (Solemnity) |
| 2027-11-28 | FIRST SUNDAY OF ADVENT | Advent Weekday (Sunday) |
| 2027-12-05 | SECOND SUNDAY OF ADVENT | Advent Weekday (Sunday) |
| 2027-12-12 | THIRD SUNDAY OF ADVENT | Our Lady of Guadalupe (Universal Optional) (Optional Memorial) |
| 2027-12-19 | FOURTH SUNDAY OF ADVENT | Advent Weekday (Sunday) |
| 2027-12-26 | THE HOLY FAMILY OF JESUS, MARY AND JOSEPH | St. Stephen, the First Martyr (Feast) |

## Appendix B — All 40 USCCB Solemnity/Feast days vs fixture

| Date | USCCB 2027 | GT rank | Fixture title | Fixture rank |
|---|---|---|---|---|
| 2027-01-01 Fri | SOLEMNITY OF MARY, THE HOLY MOTHER OF GOD The Octave Day of the Nativity of the Lord | Solemnity | Mary, Mother of God | Solemnity |
| 2027-01-03 SUN | USA: THE EPIPHANY OF THE LORD | Solemnity | Second Sunday in Ordinary Time | Feria |
| 2027-01-10 SUN | THE BAPTISM OF THE LORD | Feast | Second Sunday in Ordinary Time | Feria |
| 2027-01-25 Mon | The Conversion of Saint Paul the Apostle | Feast | Conversion of Saint Paul the Apostle | Feast |
| 2027-02-02 Tue | The Presentation of the Lord | Feast | Presentation of the Lord | Feast |
| 2027-02-22 Mon | The Chair of Saint Peter the Apostle | Feast | Monday of the First Week of Lent | Feria |
| 2027-03-19 Fri | SAINT JOSEPH, SPOUSE OF THE BLESSED VIRGIN MARY | Solemnity | Solemnity of Saint Joseph, Husband of the Blessed Virgin Mary | Solemnity |
| 2027-03-28 SUN | EASTER SUNDAY OF THE RESURRECTION OF THE LORD | Solemnity | Palm Sunday of the Passion of the Lord | Solemnity |
| 2027-04-05 Mon | THE ANNUNCIATION OF THE LORD | Solemnity | Monday of Week 26 in Ordinary Time | Feria |
| 2027-05-03 Mon | Saints Philip and James, Apostles | Feast | Saints Philip and James, Apostles | Memorial |
| 2027-05-06 Thu | THE ASCENSION OF THE LORD | Solemnity | Thursday of the Fourth Week of Easter | Feria |
| 2027-05-14 Fri | Saint Matthias, Apostle | Feast | Friday of the Fifth Week in Ordinary Time | Feria |
| 2027-05-16 SUN | PENTECOST SUNDAY | Solemnity | Seventh Sunday of Easter | Solemnity |
| 2027-05-23 SUN | THE MOST HOLY TRINITY | Solemnity | Pentecost Sunday | Solemnity |
| 2027-05-30 SUN | USA: THE MOST HOLY BODY AND BLOOD OF CHRIST (Corpus Christi) | Solemnity | The Solemnity of the Most Holy Trinity | Solemnity |
| 2027-05-31 Mon | The Visitation of the Blessed Virgin Mary (Ninth Week in Ordinary Time) | Feast | Feast of the Visitation of the Blessed Virgin Mary | Feast |
| 2027-06-04 Fri | THE MOST SACRED HEART OF JESUS | Solemnity | Friday of the Ninth Week in Ordinary Time | Feria |
| 2027-06-24 Thu | THE NATIVITY OF SAINT JOHN THE BAPTIST | Solemnity | Solemnity of the Nativity of St. John the Baptist | Solemnity |
| 2027-06-29 Tue | SAINTS PETER AND PAUL, APOSTLES | Solemnity | Solemnity of Saints Peter and Paul | Solemnity |
| 2027-07-03 Sat | Saint Thomas, Apostle | Feast | St. Thomas the Apostle | Feast |
| 2027-07-22 Thu | Saint Mary Magdalene | Feast | St. Mary Magdalene | Feast |
| 2027-08-06 Fri | The Transfiguration of the Lord | Feast | The Transfiguration of the Lord | Feast |
| 2027-08-10 Tue | Saint Lawrence, Deacon and Martyr | Feast | St. Lawrence, Deacon and Martyr | Feast |
| 2027-08-15 SUN | THE ASSUMPTION OF THE BLESSED VIRGIN MARY | Solemnity | The Assumption of the Blessed Virgin Mary | Solemnity |
| 2027-08-24 Tue | Saint Bartholomew, Apostle | Feast | St. Bartholomew the Apostle | Feast |
| 2027-09-08 Wed | The Nativity of the Blessed Virgin Mary | Feast | The Nativity of the Blessed Virgin Mary | Feast |
| 2027-09-14 Tue | The Exaltation of the Holy Cross | Feast | The Exaltation of the Holy Cross | Feast |
| 2027-09-21 Tue | Saint Matthew, Apostle and Evangelist | Feast | St. Matthew, Apostle and Evangelist | Feast |
| 2027-09-29 Wed | Saints Michael, Gabriel and Raphael, Archangels | Feast | Sts. Michael, Gabriel, and Raphael, Archangels | Feast |
| 2027-10-18 Mon | Saint Luke, Evangelist | Feast | St. Luke the Evangelist | Feast |
| 2027-10-28 Thu | Saints Simon and Jude, Apostles | Feast | Sts. Simon and Jude, Apostles | Feast |
| 2027-11-01 Mon | ALL SAINTS (not a Holyday of Obligation this year) | Solemnity | All Saints | Solemnity |
| 2027-11-09 Tue | The Dedication of the Lateran Basilica | Feast | The Dedication of the Lateran Basilica | Feast |
| 2027-11-21 SUN | OUR LORD JESUS CHRIST, KING OF THE UNIVERSE | Solemnity | Solemnity of Our Lord Jesus Christ, King of the Universe | Solemnity |
| 2027-11-30 Tue | Saint Andrew, Apostle | Feast | St. Andrew the Apostle | Feast |
| 2027-12-08 Wed | THE IMMACULATE CONCEPTION OF THE BLESSED VIRGIN MARY (Patronal Feastday of the United Stat | Solemnity | The Immaculate Conception of the Blessed Virgin Mary | Solemnity |
| 2027-12-25 Sat | THE NATIVITY OF THE LORD (Christmas) | Solemnity | The Nativity of the Lord (Christmas) | Solemnity |
| 2027-12-26 SUN | THE HOLY FAMILY OF JESUS, MARY AND JOSEPH | Feast | St. Stephen, the First Martyr | Feast |
| 2027-12-27 Mon | Saint John, Apostle and Evangelist | Feast | St. John, Apostle and Evangelist | Feast |
| 2027-12-28 Tue | The Holy Innocents, Martyrs | Feast | The Holy Innocents, Martyrs | Feast |

## Appendix C — Season-keyword mismatches (54)

| Date | True season | Fixture title implies | Fixture title |
|---|---|---|---|
| 2027-01-02 | Christmas | Ordinary Time | Saturday of the First Week in Ordinary Time |
| 2027-01-03 | Christmas | Ordinary Time | Second Sunday in Ordinary Time |
| 2027-01-04 | Christmas | Ordinary Time | Monday of the First Week in Ordinary Time |
| 2027-01-05 | Christmas | Ordinary Time | Tuesday of the First Week in Ordinary Time |
| 2027-01-07 | Christmas | Ordinary Time | Thursday of the First Week in Ordinary Time |
| 2027-01-08 | Christmas | Ordinary Time | Friday of the First Week in Ordinary Time |
| 2027-01-09 | Christmas | Ordinary Time | Saturday of the First Week in Ordinary Time |
| 2027-01-10 | Christmas | Ordinary Time | Second Sunday in Ordinary Time |
| 2027-02-10 | Lent | Ordinary Time | Wednesday of the Fourth Week of Ordinary Time |
| 2027-02-12 | Lent | Ordinary Time | Friday of the Fifth Week of Ordinary Time (2027) |
| 2027-02-13 | Lent | Ordinary Time | Saturday of the Fifth Week of Ordinary Time |
| 2027-02-14 | Lent | Ordinary Time | Tenth Sunday in Ordinary Time |
| 2027-02-15 | Lent | Ordinary Time | Monday of the Fifth Week in Ordinary Time |
| 2027-02-16 | Lent | Ordinary Time | Tuesday of the Fifth Week in Ordinary Time |
| 2027-02-17 | Lent | Ordinary Time | Wednesday of the Fifth Week of Ordinary Time |
| 2027-02-18 | Lent | Ordinary Time | Thursday of the Fifth Week in Ordinary Time |
| 2027-02-19 | Lent | Ordinary Time | Friday of the Week in Ordinary Time |
| 2027-02-20 | Lent | Ordinary Time | Saturday of the Fifth Week in Ordinary Time |
| 2027-02-23 | Lent | Ordinary Time | Tuesday of the Week in Ordinary Time |
| 2027-02-24 | Lent | Ordinary Time | Wednesday of the Seventh Week in Ordinary Time |
| 2027-02-25 | Lent | Ordinary Time | Thursday of the Fifth Week in Ordinary Time |
| 2027-02-26 | Lent | Ordinary Time | Friday in Ordinary Time |
| 2027-02-27 | Lent | Ordinary Time | Feria in Ordinary Time |
| 2027-03-03 | Lent | Ordinary Time | Wednesday of the Sixth Week in Ordinary Time |
| 2027-03-04 | Lent | Ordinary Time | Thursday of Ordinary Time |
| 2027-03-05 | Lent | Ordinary Time | Friday of the Fifth Week in Ordinary Time |
| 2027-03-06 | Lent | Ordinary Time | Feria of Ordinary Time |
| 2027-03-10 | Lent | Ordinary Time | Wednesday of the Fifth Week in Ordinary Time |
| 2027-03-11 | Lent | Ordinary Time | Thursday of the Fifth Week in Ordinary Time |
| 2027-03-12 | Lent | Ordinary Time | Friday of the Sixth Week in Ordinary Time |
| 2027-03-15 | Lent | Ordinary Time | Monday of the 5th Week of Ordinary Time |
| 2027-03-17 | Lent | Ordinary Time | Wednesday of the Fifth Week of Ordinary Time |
| 2027-03-24 | Holy Week | Ordinary Time | Wednesday of the Fifth Week of Ordinary Time |
| 2027-03-26 | Triduum | Ordinary Time | Friday of the Fifth Week in Ordinary Time |
| 2027-03-28 | Easter | Holy Week | Palm Sunday of the Passion of the Lord |
| 2027-03-29 | Easter | Lent | Monday of the Fifth Week of Lent |
| 2027-03-30 | Easter | Lent | Tuesday of the Fifth Week of Lent |
| 2027-03-31 | Easter | Ordinary Time | Wednesday of the Fourth Week in Ordinary Time |
| 2027-04-01 | Easter | Triduum | Mass of the Lord's Supper |
| 2027-04-02 | Easter | Triduum | Good Friday (Passion of the Lord) |
| 2027-04-03 | Easter | Triduum | Easter Vigil in the Holy Night |
| 2027-04-05 | Easter | Ordinary Time | Monday of Week 26 in Ordinary Time |
| 2027-04-06 | Easter | Lent | Tuesday of the Fourth Week of Lent |
| 2027-04-08 | Easter | Lent | Thursday of the Fifth Week of Lent |
| 2027-04-09 | Easter | Ordinary Time | Friday of the Fifth Week of Ordinary Time |
| 2027-04-19 | Easter | Ordinary Time | Monday of Week 3 in Ordinary Time |
| 2027-05-07 | Easter | Ordinary Time | Friday of the Fifth Week of Ordinary Time |
| 2027-05-11 | Easter | Ordinary Time | Tuesday of the 5th Week in Ordinary Time |
| 2027-05-12 | Easter | Ordinary Time | Wednesday of the Seventh Week of the Year |
| 2027-05-14 | Easter | Ordinary Time | Friday of the Fifth Week in Ordinary Time |
| 2027-05-15 | Easter | Ordinary Time | Saturday of the Sixth Week of Ordinary Time |
| 2027-05-19 | Ordinary Time | Easter | Wednesday of the Fourth Week of Easter |
| 2027-05-23 | Ordinary Time | Easter | Pentecost Sunday |
| 2027-05-27 | Ordinary Time | Easter | Thursday of the Sixth Week of Easter |

## Appendix D — January 2027 day by day

| Date | USCCB 2027 | Fixture |
|---|---|---|
| 2027-01-01 Fri | SOLEMNITY OF MARY, THE HOLY MOTHER OF GOD The Octave Day of the Nativity of the Lord (Solemnity) | Mary, Mother of God (Solemnity, white) |
| 2027-01-02 Sat | Saints Basil the Great and Gregory Nazianzen, Bishops and Doctors of the Church (Memorial) | Saturday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-03 SUN | USA: THE EPIPHANY OF THE LORD (Solemnity) | Second Sunday in Ordinary Time (Feria, green) |
| 2027-01-04 Mon | USA: Saint Elizabeth Ann Seton, Religious (Memorial) | Monday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-05 Tue | USA: Saint John Neumann, Bishop (Memorial) | Tuesday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-06 Wed | Christmas Weekday (Feria) | The Epiphany of the Lord (Feast, white) |
| 2027-01-07 Thu | Christmas Weekday (Feria) | Thursday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-08 Fri | Christmas Weekday 1 Jn 5:5-13/Lk 5:12-16 (216) (Feria) | Friday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-09 Sat | Christmas Weekday 1 Jn 5:14-21/Jn 3:22-30 (217) (Feria) | Saturday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-10 SUN | THE BAPTISM OF THE LORD (Feast) | Second Sunday in Ordinary Time (Feria, green) |
| 2027-01-11 Mon | Weekday (First Week in Ordinary Time) (Feria) | Monday of the Second Week in Ordinary Time (Feria, green) |
| 2027-01-12 Tue | Weekday Heb 2:5-12/Mk 1:21-28 (306) (Feria) | Tuesday of the First Week of Ordinary Time (Feria, green) |
| 2027-01-13 Wed | Weekday (Feria) | Wednesday of the First Week in Ordinary Time (Feria, green) |
| 2027-01-14 Thu | Weekday Heb 3:7-14/Mk 1:40-45 (308) (Feria) | Thursday of the Second Week in Ordinary Time (Feria, green) |
| 2027-01-15 Fri | Weekday Heb 4:1-5, 11/Mk 2:1-12 (309) (Feria) | Friday of the Second Week in Ordinary Time (Feria, green) |
| 2027-01-16 Sat | Weekday (Feria) | Saturday of the First Week of Ordinary Time (Feria, green) |
| 2027-01-17 SUN | SECOND SUNDAY IN ORDINARY TIME (Sunday) | Second Sunday in Ordinary Time (Solemnity, green) |
| 2027-01-18 Mon | Weekday Heb 5:1-10/Mk 2:18-22 (311) (Feria) | Monday of the Second Week in Ordinary Time (Feria, green) |
| 2027-01-19 Tue | Weekday Heb 6:10-20/Mk 2:23-28 (312) (Feria) | Tuesday of the Second Week in Ordinary Time (Feria, green) |
| 2027-01-20 Wed | Weekday (Feria) | Saints Fabian and Sebastian, Martyrs (Optional Memorial, red) |
| 2027-01-21 Thu | Saint Agnes, Virgin and Martyr (Memorial) | St. Agnes, Virgin and Martyr (Memorial, red) |
| 2027-01-22 Fri | USA: Day of Prayer for the Legal Protection of Unborn Children Heb 8:6-13/Mk 3:13-19 (315) (Feria) | St. Vincent of Saragossa (Memorial, red) |
| 2027-01-23 Sat | Weekday (Feria) | St. Vincent of Saragossa, Deacon and Martyr (Memorial, red) |
| 2027-01-24 SUN | THIRD SUNDAY IN ORDINARY TIME (Sunday) | Third Sunday in Ordinary Time (Solemnity, green) |
| 2027-01-25 Mon | The Conversion of Saint Paul the Apostle (Feast) | Conversion of Saint Paul the Apostle (Feast, white) |
| 2027-01-26 Tue | Saints Timothy and Titus, Bishops (Memorial) | Saints Timothy and Titus, Bishops (Memorial, white) |
| 2027-01-27 Wed | Weekday (Feria) | Saint Angela Merici, Virgin (Memorial, white) |
| 2027-01-28 Thu | Saint Thomas Aquinas, Priest and Doctor of the Church (Memorial) | Saint Thomas Aquinas, Priest and Doctor of the Church (Memorial, white) |
| 2027-01-29 Fri | Weekday Heb 10:32-39/Mk 4:26-34 (321) (Feria) | Friday of the Third Week in Ordinary Time (Feria, green) |
| 2027-01-30 Sat | Weekday (Feria) | Saint Martina, Virgin and Martyr (Optional Memorial, white) |
| 2027-01-31 SUN | FOURTH SUNDAY IN ORDINARY TIME (Sunday) | Fourth Sunday in Ordinary Time (Solemnity, green) |

## Appendix E — USCCB Memorials absent from fixture title (19)

| Date | USCCB Memorial | Fixture title (rank) |
|---|---|---|
| 2027-01-02 | Saints Basil the Great and Gregory Nazianzen, Bishops and Doctors of the Church | Saturday of the First Week in Ordinary Time (Feria) |
| 2027-01-04 | USA: Saint Elizabeth Ann Seton, Religious | Monday of the First Week in Ordinary Time (Feria) |
| 2027-01-05 | USA: Saint John Neumann, Bishop | Tuesday of the First Week in Ordinary Time (Feria) |
| 2027-02-05 | Saint Agatha, Virgin and Martyr | Friday of the 5th Week in Ordinary Time (Feria) |
| 2027-02-06 | Saint Paul Miki and Companions, Martyrs | Saturday of the Fourth Week in Ordinary Time (Feria) |
| 2027-04-07 | Saint John Baptist de la Salle, Priest | Wednesday of the Fourth Week of Easter (Feria) |
| 2027-05-17 | The Blessed Virgin Mary, Mother of the Church (Seventh Week in Ordinary Time) | Monday of the Fifth Week in Ordinary Time (Feria) |
| 2027-05-26 | Saint Philip Neri, Priest | Wednesday of the Week 6 in Ordinary Time (Feria) |
| 2027-06-01 | Saint Justin, Martyr | Tuesday of the Ninth Week in Ordinary Time (Feria) |
| 2027-06-03 | Saint Charles Lwanga and Companions, Martyrs | Thursday of the Ninth Week in Ordinary Time (Feria) |
| 2027-06-11 | Saint Barnabas, Apostle | Solemnity of the Most Sacred Heart of Jesus (Solemnity) |
| 2027-06-21 | Saint Aloysius Gonzaga, Religious | Monday of the Twelve Week in Ordinary Time (Feria) |
| 2027-06-28 | Saint Irenaeus, Bishop, Martyr, and Doctor of the Church | Monday of the Twelfth Week in Ordinary Time (Feria) |
| 2027-07-14 | USA: Saint Kateri Tekakwitha, Virgin | St. Camillus de Lellis, Priest (Universal) (Optional Memorial) |
| 2027-07-15 | Saint Bonaventure, Bishop and Doctor of the Church | Thursday of Ordinary Time, Week 13 (Feria) |
| 2027-07-29 | Saints Martha, Mary, and Lazarus | Thursday of Ordinary Time, Week 15 (Feria) |
| 2027-09-20 | Saints Andrew Kim Tae-gŏn, Priest, and Paul Chŏng Ha-sang, and Companions, Martyrs | Monday of Ordinary Time, Week 23 (Feria) |
| 2027-09-27 | Saint Vincent de Paul, Priest | Monday of Ordinary Time, Week 24 (Feria) |
| 2027-11-13 | USA: Saint Frances Xavier Cabrini, Virgin | Saturday of Ordinary Time, Week 30 (Feria) |
