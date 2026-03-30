extends CanvasLayer

@onready var doc_player: DocPlayer = null

func _ready() -> void:
	$BlackScreen.visible = true

func _process(_delta: float) -> void:
	if doc_player: 
		$Damage.visible = doc_player.life == 1
		$Status/MarginContainer/HBoxContainer/Coins/Label.text = str(doc_player.coin)
		if doc_player.life >= 1:
			$Status/MarginContainer/HBoxContainer/Lifes/Heart1.modulate = Color.WHITE
		else:
			$Status/MarginContainer/HBoxContainer/Lifes/Heart1.modulate = Color.TRANSPARENT
		if doc_player.life >= 2:
			$Status/MarginContainer/HBoxContainer/Lifes/Heart2.modulate = Color.WHITE
		else:
			$Status/MarginContainer/HBoxContainer/Lifes/Heart2.modulate = Color.TRANSPARENT
		if doc_player.life >= 3:
			$Status/MarginContainer/HBoxContainer/Lifes/Heart3.modulate = Color.WHITE
		else:
			$Status/MarginContainer/HBoxContainer/Lifes/Heart3.modulate = Color.TRANSPARENT
