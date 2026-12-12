# OpenSim Continuum integration progress

<!-- continuum-current-status:begin -->
> Project checkpoint — 2026-10-24: lickx, Mobius and the selected WhiteCore
> ports/native workflow adapters are implemented in source. The former 11 blocked
> WebUI routes now have native workflows. Live/provider acceptance remains open.
> See the [current donor audit](whitecore-continuum-improvement-audit.md),
> [WebUI backlog](parity-webui.md) and [test handoff](donor-feature-test-handoff.md).
> Earlier dated checkpoints below retain their historical scope; they do not
> supersede this status or certify deployment.
<!-- continuum-current-status:end -->

Last updated: 2026-11-14

The [2026-11-14 donor refresh and integration](donor-refresh-2026-11-14.md)
brought `origin/development` to OpenSim upstream `9d00a55552` in merge
`0e8814e062`. Release and SQLite migration checks passed; live acceptance
remains pending. The main local checkout retains its unpublished work.

Current donor status (2026-10-24): the needed selected WhiteCore ports and native
WebUI workflow adaptations are implemented. The remaining 11 blocked paths now
have working native workflows, including explicit account archival, private
contacts/partnerships, native configuration and console access. Purchase pages
show currency credits without real-money settlement claims, per user direction.
See the implementation closeout at the top of the WhiteCore audit. Deployment,
live browser/viewer and provider acceptance remain in the handoff. No next donor
was started automatically.

Branch: protected `master`; active integration branch `development`

OpenSim upstream synchronized through `58b7b39db676a166c68d47256f50588cdf330630`

This ledger distinguishes code completion from runtime certification. A feature
is not production-approved merely because it compiles or passes an isolated
test. The branch is an operational beta-test candidate after process-level
gates on all required databases. It remains short of production certification
until the real-viewer workflows in `donor-feature-test-handoff.md` pass.

On 2026-08-28, fresh MySQL/MariaDB and PostgreSQL ROBUST deployments each ran
two independent simulators through registration, neighbour discovery,
Firestorm-style authentication and capability creation, persistence, and a
clean simulator restart. SQLite standalone passed the equivalent fresh-start,
login/capability, service-activation, persistence, and restart gate. The same
pass corrected the shipped Groups Messaging V2 profiles, whose required
`MessageOnlineUsersOnly` setting had been missing. The final Release solution
build completed with zero warnings and zero errors.

The four baseline CS9193 warnings were removed by passing local quaternion
variables with the explicit `in` modifier to the `ref readonly` conjugation API
without changing calculations.
The complete Release build passed on 2026-08-20 with zero warnings and zero
errors after reconciling the Experience KVP implementation signatures with the
generated OpenSim script API contract.

On 2026-09-01 the moving references were refreshed. Continuum remains zero
commits behind OpenSim `upstream/master` at `58b7b39db676a166c68d47256f50588cdf330630`.
All Tranquillity remote branches and Firestorm `origin/master` were reviewed:
Firestorm introduced no relevant protocol delta, and applicable later
Tranquillity fixes for Hypergrid export permission, zero-price parcel sale
classification and estate deny flags were already present. Tranquillity's new
Skia/CoreJ2K and Phlox-only changes do not apply to Continuum's current
OpenJPEG/System.Drawing and YEngine implementations. The SQLite economy suite,
group-account contracts, scheduled stipend smoke test, viewer `/currency.php`
and `/landtool.php` routes, and ContinuumSearch acceptance suite all passed.

## Donor continuation — 2026-10-21

### Historical donor order — 2026-10-21

Per operator direction, finish one inactive donor at a time. The active donor
was the preserved **opensim-lickx** archive, whose implementation reconciliation
is now complete, including IMAP object mail. Further Tranquillity and upstream
port work remains paused. **Mobius is the next active inactive-donor review**,
using the preserved `mobius-current/master` checkpoint
`7b69b4d545b03cc909afced09b1a5431f4412349`. Section
14 of `donor-feature-inventory.md` records the finite core comparison, selected
ports and explicit exclusions. Runtime acceptance remains in the test handoff.

The opening Mobius pass traced its changelog and 56 Stolen Ruby-authored
commits, then compared map startup, estate statistics, terrain console, parcel
selectors and login features with current source. Several advertised features
are already implemented. Missing map-startup suppression and in-world map
regeneration remain candidates; legacy parcel numeric selectors conflict with
current constants and require a compatibility decision before any port.
This is an initial reconciliation, not donor completion. Section 13 contains
the current evidence and remaining scope. Donor files and live services remain
unchanged; no new source code was selected in this opening pass.

Following the operator's newer-code precedence direction, comparison against
preserved Tranquillity `1d276209d4159e4cb70b416c9aa32994ea19f776` closes the
estate-statistics, obsolete XEngine fallback and MySQL groups-engine candidates
without ports. Current parcel behavior/constants are retained. Historical map
setting names remain unselected differences pending behavior comparison, not
implementation requirements. Newer donor source takes precedence; remaining
Mobius families must pass the same comparison before any source is selected.

The next pass retains current native syntax, ViewerAsset, avatar picker and
restart paths, and excludes the old listener-range implementation from
selection. Behavior comparison found map suppression already in newer
Tranquillity as `OnlyGenerateIfMissing`; the earlier exact-name search was not
evidence of absence. Continuum's asynchronous map controls remain authoritative.
Mobius's separate MySQL access-control manager is unselected: current login/HG
checks and the newer IBansService boundary must not be replaced without a
demonstrated management need. Per operator direction, every selected change
must provide a concrete benefit to Continuum. No source code or deployed
configuration changed in this pass; documentation whitespace checks passed.

Final Mobius reconciliation (2026-10-21) is complete for the pinned feature
branch. The final pass indexed all non-merge first-parent commits from Display
Names introduction through the pinned tip without an author filter; older
aggregate merges are explicitly excluded from bulk porting. Current bounded HG
lookup/account/UUI handling covers the name follow-ups. RSA/TOS and provider
schema fields are already retained in Continuum, even though newer Tranquillity
does not carry all those login additions. The remaining cosmetic, old scheduler,
debug and removed-submodule changes establish no additional benefit. No source
port was selected. Section 13 records coverage limits and final dispositions.
Runtime certification remains separate; manual gates stay in the handoff.

The first lickx batch adds tenant-filtered OAR exports, foreign creator data
preservation by default in IARs with an explicit opt-out, additional script
environment keys/payment constants, negative normal-map offsets and a MySQL
profile Unicode migration. Full Release build passes with zero warnings/errors;
`tests/Continuum.Lickx.Tests` exercises archive contents, permission/filter
boundaries, creator identity and script contracts. Database-version and viewer
checks are queued in the existing handoff; no live deployment was changed.

The subsequent lickx reconciliation ports Presence/GridUser cache opt-out with
per-instance cache isolation, parameterized PostgreSQL ILIKE lookup while
retaining account scope/display names, native/XML-RPC active-group title and
attachment synchronization without restarting stopped scripts, UUID-only HG
friend notification with per-endpoint grouping, authoritative local creator
identity validation, missing-asset-service attachment completion and parcel
`--default-user` fallback. Profile lifecycle fixes/map-directory support were
already present. Existing currency/search/Gloebit implementations are retained;
the historical public web-money helpers, bundled certificates and unsafe
policy/physics/parser replacements are excluded. IMAP object-mail transport is
now implemented as a bounded background adaptation using the bundled MailKit,
with exact recipient routing, queue backpressure, UIDVALIDITY handling and
UIDPLUS selective acknowledgement after local queue admission. `[SMTP]` remains
supported; `[Email]` is an optional configuration alias. It is disabled by
default. Section 14 records each disposition.

IMAP regression coverage includes real EmailModule routing and lifecycle,
retry/queue/size limits, sparse UIDs, mailbox changes during reads and a loopback
IMAP protocol fixture exercising the actual MailKit adapter, bounded partial
body fetches, APPEND and UID EXPUNGE. No live mail account or deployed grid was
changed. Live TLS/server and two-simulator acceptance are queued in the existing
handoff. Queues and retry deduplication are memory-only; this transport does not
provide durable or exactly-once delivery across crashes.

Final IMAP validation on 2026-10-21: full Release solution build passed with
zero warnings/errors. The complete lickx harness passed, including the actual
MailKit wire fixture, UIDVALIDITY/concurrent-expunge regressions and PostgreSQL
provider checks against the isolated database listed below. `git diff --check`
also passed.

Validation: complete Release build has zero warnings/errors; expanded lickx
behavioral checks pass for caches, creator identities, group-title boundaries,
archive/script contracts and HG notification targets. PostgreSQL provider tests
pass in `continuum_lickx_20261021_160426` (dedicated disposable fixtures, port
9543), including quote/injection-shaped inputs, hidden-group filtering and
account/display-name/region scope. Unicode case-folding remains locale-dependent.

### Previously completed Tranquillity batch

Ported Mike Dickson's Tranquillity commit
`3bba0e510a0cbd4616af51759c02dca4f318042c` (6 September 2026),
verified in the preserved `S:\Github\OpenSim-Tranquillity` repository at
`1d276209d4159e4cb70b416c9aa32994ea19f776`. The donor's OpenSim BSD notices
are retained. This is a narrow scripting bug fix, adapted from Tranquillity's
`Source/` layout to Continuum's existing file layout:

- Added the donor `IHttpServiceRequest` contract; the provider and consumer now
  exchange status/body through it instead of casting to `HttpRequestClass`.
- Removed the concrete incoming `RPCRequestInfo` cast in the XML-RPC plugin.
- Poll XML-RPC for every script engine, rather than only the first engine.

These changes avoid invalid concrete-type casts when CoreModules is loaded in
a different assembly context. Existing request limits, transport, event payloads
and script permissions are retained. The donor's separate outbound
`SendRemoteDataRequest` concrete cast is still present; its cross-context path
requires a separate follow-up and is not covered by the incoming-request fix.

Validation: complete Release solution build passed with zero warnings/errors.
The checked-in `tests/Continuum.ScriptCompletions.Tests` harness exercises actual
HTTP and incoming XML-RPC completions from a second assembly context, validates
event routing/identity/status/Unicode payloads and exactly-once draining, and
checks second-region XML-RPC polling. Live deployment checks are queued in
`donor-feature-test-handoff.md`; these binaries have not been deployed.

## Current checkpoint

| Area | Implemented | Automated evidence | Remaining live gate |
|---|---|---|---|
| ContinuumEconomy storage | Independent SQLite, MySQL/MariaDB and PostgreSQL ledgers, migrations, account registration, audited adjustments, idempotent transfers, holds and history | Shared acceptance suite passed for SQLite and PostgreSQL; PostgreSQL was repeated from a clean schema on 2026-08-08; MySQL previously passed its provider suite | Repeat the current shared suite against the exact production MySQL/MariaDB version and settings |
| ContinuumEconomy service | Separate service, authenticated region calls, sessions, transfers, currency purchase controls, object/fee holds and land preparation | SQLite and PostgreSQL XML-RPC wire tests passed; PostgreSQL covers trusted transfer/credit operations, captured/cancelled fee reservations, replay, final balances and invalid-secret rejection; both providers retained balances and replay safety across a full service stop/start | Outage, concurrency, viewer and multi-region testing on a cloned grid |
| ContinuumEconomy connector | Code-complete production-test candidate: separately selected module, viewer events, OpenSim money hooks, post-commit LSL `money()` delivery, payer failure feedback, immediate local balance refresh, delivery-safe paid object sales, reservation-safe uploads/groups/classifieds, ledger-free zero-price object delivery, ordered land settlement, exact-debit enforcement; object-buy callbacks require the event agent and session to match the connected client before balance or inventory work begins. Paid classifieds and normal paid CAPS uploads fail closed when the economy interface is unavailable; configured test-free uploads remain independent of economy availability and skip both preflight and completion-time balance checks. No inbound legacy money RPC exposure exists on simulator HTTP ports; per-avatar login failures cannot disable the shared simulator module; script-supplied payment UUIDs are preserved. Exact-scene ownership prevents duplicate money/land/client subscriptions and stale removal of a replacement scene; removed regions unregister their money interface and detach money callbacks from every connected client; `Close()` stops new region admission before independently tearing down every remaining region. Connected residents recover service sessions after a service-only restart and authenticated retries retain the same ID; balance coverage and economy-data paths require both an enabled connector and a configured service URL; coverage, forced-transfer, administrative credit and charge boundaries reject invalid identities and negative amounts before network submission | Focused connector, CAPS, profiles and complete Release builds passed after paid-operation availability, object-buy identity, symmetric region and connected-client teardown hardening; PostgreSQL fee-reservation and invalid-session wire contracts passed; focused .NET 8 land regressions passed rejection of missing/partial debits, exact-debit transfer and zero-price transfer | Runtime certification only: execute the cloned-grid matrix for failure injection, economy-unavailable paid/test-free uploads and classifieds, forged/mismatched object-buy identity, viewer/script payments, duplicate/replacement region callbacks, connected-client removal, crossings, region removal/reload, backend replacement, remote recipients and negative public-port probes |
| MoneyServer Compatibility | Original service, datastore and DTL/NSL connector remain separately deployable; selection/configuration fail closed and one resident login failure cannot disable every region. Viewer login and balance replies report the real service result, clamp failed/invalid balances to a safe non-negative display, deliver zero-price objects without requiring a zero-value MoneyServer transaction, notify the payer when viewer/object payment fails and contain object disappearance during payment. Land settlement clears its preliminary validation before debit and restores it only after an exact successful transfer; zero-price land remains valid without a ledger debit. Object-buy callbacks require matching client agent/session identity. For legacy modules without fee reservations, core upload and XML-RPC group creation fees are applied only after their inventory/group operation succeeds, preventing a failed action from consuming currency; XML-RPC group join also reads back authoritative membership before capture/charge or reporting success, cancelling a reservation when membership is absent. ContinuumEconomy retains reservation/capture atomicity. Simulator XML-RPC exposure is limited to the required callbacks; unsafe prototype endpoints, recovered inbound callback-test handlers and the self-asserted legacy web-session/history API remain unregistered; bodies are bounded and viewer purchases default off. Region hooks fully tear down, duplicate attachment cannot double-subscribe money/land/client events, stale removal cannot unregister a replacement scene, connected clients lose every money callback during region removal, and close stops new region admission before detaching existing scenes. Cleanup/stipends are single-flight, shutdown disposes timers first, and startup creates one database pool. Pool exhaustion releases the allocator lock during short waits and fails after 30 seconds. Legacy currency and account orchestration no longer reserves unused outer connections. Transfers lock the pending ledger row and both balances, then debit, credit and complete the ledger in one database transaction; failure rolls back balances. Shared balance boundaries reject invalid IDs and negative amounts. Cancellation changes only a pending row. Login rejects malformed identity/session fields, publishes a session only after durable account setup, and fails closed when account refresh fails; paired session reads, writes, notifications, viewer currency checks and logout are synchronized. Per-request certificate identity is isolated across concurrent requests. Resident transfer, logout, balance, transaction-detail and cancellation boundaries reject missing maps, mistyped fields and invalid UUIDs without throwing. Direct transfers require valid, distinct resident accounts. Privileged force, banker-credit, script-transfer and charge handlers apply the same malformed-request boundary and require an explicit amount field. Force transfers require an exact trusted IP and valid distinct accounts; force/banker handlers reject malformed, negative and disabled zero-amount operations before inserting ledger rows. Authenticated script transfers preserve legacy system mint/burn compatibility while rejecting malformed, self-targeted, negative and disallowed zero-value operations before ledger insertion. Charges require a valid resident or configured banker identity and valid amount; the banker session bypass additionally requires a trusted `BankerAllowedIPs` source, and a failed debit fails closed instead of attempting an unrelated banker credit. Connector service readiness, crossing-safe charges and accurate balance results are enforced | Focused compatibility service/connector and complete Release builds pass; ContinuumEconomy does not load or redirect MoneyServer | Run the legacy compatibility matrix against a cloned MoneyServer database; verify failed/ambiguous group join is not charged, confirmed join is charged once, failed upload/group creation is not charged, successful upload/group creation is charged once, failed/successful/zero-price land settlement, forged/mismatched object-buy identity, failed/successful login and balance flags, zero-price and failed paid object delivery, object deletion during payment, account/history and balance replies, duplicate/replacement region callbacks, connected-client removal, allowed/rejected privileged sources and values, callbacks/negative probes, cancel/accept races, pool saturation, debit/replay concurrency, missing service URL, charge crossings, failure balance preservation, reload, authenticated land settlement, oversized/chunked rejection, timers, shutdown and restart |
| Display Names and aliases | Code-complete production-test candidate: grid service, all-provider persistence, login/CAPS/search/LSL compatibility, explicit requested-ID cache refresh, authoritative root-agent `DisplayNameUpdate` propagation after crossing/relogin/restart, bounded CAPS mutation/lookup requests, parameterized SQLite account/display-name search, authoritative serialized Robust validation/throttling across simulators, bounded Hypergrid account/negative cache lifetimes, and outage-safe User Account and User Alias connectors that reject invalid identities, malformed replies and unbounded collections without disrupting callers. Avatar Picker search bounds names/page inputs, contains service outages and null results, suppresses duplicate region CAPS registration, retains a healthy people service when one region is removed and detaches every callback during close. Remote display-name mutations invalidate the simulator's account cache immediately; name-key eviction uses the same normalized key as insertion. Standalone and Grid account connectors track region ownership, detach callbacks/interfaces on removal or close and dispose caches safely without racing an in-flight lookup. The authenticated Robust account endpoint bounds complete and chunked request bodies, account searches and multi-ID fan-out/results, and rejects missing/zero display-name identities. The authenticated Robust alias endpoint implements the connector's create/delete contract as well as lookup, bounds request bodies/results/descriptions, and the CAPS module independently detaches and clears scene state during close | Focused account/alias service/handler/connector/CAPS and complete Release builds passed; direct SQLite migration/store/reload/search (including a quoted query) preserved `DisplayName`/`NameChanged`, and alias store/get/list/delete passed on 2026-08-20 | Runtime certification only: verify nameplates, Nearby, Avatar Picker and search (including quotes/Unicode), weekly throttle and simultaneous rename attempts, relog, restart, crossings, duplicate region load, region removal/reload, separate simulator processes, authenticated account/alias paths on MySQL/MariaDB and PostgreSQL, account/alias-service outage/recovery, malformed account/alias replies, malformed/oversized account, CAPS teardown/reload and Hypergrid boundaries |
| Experiences | Grid service, providers, complete viewer capability family, SL-compatible collection/profile LLSD, region/parcel policy and scripting integration are present; grid and standalone profiles select the required service connector; public CAPS and Robust request bodies, profile fields, query fan-out and KVP pagination are bounded; multi-ID viewer lookups are capped, deduplicated and batched, while remote connector collections and permission replies discard malformed entries without escaping exceptions; synchronous connector outages, including initial permission loading, return safe empty/error results instead of disrupting login, CAPS or script threads, and KVP counts/sizes/key pages reject malformed or oversized replies; name search honors the official viewer's one-based page and bounded page-size parameters and excludes invalid, private, disabled and suspended entries; profile edits reject unauthorized callers and group reassignment, mutate a copy rather than cached state, and fail explicitly when persistence fails; script metadata rejects missing identifiers and requires object-edit authority before exposing its Experience association; permission cache access is serialized across login/logout, CAPS, parcel and script threads; viewer permission mutations reject invalid verbs and malformed maps, fail when authoritative persistence fails, and script-facing calls return the real persistence result; estate allowed/trusted policy accepts only existing active Experiences and immediately reapplies policy to connected root agents; parcel transitions materialize policy sets once, tolerate temporarily missing land/estate lists and only detach Experience attachments belonging to the avatar whose policy changed; authoritative forget no longer depends on a local cache hit; the service rejects invalid profiles, owner replacement and permission writes for missing Experiences; KVP rejects missing/disabled/suspended Experiences, uses consistent UTF-8 byte quotas on every provider and serializes quota-check/write operations; MySQL matches SQLite/PostgreSQL behavior; local and remote service connectors suppress duplicate region registration and unregister every owned interface during removal or close; capability close independently detaches callbacks and clears service, script and resident state | Focused Experience service/connector/CAPS, Robust handler and complete Release builds passed; direct SQLite migration, metadata, permission and Unicode KVP byte-accounting contracts passed on 2026-08-20 | Runtime certification only: verify all floater tabs, service outage/recovery during login, paged search, multi-ID lookups, malformed remote replies, profile edits/failures, simultaneous permission changes, permissions, KVP quota/races, estate/parcel policy updates, crossings/logouts, multiple residents' attachments, duplicate add/remove, module close/reload, restarts, MySQL/MariaDB and PostgreSQL provider paths, malformed/oversized requests and Hypergrid isolation |
| Abuse Reports | Grid service, providers, CAPS and administrative console workflow are present; shipped connector selection now registers storage without the obsolete undocumented Messaging gate; simulator and Robust independently enforce payload limits, including chunked private-service requests; screenshot/report/service configuration is bounded, the remote connector shares the screenshot ceiling and rejects oversized encoded images before decode allocation, and service endpoints require normalized absolute HTTP(S) URLs; connector list paging and report identifiers are bounded, service outages and malformed XML fail safely, and malformed returned screenshot data is discarded without breaking moderation workflows; local and remote connectors suppress duplicate registration, serialize region ownership and unregister every interface during removal or close without invalidating an in-flight service call; delayed screenshot uploads reject a module/region that was removed after upload negotiation and contain storage exceptions; SQLite assigns report IDs atomically with their insert under concurrent submission; all fixed-width context fields are validated; MySQL report text capacity matches the bounded service contract and moderation null handling is consistent across SQLite, MySQL and PostgreSQL | Focused service/provider/connector/CAPS and complete Release builds passed; direct SQLite migration/store/get contracts passed with screenshot retrieval and screenshot-free list results on 2026-08-20 | Runtime certification only: submit short, simultaneous and maximum-size reports with/without screenshot on MySQL/MariaDB and PostgreSQL, verify returned IDs, restart, retrieve/update administratively, exercise two simulators, duplicate add/remove, remove/reload during screenshot upload, invalid service URLs, service outage/recovery, malformed/oversized remote screenshot/XML replies and malformed/oversized input |
| Search | The OpenSimSearch viewer adapter and native ContinuumSearch service are present for places, land, events, classifieds and map requests. The service owns a provider-neutral index, authenticated and SSRF-bounded DataSnapshot ingestion, idempotent region replacement and the XML-RPC contract used by both the viewer adapter and integrated WebUI. Endpoint schemes, request timeouts, concurrency, response sizes and lifecycle are bounded. The historical unlicensed PHP/MySQL crawler is intentionally not bundled | SQLite acceptance passes DataSnapshot parsing/replacement and places, popular, parcel, region-parcel, land, events, owner-events and event-details query contracts; focused service/module and complete Release builds pass | Runtime certification only: repeat provider tests on production-version MySQL/MariaDB and PostgreSQL and test viewer places, land, events, classifieds, map, privacy, paging, deletion, malformed/oversized replies, concurrency, region reload and propagation |
| Prim script create/edit | The viewer `RezScript` creation, task-inventory permission, CAPS upload, raw asset storage and compilation route remains based on current OpenSim Dev; donor Experience integration is limited to associating and authorizing the selected Experience during CAPS save. Programmatic creation from supplied script text now stores UTF-8 instead of lossy ASCII, preserving Unicode in generated or pasted source | Asset-level UTF-8 regression added; focused Region Framework and complete Release builds passed with zero errors | In-world test: create a script in a prim, replace all source by paste (ASCII and Unicode), save/compile/run it, close/reopen the editor, restart the region, then repeat with an Experience selected and cleared |
| Warp3D map rendering | Gunthar-derived alpha texture-card sprite rendering remains opt-in behind explicit Warp3D settings. Map-tile and view-image requests are serialized because the renderer owns shared camera, decoder and texture-cache state; region removal waits for an active render, unregisters the map generator and clears decoder/mesher/cache ownership. Every render now destroys/reset its Warp3D scene and disposes decoded sprite bitmaps in a `finally` path, including scene-creation and rendering failures | Focused CoreModules build passes with zero warnings after render serialization, exception cleanup and lifecycle hardening | Keep disabled by default; test simultaneous map/view requests, forced asset/decode/render exceptions, missing geometry, alpha-card limits, repeated region reload and shutdown during a long render while monitoring native/bitmap memory |
| Weather and Tide | Optional modules are packaged; Weather 0.3.4 is reconciled to the Gunthar 0.3.3 behavior base with bounded timers, serialized transitions, rollback and generated-object cleanup; auto-cycle and forecast callbacks are generation-scoped so a callback from a stopped/reloaded region cannot schedule a replacement timer, and remaining entry/forecast timer failures are contained; entry notices use one cancellable non-blocking timer per resident. Region attachment is idempotent, a non-shared instance rejects accidental second-region ownership, stale load/removal callbacks cannot initialize or tear down the active region, and all client events are detached on either removal or close. Tide applies the same exact-region lifecycle ownership, so duplicate attachment cannot replace its saved baseline and stale removal cannot stop the active tide or restore its water height onto another region. Tide also validates unsafe configuration, restores the original region water height on shutdown, initializes valid next-high/next-low timestamps immediately instead of waiting for the first turn, resets warnings on reload, contains update failures at the frame boundary, uses UTC cycle timing and invariant messages, honors the exact configured warning count and is disabled by default | Focused Weather, Tide and complete Release builds passed after lifecycle, reload-race, initial-forecast and script-channel hardening | Run long-duration weather transitions, duplicate add/load/remove callbacks for both modules, wrong-region Tide removal, login/crossing bursts, logout-before-notice, shutdown/restart and rapid module reload cleanup, stale-callback rejection, viewer rendering, immediate tide forecast timestamps, locale-sensitive scripted tide parsing, exact warning counts, tide-cycle and adjacent-region water-seam tests |
| GroupAutoInvite | Optional module is packaged; delayed requests use one cancellable non-blocking timer per resident, duplicate crossing jobs are suppressed, logout/removal cancels pending work, shutdown unsubscribes events, and the addon records a session invitation only after the selected Groups backend confirms durable acceptance, leaving rejected/outage requests retryable. Exact-region lifecycle ownership suppresses duplicate event subscriptions, rejects accidental second-region attachment, ignores stale load/removal callbacks and prevents a timer already racing with close from issuing a late invitation | Focused addon and both Groups implementations plus complete Release builds passed after delayed-job, exact-region lifecycle and result-contract hardening | Verify membership, invitation authorization, backend rejection, duplicate/stale region callbacks, rapid crossings, logout-before-delay, close-during-delay, region shutdown, login bursts, Groups outage/recovery and Hypergrid visitor policy |
| Groups | OpenSim Dev Groups remains the service/module base, with reservation-safe creation/enrollment fees and Gunthar-compatible invitation text. The custom invitation path now exposes an acceptance result for retry-aware addons while retaining the existing viewer API. Shared viewer and local/remote/HG service modules suppress duplicate region registration and fully detach on removal/close; cross-region routing uses locked snapshots and tolerates the last region disappearing, including XML-RPC invitation routing without an available scene. Hypergrid movement callbacks detach from connected clients, resolve Offline IM/message services from the resident's actual region, contain delivery failures and defer HG initialization until user management exists. Local-grid/HG connectors validate HTTP(S) endpoints and contain transport/malformed replies. Cache request coalescing synchronizes in-flight keys; failed group updates return failure, null member/role results are normalized to empty cached collections, and role lookups no longer retry forever during an outage | Focused Groups/addon and complete Release builds pass with zero errors after service-module lifecycle hardening | Test create/join fees, roles, notices, accepted/rejected auto-invitations, ejections, group chat, concurrent identical profile/member/role requests, crossings, removal/reload, one region missing a dependency, invalid endpoints, timeout/malformed replies, service outage/recovery, Hypergrid offline delivery/trust boundaries and shutdown with connected residents |
| Offline IM | OpenSim Dev's local/Robust offline-message service remains the implementation base. Standalone and Grid/HG profiles select the viewer module; Grid profiles target the authenticated private ROBUST route, which is enabled in both shipped Robust examples. Invalid local/remote service configuration disables Offline IM without aborting simulator initialization. The shared region connector suppresses duplicate region/client registration, owns exactly one undelivered-message subscription across hosted regions, unregisters every interface and callback during removal/close, becomes inactive after close, tolerates a temporarily absent transfer module, snapshots region lookup safely, and contains service exceptions. Local storage serializes count/store, performs maintenance per configured store and removes unreadable poison rows. Gunthar's SQLite provider and migration are ported for standalone parity; MySQL/MariaDB and PostgreSQL remain available for grid services. Remote endpoints must be absolute HTTP(S), trailing paths are normalized, Robust request bodies and returned collections are bounded, wrong-recipient/malformed entries are discarded, storage requires an explicit success result, and transport/malformed-response failures return controlled service failure instead of escaping through simulator events | Focused OfflineIM and complete Release builds pass with zero errors; direct SQLite migration/store/count/read/delete passed after provider integration | Test direct, object, inventory-offer, group notice and invitation delivery across two regions; include duplicate add/remove, removal/reload with connected residents, concurrent sends at the exact cap, recipient login, corrupt/wrong-recipient row recovery, duplicate retrieval, simulator/Robust restart, oversized requests/results, invalid URL, timeout/malformed response, false/missing store acknowledgement, service outage/recovery and MySQL/MariaDB/PostgreSQL runtime parity |
| Mute list | OpenSim Dev's grid-wide mute-list service remains the implementation base. Standalone and Grid/HG profiles now select the viewer module alongside their existing local/remote service connectors. Remote endpoints require normalized absolute HTTP(S) URLs, invalid remote configuration disables the connector without aborting simulator startup, mutations require a parsed exact success response rather than substring matching, Robust request bodies and mute names are bounded, and null service results fail safely. Local and remote service connectors suppress duplicate region registration, serialize ownership, unregister every interface on removal/close and preserve a valid backing-service reference for any already-running request. Each hosted viewer module resolves its own service/user-management interfaces, one region's missing dependency cannot disable other regions, administration checks use the resident's actual scene, service exceptions are contained, and region removal/close detach every client callback | Focused module/connector/handler and complete Release builds pass with zero errors after service-connector ownership, multi-region lifecycle, service-boundary and deployment-profile hardening | Test add/remove persistence across login, restart, crossings, duplicate add/remove, region removal/reload and separate simulators on SQLite, MySQL and PostgreSQL; include invalid connector configuration, one misconfigured region beside a healthy region, malformed/oversized requests, false/malformed acknowledgements, service outage/recovery and viewer cache CRC behavior |
| WebRTC voice | Current OpenSim Dev WebRTC/Janus integration remains the implementation base. Voice CAPS bodies are bounded, enabled state is instance-local, session queries return snapshots rather than lazy dictionary enumerations outside their lock, duplicate cleanup preserves the explicitly retained viewer session in both routing layers, and every region/CAPS/presence/client callback plus simulator feature is removed during region teardown or close. A shared spatial/non-spatial backend is initialized on both paths, disabled services and invalid routing signatures fail explicitly without throwing, and provisioning/signaling/logout session IDs must belong to the requesting agent and region in both the Robust and simulator paths. Backend session creation, provisioning, signaling and logout exceptions are contained; all-session logout uses each session's authoritative region rather than the caller's current region. Janus endpoints require normalized absolute HTTP(S) URLs; debug/detail flags reach their intended parameters; failed plugin activation destroys its session; disconnect events use the full disconnect path; failed connection setup returns a controlled viewer error; malformed channel/candidate collections are rejected or skipped and configured candidate limits are enforced. Janus POSTs reject redirects, cap responses at 1 MiB and bound asynchronous `ack` event completion to 30 seconds so a lost long-poll event cannot strand a request indefinitely. Duplicate events complete requests idempotently, successful destruction reports success and cancels its long poll, detached plugin handles clear local ownership, room IDs cannot overflow negative, and concurrent deterministic room selection cannot destroy the winning shared room | Focused WebRTC region/service/Janus modules and complete Release builds pass with zero errors after provisioning, session-race, ownership, backend-exception, backend-selection, transport, room-concurrency, request-boundary and lifecycle hardening | Test spatial/parcel and non-spatial voice with shared and separate backends, duplicate provisioning/events, simultaneous same-room creation, candidate caps/malformed entries, invalid endpoints, plugin activation failure, injected backend exceptions, forged cross-agent/cross-region session IDs, crossings, single/all-session logout across crossings, detach retry, region removal/reload, simulator shutdown, malformed/oversized/chunked CAPS and Janus replies, redirects, missing post-ack events, Janus outage/recovery and concurrent session creation/removal |
| OpenSimMarketplace | Optional Direct Delivery service is packaged; request/body/inventory limits, deterministic operation idempotency, durable receipt ledger, placeholder-secret rejection and handler teardown are present; endpoint registration uses an ownership-returning server API and rolls back only Marketplace-owned paths if any of its four routes conflict, preventing partial startup or removal of another module's handler. Close is terminal: it disables request admission before unregistering routes, prevents a late region callback from re-registering them and preserves in-flight delivery identity protection until active work exits. Crash-truncated ledger tails cannot consume the next receipt, and first-valid receipt bindings cannot be replaced by later conflicting duplicate IDs | Focused HTTP server/Marketplace and complete Release builds passed after shutdown, ledger recovery and endpoint-ownership hardening | Deploy behind HTTPS and run forged request, nested inventory, permissions, duplicate/conflicting delivery IDs, close/add and close/in-flight races, occupied endpoint/partial-startup rollback, truncated-ledger restart, disk-full, outage and website/MySQL workflow tests |
| HoloPhysicsGuard | Optional conservative physics sleeper is packaged and disabled/report-only by default; timer re-entry and interval overflow are bounded. Region removal and `Close()` are mutation barriers: an already-running callback must finish, and authoritative scene ownership is revalidated under the operation lock before any sleep/wake change, preventing physics mutations after teardown. Duplicate attachment and stale load/removal callbacks cannot share or erase occupancy state for a replacement scene with the same region UUID. PersistSleep validates its configured MySQL/MariaDB, PostgreSQL, or SQLite provider and owns the provider-specific sleep-table migration; invalid settings disable persistence instead of causing recurring timer failures | Focused module and complete Release builds pass after teardown, replacement-scene race hardening, and provider expansion with zero errors | Run provider-specific native-physics false-positive, sleep/wake, duplicate/replacement scene callbacks, removal during a database operation, shutdown/reload, restart, database-loss and multi-region tests before production enablement |
| RegionCurrency | Deprecated compatibility copy retained only for deployments made against the earlier split; it disables itself whenever RegionWeb is enabled, is not a ledger/backend, atomically claims both fixed and variable HTTP routes, refuses occupied paths without a check/add race, and rolls back only routes it actually owns after partial startup failure. Scene ownership is reference-safe, so stale removal cannot evict a replacement scene with the same region UUID, and close prevents a racing load callback from repopulating state | Focused compatibility-module and complete Release builds passed after handler and scene-ownership race hardening | Compatibility regression only; verify fixed/variable occupied-path failure, duplicate/replacement scene callbacks and teardown, but do not use for new deployments or enable beside RegionWeb |
| RegionWeb | Canonical combined Gunthar-derived per-region website, estate tools and optional wallet presentation, separate from grid-wide WhiteCore WebUI; authenticated routes require HTTPS/Secure cookies, request bodies are bounded, root capture is prevented, purchases/transfers/real-money integration fail closed, and both fixed and variable portal routes use atomic ownership claims with ownership-specific partial-registration cleanup. Scene ownership is reference-safe, close prevents racing load callbacks from repopulating state, and region reload/rename removes obsolete slug aliases without allowing stale removal to evict the replacement scene | Focused RegionWeb and complete Release builds passed after handler, scene-ownership and slug-lifecycle race hardening | Test public pages, Estate Admin and wallet together against exactly one selected economy backend; include fixed/variable occupied-path failure, duplicate/replacement/renamed scene callbacks, teardown, escaping, authorization, token expiry, oversized bodies, proxy HTTPS, concurrent requests, Windows paths and sandbox-only PayPal acknowledgement |
| Other recovered tooling | Recovered Windows first-run wizard is quarantined: its launcher makes no changes, direct execution requires an explicit unsafe-development switch, optional features default off, and embedded example credentials were removed | Complete Release build succeeds; PowerShell syntax validation required | Do not use for production; any future rehabilitation requires secret-lifecycle, non-destructive repeatability, clean-VM and failure-cleanup tests |

## ContinuumEconomy verified commits

- `f05c86cd08`: preserve MoneyServer Compatibility independently.
- `e8c4e4f51b`: document the separate economy architecture.
- `ffa77e9694`: complete the SQLite provider.
- `673e49bb00`: complete PostgreSQL and shared acceptance coverage.
- `1d71b35924`: add the deployable service and region connector.
- `21414c2f23`: harden land preparation and safe local balance updates.
- `ece345a7a5`: record SQLite/PostgreSQL restart certification.
- `beb337fb9f`: add the reproducible service wire-test client.
- `20f1729fb3`: order land settlement, require an exact committed debit and preserve zero-price sales.
- `f336752f69`: refresh test-only adapters for current Dev interfaces.

The latest focused module builds and complete incremental Release build pass
with zero warnings and zero errors. The four baseline CS9193 warnings were
removed without changing their quaternion calculations, as recorded above.
Generated
`bin/*.runtimeconfig.json` files and `.audit/` material are build/test artifacts
and intentionally remain untracked.

### Provider certification evidence

| Date | Provider | Database | Result |
|---|---|---|---|
| 2026-08-08 | SQLite | Disposable local file | Schema initialization, XML-RPC workflow, service restart persistence and replay safety passed |
| 2026-08-08 | PostgreSQL | Fresh local `continuum_economy_pg_test` database | Initialization, verification, all 11 shared acceptance checks, XML-RPC workflow, service restart persistence and replay safety passed |
| 2026-08-08 | MariaDB 11.8.8 | Local server on port 3306 | Not rerun: server requires credentials not stored in the repository. Authentication was not weakened and no unrelated secrets were inspected |

The PostgreSQL test database is disposable and contains only generated test
UUIDs. Acceptance rows are retained until the local test database is explicitly
removed so the result can be inspected. This is not a production database.

### Land settlement evidence

On 2026-08-08 a disposable worktree generated the normally excluded
`OpenSim.Region.CoreModules.Tests` assembly under .NET 8. The focused
`TestPaidLandSaleRequiresExactCommittedDebit` and
`TestFreeLandSaleDoesNotRequireLedgerDebit` cases both passed. The first case
also proves that economy handlers execute before ownership finalization, so
module discovery order cannot transfer paid land before settlement.

## Release sequence

The paid-operation input boundary now rejects negative classified listing prices
and negative group membership fees before persistence. Native and XML-RPC group
front ends enforce the same rule; legitimate zero-cost listings and memberships
remain supported.

The Robust Experience handler rejects unknown permission actions instead of
silently treating them as permission removal. Identity and collection inputs are
validated, searches are bounded, and service responses are capped and deduplicated
before serialization.

Display Names now refresh connected root avatars from the authoritative grid
account service on a bounded configurable interval. A simulator broadcasts a
viewer update only when the stored display name or change timestamp differs,
closing the cross-simulator stale-nameplate gap without grid-wide chat notices.

Abuse Reports retain only one pending screenshot uploader per resident, replace
abandoned upload URLs on retry, and unregister every pending URL when the region
module is removed. Remote moderation requests require a nonzero moderator identity;
direct Robust console moderation remains available as the auditable console actor.

Experience preference CAPS now return valid empty LLSD arrays rather than arrays
containing undefined values. Permission removal reports a service failure instead
of claiming success when Robust rejected it, and zero avatar/Experience identities
are rejected before persistence.

Experience script permission requests now distinguish an explicitly blocked
resident from an undecided resident, reject missing Experience records without a
null dereference, correlate viewer replies to both object and script item, persist
denials, and grant local script permissions only after Robust confirms persistence.

The common Experience land-policy check now applies estate and parcel blocks before
trusted/allowed entries. This single policy path governs script permissions, KVP,
Experience sit, attachments and environment actions, so a block can no longer be
bypassed merely because the same Experience also appears in an allowed list.

1. Build from this isolated candidate checkout or a fresh clone of the branch;
   do not mix its binaries into an older OpenSim build directory.
2. Certify clean and upgrade migrations on every supported database.
3. Run the complete single-region viewer matrix.
4. Run multi-region, restart, service-outage and concurrency tests.
5. Run Hypergrid trust-boundary tests with a separate test grid.
6. Record results and defects here. Failed rows stay open until their fix and
   regression test are committed.
7. Promote only after no release-blocking rows remain. Production approval is a
   separate decision from implementation completion.

## Explicit boundaries

- `S:\Github\Casperia` is excluded and must not be used as a donor or worktree.
- WhiteCore-derived WebUI presentation and selected native service adapters
  are implemented in ContinuumWebUI, but complete workflow parity is not
  established. The 2026-10-22 audit found 23 explicitly blocked legacy page
  paths and missing integrated grid-wide auction workflows. See parity-webui.md
  for the 87-controller inventory and remaining implementation review.
- Gloebit is not part of ContinuumEconomy.
- PayPal donations, real-money settlement and future region billing are outside
  the in-world ledger and require a separate integration.
- Cross-region balance propagation does not trust arbitrary region URLs supplied
  at login. Local viewers receive immediate updates; other regions obtain the
  authoritative value through normal balance requests.


## WhiteCore continuation — 2026-10-22

S: access restored. WhiteCore is the active donor; the existing improvement
audit now records source-verified opening dispositions. Moderation, estate
notification and Experience publication are already present. Auction and visitor
logging are not selected as direct ports because the inspected implementations
do not establish a beneficial complete replacement. No source changes selected;
remaining WhiteCore families still require reconciliation. See
whitecore-continuum-improvement-audit.md for evidence and scope.

## Regional auctions implementation — 2026-10-22

Per operator direction, auctions are the only newly selected feature from the
WhiteCore optional/excluded list. Added the native Firestorm ViewerStartAuction
UDP path, optional LandAuctionModule with a session-bound browser page, durable
regional journal, escrow through ContinuumEconomy's idempotent purchase API,
expiry/cancellation/restart recovery and parcel mutation guards. Configuration
is disabled by default. Firestorm source was inspected; no viewer code copied.
Real SQLite ledger and failure/replay/concurrency regressions are in
tests/Continuum.Auctions.Tests. Deployment, other provider and viewer tests are
queued in the existing handoff; no live grid was changed. See the WhiteCore
audit for scope and cross-service recovery/operational limits.

Validation: full Release solution build passed with zero warnings/errors.
Continuum.Auctions.Tests passed, including actual SQLite escrow/conservation
and concurrent/restart/replay cases. Continuum.Lickx.Tests and
Continuum.ScriptCompletions.Tests also passed; the optional PostgreSQL lickx
fixture was not enabled for this run. Documentation/source whitespace checks
passed. Live Firestorm, other economy providers and deployment are not certified.

## WebUI grid news checkpoint — 2026-10-22

Implemented three blocked news-admin pages, public published-only feed,
optimistic revisions, bounded atomic portal content storage and admin navigation.
Added responsive workspace/editor styles and clearer landing onboarding. These
are the first working completion/modernization changes, not all missing pages:
20 legacy paths remain blocked and grid-wide auction WebUI remains open.
ContentStorePath is documented in both Robust examples. The embedded asset
bundle is regenerated with Build-WebUIAssets.ps1 before compilation.
Focused WebUI build and tests pass, including anonymous HTTP route denial,
resident/admin writes, draft privacy, stored-text escaping, actual embedded
rendering, CRUD, stale edits, restart persistence and writer/corruption cases.
The complete Release build passed with zero warnings/errors. No live deployment,
browser/screenshot verification or full WebUI completion is claimed. Manual
checks are in donor-feature-test-handoff.md; scope is in parity-webui.md.

Historical repository verification note: the unrestricted Git diff check failed to
inflate the stored baseline WebUI archive blob
ff1d0731cd69422d5d228b83cdf199ed1a0e2e7d. The newly generated working archive
passes reproducibility and embedded-template rendering tests. Text-only diff
checks pass when that binary path is excluded. The corrupt Git object was not
modified at that checkpoint. It has now been recovered as recorded below.
New WebUI C# files and the packaging script are
explicitly allowed through the existing addon ignore policy.

## Git repair and resident recovery — 2026-10-22

Recovered exact blob ff1d0731cd69422d5d228b83cdf199ed1a0e2e7d from the
configured remote into an isolated bare repository and verified its identity
and integrity there. Preserved the corrupt bytes in .codex-object-recovery,
then replaced only that loose object. Full Git diff checks now pass; working
files, branch and index were not reset. The recovery directory is ignored.

Implemented email password recovery and credential-bound portal sessions,
including bounded neutral request dispatch, durable one-use hashed tickets,
TLS-only SMTP, secure URL fragments, request limits and trusted proxy handling.
Updated recovery/password forms and both Robust examples; rebuilt embedded
assets. Recovery is opt-in and requires owner-supplied mail/public-URL settings.
19 legacy paths remain blocked. Event/classified resident writes and grid-wide
auction WebUI remain open; no success-only forms were substituted for missing
native write/fee APIs. No deployment, real email delivery or browser acceptance
is claimed. See parity-webui.md and the existing test handoff for scope/limits.

Validation for this recovery checkpoint: complete Release solution build passed
with zero warnings/errors. WebUI tests passed for token lifecycle, identity
changes, failed/ambiguous writes, real rendered forms, neutral requests,
HTTP rate/origin/transport handling, trusted proxies, credential-bound cookies,
normal/disabled/legacy login and the login-reset race; news regressions remain
passing. The existing auction regression suite also passed during this work.
Full Git diff checks pass after object repair. No real email, provider database,
browser or live deployment result is claimed. Recovery configuration and manual
checks are recorded in both Robust examples and the existing handoff.


## 2026-10-22 continuation scope and resident event writes

The user has authorized continuing the WhiteCore reconciliation without stopping
for another "proceed" after each small task. Intermediate implementation/build
milestones are progress updates, not approval gates. Continue through meaningful
batches, keep manual acceptance in `donor-feature-test-handoff.md`, preserve newer
Continuum behavior, compare Firestorm where relevant, and do not switch donors.
Genuine deployment or product decisions remain separate from source work.

Resident event create/edit/delete is implemented through authenticated private
Search writes and native region-ownership checks, with durable duplicate-create
receipts, database-assigned IDs, optimistic revisions, UTC forms and compatible
category/maturity/global-coordinate fields. The embedded asset bundle has been
rebuilt. Scope is currently region-owner events; broader parcel/group permissions
and paid-classified web writes remain gaps. Current explicitly blocked legacy
page count is 17 (earlier counts are historical). Details: `parity-webui.md`.
No live grid configuration, schema or deployment was changed.

Validation for this event batch: complete Release solution build passed with
zero warnings/errors; fresh SQLite Search acceptance and WebUI event/news/
password-recovery regressions passed. Browser and new provider-write checks
remain explicitly queued in the handoff.


## 2026-10-22 paid classified WebUI batch

Completed the service, payment and portal path together: explicit paid creation,
owner-only edit/delete, immutable price/lifetime on text edits, stale-form checks,
public expiry filtering and owner-only pending-publication recovery. The private
ContinuumEconomy classified handler uses a separate opt-in service authority and
purpose/recipient restrictions; existing viewer-session handlers are preserved.
Publication receipts survive restarts and re-use the same charge ID after a lost
reply. This is not a distributed transaction; paid-but-pending publication is
visible and resumable, with coordinated backups required.

New create/edit/pending forms use the shared responsive portal styling and are
embedded in the regenerated asset bundle. Source examples document the separate
keys, HTTPS/loopback endpoint and minimum price. Current explicitly blocked
legacy page count is 16. Full remaining parity limitations and operator browser/
provider checks are in `parity-webui.md` and `donor-feature-test-handoff.md`.
Source work only; the live grid was not modified.

The same classified batch corrects native provider interoperability: edits retain
paid price/lifetime/creator, foreign-creator replacements are rejected, PostgreSQL
uses a row-targeted upsert, native price readers support Int32, SQLite deletion
uses the correct parameter and viewer deletion checks current account ownership.
The actual SQLite provider passes the web-to-viewer edit/read/delete checks;
MySQL/PostgreSQL runtime execution remains queued. Enabling Search writes now
requires secure portal account transport even when recovery is disabled, using
the existing trusted-proxy/direct-loopback rules.


HTTP-controller verification also corrected the success-response whitelist for
both events and classifieds, and the legacy userindex entry now shares the main
portal shell. Classified mutations have a per-account 30/ten-minute frontend
limit, and backend outages suppress new-payment controls. Native PostgreSQL UUID
and text-category parameter types are aligned with the migrated profile schema;
its runtime gate remains open. Matching opt-in settings are documented in both
Robust examples and the standalone WebUI/Search/economy examples.


Pricing belongs to new invoice preparation in Search. Saved pending receipts
retain their quoted amount across minimum-price changes; replay through the
purpose-limited money authority cannot be stranded by a later storefront price
change. This is covered alongside lost-reply/restart and duplicate-charge tests.

Final batch verification: the complete Release solution build passed with zero
warnings/errors. Fresh SQLite Search acceptance passed, including cancelled and
insufficient payments, changed-minimum quote recovery, content/category checks,
ownership and concurrent submissions. WebUI regressions passed with real SQLite
ledger capture over private HTTP, lost-reply/store-restart publication, native
profile interoperability, authenticated success responses, cross-origin/TLS
rejection, account rate limits, outage controls and embedded forms. News, recovery
and event checks also passed. `git diff --check` passed. Browser/Firestorm and
MySQL/PostgreSQL execution remain in the handoff; no live deployment occurred.


## Portal administration reconciliation — 2026-10-24

Reconciled the pinned WhiteCore welcome, settings, page and grid-settings
controllers. Three previously blocked manager routes now have native Continuum
adapters: `admin/welcomescreen_manager.html`, `admin/settings_manager.html`, and
`admin/page_manager.html`. This is a bounded presentation implementation, not a
claim of full donor-manager parity:

- Welcome heading/introduction and an optional plaintext announcement persist;
  the announcement appears on both the portal home and viewer welcome screen.
- Portal settings provide resident support instructions and the home gallery
  visibility switch. Authenticated residents use the new `user/support.html`.
- Navigation can hide/show nine supported public links. Home, login/account and
  administration access cannot be removed through these controls. Hidden pages
  remain reachable; authorization is enforced by the existing native adapter.
- Fixed application routes replace arbitrary page locations and executable
  template/CSS overrides. Custom menu ordering/labels, map-center settings and
  browser-managed registration policy have not been implemented. Registration
  remains governed by `AllowRegistration`; public sign-up actions honor it.
- `admin/gridsettings_manager.html` remains blocked: grid identity, system
  accounts/estates and operational service settings require authoritative native
  support. Announcement text does not override measured grid availability.
- WhiteCore `user/contact.html` stores real-world postal address information.
  It remains blocked and is not represented as completed by the support page.

`PortalSettingsPath` defaults to `ContinuumWebUI/portal-settings.json`, separate
from news. Bounded JSON is validated on read/write; corrupt content fails closed.
Writes acquire a process lease, reload under the lease, require the editor's
current revision, flush and atomically replace the file. All manager POSTs check
administrator authority and the HTTP origin. Submitted text is escaped, with
no arbitrary markup, URL or credential fields. A global revision prevents
conflicting updates even when administrators edit different sections.

Release build and WebUI acceptance harness passed, including restart persistence,
stale/concurrent writers, protected navigation, resident and cross-site denial,
HTTP success handling, embedded forms, escaping and disabled controls. Embedded
assets were rebuilt. Runtime browser/Firestorm and backup checks are queued in
`doc/donor-feature-test-handoff.md`; no deployment or live config changes made.


## Native estate editing and region reconciliation — 2026-10-24

WhiteCore remains the active donor. Reconciled the pinned donor's resident and
administrator estate editors and region editors against current native service
contracts. `user/estate_edit.html` and `admin/estate_edit.html` now provide native
estate editing from their respective estate lists. **11 legacy paths remain
explicitly blocked**; source availability does not certify complete donor parity.

Implemented estate fields: name (1–64 characters), reference price per square
metre (0–1,000,000), public access, voice and direct teleport. The price is estate
metadata; saving does not sell land or debit an account. Resident editing requires
current native estate ownership; the administrator route checks configured admin
level. Both the page and mutation adapter enforce these rules. Native owner
identity comes from a fresh estate load, not submitted owner/actor fields. Lists
also recheck loaded ownership instead of trusting a potentially stale owner index.

The optional `IEstateSettingsUpdater` capability leaves existing service plugins
compatible and hides write controls when unsupported. The local EstateDataService
and SQLite/MySQL/PostgreSQL stores implement it. A single conditional statement
matches estate ID, old owner and all five old edited values, then changes only
those five columns. Text comparison is case-sensitive. The WebUI also checks an
opaque form token; the database comparison closes races after the form check.
No new schema, WebUI database queries or public estate-write endpoint is added.
These are trusted in-process service calls, with HTTP identity/origin enforcement
at the existing portal boundary. Remote/third-party connectors without the new
capability remain read-only.

Manager, access, group, ban and experience lists, membership, ownership, access
override and all other settings remain intact. Ownership transfer, creation,
deletion and membership changes are not implemented by these editors. The donor's
`TaxFree` name predates current access-override semantics. Local Firestorm's
`llestateinfomodel.cpp` uses `REGION_FLAGS_ALLOW_ACCESS_OVERRIDE` and sends
`override_public_access`; the current native estate handlers' inversion must be
reconciled separately before adding that control. It is preserved, not relabeled
as a tax switch. No simulator settings or viewer protocol are downgraded to donor
presets.

**Runtime limitation:** these saves persist native estate settings; running
simulators still require a native estate reload (or a controlled restart) before
they use the changes. RegionWeb Estate Admin can reload estate data for its
loaded regions through the Reload action on an allowed estate-scoped file.
The form and success response state the reload requirement. An unreloaded
simulator's later viewer save can overwrite the stored settings. Automatic reload
fan-out from the grid portal remains outstanding; the legacy shared-token
estate communications handler is not exposed through an arbitrary-URL browser
proxy. Operators should verify state after reload before changing policy in-world.

The region editors remain blocked. WhiteCore's controllers reconstruct simulator
configuration, including location, size, terrain, ports and presets, and depend on
WhiteCore region-management APIs. Native `IGridService.RegisterRegion` is region
registration, not a replacement for durable simulator lifecycle management.
Continuum already has authenticated per-host configuration editing, backups and
estate reload in RegionWeb Estate Admin. Optional operator-configured HTTPS links
from resident/admin region lists now reuse that control room. RegionWeb retains
its independent estate-owner login; portal cookies are not forwarded. Links come
only from the `[ContinuumWebUIRegionControlRooms]` region-UUID map, never submitted
URLs or directory hostnames; no backend requests are made to those links. Full
grid-wide editor integration and multi-host reload coordination are still missing.
Changing directory entries alone would leave configuration/runtime inconsistent.
These gaps remain selected work, not silently excluded features.

Two native SQLite/estate defects found during verification were corrected:
`GetRegions` now reads actual estate membership instead of returning an empty
list; `EstateSettings.AddBan` deduplicates explicit entries independently of
payment/age access policy. Previously an estate denying anonymous users could
lose explicit bans when a provider loaded them through `AddBan`.

Release build passed with zero warnings/errors. The WebUI acceptance matrix
covers actual SQLite migration/persistence and service delegation, stale and
concurrent writers, ownership races, unrelated policy/list preservation, region
lookup, explicit bans, owner/admin HTTP authority, origin checks, GET non-mutation,
unsupported services, navigation and escaped embedded forms. MySQL/PostgreSQL
runtime and real browser/Firestorm reload checks remain in the existing handoff.
No live deployment, grid configuration or production database changes were made.


## WhiteCore selected-source closure — 2026-10-24

Completed the recorded remaining comparisons and selected ports in one pass:
regional auction bridge plus grid-wide WebUI discovery/bid/seller controls;
authenticated durable event reminder subscriptions with both login formats;
native hover-height advertisement and SimulatorFeatures copy correction.
Retained newer upload/CAPS/group/preference/profile/search implementations.
Full Release build and portal, auction, reminder/login, escrow and fresh SQLite
Search acceptance checks pass. See the final matrix at the top of the WhiteCore
audit for exact scope, limitations and the retained product/runtime backlog.
No deployment or live operations were performed.

## 2026-12-12 — upstream refresh and .NET 10

Merged OpenSim master `55a3d905e494` (79 commits), adapted Tranquillity v1.1.3
bake-slot clearing/asset retention fixes, and migrated the maintained solution,
addons, generator, tests, tool and CI to .NET 10 at the user's explicit request.
Full Release build passed; 263 xUnit tests passed, 19 private-capture tests skipped;
all console integration harnesses passed (optional PostgreSQL fixture skipped).
See [complete evidence and pins](donor-refresh-2026-12-12.md) and the updated
[manual acceptance handoff](donor-feature-test-handoff.md). No live deployment.
