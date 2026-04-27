extends Node3D

@export var player_scene: PackedScene

var players = {}

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func spawn_player(id: int):
	if not player_scene:
		print("Error: No hay escena de jugador asignada")
		return
	
	var player = player_scene.instantiate()
	player.setup(id)
	
	# Posición inicial aleatoria cerca del centro
	var spawn_pos = Vector3(randf_range(-5, 5), 2, randf_range(-5, 5))
	player.position = spawn_pos
	
	add_child(player)
	players[id] = player
	
	print("Jugador %s spawnado en %s" % [id, spawn_pos])

func _input(event):
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
