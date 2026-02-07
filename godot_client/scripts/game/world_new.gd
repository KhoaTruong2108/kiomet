## World game state management
class_name GameWorld

class ChunkId:
	var x: int
	var y: int
	
	func _init(p_x: int, p_y: int) -> void:
		x = p_x
		y = p_y
	
	func _hash() -> int:
		return hash([x, y])

class Chunk:
	var chunk_id: ChunkId
	var towers: Dictionary = {}
	
	func _init(p_chunk_id: ChunkId) -> void:
		chunk_id = p_chunk_id
	
	func add_tower(tower: TowerData) -> void:
		towers[tower.tower_id] = tower
	
	func get_tower(tower_id: int) -> TowerData:
		return towers.get(tower_id)
	
	func remove_tower(tower_id: int) -> void:
		towers.erase(tower_id)
	
	func get_towers() -> Array:
		return towers.values()

var chunks: Dictionary = {}
var players: Dictionary = {}
var towers: Dictionary = {}
var current_tick: int = 0
var map_width: int = 100
var map_height: int = 100

func _init(width: int = 100, height: int = 100) -> void:
	map_width = width
	map_height = height

func create_player(player_id: int) -> PlayerData:
	var player = PlayerData.new(player_id)
	players[player_id] = player
	return player

func get_player(player_id: int) -> PlayerData:
	return players.get(player_id)

func create_tower(tower_id: int, x: int, y: int, tower_type: int) -> TowerData:
	var tower = TowerData.new(tower_id, tower_type)
	towers[tower_id] = tower
	
	var chunk_id = ChunkId.new(x / 10, y / 10)
	if not chunk_id in chunks:
		chunks[chunk_id] = Chunk.new(chunk_id)
	
	chunks[chunk_id].add_tower(tower)
	return tower

func get_tower(tower_id: int) -> TowerData:
	return towers.get(tower_id)

func get_towers_in_area(x: int, y: int, radius: int) -> Array:
	var result: Array = []
	var chunk_start_x = (x - radius) / 10
	var chunk_start_y = (y - radius) / 10
	var chunk_end_x = (x + radius) / 10
	var chunk_end_y = (y + radius) / 10
	
	for cx in range(chunk_start_x, chunk_end_x + 1):
		for cy in range(chunk_start_y, chunk_end_y + 1):
			var chunk_id = ChunkId.new(cx, cy)
			if chunk_id in chunks:
				result.append_array(chunks[chunk_id].get_towers())
	
	return result

func player_claim_tower(player_id: int, tower_id: int) -> bool:
	var tower = get_tower(tower_id)
	var player = get_player(player_id)
	
	if tower == null or player == null:
		return false
	
	if tower.has_player():
		return false
	
	tower.set_player(player_id)
	player.add_tower(tower_id)
	return true

func tick() -> void:
	current_tick += 1
	
	for tower in towers.values():
		tower.tick()

func get_elapsed_time_seconds() -> float:
	return current_tick / 10.0
