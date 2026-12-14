"""Record verified Steam 0.14 artifacts and SteamPipe upload receipts."""
import argparse
import datetime
import hashlib
import json
import re
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('--upload-log', type=Path, required=True)
parser.add_argument('--full-live', action='store_true', help='Use only after verifying the full default branch in Steamworks')
parser.add_argument('--demo-live', action='store_true', help='Use only after verifying the demo default branch in Steamworks')
args = parser.parse_args()
root = Path(__file__).resolve().parents[2]
project = root / 'FeedingABlackHoldGame'
version = re.search(r'^config/version="([^"]+)"', (project / 'project.godot').read_text(encoding='utf-8-sig'), re.M)[1]
assert version == '0.14', 'This receipt is specific to release 0.14'
uploaded = dict(re.findall(r'Successfully finished AppID (\d+) build \(BuildID (\d+)\)', args.upload_log.read_text(encoding='utf-8-sig')))
assert set(uploaded) == {'5520300', '5520330'}, 'Both Steam upload receipts are required'
for edition in ['Full', 'Demo']:
    log = (root / f'tools/railway_steam/probe_{edition}.log').read_text(encoding='utf-8-sig')
    assert 'STEAM PACK: 22 checks; 0 failures' in log and 'SCRIPT ERROR' not in log, f'{edition} package verification is required'
for fixture, receipt in [('VerifyFirstPlayPacing', 'FIRST PLAY PACING: 14 checks; 0 failures'),
                         ('VerifyUtilityStart', 'UTILITY START: 39 checks; 0 failures')]:
    log = (root / f'.validation/{fixture}_0.14.log').read_text(encoding='utf-8-sig')
    assert receipt in log and 'SCRIPT ERROR' not in log, f'{fixture} verification is required'
result = {
    'version': version,
    'generated_utc': datetime.datetime.now(datetime.timezone.utc).isoformat(),
    'qa': {'steam_full_pack': 22, 'steam_demo_pack': 22, 'source_first_play_pacing': 14,
           'source_utility_start': 39, 'failures': 0},
    'steam': {
        'full_app': 5520300, 'demo_app': 5520330,
        'full_build': int(uploaded['5520300']), 'demo_build': int(uploaded['5520330']),
        'uploaded': True, 'set_live': args.full_live and args.demo_live,
        'full_live_verified': args.full_live, 'demo_live_verified': args.demo_live,
        'branch': 'default',
    },
    'binaries': {}, 'sources': {},
}
for edition in ['Full', 'Demo']:
    folder = root / 'Build - RailwayFury/Steam' / edition
    for path in sorted(folder.rglob('*')):
        if path.is_file() and path.suffix not in ['.log'] and path.name != 'steam_appid.txt':
            result['binaries'][f'Steam/{edition}/{path.relative_to(folder).as_posix()}'] = {
                'bytes': path.stat().st_size,
                'sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
            }
for name in ['project.godot', 'Util.gd', 'Core/Boot/GameLauncher.gd',
             'Games/RowDivers/RowDiversProgress.gd', 'Games/RowDivers/Scenes/RowDiversBattleScene.gd']:
    result['sources'][name] = hashlib.sha256((project / name).read_bytes()).hexdigest()
text = json.dumps(result, indent=2) + '\n'
(root / 'Build - RailwayFury/build_manifest_0.14.json').write_text(text, encoding='utf8')
for name in ['build-manifest.json', 'build-manifest-0.14.json']:
    (project / 'StoreAssets_RailwayFury/steam' / name).write_text(text, encoding='utf8')
print(f"Recorded Steam 0.14: Full {uploaded['5520300']} live={args.full_live}, Demo {uploaded['5520330']} live={args.demo_live}.")
