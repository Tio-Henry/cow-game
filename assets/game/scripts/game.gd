extends Node2D

func change_phase(coins: int = 0) -> void:
	var phase: Node2D = preload("res://assets/game/phases/phase_2.tscn").instantiate()
	$Phase1.queue_free()
	add_child(phase)
	phase.get_node("Player").doc_player.coin = coins
