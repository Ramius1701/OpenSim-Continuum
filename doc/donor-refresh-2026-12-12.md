# Active donor and .NET 10 refresh — 2026-12-12

Base: published Continuum 72cc028a071abbc5c853ad5b3e09bbc356671bce.
Working clone: G:/OpenSim-Continuum-publish-tranquillity, branch
codex/upstream-refresh-2026-12-12. The former S:/Github paths have moved to G:/.
Other checkouts, donor working files and live grid configuration remain intact.

| Source | Current pin | This update |
| --- | --- | --- |
| OpenSim master | 55a3d905e494f68db9e61e943770c51e189aaa40 | Merge all 79 commits since 9d00a55552. |
| Tranquillity stable master/v1.1.3 | 8f11d59e5f84cdc69a1c4aa4f013f6176bed44a1 | Adapt all four runtime baking fixes since stable pin 9ce6f33d3b; version/release metadata is donor-specific. |
| Tranquillity develop | dc6cb4af64a9e379cd392abae69555ce6e913dec | Fetched and recorded; not a wholesale port. |
| Tranquillity release/v1.2 | 36048f092ff75c78ab99d71add63eea47946e5e3 | Fetched and recorded; not this stable-runtime delta. |

## Baseline merge

Keep current master where behavior now exists. LLSD region dimensions now arrive
from upstream without duplicate writes. The upstream llSetAgentRot implementation
supersedes the earlier fallback; the root-agent guard remains, and duplicate
interface/runtime entries are removed. Sculpt topology follows master's current
mask while Continuum keeps the full sculpt flags in its cache key. Native
Experience fields, upload confirmation, auction/payment and group protections
remain in place.

Master includes typed legacy cache/keyframe readers and disabling BinaryFormatter,
inventory capabilities, PostgreSQL quoting, child-session/login fixes, physics
corrections, DreamStorm support and the optional PhysX module. This update does
not enable a different physics engine or deploy changed stored state. PhysX's
upstream experimental status and platform warnings still apply.

## Stable baking fixes

Unused skirt/BOM channels reset to the default avatar texture and their index
entries are removed. An unusable wearable prevents speculative clearing. Old
bake assets are retained for saved appearance notecards and NPCs, including when
a channel is re-baked. Automatic superseded-asset deletion is removed.

Continuum retains confirmed persistence: writes and removals require readback;
a refused or false-acknowledged removal restores the existing appearance and
reports failure for retry. Provider operations are not made a distributed
transaction. Channel-only clear updates also carry the current COF version.

## Explicit .NET 10 migration

The user requested .NET 10 during this refresh. The default solution/addon
prebuild inputs, maintained tools/tests, standard build scripts, bundled
prebuild generator/runtime and rebuild project now target .NET 10. global.json
selects SDK 10; executable runtime JSON is verified after building. CI is
converted from the upstream-only .NET 8 release workflow to a Continuum .NET 10
build/regression workflow, with no automatic release publishing or IRC posts.
Historical bootstrap files and dated records do not define the current runtime.

## Validation — Windows, SDK 10.0.404

- Full Release OpenSim.sln build: passed, 0 errors, 10 warnings (certificate API
  obsolescence, native initializer analysis, Gloebit obsolete fields and upstream
  PhysX ref/in arguments).
- Bundled Prebuild regenerated/rebuilt on .NET 10: passed (one existing unused
  MatchNode field warning). The rebuilt bundled generator successfully generated
  the solution. AssetMigration tool build: passed, zero warnings/errors.
- Baking compositor: 104 passed, 5 skipped. Native services/baking and imported
  legacy cache/keyframe serialization regressions: 159 passed, 14 skipped.
  The 19 skips require private captured outfit assets, absent here.
- Tranquillity SQLite/HTTP/AIS/Experience harness, auctions, script completions,
  WebUI main and separate event/currency-credit/auction HTTP fixtures, lickx IMAP
  and regional asset harnesses: all passed. Regional assets reports 7 checks.
  Optional lickx PostgreSQL fixture skipped because no disposable provider was configured.
- SDK pin selected 10.0.404; OpenSim and ROBUST runtime files target net10.0 /
  Microsoft.NETCore.App 10.0.0 with unsafe BinaryFormatter disabled.
- No unresolved merge conflicts; whitespace checks passed.

This is a local source/build update. It has not been pushed or deployed.
Linux/macOS CI and live-grid/provider acceptance are not claimed. The required
operator checks are in [the handoff](donor-feature-test-handoff.md).
