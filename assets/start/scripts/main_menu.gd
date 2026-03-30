extends Control

func _ready() -> void:
	$AnimationPlayer.play("blacksreen")

func _on_button_pressed() -> void:
	$AnimationPlayer.play_backwards("blacksreen")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://assets/game/game.tscn")
	
