# Steam publishing status — December 14, 2026

## Confirmed complete

- Full-game English About copy and short description published as store revision **19**. The About copy identifies the proposed new title and retains the existing firewall-mining media asset.
- Demo English About copy and short description published as store revision **4**. The demo still uses the main game's store page; a separate demo storefront was not enabled.
- Fresh Windows release exports built from the Data Breach feedback working tree, with full/demo mode and Steam app IDs checked inside the exported executables. Both normal startup checks exited successfully without script errors.
- Full-game depot **4671271**, manifest **1887557856120070532**, committed as build **27388709** and visibly confirmed on the **default** branch.
- Demo depot **4671301**, manifest **5036751428317589812**, committed as build **27388717**. Default-branch activation was attempted, but its outcome is **not yet verified**.

## Pending

- The demo activation browser workflow became blocked by a Steam Mobile confirmation dialog on a separate Railway Fury task in the same Chrome window. That unrelated dialog was left untouched. Re-read the Data Breach demo's Builds page after the dialog is resolved; approve only the intended Data Breach confirmation if Steam Mobile requests it.
- Both product-name fields are disabled. Steamworks says Developer Support must change names after review. Permission to send that support request was asked separately and has not yet been received. Requested names: `Data Breach Inc.: Hacking Incremental` (4671270) and `Data Breach Inc.: Hacking Incremental Demo` (4671300).
- The approved trailer has **not** been uploaded. Its replacement control is a drag-only zone with no video file input; the file-chooser attempt did not open a chooser. The original public trailer remains intact. The upload tab is preserved for a manual file drop, then processing, category/name review and publication can continue.
- Capsule artwork and the public Steam product title have not changed.
- The full game's scheduled December 28 launch was not changed. Setting a build on default does not release the prerelease game for sale.

## Export artifacts and validation

Archives are under `Build - Data Breach/Review feedback v1.3.2/` at the repository root:

| Archive | App ID | SHA-256 |
| --- | --- | --- |
| `DataBreach_full_v1.3.2.zip` | 4671270 | `edc5de9ceaf9b785ff0757dc3a703286e7ad05255c5a273613bedc29d20bdc06` |
| `DataBreach_demo_v1.3.2.zip` | 4671300 | `054b1fe7f6b50b1884458f842a1cb6850e29e4ee683f50974c08e7500c73c6df` |

The build cohort is `v1.3.2-review.1`. Release probes checked title, cohort, full/demo mode, Steam app ID, release-template execution and loading of the changed gameplay scripts. Source base commit was `f96b4a2`; the working tree additionally contained the release-verification hook and export metadata updates committed with this report. Export logs and startup logs are beside the archives. Existing shader/headless and resource-cleanup warnings remain; no full manual playthrough or GameAnalytics dashboard-delivery test is claimed.

Godot 4.6.3's release template disables command-line path overrides. A generic `-- --verify-build --disable-analytics --expected-full` (or `--expected-demo`) entry point now routes through the configured `application/run/build_verification_scene`; normal startup is unchanged.

Previous default builds for rollback: full **23808141**, demo **23685878**.
