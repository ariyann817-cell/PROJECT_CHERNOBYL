extends Node3D

const PLAYER_SCRIPT := preload("res://scripts/player.gd")
const ZOMBIE_SCRIPT := preload("res://scripts/zombie.gd")


func _ready() -> void:
	_create_world()
	_create_player()
	_create_zombies()
	_create_ui()


func _create_world() -> void:
	var environment := WorldEnvironment.new()
	environment.environment = Environment.new()
	environment.environment.background_mode = Environment.BG_COLOR
	environment.environment.background_color = Color(0.015, 0.025, 0.022)
	environment.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.environment.ambient_light_color = Color(0.12, 0.16, 0.14)
	environment.environment.ambient_light_energy = 0.18
	environment.environment.fog_enabled = true
	environment.environment.fog_light_color = Color(0.12, 0.16, 0.14)
	environment.environment.fog_density = 0.018
	add_child(environment)

	var ground := StaticBody3D.new()
	var ground_shape := CollisionShape3D.new()
	var ground_box := BoxShape3D.new()
	ground_box.size = Vector3(120.0, 1.0, 120.0)
	ground_shape.shape = ground_box
	ground.add_child(ground_shape)
	var ground_mesh_instance := MeshInstance3D.new()
	var ground_mesh := BoxMesh.new()
	ground_mesh.size = Vector3(120.0, 1.0, 120.0)
	ground_mesh_instance.mesh = ground_mesh
	var ground_material := StandardMaterial3D.new()
	ground_material.albedo_color = Color(0.16, 0.17, 0.14)
	ground_material.roughness = 1.0
	ground_mesh_instance.material_override = ground_material
	ground_mesh_instance.position.y = -0.5
	ground.add_child(ground_mesh_instance)
	add_child(ground)

	_create_building(Vector3(-18.0, 2.5, -12.0), Vector3(18.0, 5.0, 10.0), 0)
	_create_building(Vector3(22.0, 3.5, -25.0), Vector3(14.0, 7.0, 12.0), 1)
	_create_building(Vector3(-28.0, 2.0, 20.0), Vector3(12.0, 4.0, 8.0), 2)
	_create_reactor(Vector3(0.0, 0.0, -42.0))
	_create_barriers()
	_create_trees()

	var moon := DirectionalLight3D.new()
	moon.light_color = Color(0.46, 0.52, 0.50)
	moon.light_energy = 0.18
	moon.rotation_degrees = Vector3(-35.0, 25.0, 0.0)
	add_child(moon)


func _create_building(pos: Vector3, size: Vector3, seed_value: int) -> void:
	var building := StaticBody3D.new()
	building.position = pos

	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	building.add_child(shape)

	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	var colors := [
		Color(0.24, 0.25, 0.22),
		Color(0.28, 0.27, 0.23),
		Color(0.21, 0.23, 0.22),
	]
	material.albedo_color = colors[seed_value % colors.size()]
	material.roughness = 0.95
	mesh_instance.material_override = material
	building.add_child(mesh_instance)
	add_child(building)

	for i in range(3):
		for j in range(2):
			var window := MeshInstance3D.new()
			var window_mesh := BoxMesh.new()
			window_mesh.size = Vector3(1.2, 1.1, 0.06)
			window.mesh = window_mesh
			window.position = Vector3(
				-size.x * 0.28 + i * size.x * 0.28,
				-0.8 + j * 2.0,
				-size.z * 0.505
			)
			var window_material := StandardMaterial3D.new()
			window_material.albedo_color = Color(0.03, 0.07, 0.07)
			window_material.emission_enabled = true
			window_material.emission = Color(0.12, 0.16, 0.13)
			window_material.emission_energy_multiplier = 0.25
			window.material_override = window_material
			building.add_child(window)


func _create_reactor(pos: Vector3) -> void:
	for i in range(4):
		var angle := i * PI * 0.5
		var block_pos := pos + Vector3(cos(angle) * 9.0, 3.0, sin(angle) * 9.0)
		_create_box_block(block_pos, Vector3(9.0, 6.0, 9.0), Color(0.30, 0.31, 0.27))

	var core := MeshInstance3D.new()
	var core_mesh := CylinderMesh.new()
	core_mesh.top_radius = 6.0
	core_mesh.bottom_radius = 7.0
	core_mesh.height = 12.0
	core.mesh = core_mesh
	core.position = pos + Vector3(0.0, 6.0, 0.0)
	var core_material := StandardMaterial3D.new()
	core_material.albedo_color = Color(0.22, 0.24, 0.21)
	core.material_override = core_material
	add_child(core)

	var red_light := OmniLight3D.new()
	red_light.position = pos + Vector3(0.0, 5.0, 0.0)
	red_light.light_color = Color(0.55, 0.12, 0.06)
	red_light.light_energy = 1.4
	red_light.omni_range = 15.0
	add_child(red_light)


func _create_box_block(pos: Vector3, size: Vector3, color: Color) -> void:
	var body := StaticBody3D.new()
	body.position = pos
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	shape.shape = box
	body.add_child(shape)
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 1.0
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	add_child(body)


func _create_barriers() -> void:
	for i in range(16):
		var angle := TAU * i / 16.0
		var pos := Vector3(cos(angle) * 34.0, 0.8, sin(angle) * 34.0)
		_create_box_block(pos, Vector3(5.0, 1.6, 0.8), Color(0.34, 0.33, 0.28))


func _create_trees() -> void:
	var positions := [
		Vector3(-40.0, 0.0, -35.0), Vector3(-32.0, 0.0, 32.0),
		Vector3(38.0, 0.0, 28.0), Vector3(40.0, 0.0, -8.0),
		Vector3(12.0, 0.0, 38.0), Vector3(-8.0, 0.0, 42.0),
	]
	for pos in positions:
		var trunk := MeshInstance3D.new()
		var trunk_mesh := CylinderMesh.new()
		trunk_mesh.top_radius = 0.2
		trunk_mesh.bottom_radius = 0.35
		trunk_mesh.height = 4.0
		trunk.mesh = trunk_mesh
		trunk.position = pos + Vector3(0.0, 2.0, 0.0)
		var trunk_material := StandardMaterial3D.new()
		trunk_material.albedo_color = Color(0.12, 0.10, 0.07)
		trunk.material_override = trunk_material
		add_child(trunk)

		var crown := MeshInstance3D.new()
		var crown_mesh := CylinderMesh.new()
		crown_mesh.top_radius = 0.1
		crown_mesh.bottom_radius = 2.0
		crown_mesh.height = 3.5
		crown.mesh = crown_mesh
		crown.position = pos + Vector3(0.0, 5.0, 0.0)
		var crown_material := StandardMaterial3D.new()
		crown_material.albedo_color = Color(0.10, 0.14, 0.09)
		crown.material_override = crown_material
		add_child(crown)


func _create_player() -> void:
	var player := CharacterBody3D.new()
	player.name = "Player"
	player.position = Vector3(0.0, 1.0, 18.0)
	player.add_to_group("player")
	player.set_script(PLAYER_SCRIPT)

	var shape := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.42
	capsule.height = 1.8
	shape.shape = capsule
	player.add_child(shape)

	var camera := Camera3D.new()
	camera.name = "Camera3D"
	camera.current = true
	camera.position = Vector3(0.0, 1.72, 0.0)
	camera.fov = 75.0

	var flashlight := SpotLight3D.new()
	flashlight.name = "Flashlight"
	flashlight.light_color = Color(1.0, 0.92, 0.75)
	flashlight.light_energy = 3.0
	flashlight.spot_range = 32.0
	flashlight.spot_angle = 28.0
	flashlight.visible = true
	camera.add_child(flashlight)
	player.add_child(camera)

	var hud := CanvasLayer.new()
	hud.name = "HUD"
	var status := Label.new()
	status.name = "Status"
	status.position = Vector2(24.0, 24.0)
	status.add_theme_font_size_override("font_size", 18)
	status.text = "HEALTH  100\nSTAMINA 100"
	status.modulate = Color(0.72, 0.78, 0.72)
	hud.add_child(status)
	player.add_child(hud)
	add_child(player)


func _create_zombies() -> void:
	var positions := [
		Vector3(-10.0, 1.0, 5.0),
		Vector3(18.0, 1.0, -8.0),
		Vector3(-24.0, 1.0, -24.0),
		Vector3(8.0, 1.0, -18.0),
	]
	for pos in positions:
		_create_zombie(pos)


func _create_zombie(pos: Vector3) -> void:
	var zombie := CharacterBody3D.new()
	zombie.position = pos
	zombie.set_script(ZOMBIE_SCRIPT)

	var shape := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.38
	capsule.height = 1.65
	shape.shape = capsule
	zombie.add_child(shape)

	var body := MeshInstance3D.new()
	var body_mesh := CapsuleMesh.new()
	body_mesh.radius = 0.38
	body_mesh.height = 1.65
	body.mesh = body_mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.22, 0.27, 0.20)
	material.roughness = 0.9
	body.material_override = material
	zombie.add_child(body)

	var eyes := OmniLight3D.new()
	eyes.position = Vector3(0.0, 0.58, -0.38)
	eyes.light_color = Color(0.55, 0.02, 0.02)
	eyes.light_energy = 0.7
	eyes.omni_range = 2.0
	zombie.add_child(eyes)
	add_child(zombie)


func _create_ui() -> void:
	var canvas := CanvasLayer.new()
	canvas.name = "Instructions"
	var label := Label.new()
	label.text = "WASD  MOVE   SHIFT  SPRINT   F  FLASHLIGHT   ESC  RELEASE MOUSE"
	label.position = Vector2(24.0, 680.0)
	label.add_theme_font_size_override("font_size", 16)
	label.modulate = Color(0.60, 0.65, 0.60)
	canvas.add_child(label)
	add_child(canvas)
