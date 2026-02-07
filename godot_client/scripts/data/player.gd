## Player class - ported from Rust common/src/player.rs

class Player:
	var player_id: int
	var name: String = ""
	var alliances: Dictionary = {}  # player_id -> bool (allied or not)
	var towers_owned: Array[int] = []  # tower_ids
	var total_units: = Unit.Units.new()
	var is_alive: bool = true
	
	func _init(p_player_id: int) -> void:
		player_id = p_player_id
	
	func set_name(new_name: String) -> void:
		name = new_name
	
	func set_alliance(other_player_id: int, allied: bool) -> void:
		alliances[other_player_id] = allied
	
	func is_allied(other_player_id: int) -> bool:
		return alliances.get(other_player_id, false)
	
	func add_tower(tower_id: int) -> void:
		if not tower_id in towers_owned:
			towers_owned.append(tower_id)
	
	func remove_tower(tower_id: int) -> void:
		towers_owned.erase(tower_id)
	
	func get_tower_count() -> int:
		return towers_owned.size()
	
	func eliminate() -> void:
		is_alive = false
		towers_owned.clear()
