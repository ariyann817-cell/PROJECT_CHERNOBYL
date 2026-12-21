extends CharacterBody3D

const WALK_SPEED := 4.5
const SPRINT_SPEED := 7.0
const JUMP_VELOCITY := 4.5
const MOUSE_SENSITIVITY := 0.0022

var health := 100.0
var stamina := 100.0
var mouse_captured := true
var bob_time := 0.0
var base_camera_height := 1.72

@onready var camera: Camera3D = $Camera3D
@onready var flashlight: SpotLight3D = $Camera3D/Flashlight
@onready var hud: CanvasLayer = $HUD


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_update_hud()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and mouse_captured:
		rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
		camera.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89.0), deg_to_rad(89.0))

	if event.is_action_pressed("ui_cancel"):
		mouse_captured = not mouse_captured
		Input.mouse_mode = (
			Input.MOUSE_MODE_CAPTURED if mouse_captured else Input.MOUSE_MODE_VISIBLE
		)

	if event.is_action_pressed("flashlight"):
		flashlight.visible = not flashlight.visible


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= 20.0 * delta
	else:
		if Input.is_action_just_pressed("ui_accept"):
			velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0.0, input_dir.y)).normalized()

	var wants_sprint := Input.is_action_pressed("sprint") and stamina > 0.0 and direction.length() > 0.1
	var speed := SPRINT_SPEED if wants_sprint else WALK_SPEED

	if wants_sprint:
		stamina = maxf(stamina - 18.0 * delta, 0.0)
	else:
		stamina = minf(stamina + 12.0 * delta, 100.0)

	if direction:
		velocity.x = move_toward(velocity.x, direction.x * speed, 12.0 * delta)
		velocity.z = move_toward(velocity.z, direction.z * speed, 12.0 * delta)
		bob_time += delta * (10.0 if wants_sprint else 7.0)
	else:
		velocity.x = move_toward(velocity.x, 0.0, 10.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, 10.0 * delta)

	camera.position.y = base_camera_height + (sin(bob_time) * 0.025 if direction else 0.0)
	move_and_slide()
	_update_hud()


func take_damage(amount: float) -> void:
	health = maxf(health - amount, 0.0)
	_update_hud()
	if health <= 0.0:
		health = 100.0
		global_position = Vector3(0.0, 1.0, 18.0)


func _update_hud() -> void:
	if hud == null:
		return
	var label: Label = hud.get_node_or_null("Status")
	if label:
		label.text = "HEALTH  %03d\nSTAMINA %03d" % [health, stamina]
