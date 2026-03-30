extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is PlayerSys:
		body.doc_player.coin += 5
		queue_free()
