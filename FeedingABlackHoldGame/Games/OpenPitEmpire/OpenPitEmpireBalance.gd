extends RefCounted
class_name OpenPitEmpireBalance

const MAX_DEPTH_LEVEL := 5
const MIN_START_DEPTH_LEVEL := 1
const PLANET_LAYOUT_VERSION := 5
const DEMO_PROJECT_SETTING := "global/Demo"
const DEMO_CASH_LOCK_START_ID := "mirror_saws"
const DEMO_XP_LOCK_START_ID := "graveyard_index"
const DEMO_MINEABLE_MAX_LAYER := 2
const BASE_BALL_SPEED := 90.0
const ESCAPE_RUN_TIME_SCALE := 1.55
const XP_PREFIX := "xp:"
const CORE_PREFIX := "core:"
const XP_ORDER := [
    "packet_sniffer", "trace_scrubber", "heap_climber", "cache_warmers",
    "deep_scan", "sidechannel", "zero_day", "crash_cartography",
    "kernel_rehearsal", "deep_manifest", "thermal_mapping", "vault_heuristics",
    "graveyard_index", "mirror_daemons", "inversion_ledger", "fault_oracles",
    "null_archive", "ash_scriptures"
]
const XP_LAYOUT := {
    "xp:packet_sniffer": Vector2(-4, 2),
    "xp:trace_scrubber": Vector2(-5, 3),
    "xp:heap_climber": Vector2(-4, 3),
    "xp:cache_warmers": Vector2(-3, 3),
    "xp:deep_scan": Vector2(-5, 4),
    "xp:sidechannel": Vector2(-3, 4),
    "xp:zero_day": Vector2(-4, 5),
    "xp:crash_cartography": Vector2(-5, 6),
    "xp:kernel_rehearsal": Vector2(-4, 6),
    "xp:deep_manifest": Vector2(-3, 6),
    "xp:thermal_mapping": Vector2(-5, 7),
    "xp:vault_heuristics": Vector2(-3, 7),
    "xp:graveyard_index": Vector2(-4, 8),
    "xp:mirror_daemons": Vector2(-5, 9),
    "xp:inversion_ledger": Vector2(-4, 9),
    "xp:fault_oracles": Vector2(-3, 9),
    "xp:null_archive": Vector2(-5, 10),
    "xp:ash_scriptures": Vector2(-3, 10),
}
const XP_CONNECTIONS := {
    "xp:packet_sniffer": [],
    "xp:trace_scrubber": ["xp:packet_sniffer"],
    "xp:heap_climber": ["xp:packet_sniffer"],
    "xp:cache_warmers": ["xp:packet_sniffer"],
    "xp:deep_scan": ["xp:trace_scrubber"],
    "xp:sidechannel": ["xp:cache_warmers"],
    "xp:zero_day": ["xp:sidechannel"],
    "xp:crash_cartography": ["xp:zero_day"],
    "xp:kernel_rehearsal": ["xp:zero_day"],
    "xp:deep_manifest": ["xp:zero_day"],
    "xp:thermal_mapping": ["xp:crash_cartography"],
    "xp:vault_heuristics": ["xp:deep_manifest"],
    "xp:graveyard_index": ["xp:vault_heuristics"],
    "xp:mirror_daemons": ["xp:graveyard_index"],
    "xp:inversion_ledger": ["xp:graveyard_index"],
    "xp:fault_oracles": ["xp:graveyard_index"],
    "xp:null_archive": ["xp:mirror_daemons"],
    "xp:ash_scriptures": ["xp:fault_oracles"],
}
const XP_UPGRADES := {
    "packet_sniffer": {"base_cost": 5, "cost_mult": 2.20, "max_level": 6, "label": "Packet Sniffer", "summary": "+28% XP and +4% global damage from mined blocks per level.", "icon": "X", "effects": {"xp_gain_mult": 0.28, "global_damage_mult": 0.04}},
    "trace_scrubber": {"base_cost": 7, "cost_mult": 2.20, "max_level": 6, "label": "Trace Scrubber", "summary": "+7 seconds of run time per level.", "icon": "T", "effects": {"fuel_expand": 7.0}},
    "heap_climber": {"base_cost": 10, "cost_mult": 2.20, "max_level": 6, "label": "Heap Climber", "summary": "+34 cargo capacity per level.", "icon": "H", "effects": {"cargo_expand": 34.0}},
    "cache_warmers": {"base_cost": 12, "cost_mult": 2.20, "max_level": 6, "label": "Cache Warmers", "summary": "+30 move speed per level.", "icon": "C", "effects": {"speed": 30.0}},
    "deep_scan": {"base_cost": 54, "cost_mult": 1.94, "max_level": 7, "label": "Deep Scan", "summary": "+14 range and pickup radius per level.", "icon": "D", "effects": {"range": 14.0, "magnet": 14.0}},
    "sidechannel": {"base_cost": 130, "cost_mult": 1.98, "max_level": 7, "label": "Sidechannel", "summary": "+4 payout per block per level.", "icon": "S", "effects": {"resource_flat": 4.0}},
    "zero_day": {"base_cost": 240, "cost_mult": 2.08, "max_level": 6, "label": "Zero-Day", "summary": "+32% XP from mined blocks per level.", "icon": "Z", "effects": {"xp_gain_mult": 0.32}},
    "crash_cartography": {"base_cost": 220, "cost_mult": 2.08, "max_level": 6, "label": "Crash Cartography", "summary": "+12% global damage per level.", "icon": "M", "effects": {"global_damage_mult": 0.12}},
    "kernel_rehearsal": {"base_cost": 180, "cost_mult": 2.12, "max_level": 6, "label": "Kernel Rehearsal", "summary": "+12% damage to daemon cores per level.", "icon": "K", "effects": {"core_damage_mult": 0.12}},
    "deep_manifest": {"base_cost": 260, "cost_mult": 2.10, "max_level": 8, "label": "Deep Manifest", "summary": "+6 payout and +5% global damage per level.", "icon": "M", "effects": {"resource_flat": 6.0, "global_damage_mult": 0.05}},
    "thermal_mapping": {"base_cost": 520, "cost_mult": 2.12, "max_level": 8, "label": "Thermal Mapping", "summary": "+16 range and +20 move speed per level.", "icon": "T", "effects": {"range": 16.0, "speed": 20.0}},
    "vault_heuristics": {"base_cost": 340, "cost_mult": 2.12, "max_level": 8, "label": "Vault Heuristics", "summary": "+7 damage and +10 range per level.", "icon": "V", "effects": {"damage_flat": 7.0, "range": 10.0}},
    "graveyard_index": {"base_cost": 750, "cost_mult": 2.14, "max_level": 8, "label": "Graveyard Index", "summary": "+14% XP and +6 payout per level.", "icon": "G", "effects": {"xp_gain_mult": 0.14, "resource_flat": 6.0}},
    "mirror_daemons": {"base_cost": 1100, "cost_mult": 2.16, "max_level": 9, "label": "Mirror Daemons", "summary": "Unlocks deeper electric chaining and +1 range step per level.", "icon": "M", "effects": {"electric_unlock": true, "electric_range": 1}},
    "inversion_ledger": {"base_cost": 1850, "cost_mult": 2.18, "max_level": 9, "label": "Inversion Ledger", "summary": "+16% XP and +8 payout per level.", "icon": "I", "effects": {"xp_gain_mult": 0.16, "resource_flat": 8.0}},
    "fault_oracles": {"base_cost": 2800, "cost_mult": 2.20, "max_level": 10, "label": "Fault Oracles", "summary": "Unlock chain lightning and add +1 chain depth per level.", "icon": "F", "effects": {"chain_lightning_unlock": true, "electric_chain": 1}},
    "null_archive": {"base_cost": 4300, "cost_mult": 2.22, "max_level": 10, "label": "Null Archive", "summary": "Boost resonance and chain depth per level.", "icon": "N", "effects": {"resonance_enhance": 0.25, "electric_chain": 1}},
    "ash_scriptures": {"base_cost": 6800, "cost_mult": 2.24, "max_level": 10, "label": "Ash Scriptures", "summary": "Late inversion scripture: more XP and resonance per level.", "icon": "A", "effects": {"xp_gain_mult": 0.18, "resonance_enhance": 0.2}},
}
const XP_DEMO_BLOCK_BY_ID := {
    "packet_sniffer": 1,
    "trace_scrubber": 1,
    "heap_climber": 1,
    "cache_warmers": 1,
    "deep_scan": 1,
    "sidechannel": 1,
    "zero_day": 2,
    "crash_cartography": 2,
    "kernel_rehearsal": 2,
    "deep_manifest": 2,
    "thermal_mapping": 2,
    "vault_heuristics": 2,
    "graveyard_index": 3,
    "mirror_daemons": 3,
    "inversion_ledger": 3,
    "fault_oracles": 3,
    "null_archive": 3,
    "ash_scriptures": 3,
}
const REWARD_CORE_UPGRADES := [
    "clear_proxy_25", "clear_proxy_50", "clear_proxy_75",
    "clear_cipher_25", "clear_cipher_50", "clear_cipher_75",
    "clear_ghost_25", "clear_ghost_50", "clear_ghost_75",
    "clear_kernel_25", "clear_kernel_50", "clear_kernel_75",
]

const CORE_ORDER := [
    "clear_proxy_25", "clear_proxy_50", "clear_proxy_75",
    "clear_cipher_25", "clear_cipher_50", "clear_cipher_75",
    "clear_ghost_25", "clear_ghost_50", "clear_ghost_75",
    "clear_kernel_25", "clear_kernel_50", "clear_kernel_75",
    "core_detect", "spawn_direction", "brake",
    "barrier_regen", "return_shortcut", "emergency_return",
    "core_focus", "countermeasure_bridge", "kernel_breach", "core_stasis", "center_unlock",
    "core_siphon", "salvage_limiter", "mantle_permits",
    "inversion_tether", "voidfire_brakes", "mirror_keys",
    "fault_insulation", "null_anchor", "ash_ward", "autopilot_drone",
    "planet_mastery", "countermeasure_suite"
]
const CORE_LAYOUT := {
    "core:clear_proxy_25": Vector2(-2, -2),
    "core:clear_proxy_50": Vector2(-2, -4),
    "core:clear_proxy_75": Vector2(-2, -6),
    "core:clear_cipher_25": Vector2(-1, -2),
    "core:clear_cipher_50": Vector2(-1, -4),
    "core:clear_cipher_75": Vector2(-1, -6),
    "core:clear_ghost_25": Vector2(0, -2),
    "core:clear_ghost_50": Vector2(0, -4),
    "core:clear_ghost_75": Vector2(0, -6),
    "core:clear_kernel_25": Vector2(1, -2),
    "core:clear_kernel_50": Vector2(1, -4),
    "core:clear_kernel_75": Vector2(1, -6),
    "core:core_detect": Vector2(3, 2),
    "core:spawn_direction": Vector2(5, 2),
    "core:brake": Vector2(7, 2),
    "core:barrier_regen": Vector2(3, 4),
    "core:return_shortcut": Vector2(5, 4),
    "core:emergency_return": Vector2(7, 4),
    "core:core_focus": Vector2(3, 6),
    "core:countermeasure_bridge": Vector2(5, 6),
    "core:kernel_breach": Vector2(7, 6),
    "core:core_stasis": Vector2(3, 8),
    "core:center_unlock": Vector2(5, 8),
    "core:core_siphon": Vector2(7, 8),
    "core:salvage_limiter": Vector2(3, 10),
    "core:mantle_permits": Vector2(5, 10),
    "core:inversion_tether": Vector2(7, 10),
    "core:voidfire_brakes": Vector2(3, 12),
    "core:mirror_keys": Vector2(5, 12),
    "core:fault_insulation": Vector2(7, 12),
    "core:null_anchor": Vector2(3, 14),
    "core:ash_ward": Vector2(5, 14),
    "core:autopilot_drone": Vector2(7, 14),
    "core:planet_mastery": Vector2(5, 16),
    "core:countermeasure_suite": Vector2(5, 18),
}
const CORE_CONNECTIONS := {
    "core:clear_proxy_25": [],
    "core:clear_proxy_50": ["core:clear_proxy_25"],
    "core:clear_proxy_75": ["core:clear_proxy_50"],
    "core:clear_cipher_25": [],
    "core:clear_cipher_50": ["core:clear_cipher_25"],
    "core:clear_cipher_75": ["core:clear_cipher_50"],
    "core:clear_ghost_25": [],
    "core:clear_ghost_50": ["core:clear_ghost_25"],
    "core:clear_ghost_75": ["core:clear_ghost_50"],
    "core:clear_kernel_25": [],
    "core:clear_kernel_50": ["core:clear_kernel_25"],
    "core:clear_kernel_75": ["core:clear_kernel_50"],
    "core:core_detect": [],
    "core:spawn_direction": ["core:core_detect"],
    "core:brake": ["core:spawn_direction"],
    "core:barrier_regen": ["core:brake"],
    "core:return_shortcut": ["core:barrier_regen"],
    "core:emergency_return": ["core:return_shortcut"],
    "core:core_focus": ["core:emergency_return"],
    "core:countermeasure_bridge": ["core:core_focus"],
    "core:kernel_breach": ["core:countermeasure_bridge"],
    "core:core_stasis": ["core:kernel_breach"],
    "core:center_unlock": ["core:core_stasis"],
    "core:core_siphon": ["core:center_unlock"],
    "core:salvage_limiter": ["core:core_siphon"],
    "core:mantle_permits": ["core:salvage_limiter"],
    "core:inversion_tether": ["core:mantle_permits"],
    "core:voidfire_brakes": ["core:inversion_tether"],
    "core:mirror_keys": ["core:voidfire_brakes"],
    "core:fault_insulation": ["core:mirror_keys"],
    "core:null_anchor": ["core:fault_insulation"],
    "core:ash_ward": ["core:null_anchor"],
    "core:autopilot_drone": ["core:ash_ward"],
    "core:planet_mastery": ["core:autopilot_drone"],
    "core:countermeasure_suite": ["core:planet_mastery"],
}
const CORE_UPGRADES := {
    "clear_proxy_25": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Proxy Cache 25%", "summary": "Auto-awarded at 25% clear of Proxy Cache. Adds +50% global damage.", "icon": "P", "effects": {"global_damage_mult": 0.50}},
    "clear_proxy_50": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Proxy Cache 50%", "summary": "Auto-awarded at 50% clear of Proxy Cache. Adds +50% global damage.", "icon": "P", "effects": {"global_damage_mult": 0.50}},
    "clear_proxy_75": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Proxy Cache 75%", "summary": "Auto-awarded at 75% clear of Proxy Cache. Adds +50% global damage.", "icon": "P", "effects": {"global_damage_mult": 0.50}},
    "clear_cipher_25": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Cipher Depths 25%", "summary": "Auto-awarded at 25% clear of Cipher Depths. Adds +50% global damage.", "icon": "C", "effects": {"global_damage_mult": 0.50}},
    "clear_cipher_50": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Cipher Depths 50%", "summary": "Auto-awarded at 50% clear of Cipher Depths. Adds +50% global damage.", "icon": "C", "effects": {"global_damage_mult": 0.50}},
    "clear_cipher_75": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Cipher Depths 75%", "summary": "Auto-awarded at 75% clear of Cipher Depths. Adds +50% global damage.", "icon": "C", "effects": {"global_damage_mult": 0.50}},
    "clear_ghost_25": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Ghost Sector 25%", "summary": "Auto-awarded at 25% clear of Ghost Sector. Adds +50% global damage.", "icon": "G", "effects": {"global_damage_mult": 0.50}},
    "clear_ghost_50": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Ghost Sector 50%", "summary": "Auto-awarded at 50% clear of Ghost Sector. Adds +50% global damage.", "icon": "G", "effects": {"global_damage_mult": 0.50}},
    "clear_ghost_75": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Ghost Sector 75%", "summary": "Auto-awarded at 75% clear of Ghost Sector. Adds +50% global damage.", "icon": "G", "effects": {"global_damage_mult": 0.50}},
    "clear_kernel_25": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Kernel Vault 25%", "summary": "Auto-awarded at 25% clear of Kernel Vault. Adds +50% global damage.", "icon": "K", "effects": {"global_damage_mult": 0.50}},
    "clear_kernel_50": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Kernel Vault 50%", "summary": "Auto-awarded at 50% clear of Kernel Vault. Adds +50% global damage.", "icon": "K", "effects": {"global_damage_mult": 0.50}},
    "clear_kernel_75": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Kernel Vault 75%", "summary": "Auto-awarded at 75% clear of Kernel Vault. Adds +50% global damage.", "icon": "K", "effects": {"global_damage_mult": 0.50}},
    "core_detect": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Signal Sniffer", "summary": "Shows daemon weak points and adds +10% core damage.", "icon": "C", "effects": {"core_damage_mult": 0.10}},
    "spawn_direction": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Auto Vent", "summary": "Automatically triggers full power when charged, but manual activation still works.", "icon": "A", "effects": {"power_auto_trigger": true}},
    "brake": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Pressure Vent", "summary": "Improves steering response and adds +35 move speed.", "icon": "P", "effects": {"speed": 35.0}},
    "barrier_regen": {"base_cost": 2, "cost_mult": 1.0, "max_level": 1, "label": "Barrier Patch", "summary": "Restore 1 barrier after each successful extraction.", "icon": "B", "effects": {"barrier": 1}},
    "return_shortcut": {"base_cost": 2, "cost_mult": 1.0, "max_level": 1, "label": "Backdoor Exit", "summary": "Makes the surface extraction zone larger and opens a small exit at the deepest defeated kernel.", "icon": "E", "effects": {}},
    "emergency_return": {"base_cost": 2, "cost_mult": 1.0, "max_level": 1, "label": "Panic Tunnel", "summary": "Fuel failure triggers an emergency extraction instead of losing the run.", "icon": "P", "effects": {}},
    "core_focus": {"base_cost": 3, "cost_mult": 1.0, "max_level": 1, "label": "Daemon Focus", "summary": "Improves lock-on against daemon cores and adds +25% core damage.", "icon": "D", "effects": {"core_damage_mult": 0.25}},
    "countermeasure_bridge": {"base_cost": 2, "cost_mult": 1.0, "max_level": 1, "label": "Countermeasure Bridge", "summary": "Unlocks Red Sky Defense and Deepcore countermeasure fights, then returns to Data Breach Inc.", "icon": "B", "effects": {}},
    "kernel_breach": {"base_cost": 3, "cost_mult": 1.0, "max_level": 1, "label": "Kernel Breach", "summary": "Breach the kernel tier and add +12% core damage.", "icon": "K", "effects": {"core_damage_mult": 0.12}},
    "core_stasis": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Core Stasis", "summary": "Fuel stops draining while your rig is inside a live core circle.", "icon": "S", "effects": {"core_fuel_stasis": true}},
    "center_unlock": {"base_cost": 4, "cost_mult": 1.0, "max_level": 1, "label": "Root Access", "summary": "Unlock attacks against the deepest root kernel at the center.", "icon": "R", "effects": {}},
    "core_siphon": {"base_cost": 4, "cost_mult": 1.0, "max_level": 1, "label": "Core Siphon", "summary": "Add +10 payout per block after each daemon breach.", "icon": "S", "effects": {"resource_flat": 10.0}},
    "salvage_limiter": {"base_cost": 5, "cost_mult": 1.0, "max_level": 1, "label": "Salvage Limiter", "summary": "Keep 50% of your haul even on a failed run.", "icon": "L", "effects": {"fuel_loss_reduce": 0.5}},
    "mantle_permits": {"base_cost": 7, "cost_mult": 1.0, "max_level": 1, "label": "Mantle Permits", "summary": "Deep permit layer breaker. Adds +12% global damage.", "icon": "M", "effects": {"global_damage_mult": 0.12}},
    "inversion_tether": {"base_cost": 6, "cost_mult": 1.0, "max_level": 1, "label": "Inversion Tether", "summary": "Unlock deeper resonance control and add +0.3 resonance power.", "icon": "I", "effects": {"resonance_unlock": true, "resonance_enhance": 0.3}},
    "voidfire_brakes": {"base_cost": 8, "cost_mult": 1.0, "max_level": 1, "label": "Voidfire Brakes", "summary": "Stabilize late pits and add +45 move speed.", "icon": "V", "effects": {"speed": 45.0}},
    "mirror_keys": {"base_cost": 9, "cost_mult": 1.0, "max_level": 1, "label": "Mirror Keys", "summary": "Unlock crit routing and add +14 damage.", "icon": "M", "effects": {"critical_unlock": true, "damage_flat": 14.0}},
    "fault_insulation": {"base_cost": 10, "cost_mult": 1.0, "max_level": 1, "label": "Fault Insulation", "summary": "Adds 1 barrier for late inversion routes.", "icon": "F", "effects": {"barrier": 1}},
    "null_anchor": {"base_cost": 12, "cost_mult": 1.0, "max_level": 1, "label": "Null Anchor", "summary": "Anchors extra targeting lanes for one more multi-target beam.", "icon": "N", "effects": {"multi_laser": 1}},
    "ash_ward": {"base_cost": 14, "cost_mult": 1.0, "max_level": 1, "label": "Ash Ward", "summary": "Adds 1 barrier and empowers overdrive.", "icon": "A", "effects": {"barrier": 1, "overdrive_enhance": true}},
    "autopilot_drone": {"base_cost": 12, "cost_mult": 1.0, "max_level": 1, "label": "Autopilot Drone", "summary": "Adds one light support drone for autopilot-heavy late sorties.", "icon": "A", "effects": {"drone_unlock": true, "drone_add": 1, "drone_damage_up": 6.0, "drone_fire_rate": 0.08}},
    "planet_mastery": {"base_cost": 14, "cost_mult": 1.0, "max_level": 1, "label": "Demo Lock Override", "summary": "After clearing the pit, unlock full regeneration control.", "icon": "O", "effects": {"global_resource_mult": 0.15}},
    "countermeasure_suite": {"base_cost": 1, "cost_mult": 1.0, "max_level": 1, "label": "Full Countermeasures", "summary": "Unlock the full Red Sky Defense and Deepcore games, including their leaderboards.", "icon": "F", "effects": {}},
}

const PHASE_BRIDGES := {
    2: {"gate": "ore_appraisal", "entry": "barrier_mesh"},
    3: {"gate": "daemon_lances", "entry": "root_breaker"},
    4: {"gate": "fault_charges", "entry": "void_cutters"},
    5: {"gate": "abyssal_rigs", "entry": "mirror_saws"},
}

const PHASE_NODE_ORDER := {
    1: ["start", "minimap", "laser_cutter", "cargo_racks", "fuel_cells", "rapid_cycle", "ore_appraisal", "survey_drone"],
    2: ["barrier_mesh", "shock_bits", "breach_drones", "salvage_contract", "funnel_resonance", "daemon_lances", "tunnel_drone", "drone_frenzy_link"],
    3: ["root_breaker", "overburn_reactors", "seismic_lattice", "auto_salvage", "mantle_drills", "fault_charges", "strata_drone", "drone_frenzy_thrusters"],
    4: ["void_cutters", "inversion_drives", "vault_pulsers", "gravity_wells", "abyssal_rigs", "core_mining_drone", "drone_frenzy_harvesters", "drone_split_lasers"],
    5: ["mirror_saws", "fault_harpoons", "null_borers", "ash_crowns", "drone_frenzy_matrix", "mining_speed_servos", "mining_speed_coolant", "mining_speed_overdrive"],
}

const PHASE_COLS := 3
const PHASE_OFFSETS := {
    1: Vector2(2, 2),
    2: Vector2(12, 2),
    3: Vector2(12, 12),
    4: Vector2(2, 12),
    5: Vector2(2, 22),
}

const UPGRADE_CELL_OVERRIDES := {
    "minimap": Vector2(0, 2),
    "laser_cutter": Vector2(-1, 3),
    "cargo_racks": Vector2(0, 3),
    "fuel_cells": Vector2(1, 3),
    "rapid_cycle": Vector2(-1, 4),
    "ore_appraisal": Vector2(1, 4),
    "survey_drone": Vector2(0, 5),
    "barrier_mesh": Vector2(0, 6),
    "shock_bits": Vector2(-1, 7),
    "breach_drones": Vector2(0, 7),
    "salvage_contract": Vector2(1, 7),
    "funnel_resonance": Vector2(-1, 8),
    "tunnel_drone": Vector2(0, 8),
    "daemon_lances": Vector2(1, 8),
    "drone_frenzy_link": Vector2(0, 9),
    "root_breaker": Vector2(0, 10),
    "overburn_reactors": Vector2(-1, 11),
    "seismic_lattice": Vector2(0, 11),
    "auto_salvage": Vector2(1, 11),
    "mantle_drills": Vector2(-1, 12),
    "strata_drone": Vector2(0, 12),
    "fault_charges": Vector2(1, 12),
    "drone_frenzy_thrusters": Vector2(0, 13),
    "void_cutters": Vector2(0, 14),
    "inversion_drives": Vector2(-1, 15),
    "vault_pulsers": Vector2(0, 15),
    "gravity_wells": Vector2(1, 15),
    "drone_split_lasers": Vector2(-1, 16),
    "core_mining_drone": Vector2(0, 16),
    "abyssal_rigs": Vector2(1, 16),
    "drone_frenzy_harvesters": Vector2(0, 17),
    "mirror_saws": Vector2(0, 18),
    "fault_harpoons": Vector2(-1, 19),
    "null_borers": Vector2(0, 19),
    "ash_crowns": Vector2(1, 19),
    "drone_frenzy_matrix": Vector2(-1, 20),
    "mining_speed_servos": Vector2(1, 20),
    "mining_speed_coolant": Vector2(1, 21),
    "mining_speed_overdrive": Vector2(1, 22),
}

const UPGRADE_DEPENDENCY_OVERRIDES := {
    "minimap": "",
    "laser_cutter": "minimap",
    "cargo_racks": "minimap",
    "fuel_cells": "minimap",
    "rapid_cycle": "laser_cutter",
    "ore_appraisal": "fuel_cells",
    "survey_drone": "cargo_racks",
    "barrier_mesh": "ore_appraisal",
    "shock_bits": "barrier_mesh",
    "breach_drones": "barrier_mesh",
    "salvage_contract": "barrier_mesh",
    "funnel_resonance": "shock_bits",
    "tunnel_drone": "breach_drones",
    "daemon_lances": "salvage_contract",
    "drone_frenzy_link": "tunnel_drone",
    "root_breaker": "daemon_lances",
    "overburn_reactors": "root_breaker",
    "seismic_lattice": "root_breaker",
    "auto_salvage": "root_breaker",
    "mantle_drills": "overburn_reactors",
    "strata_drone": "seismic_lattice",
    "fault_charges": "auto_salvage",
    "drone_frenzy_thrusters": "strata_drone",
    "void_cutters": "fault_charges",
    "inversion_drives": "void_cutters",
    "vault_pulsers": "void_cutters",
    "gravity_wells": "void_cutters",
    "drone_split_lasers": "inversion_drives",
    "core_mining_drone": "vault_pulsers",
    "abyssal_rigs": "gravity_wells",
    "drone_frenzy_harvesters": "core_mining_drone",
    "mirror_saws": "abyssal_rigs",
    "fault_harpoons": "mirror_saws",
    "null_borers": "mirror_saws",
    "ash_crowns": "mirror_saws",
    "drone_frenzy_matrix": "fault_harpoons",
    "mining_speed_servos": "ash_crowns",
    "mining_speed_coolant": "mining_speed_servos",
    "mining_speed_overdrive": "mining_speed_coolant",
}

const RAW_NODE_DATA := {
    "laser_cutter": {"base_cost": 8, "cost_mult": 2.40, "max_level": 10, "phase": 1, "label": "Impact Core", "summary": "+4 ball impact damage per level.", "icon": "I", "effects": {"damage_flat": 4.0, "ball_damage": 0.06}},
    "cargo_racks": {"base_cost": 14, "cost_mult": 2.20, "max_level": 9, "phase": 1, "label": "Ball Rack", "summary": "Adds a ball every 3 raw levels and expands scrap capacity.", "icon": "B", "effects": {"cargo_expand": 42.0, "ball_add_fraction": 0.34}},
    "fuel_cells": {"base_cost": 14, "cost_mult": 2.25, "max_level": 8, "phase": 1, "label": "Escape Thrusters", "summary": "+8 seconds and +20 movement speed per level.", "icon": "T", "effects": {"fuel_expand": 5.0, "speed": 20.0}},
    "survey_drone": {"base_cost": 1400, "cost_mult": 1.0, "max_level": 1, "phase": 1, "label": "Splitter Ball", "summary": "Adds a 7% chance for an obvious magenta splitter ball.", "icon": "S", "effects": {"splitter_chance": 0.07}},
    "auto_salvage": {"base_cost": 95, "cost_mult": 1.0, "max_level": 1, "phase": 3, "label": "Auto Salvage", "summary": "Automatically collects mined cash instantly with no world pickups.", "icon": "A", "effects": {"instant_collect": true}},
    "minimap": {"base_cost": 5, "cost_mult": 1.0, "max_level": 1, "phase": 1, "label": "Minimap", "summary": "Unlock the pit minimap during runs.", "icon": "M", "effects": {"minimap_unlock": true}},
    "rapid_cycle": {"base_cost": 28, "cost_mult": 2.30, "max_level": 9, "phase": 1, "label": "Kinetic Bearings", "summary": "+7% ball movement speed per level.", "icon": "K", "effects": {"ball_speed": 0.07}},
    "ore_appraisal": {"base_cost": 38, "cost_mult": 2.30, "max_level": 9, "phase": 1, "label": "Ore Appraisal", "summary": "+3 payout per mined block per level.", "icon": "$", "effects": {"resource_flat": 3.0}},
    "barrier_mesh": {"base_cost": 140, "cost_mult": 2.00, "max_level": 6, "phase": 2, "label": "Barrier Mesh", "summary": "+1 barrier per level. Buying any phase-2 node unlocks Empire Layer 2 runs after clearing the first layer.", "icon": "B", "effects": {"barrier": 1}},
    "shock_bits": {"base_cost": 190, "cost_mult": 1.92, "max_level": 8, "phase": 2, "label": "Venom Capsule", "summary": "+5 impact damage and +1.5% poison-ball chance per level.", "icon": "P", "effects": {"damage_flat": 5.0, "poison_chance": 0.015, "poison_damage": 0.12}},
    "breach_drones": {"base_cost": 260, "cost_mult": 1.96, "max_level": 8, "phase": 2, "label": "Crusher Ball", "summary": "+1.25% orange crusher-ball chance and +18% special damage per level. Crusher balls still rebound.", "icon": "P", "effects": {"pierce_chance": 0.0125, "special_damage": 0.18}},
    "tunnel_drone": {"base_cost": 4200, "cost_mult": 1.0, "max_level": 1, "phase": 2, "label": "Second Serve", "summary": "Launch one additional permanent ball.", "icon": "+", "effects": {"ball_add": 1}},
    "drone_frenzy_link": {"base_cost": 8500, "cost_mult": 1.0, "max_level": 1, "phase": 2, "label": "Splitter Echo", "summary": "Splitter balls create one more temporary ball and deal more special damage.", "icon": "S", "effects": {"split_children": 1.0, "special_damage": 0.3}},
    "salvage_contract": {"base_cost": 220, "cost_mult": 1.92, "max_level": 8, "phase": 2, "label": "Salvage Contract", "summary": "Keep 8% of your haul on failed runs per level.", "icon": "S", "effects": {"fuel_loss_reduce": 0.08}},
    "funnel_resonance": {"base_cost": 420, "cost_mult": 2.00, "max_level": 8, "phase": 2, "label": "Funnel Resonance", "summary": "Unlock resonance and add +0.25 resonance power per level.", "icon": "N", "effects": {"resonance_unlock": true, "resonance_enhance": 0.25}},
    "daemon_lances": {"base_cost": 520, "cost_mult": 2.02, "max_level": 9, "phase": 2, "label": "Warden Cracker", "summary": "+10 ball damage and +6% damage to fighting nodes per level.", "icon": "W", "effects": {"damage_flat": 10.0, "core_damage_mult": 0.06, "special_damage": 0.08}},
    "root_breaker": {"base_cost": 980, "cost_mult": 2.05, "max_level": 9, "phase": 3, "label": "Root Breaker", "summary": "Unlock 3x daemon core damage and add +18 cargo capacity per level. Buying any phase-3 node unlocks Empire Layer 3 runs after clearing the second layer.", "icon": "X", "effects": {"core_breaker_unlock": true, "cargo_expand": 18.0}},
    "overburn_reactors": {"base_cost": 1800, "cost_mult": 2.05, "max_level": 10, "phase": 3, "label": "Multiball Reactor", "summary": "Adds one ball every 2 raw levels and improves splitter output.", "icon": "M", "effects": {"ball_add_fraction": 0.5, "split_children": 0.2, "cargo_expand": 18.0}},
    "seismic_lattice": {"base_cost": 2600, "cost_mult": 2.08, "max_level": 10, "phase": 3, "label": "Toxic Wake", "summary": "Improves poison duration damage and scrap capacity per level.", "icon": "T", "effects": {"poison_damage": 0.16, "poison_chance": 0.006, "cargo_expand": 20.0}},
    "strata_drone": {"base_cost": 36000, "cost_mult": 1.0, "max_level": 1, "phase": 3, "label": "Third Serve", "summary": "Launch one additional permanent ball.", "icon": "+", "effects": {"ball_add": 1}},
    "drone_frenzy_thrusters": {"base_cost": 120000, "cost_mult": 1.0, "max_level": 1, "phase": 3, "label": "Ricochet Thrusters", "summary": "+20% ball speed and +75 capsule movement speed.", "icon": "R", "effects": {"ball_speed": 0.2, "speed": 75.0}},
    "mantle_drills": {"base_cost": 9000, "cost_mult": 2.10, "max_level": 12, "phase": 3, "label": "Mantle Impacts", "summary": "+11 ball damage, +2% ball damage multiplier, and +23 scrap capacity per level.", "icon": "M", "effects": {"damage_flat": 11.0, "ball_damage": 0.02, "cargo_expand": 23.0}},
    "fault_charges": {"base_cost": 11000, "cost_mult": 2.12, "max_level": 12, "phase": 3, "label": "Super Ball Lottery", "summary": "+1% to spawn a special ball and +9 impact damage per level.", "icon": "%", "effects": {"damage_flat": 9.0, "splitter_chance": 0.0034, "poison_chance": 0.0033, "pierce_chance": 0.0033, "cargo_expand": 23.0}},
    "void_cutters": {"base_cost": 4200, "cost_mult": 2.12, "max_level": 14, "phase": 4, "label": "Crusher Tuning", "summary": "+1% crusher-ball chance, +9 ball damage, and +31 scrap capacity per level.", "icon": "V", "effects": {"pierce_chance": 0.01, "damage_flat": 9.0, "cargo_expand": 31.0}},
    "inversion_drives": {"base_cost": 5800, "cost_mult": 2.12, "max_level": 14, "phase": 4, "label": "Reverse Thrusters", "summary": "+40 forward/backward movement speed and +5% ball speed per level.", "icon": "R", "effects": {"speed": 40.0, "ball_speed": 0.05, "power_capacity": 10.0, "cargo_expand": 31.0}},
    "vault_pulsers": {"base_cost": 18000, "cost_mult": 2.15, "max_level": 16, "phase": 4, "label": "Overflow Rack", "summary": "Adds a permanent ball every 4 raw levels and +36 scrap capacity per level.", "icon": "+", "effects": {"ball_add_fraction": 0.25, "cargo_expand": 36.0}},
    "gravity_wells": {"base_cost": 26000, "cost_mult": 2.15, "max_level": 16, "phase": 4, "label": "Spin Bearings", "summary": "+6% ball speed, +4% special-ball damage, and +39 scrap capacity per level.", "icon": "G", "effects": {"ball_speed": 0.06, "special_damage": 0.04, "cargo_expand": 39.0}},
    "abyssal_rigs": {"base_cost": 42000, "cost_mult": 2.18, "max_level": 18, "phase": 4, "label": "Abyssal Rigs", "summary": "+46 cargo capacity and +8 payout per level.", "icon": "A", "effects": {"cargo_expand": 46.0, "resource_flat": 8.0}},
    "core_mining_drone": {"base_cost": 980000, "cost_mult": 1.0, "max_level": 1, "phase": 4, "label": "Fourth Serve", "summary": "Launch one additional permanent ball.", "icon": "+", "effects": {"ball_add": 1}},
    "drone_frenzy_harvesters": {"base_cost": 1800000, "cost_mult": 1.0, "max_level": 1, "phase": 4, "label": "Splitter Harvest", "summary": "Splitter balls create another child and gain +50% special damage.", "icon": "S", "effects": {"split_children": 1.0, "special_damage": 0.5}},
    "drone_split_lasers": {"base_cost": 2400000, "cost_mult": 1.0, "max_level": 1, "phase": 4, "label": "Prismatic Split", "summary": "+5% splitter chance and one extra split child.", "icon": "S", "effects": {"splitter_chance": 0.05, "split_children": 1.0}},
    "mirror_saws": {"base_cost": 62000, "cost_mult": 2.18, "max_level": 18, "phase": 5, "label": "Mirror Saws", "summary": "Unlock crits, add +15 damage, and +50 cargo capacity per level. Buying any phase-5 node unlocks Empire Layer 5 runs after clearing the fourth layer.", "icon": "M", "effects": {"critical_unlock": true, "damage_flat": 15.0, "cargo_expand": 50.0}},
    "fault_harpoons": {"base_cost": 92000, "cost_mult": 2.20, "max_level": 18, "phase": 5, "label": "Venom Pressure", "summary": "+0.8% poison chance and stronger damage over time per level.", "icon": "V", "effects": {"poison_chance": 0.008, "poison_damage": 0.2}},
    "null_borers": {"base_cost": 138000, "cost_mult": 2.22, "max_level": 4, "phase": 5, "label": "Crusher Swarm", "summary": "+18 damage, +1 permanent ball, and stronger orange crusher balls per level.", "icon": "B", "effects": {"damage_flat": 18.0, "ball_add": 1, "special_damage": 0.35}},
    "ash_crowns": {"base_cost": 220000, "cost_mult": 2.24, "max_level": 20, "phase": 5, "label": "Ash Crowns", "summary": "Late inversion crown: boosts payout and power gain.", "icon": "A", "effects": {"resource_flat": 12.0, "power_gain_mult": 0.18}},
    "drone_frenzy_matrix": {"base_cost": 6200000, "cost_mult": 1.0, "max_level": 1, "phase": 5, "label": "Super Ball Matrix", "summary": "+4% chance for each special ball type and +75% special damage.", "icon": "%", "effects": {"splitter_chance": 0.04, "poison_chance": 0.04, "pierce_chance": 0.04, "special_damage": 0.75}},
    "mining_speed_servos": {"base_cost": 480000, "cost_mult": 1.0, "max_level": 1, "phase": 5, "label": "Kinetic Servo Tune", "summary": "+10% ball speed.", "icon": "S", "effects": {"ball_speed": 0.10}},
    "mining_speed_coolant": {"base_cost": 1400000, "cost_mult": 1.0, "max_level": 1, "phase": 5, "label": "Bearing Coolant", "summary": "+10% ball speed.", "icon": "C", "effects": {"ball_speed": 0.10}},
    "mining_speed_overdrive": {"base_cost": 4200000, "cost_mult": 1.0, "max_level": 1, "phase": 5, "label": "Ricochet Overdrive", "summary": "+15% ball speed and +20% impact damage.", "icon": "O", "effects": {"ball_speed": 0.15, "ball_damage": 0.20}},
}

const LAYER_DATA := [
    {"name": "Blue Cell Ring", "value": 4, "health": 24.0, "color": Color(0.16, 0.21, 0.29, 1.0), "accent": Color(0.52, 0.74, 0.98, 1.0)},
    {"name": "Green Guard Ring", "value": 14, "health": 68.0, "color": Color(0.22, 0.28, 0.24, 1.0), "accent": Color(0.25, 0.9, 0.72, 1.0)},
    {"name": "Amber Labor Ring", "value": 42, "health": 168.0, "color": Color(0.3, 0.18, 0.12, 1.0), "accent": Color(0.96, 0.64, 0.24, 1.0)},
    {"name": "Violet Lock Ring", "value": 110, "health": 360.0, "color": Color(0.2, 0.14, 0.28, 1.0), "accent": Color(0.84, 0.5, 1.0, 1.0)},
    {"name": "Surface Kill Ring", "value": 320, "health": 920.0, "color": Color(0.32, 0.06, 0.08, 1.0), "accent": Color(1.0, 0.36, 0.28, 1.0)},
]
const PHASE_COST_MULTS := {
    2: 1.75,
    3: 1.90,
    4: 2.10,
    5: 2.25,
}
const UPGRADE_CONSOLIDATION_LEVELS := 3

static func _should_consolidate_upgrade(raw: Dictionary) -> bool:
    return int(raw.get("max_level", 1)) > 1

static func _get_consolidated_base_cost(raw: Dictionary) -> int:
    var base_cost := float(raw.get("base_cost", 0))
    var phase := int(raw.get("phase", 1))
    var phase_cost_mult := float(PHASE_COST_MULTS.get(phase, 1.0))
    if not _should_consolidate_upgrade(raw):
        return int(round(base_cost * phase_cost_mult))
    var cost_mult := float(raw.get("cost_mult", 1.0))
    var combined_cost := 0.0
    for step in range(UPGRADE_CONSOLIDATION_LEVELS):
        combined_cost += base_cost * pow(cost_mult, step)
    combined_cost *= phase_cost_mult
    return int(round(combined_cost))

static func _get_consolidated_cost_mult(raw: Dictionary) -> float:
    var cost_mult := float(raw.get("cost_mult", 1.0))
    return pow(cost_mult, UPGRADE_CONSOLIDATION_LEVELS) if _should_consolidate_upgrade(raw) else cost_mult

static func _get_consolidated_max_level(raw: Dictionary) -> int:
    var max_level := int(raw.get("max_level", 1))
    if not _should_consolidate_upgrade(raw):
        return max_level
    return int(ceil(float(max_level) / float(UPGRADE_CONSOLIDATION_LEVELS)))

static func _get_consolidated_effective_level(raw: Dictionary, level: int) -> int:
    if not _should_consolidate_upgrade(raw):
        return level
    return mini(int(raw.get("max_level", level)), level * UPGRADE_CONSOLIDATION_LEVELS)

static func _get_consolidated_cost(raw: Dictionary, current_level: int) -> int:
    return int(round(float(_get_consolidated_base_cost(raw)) * pow(_get_consolidated_cost_mult(raw), current_level)))

static func get_upgrade_catalog() -> Array[Dictionary]:
    var result: Array[Dictionary] = []
    for phase in PHASE_NODE_ORDER.keys():
        for upgrade_id in PHASE_NODE_ORDER[phase]:
            if upgrade_id == "start":
                continue
            var raw: Dictionary = RAW_NODE_DATA.get(upgrade_id, {})
            if raw.is_empty():
                continue
            result.append({
                "id": upgrade_id,
                "label": str(raw.get("label", _get_label(upgrade_id))),
                "summary": str(raw.get("summary", _get_summary(upgrade_id, raw.get("effects", {})))),
                "base_cost": _get_consolidated_base_cost(raw),
                "cost_mult": _get_consolidated_cost_mult(raw),
                "max_level": _get_consolidated_max_level(raw),
                "phase": int(raw.get("phase", phase)),
                "icon": str(raw.get("icon", _get_icon(upgrade_id))),
            })
    return result

static func get_upgrade_cost(upgrade_id: String, current_level: int) -> int:
    var raw: Dictionary = RAW_NODE_DATA.get(upgrade_id, {})
    if raw.is_empty():
        return 0
    return _get_consolidated_cost(raw, current_level)

static func get_upgrade_max_level(upgrade_id: String) -> int:
    return _get_consolidated_max_level(RAW_NODE_DATA.get(upgrade_id, {}))

static func get_core_upgrade_catalog() -> Array[Dictionary]:
    var result: Array[Dictionary] = []
    for upgrade_id in CORE_ORDER:
        var raw: Dictionary = CORE_UPGRADES.get(upgrade_id, {})
        if raw.is_empty():
            continue
        result.append({
            "id": CORE_PREFIX + upgrade_id,
            "label": str(raw.get("label", upgrade_id)),
            "summary": str(raw.get("summary", "Core upgrade.")),
            "base_cost": int(raw.get("base_cost", 0)),
            "cost_mult": float(raw.get("cost_mult", 1.0)),
            "max_level": int(raw.get("max_level", 1)),
            "phase": 1,
            "icon": "C",
        })
    return result

static func get_xp_upgrade_catalog() -> Array[Dictionary]:
    var result: Array[Dictionary] = []
    for upgrade_id in XP_ORDER:
        var raw: Dictionary = XP_UPGRADES.get(upgrade_id, {})
        if raw.is_empty():
            continue
        result.append({
            "id": XP_PREFIX + upgrade_id,
            "label": str(raw.get("label", upgrade_id)),
            "summary": str(raw.get("summary", "XP upgrade.")),
            "base_cost": _get_consolidated_base_cost(raw),
            "cost_mult": _get_consolidated_cost_mult(raw),
            "max_level": _get_consolidated_max_level(raw),
            "phase": 1,
            "icon": str(raw.get("icon", "X")),
        })
    return result

static func get_xp_upgrade_cost(prefixed_upgrade_id: String, current_level: int) -> int:
    var upgrade_id: String = prefixed_upgrade_id.trim_prefix(XP_PREFIX)
    var raw: Dictionary = XP_UPGRADES.get(upgrade_id, {})
    if raw.is_empty():
        return 0
    return _get_consolidated_cost(raw, current_level)

static func get_xp_upgrade_max_level(prefixed_upgrade_id: String) -> int:
    return _get_consolidated_max_level(XP_UPGRADES.get(prefixed_upgrade_id.trim_prefix(XP_PREFIX), {}))

static func get_xp_upgrade_cell(prefixed_upgrade_id: String) -> Vector2:
    return Vector2(XP_LAYOUT.get(prefixed_upgrade_id, Vector2(-16, 2)))

static func get_xp_upgrade_dependency(prefixed_upgrade_id: String) -> String:
    var deps: Array = XP_CONNECTIONS.get(prefixed_upgrade_id, [])
    return str(deps[0]) if not deps.is_empty() else ""

static func get_core_upgrade_cost(prefixed_upgrade_id: String, current_level: int) -> int:
    var upgrade_id: String = prefixed_upgrade_id.trim_prefix(CORE_PREFIX)
    var raw: Dictionary = CORE_UPGRADES.get(upgrade_id, {})
    if raw.is_empty():
        return 0
    return int(round(float(raw.get("base_cost", 0)) * pow(float(raw.get("cost_mult", 1.0)), current_level)))

static func get_core_upgrade_cell(prefixed_upgrade_id: String) -> Vector2:
    return Vector2(CORE_LAYOUT.get(prefixed_upgrade_id, Vector2(-10, 4)))

static func get_core_upgrade_dependency(prefixed_upgrade_id: String) -> String:
    var deps: Array = CORE_CONNECTIONS.get(prefixed_upgrade_id, [])
    return str(deps[0]) if not deps.is_empty() else ""

static func is_core_upgrade(upgrade_id: String) -> bool:
    return upgrade_id.begins_with(CORE_PREFIX)

static func is_xp_upgrade(upgrade_id: String) -> bool:
    return upgrade_id.begins_with(XP_PREFIX)

static func is_demo_mode_enabled() -> bool:
    return bool(ProjectSettings.get_setting(DEMO_PROJECT_SETTING, false))

static func is_demo_upgrade_hidden(upgrade_id: String) -> bool:
    if not is_demo_mode_enabled():
        return false
    if is_core_upgrade(upgrade_id):
        return false
    if is_xp_upgrade(upgrade_id):
        var xp_id := upgrade_id.trim_prefix(XP_PREFIX)
        var xp_lock_index := XP_ORDER.find(DEMO_XP_LOCK_START_ID)
        var xp_index := XP_ORDER.find(xp_id)
        return xp_lock_index >= 0 and xp_index >= xp_lock_index
    var cash_order: Array = PHASE_NODE_ORDER.get(5, [])
    var cash_lock_index := cash_order.find(DEMO_CASH_LOCK_START_ID)
    var cash_index := cash_order.find(upgrade_id)
    return cash_lock_index >= 0 and cash_index >= cash_lock_index

static func is_reward_core_upgrade(upgrade_id: String) -> bool:
    var trimmed: String = upgrade_id.trim_prefix(CORE_PREFIX)
    return trimmed in REWARD_CORE_UPGRADES

static func get_clear_reward_core_upgrades_for_layer_progress(layer_clear_percents: Dictionary) -> Array[String]:
    var rewards: Array[String] = []
    for reward_id in REWARD_CORE_UPGRADES:
        var layer_depth: int = get_reward_core_upgrade_target_layer_depth(reward_id)
        var target_percent: float = get_reward_core_upgrade_target_percent(reward_id)
        var current_percent: float = float(layer_clear_percents.get(layer_depth, 0.0))
        if current_percent >= target_percent:
            rewards.append(CORE_PREFIX + reward_id)
    return rewards

static func get_reward_core_upgrade_target_percent(upgrade_id: String) -> float:
    var trimmed: String = upgrade_id.trim_prefix(CORE_PREFIX)
    match trimmed:
        "clear_proxy_25", "clear_cipher_25", "clear_ghost_25", "clear_kernel_25":
            return 25.0
        "clear_proxy_50", "clear_cipher_50", "clear_ghost_50", "clear_kernel_50":
            return 50.0
        "clear_proxy_75", "clear_cipher_75", "clear_ghost_75", "clear_kernel_75":
            return 75.0
        _:
            return 0.0

static func get_reward_core_upgrade_target_layer_depth(upgrade_id: String) -> int:
    var trimmed: String = upgrade_id.trim_prefix(CORE_PREFIX)
    match trimmed:
        "clear_proxy_25", "clear_proxy_50", "clear_proxy_75":
            return 1
        "clear_cipher_25", "clear_cipher_50", "clear_cipher_75":
            return 2
        "clear_ghost_25", "clear_ghost_50", "clear_ghost_75":
            return 3
        "clear_kernel_25", "clear_kernel_50", "clear_kernel_75":
            return 4
        _:
            return 1

static func get_reward_core_upgrade_target_layer_name(upgrade_id: String) -> String:
    var layer_depth: int = get_reward_core_upgrade_target_layer_depth(upgrade_id)
    return str(get_layer_for_depth(layer_depth).get("name", "Proxy Cache"))

static func get_upgrade_cell(upgrade_id: String) -> Vector2:
    if UPGRADE_CELL_OVERRIDES.has(upgrade_id):
        return Vector2(UPGRADE_CELL_OVERRIDES.get(upgrade_id, Vector2.ZERO))
    for phase in PHASE_NODE_ORDER.keys():
        var order: Array = PHASE_NODE_ORDER[phase]
        var idx: int = order.find(upgrade_id)
        if idx < 0:
            continue
        return Vector2(PHASE_OFFSETS.get(phase, Vector2.ZERO)) + Vector2((idx % PHASE_COLS) * 2, (idx / PHASE_COLS) * 2)
    return Vector2.ZERO

static func get_upgrade_dependency(upgrade_id: String) -> String:
    if UPGRADE_DEPENDENCY_OVERRIDES.has(upgrade_id):
        return str(UPGRADE_DEPENDENCY_OVERRIDES.get(upgrade_id, ""))
    for phase in PHASE_NODE_ORDER.keys():
        var order: Array = PHASE_NODE_ORDER[phase]
        var idx: int = order.find(upgrade_id)
        if idx < 0:
            continue
        var bridge: Dictionary = PHASE_BRIDGES.get(phase, {})
        if str(bridge.get("entry", "")) == upgrade_id:
            return str(bridge.get("gate", ""))
        if idx % PHASE_COLS > 0:
            return str(order[idx - 1])
        if idx - PHASE_COLS >= 0:
            return str(order[idx - PHASE_COLS])
        if phase > 1:
            return str(PHASE_BRIDGES.get(phase, {}).get("gate", ""))
        return ""
    return ""

static func refresh_depth_unlocks(data: Dictionary) -> void:
    var upgrades: Dictionary = data.get("upgrades", {})
    var unlocked_phase := MIN_START_DEPTH_LEVEL
    var existing_depth := int(data.get("deepest_level_unlocked", MIN_START_DEPTH_LEVEL))
    for upgrade_id in upgrades.keys():
        if int(upgrades.get(upgrade_id, 0)) <= 0:
            continue
        if is_demo_upgrade_hidden(str(upgrade_id)):
            continue
        unlocked_phase = max(unlocked_phase, int(RAW_NODE_DATA.get(str(upgrade_id), {}).get("phase", 1)))
    var max_depth_allowed: int = MAX_DEPTH_LEVEL
    var depth_basis: int = unlocked_phase if is_demo_mode_enabled() else max(existing_depth, unlocked_phase)
    data["deepest_level_unlocked"] = clampi(depth_basis, MIN_START_DEPTH_LEVEL, max_depth_allowed)
    data["selected_depth_level"] = clampi(int(data.get("selected_depth_level", data["deepest_level_unlocked"])), MIN_START_DEPTH_LEVEL, int(data["deepest_level_unlocked"]))

static func get_layer_for_depth(depth_level: int) -> Dictionary:
    return LAYER_DATA[clampi(depth_level - 1, 0, LAYER_DATA.size() - 1)].duplicate(true)

static func build_runtime_stats(upgrades: Dictionary, xp_upgrades: Dictionary = {}, core_upgrades: Dictionary = {}) -> Dictionary:
    var damage_flat := 0.0
    var fire_rate_mod := 0.0
    var speed_bonus := 0.0
    var range_bonus := 0.0
    var cargo_bonus := 0.0
    var fuel_bonus := 0.0
    var fuel_efficiency := 1.0
    var salvage_keep := 0.0
    var resource_flat := 0.0
    var gold_bonus_flat := 0.0
    var multi_laser_bonus := 0
    var magnet_bonus := 0.0
    var barrier_bonus := 0
    var combo_bonus := 0.0
    var power_capacity_bonus := 0.0
    var power_gain_bonus := 0.0
    var xp_gain_mult := 1.0
    var electric_range_bonus := 0
    var electric_chain_bonus := 0
    var drone_damage_bonus := 0.0
    var drone_count_bonus := 0
    var drone_fire_bonus := 0.0
    var drone_pierce_bonus := 0
    var mining_drone_count := 0
    var mining_drone_tier := 0
    var mining_drone_frenzy_speed_bonus := 0.0
    var mining_drone_frenzy_duration_bonus := 0.0
    var mining_drone_frenzy_efficiency_bonus := 0.0
    var mining_drone_laser_bonus := 0
    var mining_speed_bonus := 0.0
    var resonance_bonus := 0.0
    var mega_enhance_count := 0
    var shockwave_enhance_count := 0
    var global_damage_mult := 1.0
    var global_resource_mult := 1.0
    var core_damage_mult := 1.0
    var ball_add := 0
    var ball_add_fraction := 0.0
    var ball_speed_bonus := 0.0
    var ball_damage_bonus := 0.0
    var splitter_chance := 0.0
    var poison_chance := 0.0
    var pierce_chance := 0.0
    var special_damage_bonus := 0.0
    var split_children_bonus := 0.0
    var poison_damage_bonus := 0.0
    var zone_dmg := [1.0, 1.0, 1.0, 1.0]
    var zone_res := [1.0, 1.0, 1.0, 1.0]
    var flags := {
        "critical_unlock": false, "charged_shot_unlock": false, "electric_unlock": false, "gold_unlock": false,
        "drone_unlock": false, "chain_lightning_unlock": false, "resonance_unlock": false, "shockwave_unlock": false,
        "overdrive_unlock": false, "core_breaker_unlock": false, "aoe_mining_unlock": false, "combo_unlock": false,
        "minimap_unlock": false, "instant_collect": false, "drone_sync_unlock": false, "drone_crit_unlock": false,
        "drone_overclock": false, "mega_laser_unlock": false, "overdrive_enhance": false, "power_auto_trigger": false,
    }
    for upgrade_id in upgrades.keys():
        var level: int = int(upgrades.get(upgrade_id, 0))
        if level <= 0:
            continue
        if is_demo_upgrade_hidden(str(upgrade_id)):
            continue
        var raw_upgrade: Dictionary = RAW_NODE_DATA.get(str(upgrade_id), {})
        level = _get_consolidated_effective_level(raw_upgrade, level)
        var effects: Dictionary = raw_upgrade.get("effects", {})
        for effect_key in effects.keys():
            var effect_id: String = str(effect_key)
            var effect_value: Variant = effects[effect_key]
            match effect_id:
                "damage_flat": damage_flat += float(effect_value) * level
                "fire_rate": fire_rate_mod += float(effect_value) * level
                "speed": speed_bonus += float(effect_value) * level
                "range": range_bonus += float(effect_value) * level
                "cargo_expand": cargo_bonus += float(effect_value) * level
                "fuel_expand": fuel_bonus += float(effect_value) * level
                "fuel_efficiency": fuel_efficiency *= pow(float(effect_value), level)
                "fuel_loss_reduce": salvage_keep = maxf(salvage_keep, float(effect_value))
                "resource_flat": resource_flat += float(effect_value) * level
                "gold_bonus_flat": gold_bonus_flat += float(effect_value) * level
                "multi_laser": multi_laser_bonus += int(effect_value) * level
                "magnet": magnet_bonus += float(effect_value) * level
                "barrier": barrier_bonus += int(effect_value) * level
                "combo_bonus": combo_bonus += float(effect_value) * level
                "power_capacity": power_capacity_bonus += float(effect_value) * level
                "power_gain_mult": power_gain_bonus += float(effect_value) * level
                "electric_range": electric_range_bonus += int(effect_value) * level
                "electric_chain": electric_chain_bonus += int(effect_value) * level
                "drone_damage_up": drone_damage_bonus += float(effect_value) * level
                "drone_add": drone_count_bonus += int(effect_value) * level
                "drone_fire_rate": drone_fire_bonus += float(effect_value) * level
                "drone_pierce_up": drone_pierce_bonus += int(effect_value) * level
                "mining_drone_add": mining_drone_count += int(effect_value) * level
                "mining_drone_tier": mining_drone_tier += int(effect_value) * level
                "mining_drone_frenzy_speed_bonus": mining_drone_frenzy_speed_bonus += float(effect_value) * level
                "mining_drone_frenzy_duration_bonus": mining_drone_frenzy_duration_bonus += float(effect_value) * level
                "mining_drone_frenzy_efficiency_bonus": mining_drone_frenzy_efficiency_bonus += float(effect_value) * level
                "mining_drone_lasers": mining_drone_laser_bonus += int(effect_value) * level
                "mining_speed_mult": mining_speed_bonus += float(effect_value) * level
                "resonance_enhance": resonance_bonus += float(effect_value) * level
                "mega_enhance": mega_enhance_count += level
                "shockwave_enhance": shockwave_enhance_count += level
                "global_damage_mult": global_damage_mult *= pow(1.0 + float(effect_value), level)
                "global_resource_mult": global_resource_mult *= pow(1.0 + float(effect_value), level)
                "core_damage_mult": core_damage_mult *= pow(1.0 + float(effect_value), level)
                "ball_add": ball_add += int(effect_value) * level
                "ball_add_fraction": ball_add_fraction += float(effect_value) * level
                "ball_speed": ball_speed_bonus += float(effect_value) * level
                "ball_damage": ball_damage_bonus += float(effect_value) * level
                "splitter_chance": splitter_chance += float(effect_value) * level
                "poison_chance": poison_chance += float(effect_value) * level
                "pierce_chance": pierce_chance += float(effect_value) * level
                "special_damage": special_damage_bonus += float(effect_value) * level
                "split_children": split_children_bonus += float(effect_value) * level
                "poison_damage": poison_damage_bonus += float(effect_value) * level
                "season_dmg_mult":
                    var zone_idx: int = int(effects.get("boost_zone", -1))
                    if zone_idx >= 0 and zone_idx < zone_dmg.size():
                        zone_dmg[zone_idx] = maxf(zone_dmg[zone_idx], float(effect_value))
                "season_res_mult":
                    var zone_res_idx: int = int(effects.get("boost_zone", -1))
                    if zone_res_idx >= 0 and zone_res_idx < zone_res.size():
                        zone_res[zone_res_idx] = maxf(zone_res[zone_res_idx], float(effect_value))
                _:
                    if effect_value is bool and bool(effect_value):
                        flags[effect_id] = true
    for upgrade_id in xp_upgrades.keys():
        var xp_level: int = int(xp_upgrades.get(upgrade_id, 0))
        if xp_level <= 0:
            continue
        if is_demo_upgrade_hidden(str(upgrade_id)):
            continue
        var raw_xp_upgrade: Dictionary = XP_UPGRADES.get(str(upgrade_id).trim_prefix(XP_PREFIX), {})
        xp_level = _get_consolidated_effective_level(raw_xp_upgrade, xp_level)
        var xp_effects: Dictionary = raw_xp_upgrade.get("effects", {})
        for xp_effect_key in xp_effects.keys():
            var xp_effect_id: String = str(xp_effect_key)
            var xp_effect_value: Variant = xp_effects[xp_effect_key]
            match xp_effect_id:
                "damage_flat": damage_flat += float(xp_effect_value) * xp_level
                "speed": speed_bonus += float(xp_effect_value) * xp_level
                "range": range_bonus += float(xp_effect_value) * xp_level
                "cargo_expand": cargo_bonus += float(xp_effect_value) * xp_level
                "fuel_expand": fuel_bonus += float(xp_effect_value) * xp_level
                "resource_flat": resource_flat += float(xp_effect_value) * xp_level
                "magnet": magnet_bonus += float(xp_effect_value) * xp_level
                "xp_gain_mult": xp_gain_mult += float(xp_effect_value) * xp_level
                "power_capacity": power_capacity_bonus += float(xp_effect_value) * xp_level
                "power_gain_mult": power_gain_bonus += float(xp_effect_value) * xp_level
                "electric_range": electric_range_bonus += int(xp_effect_value) * xp_level
                "electric_chain": electric_chain_bonus += int(xp_effect_value) * xp_level
                "resonance_enhance": resonance_bonus += float(xp_effect_value) * xp_level
                "global_damage_mult": global_damage_mult *= pow(1.0 + float(xp_effect_value), xp_level)
                "global_resource_mult": global_resource_mult *= pow(1.0 + float(xp_effect_value), xp_level)
                "core_damage_mult": core_damage_mult *= pow(1.0 + float(xp_effect_value), xp_level)
                _:
                    if xp_effect_value is bool and bool(xp_effect_value):
                        flags[xp_effect_id] = true
    for upgrade_id in core_upgrades.keys():
        var core_level: int = int(core_upgrades.get(upgrade_id, 0))
        if core_level <= 0:
            continue
        var core_effects: Dictionary = CORE_UPGRADES.get(str(upgrade_id).trim_prefix(CORE_PREFIX), {}).get("effects", {})
        for core_effect_key in core_effects.keys():
            var core_effect_id: String = str(core_effect_key)
            var core_effect_value: Variant = core_effects[core_effect_key]
            match core_effect_id:
                "damage_flat": damage_flat += float(core_effect_value) * core_level
                "speed": speed_bonus += float(core_effect_value) * core_level
                "range": range_bonus += float(core_effect_value) * core_level
                "cargo_expand": cargo_bonus += float(core_effect_value) * core_level
                "fuel_expand": fuel_bonus += float(core_effect_value) * core_level
                "resource_flat": resource_flat += float(core_effect_value) * core_level
                "magnet": magnet_bonus += float(core_effect_value) * core_level
                "fuel_loss_reduce": salvage_keep = maxf(salvage_keep, float(core_effect_value) * core_level)
                "barrier": barrier_bonus += int(core_effect_value) * core_level
                "multi_laser": multi_laser_bonus += int(core_effect_value) * core_level
                "power_capacity": power_capacity_bonus += float(core_effect_value) * core_level
                "power_gain_mult": power_gain_bonus += float(core_effect_value) * core_level
                "mining_drone_add": mining_drone_count += int(core_effect_value) * core_level
                "mining_drone_tier": mining_drone_tier += int(core_effect_value) * core_level
                "mining_drone_frenzy_speed_bonus": mining_drone_frenzy_speed_bonus += float(core_effect_value) * core_level
                "mining_drone_frenzy_duration_bonus": mining_drone_frenzy_duration_bonus += float(core_effect_value) * core_level
                "mining_drone_frenzy_efficiency_bonus": mining_drone_frenzy_efficiency_bonus += float(core_effect_value) * core_level
                "mining_drone_lasers": mining_drone_laser_bonus += int(core_effect_value) * core_level
                "mining_speed_mult": mining_speed_bonus += float(core_effect_value) * core_level
                "resonance_enhance": resonance_bonus += float(core_effect_value) * core_level
                "global_damage_mult": global_damage_mult *= pow(1.0 + float(core_effect_value), core_level)
                "global_resource_mult": global_resource_mult *= pow(1.0 + float(core_effect_value), core_level)
                "core_damage_mult": core_damage_mult *= pow(1.0 + float(core_effect_value), core_level)
                _:
                    if core_effect_value is bool and bool(core_effect_value):
                        flags[core_effect_id] = true
    if flags["drone_overclock"]:
        flags["drone_sync_unlock"] = true
        flags["drone_crit_unlock"] = true
    return {
        "attack_damage": 11.0 + damage_flat,
        "attack_interval": clampf(0.8 + fire_rate_mod, 0.06, 1.2),
        "move_speed": 580.0 + speed_bonus,
        "attack_radius": 96.0 + range_bonus,
        "cargo_capacity": int(24 + cargo_bonus),
        "run_time": ((34.0 + fuel_bonus) * ESCAPE_RUN_TIME_SCALE) / maxf(0.2, fuel_efficiency),
        "pickup_radius": 64.0 + magnet_bonus,
        "salvage_keep": salvage_keep,
        "resource_flat": resource_flat,
        "gold_bonus_flat": gold_bonus_flat,
        "multi_target": mini(5, 1 + multi_laser_bonus),
        "barriers": barrier_bonus,
        "combo_bonus_per_stack": combo_bonus,
        "crit_chance": 0.2 if flags["critical_unlock"] else 0.0,
        "crit_bonus": 2.0,
        "charged_interval": 5,
        "charged_bonus": 2.0,
        "charged_enabled": flags["charged_shot_unlock"],
        "electric_enabled": flags["electric_unlock"],
        "electric_range": 2 + electric_range_bonus,
        "electric_chain_depth": 1 + electric_chain_bonus,
        "gold_enabled": flags["gold_unlock"],
        "drone_enabled": flags["drone_unlock"],
        "drone_count": (1 + drone_count_bonus) if flags["drone_unlock"] else 0,
        "drone_damage": 8.0 + drone_damage_bonus,
        "drone_fire_interval": maxf(0.18, 0.9 - drone_fire_bonus),
        "drone_pierce": 1 + drone_pierce_bonus,
        "drone_sync_unlock": flags["drone_sync_unlock"],
        "drone_sync_ratio": 0.3 if flags["drone_overclock"] else 0.15,
        "drone_crit_chance": 0.25 if flags["drone_overclock"] else (0.15 if flags["drone_crit_unlock"] else 0.0),
        "drone_crit_bonus": 2.0,
        "mining_drone_count": mining_drone_count,
        "mining_drone_tier": clampi(mining_drone_tier, 0, 4),
        "mining_drone_speed_ratio": 0.0 if mining_drone_tier <= 0 else lerpf(0.25, 0.5, float(clampi(mining_drone_tier, 1, 4) - 1) / 3.0),
        "mining_drone_cargo_ratio": 0.0 if mining_drone_tier <= 0 else lerpf(0.125, 0.25, float(clampi(mining_drone_tier, 1, 4) - 1) / 3.0),
        "mining_drone_damage_ratio": 0.0 if mining_drone_tier <= 0 else lerpf(0.125, 0.25, float(clampi(mining_drone_tier, 1, 4) - 1) / 3.0),
        "mining_drone_frenzy_enabled": flags.get("mining_drone_frenzy_unlock", false),
        "mining_drone_frenzy_speed_mult": 1.0 if not flags.get("mining_drone_frenzy_unlock", false) else clampf(1.0 + mining_drone_frenzy_speed_bonus, 2.0, 5.0),
        "mining_drone_frenzy_duration": 0.0 if not flags.get("mining_drone_frenzy_unlock", false) else clampf(5.0 + mining_drone_frenzy_duration_bonus, 5.0, 10.0),
        "mining_drone_frenzy_efficiency_mult": 1.0 if not flags.get("mining_drone_frenzy_unlock", false) else clampf(1.0 + mining_drone_frenzy_efficiency_bonus, 2.0, 4.0),
        "mining_drone_frenzy_level": clampi(1 + int(round(mining_drone_frenzy_speed_bonus - 1.0)), 0, 4) if flags.get("mining_drone_frenzy_unlock", false) else 0,
        "mining_drone_lasers": 1 + mining_drone_laser_bonus,
        "mining_speed_mult": 1.0 + mining_speed_bonus,
        "chain_lightning_enabled": flags["chain_lightning_unlock"],
        "chain_lightning_jumps": 3 + int(upgrades.get("chain_jump", 0)) * 2,
        "resonance_enabled": flags["resonance_unlock"],
        "resonance_bonus": 1.0 + resonance_bonus,
        "shockwave_enabled": flags["shockwave_unlock"],
        "shockwave_trigger_kills": max(8, 18 - shockwave_enhance_count),
        "shockwave_radius_cells": mini(5, 3 + shockwave_enhance_count),
        "mega_enabled": false,
        "mega_gauge_need": max(10, 30 - mega_enhance_count * 5),
        "mega_duration": 5.0 + float(mega_enhance_count),
        "overdrive_enabled": false,
        "overdrive_kill_need": 40 if flags["overdrive_enhance"] else 50,
        "overdrive_duration": 4.5 if flags["overdrive_enhance"] else 3.0,
        "overdrive_speed_bonus": 0.0,
        "overdrive_fire_mult": 3.0,
        "core_breaker_mult": 3.0 if flags["core_breaker_unlock"] else 1.0,
        "aoe_enabled": flags["aoe_mining_unlock"],
        "combo_enabled": flags["combo_unlock"],
        "minimap_enabled": flags["minimap_unlock"],
        "instant_collect": flags["instant_collect"],
        "power_capacity": 100.0 + power_capacity_bonus,
        "power_gain_mult": 1.0 + power_gain_bonus,
        "power_auto_trigger": flags["power_auto_trigger"],
        "xp_gain_mult": xp_gain_mult,
        "global_damage_mult": global_damage_mult,
        "global_resource_mult": global_resource_mult,
        "core_damage_mult": core_damage_mult,
        "ball_count": clampi(1 + ball_add + int(floor(ball_add_fraction)), 1, 32),
        "ball_speed": BASE_BALL_SPEED * (1.0 + ball_speed_bonus),
        "ball_damage_mult": 1.0 + ball_damage_bonus,
        "splitter_ball_chance": clampf(splitter_chance, 0.0, 0.35),
        "poison_ball_chance": clampf(poison_chance, 0.0, 0.35),
        "pierce_ball_chance": clampf(pierce_chance, 0.0, 0.35),
        "special_ball_damage_mult": 3.0 + special_damage_bonus,
        "split_ball_children": clampi(2 + int(floor(split_children_bonus)), 2, 5),
        "poison_damage_mult": 0.35 + poison_damage_bonus,
        "zone_damage_mults": zone_dmg,
        "zone_resource_mults": zone_res,
    }

static func get_damage_multiplier_for_depth(stats: Dictionary, depth_level: int) -> float:
    var idx: int = clampi(depth_level - 1, 0, 3)
    var mults: Array = stats.get("zone_damage_mults", [1.0, 1.0, 1.0, 1.0])
    return float(mults[idx]) if idx < mults.size() and depth_level <= 4 else 1.0

static func get_resource_multiplier_for_depth(stats: Dictionary, depth_level: int) -> float:
    var idx: int = clampi(depth_level - 1, 0, 3)
    var mults: Array = stats.get("zone_resource_mults", [1.0, 1.0, 1.0, 1.0])
    return float(mults[idx]) if idx < mults.size() and depth_level <= 4 else 1.0

static func _get_label(upgrade_id: String) -> String:
    var labels := {
        "critical_hit": "Critical Hits", "charged_shot": "Charged Shot", "drone_proto": "Drone Prototype",
        "chain_unlock": "Chain Lightning", "resonance_unlock": "Resonance", "shockwave_unlock": "Seismic Burst",
        "overdrive1": "Overdrive", "mega_laser_unlock": "Mega Laser", "core_breaker": "Core Breaker",
        "aoe_mining": "Splash Laser", "combo_unlock": "Combo Counter", "combo_enhance": "Combo Boost",
        "minimap": "Minimap", "fuel_safe": "Failsafe Recovery", "electric_unlock": "Packet Burst",
        "electric_chain": "Exploit Depth", "gold_unlock": "Gold Blocks",
    }
    return str(labels.get(upgrade_id, upgrade_id.replace("_", " ").capitalize()))

static func _get_summary(upgrade_id: String, effects: Dictionary) -> String:
    var summaries := {
        "critical_hit": "Unlock 20% crit chance with 2x damage.",
        "charged_shot": "Every 5th shot deals 2x damage.",
        "drone_proto": "Unlock 1 helper drone.",
        "chain_unlock": "Unlock chain lightning with 3 jumps.",
        "resonance_unlock": "Unlock resonance damage scaling in deeper layers.",
        "shockwave_unlock": "Unlock seismic bursts every 15 kills in a 6-cell radius.",
        "overdrive1": "Unlock overdrive after 50 kills for 3 seconds of rapid fire.",
        "mega_laser_unlock": "Unlock Mega Laser after charging 30 kills.",
        "core_breaker": "Deal 3x damage to daemon cores.",
        "aoe_mining": "Shots splash into nearby blocks.",
        "combo_unlock": "Unlock combo payouts at +2% per stack.",
        "minimap": "Show the pit map and your ship position.",
        "fuel_safe": "Keep 100% of payout if the run fails.",
    }
    if summaries.has(upgrade_id):
        return summaries[upgrade_id]
    if effects.has("season_dmg_mult"):
        var zone_idx: int = int(effects.get("boost_zone", -1))
        var pct: int = int(round((float(effects.get("season_dmg_mult", 1.0)) - 1.0) * 100.0))
        return _format_translated("+%d%% mining damage in the %s layer.", [pct, _get_zone_label(zone_idx)])
    if effects.has("season_res_mult"):
        var res_zone_idx: int = int(effects.get("boost_zone", -1))
        var res_pct: int = int(round((float(effects.get("season_res_mult", 1.0)) - 1.0) * 100.0))
        return _format_translated("+%d%% payout in the %s layer.", [res_pct, _get_zone_label(res_zone_idx)])
    if effects.has("damage_flat"):
        return _format_translated("+%s laser damage per level.", [_format_effect_number(float(effects.get("damage_flat", 0.0)))])
    if effects.has("fire_rate"):
        return _format_translated("-%ss shot interval per level.", [_format_effect_number(absf(float(effects.get("fire_rate", 0.0))))])
    if effects.has("speed"):
        return _format_translated("+%s move speed per level.", [_format_effect_number(float(effects.get("speed", 0.0)))])
    if effects.has("cargo_expand"):
        return _format_translated("+%s cargo capacity per level.", [_format_effect_number(float(effects.get("cargo_expand", 0.0)))])
    if effects.has("fuel_expand"):
        return _format_translated("+%s seconds of run time per level.", [_format_effect_number(float(effects.get("fuel_expand", 0.0)))])
    if effects.has("fuel_efficiency"):
        var efficiency_pct: int = int(round((1.0 - float(effects.get("fuel_efficiency", 1.0))) * 100.0))
        return _format_translated("%d%% less fuel drain.", [efficiency_pct])
    if effects.has("fuel_loss_reduce"):
        var keep_pct: int = int(round(float(effects.get("fuel_loss_reduce", 0.0)) * 100.0))
        return _format_translated("Keep %d%% of payout after a failed run.", [keep_pct])
    if effects.has("resource_flat"):
        return _format_translated("+%s payout per mined block per level.", [_format_effect_number(float(effects.get("resource_flat", 0.0)))])
    if effects.has("gold_bonus_flat"):
        return _format_translated("+%s bonus value on gold blocks per level.", [_format_effect_number(float(effects.get("gold_bonus_flat", 0.0)))])
    if effects.has("range") and effects.has("magnet"):
        return _format_translated("+%s mining range and pickup radius per level.", [_format_effect_number(float(effects.get("range", 0.0)))])
    if effects.has("range"):
        return _format_translated("+%s mining range per level.", [_format_effect_number(float(effects.get("range", 0.0)))])
    if effects.has("magnet"):
        return _format_translated("+%s pickup radius per level.", [_format_effect_number(float(effects.get("magnet", 0.0)))])
    if effects.has("barrier"):
        return _format_translated("+%d barrier.", [int(effects.get("barrier", 0))])
    if effects.has("multi_laser"):
        return _format_translated("+%d extra target per shot.", [int(effects.get("multi_laser", 0))])
    if effects.has("combo_bonus"):
        var combo_pct: int = int(round(float(effects.get("combo_bonus", 0.0)) * 100.0))
        return _format_translated("+%d%% payout per combo stack.", [combo_pct])
    if effects.has("power_capacity"):
        return _format_translated("+%s max power per level.", [_format_effect_number(float(effects.get("power_capacity", 0.0)))])
    if effects.has("power_gain_mult"):
        return _format_translated("+%d%% power gain per level.", [int(round(float(effects.get("power_gain_mult", 0.0)) * 100.0))])
    if effects.has("electric_range"):
        return _format_translated("Packet bursts reach %d extra cells per level.", [int(effects.get("electric_range", 0))])
    if effects.has("electric_chain"):
        return _format_translated("Exploit bursts gain %d extra chain depth per level.", [int(effects.get("electric_chain", 0))])
    if effects.has("drone_damage_up"):
        return _format_translated("+%s drone damage per level.", [_format_effect_number(float(effects.get("drone_damage_up", 0.0)))])
    if effects.has("drone_add"):
        return _format_translated("+%d drone per level.", [int(effects.get("drone_add", 0))])
    if effects.has("drone_fire_rate"):
        return _format_translated("-%ss drone shot interval per level.", [_format_effect_number(float(effects.get("drone_fire_rate", 0.0)))])
    if effects.has("drone_pierce_up"):
        return _format_translated("+%d drone pierce.", [int(effects.get("drone_pierce_up", 0))])
    if effects.has("mining_drone_add"):
        return _format_translated("+%d autonomous mining drone; fleet speed, cargo, and damage scale toward their caps.", [int(effects.get("mining_drone_add", 0))])
    if effects.has("mining_drone_frenzy_unlock") or effects.has("mining_drone_frenzy_speed_bonus") or effects.has("mining_drone_frenzy_efficiency_bonus"):
        return "Improves ship- or laser-triggered mining drone frenzy speed, duration, and mining efficiency."
    if effects.has("resonance_enhance"):
        return _format_translated("+%s resonance multiplier per level.", [_format_effect_number(float(effects.get("resonance_enhance", 0.0)))])
    if effects.has("mega_enhance"):
        return "Mega Laser charges 5 kills sooner and lasts 1 second longer per level."
    if effects.has("shockwave_enhance"):
        return "Seismic bursts trigger 2 kills sooner and reach 2 more cells per level."
    return "Open Pit Empire upgrade."

static func _format_effect_number(value: float) -> String:
    if is_equal_approx(value, round(value)):
        return str(int(round(value)))
    return str(snappedf(value, 0.01))

static func _format_translated(template: String, args: Array) -> String:
    return TranslationServer.translate(template) % args

static func _get_zone_label(zone_idx: int) -> String:
    match zone_idx:
        0:
            return TranslationServer.translate("Proxy Cache")
        1:
            return TranslationServer.translate("Cipher Depths")
        2:
            return TranslationServer.translate("Ghost Sector")
        3:
            return TranslationServer.translate("Root Well")
        _:
            return TranslationServer.translate("Kernel Vault")

static func _get_icon(upgrade_id: String) -> String:
    if upgrade_id.contains("drone"):
        return "D"
    if upgrade_id.contains("laser") or upgrade_id.begins_with("dmg"):
        return "L"
    if upgrade_id.contains("fuel"):
        return "F"
    if upgrade_id.contains("cargo"):
        return "C"
    if upgrade_id.contains("electric") or upgrade_id.contains("chain"):
        return "E"
    if upgrade_id.contains("shockwave"):
        return "W"
    if upgrade_id.contains("overdrive"):
        return "O"
    return "U"
