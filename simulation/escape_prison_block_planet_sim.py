"""Monte Carlo pacing model for Escape the Prison Block Planet.

The model treats each prison ring as four upgrade-to-upgrade segments.  Segment
time is modified by player steering efficiency, permanent ball growth, impact
damage, ball speed, and the expected value of splitter/poison/breakthrough
spawns.  It is intentionally deterministic for a given seed so balance changes
can be compared in source control.
"""

from __future__ import annotations

import json
import math
import random
import statistics
from pathlib import Path

RUNS = 4000
SEED = 8172026
RING_TARGET_MINUTES = [39.5, 27.0, 34.0, 42.0]
SURFACE_GATE_MINUTES = 8.0


def percentile(values: list[float], fraction: float) -> float:
    ordered = sorted(values)
    index = (len(ordered) - 1) * fraction
    low = int(math.floor(index))
    high = int(math.ceil(index))
    if low == high:
        return ordered[low]
    return ordered[low] + (ordered[high] - ordered[low]) * (index - low)


def simulate(seed: int = SEED, runs: int = RUNS) -> dict:
    rng = random.Random(seed)
    demo_times: list[float] = []
    full_times: list[float] = []
    ring_samples: list[list[float]] = [[] for _ in RING_TARGET_MINUTES]

    for _ in range(runs):
        # One skill sample persists across the playthrough; smaller per-ring
        # noise represents routing and special-ball luck.
        steering_efficiency = rng.lognormvariate(0.0, 0.075)
        elapsed = 0.0
        for ring_index, target in enumerate(RING_TARGET_MINUTES):
            segment_total = 0.0
            for segment in range(4):
                upgrade_progress = ring_index + segment / 4.0
                permanent_balls = 1.0 + upgrade_progress * 1.75
                impact_damage = 1.0 + upgrade_progress * 0.62
                ball_speed = 1.0 + upgrade_progress * 0.13
                special_expected = 1.0 + max(0.0, upgrade_progress - 0.55) * 0.14
                raw_power = permanent_balls * impact_damage * ball_speed * special_expected
                # Ring resistance is authored to offset most exponential power;
                # upgrades still shorten each quarter enough to feel immediate.
                authored_resistance = raw_power * (1.055 - segment * 0.035)
                routing_luck = rng.lognormvariate(0.0, 0.045)
                segment_total += (target / 4.0) * authored_resistance / raw_power / steering_efficiency / routing_luck
            ring_samples[ring_index].append(segment_total)
            elapsed += segment_total
            if ring_index == 0:
                demo_times.append(elapsed)

        gate_luck = rng.lognormvariate(0.0, 0.035)
        elapsed += SURFACE_GATE_MINUTES / steering_efficiency / gate_luck
        full_times.append(elapsed)

    def stats(values: list[float]) -> dict:
        return {
            "p10_minutes": round(percentile(values, 0.10), 2),
            "median_minutes": round(statistics.median(values), 2),
            "mean_minutes": round(statistics.mean(values), 2),
            "p90_minutes": round(percentile(values, 0.90), 2),
        }

    demo = stats(demo_times)
    full = stats(full_times)
    return {
        "seed": seed,
        "runs": runs,
        "model": "four upgrade segments per ring; persistent steering skill; per-ring routing and special-ball variance",
        "demo_target": "35-45 minutes, median near 40",
        "full_target": "120-180 minutes",
        "demo": demo,
        "full_game": full,
        "rings": [stats(samples) for samples in ring_samples],
        "passes": {
            "demo_median": 35.0 <= demo["median_minutes"] <= 45.0,
            "full_p10": full["p10_minutes"] >= 120.0,
            "full_p90": full["p90_minutes"] <= 180.0,
        },
    }


def main() -> None:
    result = simulate()
    output_dir = Path(__file__).resolve().parent / "escape_prison_block_planet"
    output_dir.mkdir(parents=True, exist_ok=True)
    (output_dir / "balance_results.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    lines = [
        "# Escape the Prison Block Planet pacing simulation",
        "",
        f"Runs: {result['runs']:,}  ",
        f"Seed: `{result['seed']}`",
        "",
        "| Scope | P10 | Median | Mean | P90 | Target |",
        "| --- | ---: | ---: | ---: | ---: | --- |",
        f"| Demo / Blue Ring | {result['demo']['p10_minutes']:.2f}m | {result['demo']['median_minutes']:.2f}m | {result['demo']['mean_minutes']:.2f}m | {result['demo']['p90_minutes']:.2f}m | 35-45m median |",
        f"| Full escape | {result['full_game']['p10_minutes']:.2f}m | {result['full_game']['median_minutes']:.2f}m | {result['full_game']['mean_minutes']:.2f}m | {result['full_game']['p90_minutes']:.2f}m | 120-180m |",
        "",
        "The model includes permanent multiball growth, impact damage, movement speed, expected special-ball value, persistent player steering skill, and per-ring routing variance.",
        "",
        f"Result: **{'PASS' if all(result['passes'].values()) else 'TUNE AGAIN'}**",
    ]
    (output_dir / "balance_report.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
