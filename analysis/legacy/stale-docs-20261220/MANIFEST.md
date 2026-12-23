# Stale docs/decisions extraction manifest — anno (2026-12-20)

Unique = blob SHA absent from default branch tree, hash-deduped across stale docs/plan/research/audit/review branches. Docs copied byte-identical; instruction files inert-renamed; secret-scan hits excluded (hash only).

- Source branches: 3
- Unique doc blobs: 20; copied: 20; excluded: 0
- Unique non-doc blobs held by hash only (count): 163

## Source branches (tips)
- `docs/issue-28-la-vang-critique-integration-20261003` @ `81b2ddf40ff51c2443ad7c989f00ef5f12610b21`
- `docs/reconcile-20261119` @ `51aacbd3896650d72e61368f8651704781c481b8`
- `plans/merge-publish-forward-20261119` @ `be163acb5e8fa57566595854720700dcbfc422e4`

## Blobs
| blob sha | size | status | copied path | occurrences (branch:path) |
|---|---:|---|---|---|
| `69f77e16c8865d1a0768f58f26881e081d6ca098` | 8595 | copied | `analysis/legacy/stale-docs-20261220/AGENTS.md.inert.txt` | docs/issue-28-la-vang-critique-integration-20261003:AGENTS.md |
| `5055ba1b134bb0ddb50acf8db21129f7f947b04e` | 9122 | copied | `analysis/legacy/stale-docs-20261220/ANNO_SHIP_SPRINT.md` | docs/issue-28-la-vang-critique-integration-20261003:ANNO_SHIP_SPRINT.md |
| `118b2f929212168d87d8229f83a9ff420c1b7072` | 7829 | copied | `analysis/legacy/stale-docs-20261220/ARCHITECTURE.md` | docs/issue-28-la-vang-critique-integration-20261003:ARCHITECTURE.md |
| `fd5627628ec5410e9158110ae96c16fd9d61ff02` | 6040 | copied | `analysis/legacy/stale-docs-20261220/CHANGELOG.md` | docs/issue-28-la-vang-critique-integration-20261003:CHANGELOG.md |
| `12c3cdb5a8c419fe121d18cdbfb66ecf1442fb4f` | 10266 | copied | `analysis/legacy/stale-docs-20261220/MVP_PLAN_FINAL.md` | docs/issue-28-la-vang-critique-integration-20261003:MVP_PLAN_FINAL.md |
| `1484e08906311fa5ffb6177448d4c175b301800b` | 53466 | copied | `analysis/legacy/stale-docs-20261220/PRD.md` | docs/issue-28-la-vang-critique-integration-20261003:PRD.md |
| `e3e4b6d448807fff673818cfd52dc65fd9aacd3c` | 4411 | copied | `analysis/legacy/stale-docs-20261220/README.md` | docs/issue-28-la-vang-critique-integration-20261003:README.md |
| `e2a921dbfe9be2831e537f7af2b510c20f49c64f` | 3747 | copied | `analysis/legacy/stale-docs-20261220/README__e2a921db.md` | docs/reconcile-20261119:README.md; plans/merge-publish-forward-20261119:README.md |
| `8d16e77f149a0bc018958837e2640833f7c4f76d` | 6314 | copied | `analysis/legacy/stale-docs-20261220/ROADMAP.md` | docs/issue-28-la-vang-critique-integration-20261003:ROADMAP.md |
| `f4298796c133bc66db1d7497853bc97378eed421` | 7102 | copied | `analysis/legacy/stale-docs-20261220/STATE.md` | docs/issue-28-la-vang-critique-integration-20261003:STATE.md |
| `3c940d2bd31752de94c1c5341856dd7fe4f901dd` | 7128 | copied | `analysis/legacy/stale-docs-20261220/STATE__3c940d2b.md` | docs/reconcile-20261119:STATE.md; plans/merge-publish-forward-20261119:STATE.md |
| `4ce40eb24920454c634b818e76736df66e87c5fc` | 10218 | copied | `analysis/legacy/stale-docs-20261220/TODO.md` | docs/issue-28-la-vang-critique-integration-20261003:TODO.md |
| `290df0717c5787b9df7317ee91ecbaa01ca3c6db` | 3161 | copied | `analysis/legacy/stale-docs-20261220/docs/ANNO_CONTENT_SCHEMA.md` | docs/issue-28-la-vang-critique-integration-20261003:docs/ANNO_CONTENT_SCHEMA.md |
| `e361bb5cb6c40802281e72a3844115c77a970b6d` | 6069 | copied | `analysis/legacy/stale-docs-20261220/docs/NATIVE_BUILD_RUNBOOK.md` | docs/issue-28-la-vang-critique-integration-20261003:docs/NATIVE_BUILD_RUNBOOK.md; docs/reconcile-20261119:docs/NATIVE_BUILD_RUNBOOK.md; plans/merge-publish-forward-20261119:docs/NATIVE_BUILD_RUNBOOK.md |
| `4316e31ddd570d33872eb1076de6356d4077bb9b` | 3765 | copied | `analysis/legacy/stale-docs-20261220/docs/app-store-metadata.md` | docs/issue-28-la-vang-critique-integration-20261003:docs/app-store-metadata.md |
| `e5b7092eca872926f5a0267a92d36146e231fdb4` | 3591 | copied | `analysis/legacy/stale-docs-20261220/docs/app-store-metadata__e5b7092e.md` | docs/reconcile-20261119:docs/app-store-metadata.md; plans/merge-publish-forward-20261119:docs/app-store-metadata.md |
| `43631176f499f3c7e3cb712cdea4c6a1a349a247` | 21685 | copied | `analysis/legacy/stale-docs-20261220/docs/plans/2026-10-03_la-vang-critique-integration-plan.md` | docs/issue-28-la-vang-critique-integration-20261003:docs/plans/2026-10-03_la-vang-critique-integration-plan.md |
| `4b02463aa92c7866fd16d3f4d4e516f5fcbc7ded` | 1303 | copied | `analysis/legacy/stale-docs-20261220/fastlane/metadata/en-US/description.txt` | docs/issue-28-la-vang-critique-integration-20261003:fastlane/metadata/en-US/description.txt |
| `0cc44fc0d0f991b4644531d7df44dd951b99b090` | 1466 | copied | `analysis/legacy/stale-docs-20261220/fastlane/metadata/en-US/description__0cc44fc0.txt` | docs/reconcile-20261119:fastlane/metadata/en-US/description.txt; plans/merge-publish-forward-20261119:fastlane/metadata/en-US/description.txt |
| `9378e53340a0fcd3e4877376ea2ca258f8ebee4e` | 24147 | copied | `analysis/legacy/stale-docs-20261220/plans/anno-merge-publish-forward-20261119.md` | plans/merge-publish-forward-20261119:plans/anno-merge-publish-forward-20261119.md |

> Sanitized successor to PR #60 (2026-12-23): absolute home paths redacted , internal hostname redacted. Blob hashes above are source provenance; sanitized files differ where redacted.
