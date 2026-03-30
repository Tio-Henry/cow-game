extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is PlayerSys:
		body.damage()
		body.damage()
		body.damage()
