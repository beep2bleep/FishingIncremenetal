# Data Breach Inc.: Hacking Incremental — review follow-up

Publishing progress is recorded in [RELEASE_STATUS_2026-12-14.md](RELEASE_STATUS_2026-12-14.md); that report supersedes the original publishing checklist below.

## Delivered locally

- The Godot application title, Data Breach main menu, upgrade screen, results screen and store copy use the requested title. The menu uses two lines so the genre remains readable.
- The player save directory, resource paths, executable names and Steam app ID stay compatible with existing installs.
- The actual ship renderer now draws animated twin rear thrusters that scale with speed. Overdrive makes the exhaust longer and orange; stopping or ending the run removes it.
- GameAnalytics receives a scene-independent retention funnel in addition to the existing first-play and core-defeat events. Build cohort: `v1.3.2-review.1`.
- The new 28.5-second MP4 is at `assets/Data Breach/review/Data Breach Inc - Hacking Incremental - review cut.mp4` relative to the repository root. The original MP4, raw recording and VEGAS project are preserved.

## What the 11-minute median does and does not tell us

The reported median is a starting observation, not a diagnosis. There is no dashboard export in this checkout, so the figure and its cohort have not been independently checked. Existing events record first play and core defeats but cannot explain the whole path between opening the game and leaving.

Concrete opening-flow risks found in the code:

1. A starter sortie has 34 seconds of fuel before upgrades. Repeated short runs may feel like interruptions if players have not understood extraction and upgrades.
2. Failing extraction starts with zero cash retention (`salvage_keep = 0.0`), although XP and persistent block progress are separate. A beginner can mine successfully, time out, then see no cash reward. This is a hypothesis to investigate, not proof of the playtime drop.
3. The original trailer spends its opening on a large count covering the rig and shows obsolete branding. Its final section ends during a side operation without a closing title or action.
4. Side-operation transitions and intentional demo completion must be separated from abandonment.

Balance has not been changed based only on median playtime. First measure whether unsuccessful extraction, confusing progression, poor frame rate or the demo endpoint is the dominant pattern.

## Events and dashboard setup

All new event IDs start with `data_breach:`:

| Event suffix | Purpose |
| --- | --- |
| `session_start` | Start of this process's Data Breach telemetry session |
| `stage:menu`, `stage:upgrades`, `stage:run`, `stage:summary` | The last observed player screen; run events include flight and depth |
| `first_run`, `first_block_mined`, `first_pickup` | First occurrence within this telemetry session |
| `first_run_complete`, `first_extraction`, `first_upgrade` | First occurrence within this telemetry session; these are not lifetime flags |
| `run_end` | Returned flag, reason, payout, cargo, nodes, cores and sortie duration |
| `upgrade_purchase` | Upgrade ID and resulting level after a successful saved purchase |
| `stage:side_operation` | Intentional transition to a connected game |
| `stage:demo_complete` | Demo ending dialog shown |
| `wishlist_click` | Demo-ending wishlist button clicked, not confirmation of an added wishlist |
| `heartbeat` | Every 60 observed active seconds, including paused screens |

Common fields include `stage`, `session_seconds` (wall time), `active_seconds` (time processed while Data Breach is active), `demo_build`, and `funnel_version`. During runs, periodic observations also attach frame rate, remaining fuel, mined nodes, cargo, cores and whether editor assists were unlocked. Core defeat events already exist separately.

Filter to the new build and `demo_build=true`. Use flight 1 for the first-run cohort; later flights represent returning progress. Exclude sessions with assists. Compare the following within the same cohort:

1. Menu → upgrades → first run → first block → first pickup → run complete → first upgrade → another run.
2. `run_end` grouped by reason, zero cash payout, returned flag and flight. Check whether failures are followed by an upgrade or another run.
3. Last observed stage and progress around 5–15 minutes, excluding demo completion and side-operation transitions. A last heartbeat is an approximate last observation, not a verified quit reason.
4. Frame rate on struggling sessions versus successful sessions, then demo completion versus departure before a core defeat.

The telemetry node persists across Data Breach scenes in one process. It is not a new cross-process user identifier; the existing GameAnalytics client manages identity and service sessions. New funnel events are suppressed in editor/headless runs. Automated tests also pass `-- --disable-analytics`, which disables the existing client entirely. Network delivery and dashboard receipt still need validation in an exported demo; abrupt termination can lose queued events, so no guaranteed quit event is claimed.

## Trailer review cut and final capture needs

The review cut opens on a stronger rig, cuts to a brief rewind/reset card, demonstrates the starter rig and upgrade loop, escalates, shows a short connected operation, and finishes on a four-second title/demo/wishlist card. The count is a small top-left panel in the starter footage. The old upgrade-screen name is replaced in the video. Audio is reused from the original trailer and fades at the end.

This is an editorial review cut, not a final release capture:

- Available advanced footage uses editor assists. Replace it with footage captured at equivalent legitimate progression before publishing.
- The reset beat is an editorial card. A real crash shot and sound-synchronized power-down still need to be recorded; this cut does not fabricate a gameplay death.
- Capture the new rear thrusters in gameplay; old recordings cannot show a renderer change made today. `ship_afterburners_preview.png` shows the real renderer at idle, normal thrust and overdrive.
- The main capsules and logo PNGs have not been redrawn with the subtitle. This pack supplies copy guidance and the trailer title card; existing artwork needs its own typography update.

Rebuild with `python "assets/Data Breach/review/build_review_trailer.py"`. Dependencies: Pillow and imageio-ffmpeg. `edit_decisions.json` records the source cuts. Intermediate renders are ignored by Git.

## Publishing and measurement still required

The public store page still uses the old short title. Apply `steam/steam_title.txt`, the revised short description and About copy in Steamworks, update capsule typography, then upload the approved final trailer. No Steamworks settings, public store content or released demo depot have been changed by this local work.

Export and upload the new demo to collect these events, then verify receipt in GameAnalytics before drawing retention conclusions. Record the build, demo version and date of the change so the old 11-minute cohort can be compared with the instrumented build without mixing populations. This repository contains the event client but does not provide authenticated dashboard access.

## Verification

- Godot 4.6.3 import completed without GDScript parse errors; existing controller-icon headless and shutdown resource warnings remain.
- `DataBreachTelemetrySmoke.gd` checks creation from scene `_ready`, singleton lifetime across scene destruction, context replacement, one-time session milestones, paused heartbeats and compilation of changed gameplay scripts.
- `DataBreachShipPreview.gd` renders the actual idle, thrust and overdrive visuals without running gameplay or writing progress saves.
- The MP4 has been sampled across its timeline to check text placement, branding and the end card. The soundtrack has not had a listening/mix review.

The abandoned Escape experiment is preserved at commit `a33baf1` on the pushed branch `codex/escape-the-prison-block-planet`. Data Breach changes start from `f4ee7fc` on `codex/data-breach-review-feedback`.
