extends CharacterBody2D
class_name EnemySys

@onready var walk_asp: AudioStreamPlayer2D = $WalkASP
@onready var damage_asp: AudioStreamPlayer2D = $DamageASP
@export var time: Array[float] = [0,3.0]

const SPEED: float = 75

var last_direction: int = -1
var direction: int = 0

var dead: bool = false

func _physics_process(delta: float) -> void:
#region Moviment System
	if not dead:
		if not is_on_floor():
			velocity += get_gravity() * delta
			
		if time[0] <= time[1]:
			time[0] += 1.5 * delta
			if last_direction == -1:
				direction = 1
			else:
				direction = -1
		else:
			last_direction = direction
			time[0] = 0
			
		if direction:
			if not walk_asp.playing:
				walk_asp.play()
			$AnimatedSprite2D.play("move")
			$AnimatedSprite2D.flip_h = (direction != 1)
			velocity.x = direction * SPEED
		else:
			walk_asp.stop()
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()
#endregion

func damage() -> void:
	if not dead:
		dead = true
		damage_asp.play()
		$AnimatedSprite2D.visible = false
		await damage_asp.finished
		queue_free()

#region Attack System
func _on_area_2d_body_entered(body: Node2D) -> void:
	if not dead:
		if body is PlayerSys:
			body.damage()
#endregion
