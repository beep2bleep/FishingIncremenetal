# Railway Fury 0.14 — December 14, 2026

New players enter their first run directly after Play, skipping the upgrade
screen. The controls tutorial remains available. Returning players open upgrades,
including players who abandoned their first run. Direct launch and launcher Play
use the same saved-history routing.

Stretches with no living enemy within weapon range advance at 3× speed. Enemy
range is independent of aim and lane. The simulation checks range after each
normal-size physics step and immediately stops fast-forward when an enemy enters
range. Pause, results, menus and real active play-time tracking retain their
existing timing.

Both Steam Windows release packages were exported and uploaded successfully:

| Edition | App | Depot | Build ID |
| --- | --- | --- | --- |
| Full | 5520300 | 5520301 | 27387864 |
| Demo | 5520330 | 5520331 | 27387866 |

Both builds are verified live on Steam's default branches. Full activation
completed December 14, 2026; the demo's Steam Mobile confirmation was approved
and its default branch was subsequently verified. The full app remains prerelease;
setting its build live does not release the app for public purchase. No itch
builds or store pages were changed for this release.

Validation passed: 22 independent packaged-runtime checks per Steam edition and
14 source pacing checks and 39 controller utility-button checks using the isolated
RailwayFuryControllerQA profile.
Packaged checks cover version, edition routing, SDK, analytics configuration,
assets, first-play/returning-player routing, 3× downtime, normal combat speed,
pause, automatic firing and progression gates. Source checks additionally cover
enemies entering range within a frame, dead enemies and results.

Godot's existing headless shader, missing shared-game data and shutdown resource
warnings remain in the logs; there were no script errors in the successful probes.
Build hashes and source fingerprints are in
`StoreAssets_RailwayFury/steam/build-manifest-0.14.json`.
