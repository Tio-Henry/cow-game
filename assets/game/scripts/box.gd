extends Area2D

func _ready() -> void:
	$AnimatedSprite2D.play("default")
	$AnimatedSprite2D2.play("default")
	$CanvasLayer/GUI.visible = false
	$CanvasLayer/GUI/BlackScreen.modulate.a = 0
	$CanvasLayer/GUI/Box.modulate.a = 0

func _on_body_entered(body: Node2D) -> void:
	if body is PlayerSys:
		get_tree().paused = true
		body.get_node("HUD/AnimationPlayer").play("hidden")
		$CanvasLayer/AnimationPlayer.play("open")
		await $CanvasLayer/AnimationPlayer.animation_finished
		$CanvasLayer/AnimationPlayer.play("loop")
		$CanvasLayer/AnimationPlayerDialog.play("Open")
		await $CanvasLayer/AnimationPlayerDialog.animation_finished
		$CanvasLayer/AnimationPlayerDialog.play("Loop")
