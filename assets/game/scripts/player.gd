extends CharacterBody2D
class_name PlayerSys

@onready var doc_player: DocPlayer = $DocPlayer

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

#region Audio Stream Players
@onready var walk_asp: AudioStreamPlayer2D = $ASP/WalkASP
@onready var cow_asp: AudioStreamPlayer2D = $ASP/CowASP
@onready var damage_asp: AudioStreamPlayer2D = $ASP/DamageASP
#endregion

const SPEED: float = 150.0
const JUMP_VELOCITY: float = -475

var direction: float = 0

var time: Array[float] = [0,5]

func _ready() -> void:
	$HUD.visible = true
	$HUD/AnimationPlayer.play_backwards("blackscreen")

func _physics_process(delta: float) -> void:
	$HUD.doc_player = doc_player
	if not is_on_floor():
		velocity += get_gravity() * delta

	if doc_player.playing:
		direction = Input.get_axis("move_left", "move_right")
		if Input.is_action_just_pressed("move_jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		if Input.is_action_just_pressed("cow"):
			if not cow_asp.playing:
				cow_asp.play()

	if doc_player.life > 0:
		if direction:
			sprite.flip_h = (direction < 1)
			if not walk_asp.playing and is_on_floor():
				walk_asp.play()
			sprite.play("Walk")
			velocity.x = direction * SPEED
		else:
			walk_asp.stop()
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if is_on_floor():
				if sprite.animation == "Idle":
					if sprite.frame == 4:
						sprite.play("Eat")
				else:
					if sprite.animation != "Eat":
						sprite.play("Idle")
			else:
				sprite.play("Walk")
		move_and_slide()
	else:
		$AnimatedSprite2D.visible = false
		if time[0] <= time[1]:
			time[0] += 1.5 * delta
		else:
			get_tree().reload_current_scene()

func change_phase() -> void:
	doc_player.playing = false
	direction = 1
	$HUD/AnimationPlayer.play("blackscreen")
	await $HUD/AnimationPlayer.animation_finished
	$"../../".change_phase(doc_player.coin)

func damage() -> void:
	if doc_player.life > 0:
		doc_player.life -= 1
		$AnimationPlayer.play("flash")
		damage_asp.play()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is EnemySys:
		body.damage()
