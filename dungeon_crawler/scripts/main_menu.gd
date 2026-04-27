extends Control

@onready var host_btn: Button = $VBoxContainer/HostButton
@onready var join_btn: Button = $VBoxContainer/JoinButton
@onready var ip_input: LineEdit = $VBoxContainer/IPInput
@onready var status_label: Label = $VBoxContainer/StatusLabel

func _ready():
	host_btn.pressed.connect(_on_host_pressed)
	join_btn.pressed.connect(_on_join_pressed)
	
	NetworkManager.server_started.connect(_on_server_started)
	NetworkManager.connected_to_server.connect(_on_connected_to_server)
	NetworkManager.connection_failed.connect(_on_connection_failed)

func _on_host_pressed():
	status_label.text = "Iniciando servidor..."
	NetworkManager.host_game()

func _on_join_pressed():
	var ip = ip_input.text.strip_edges()
	if ip == "":
		ip = "127.0.0.1"
	status_label.text = "Conectando a %s..." % ip
	NetworkManager.join_game(ip)

func _on_server_started():
	status_label.text = "Servidor iniciado. Esperando jugadores..."
	_get_tree().change_scene_to_file("res://scenes/game_world.tscn")

func _on_connected_to_server():
	status_label.text = "Conectado. Cargando mundo..."
	_get_tree().change_scene_to_file("res://scenes/game_world.tscn")

func _on_connection_failed():
	status_label.text = "Error de conexión. Intente nuevamente."
