extends CharacterBody3D

@export var speed := 5.0
@export var jump_velocity := 4.5
@export var mouse_sensitivity := 0.002

var gravity := ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var camera: Camera3D = $Camera3D
@onready var collision: CollisionShape3D = $CollisionShape3D

var player_id: int = 0

func _ready():
	if not multiplayer.is_multiplayer_authority():
		set_process(false)
		set_physics_process(false)
		camera.current = false
		collision.disabled = true
		# Hacer el modelo semitransparente para otros jugadores
		if $Visuals:
			$Visuals.modulate.a = 0.5

func _input(event):
	if not multiplayer.is_multiplayer_authority():
		return
	
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-89), deg_to_rad(89))

func _physics_process(delta):
	if not multiplayer.is_multiplayer_authority():
		return
	
	# Aplicar gravedad
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	# Saltar
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	
	# Obtener dirección de entrada
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	
	# Calcular dirección del movimiento relativa a la cámara
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	
	move_and_slide()
	
	# Sincronizar posición con otros clientes
	_sync_position.rpc(transform.origin, rotation)

@rpc("any_peer", "unreliable")
func _sync_position(pos: Vector3, rot: Vector3):
	if not multiplayer.is_multiplayer_authority():
		transform.origin = pos
		rotation = rot

func setup(id: int):
	player_id = id
	name = "Player_%s" % id
