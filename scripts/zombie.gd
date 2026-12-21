extends CharacterBody3D

@export var speed := 1.8
@export var chase_speed := 3.2
@export var detect_range := 18.0
@export var attack_range := 1.45

var player: CharacterBody3D
var wander_target := Vector3.ZERO
var wander_timer := 0.0
var attack_timer := 0.0


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	wander_timer = randf_range(1.0, 4.0)
	wander_target = global_position + Vector3(
		randf_range(-8.0, 8.0), 0.0, randf_range(-8.0, 8.0)
	)


func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		return

	var to_player := player.global_position - global_position
	to_player.y = 0.0
	var distance := to_player.length()
	var move_direction := Vector3.ZERO

	if distance < detect_range:
		move_direction = to_player.normalized()
		speed = chase_speed
		if distance < attack_range:
			attack_timer -= delta
			if attack_timer <= 0.0:
				if player.has_method("take_damage"):
					player.take_damage(12.0)
				attack_timer = 1.1
	else:
		speed = 1.8
		wander_timer -= delta
		if wander_timer <= 0.0:
			wander_target = global_position + Vector3(
				randf_range(-8.0, 8.0), 0.0, randf_range(-8.0, 8.0)
			)
			wander_timer = randf_range(2.0, 5.0)
		move_direction = (wander_target - global_position)
		move_direction.y = 0.0
		if move_direction.length() < 1.0:
			move_direction = Vector3.ZERO
		else:
			move_direction = move_direction.normalized()

	if not is_on_floor():
		velocity.y -= 20.0 * delta
	else:
		velocity.y = -0.5

	velocity.x = move_toward(velocity.x, move_direction.x * speed, 4.0 * delta)
	velocity.z = move_toward(velocity.z, move_direction.z * speed, 4.0 * delta)

	if move_direction.length() > 0.1:
		look_at(global_position + move_direction, Vector3.UP)

	move_and_slide()
