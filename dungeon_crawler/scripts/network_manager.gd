extends Node

signal server_started
signal connected_to_server
signal connection_failed
signal player_joined(id)
signal player_left(id)

const MAX_PLAYERS := 8
const PORT := 5000

var peer: ENetMultiplayerPeer
var is_host := false

func _ready():
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
	multiplayer.connection_failed.connect(_on_connection_failed)

func host_game():
	peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(PORT, MAX_PLAYERS)
	if error != OK:
		print("Error al crear servidor: ", error)
		connection_failed.emit()
		return
	
	is_host = true
	multiplayer.multiplayer_peer = peer
	print("Servidor iniciado en puerto ", PORT)
	server_started.emit()

func join_game(ip: String):
	peer = ENetMultiplayerPeer.new()
	var error = peer.create_client(ip, PORT)
	if error != OK:
		print("Error al conectar: ", error)
		connection_failed.emit()
		return
	
	is_host = false
	multiplayer.multiplayer_peer = peer
	print("Conectando a ", ip, ":", PORT)

func _on_peer_connected(id):
	print("Jugador conectado: ", id)
	player_joined.emit(id)
	if is_host:
		_spawn_player.rpc_id(id, id)

func _on_peer_disconnected(id):
	print("Jugador desconectado: ", id)
	player_left.emit(id)

func _on_connected_to_server():
	print("Conectado al servidor")
	connected_to_server.emit()
	_spawn_player.rpc_id(1, multiplayer.get_unique_id())

func _on_connection_failed():
	print("Fallo de conexión")
	connection_failed.emit()

@rpc("any_peer", "call_remote", "reliable")
func _spawn_player(id: int):
	print("Spawn jugador: ", id)
	if has_node("/root/GameWorld"):
		get_node("/root/GameWorld").spawn_player(id)
