extends "res://Games/RowDivers/Scenes/RowDiversBattleScene.gd"

var simulated_steps := 0
var enter_range_on_step := 0

func _simulate_step(delta: float) -> void:
	if suspended or ended: return
	simulated_steps += 1
	elapsed += delta
	if simulated_steps == enter_range_on_step:
		enemies[0].node.position = player_position + Vector3(1, 0, -1)
