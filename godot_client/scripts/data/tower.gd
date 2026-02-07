## Tower class - ported from Rust common/src/tower.rs

enum TowerType {
	MINE,           # Resource producer
	UNIVERSITY,     # Research/upgrades
	FACTORY,        # Unit production
	FORTRESS,       # Defense
	TOWER,          # Combat tower
}

const TOWER_NAMES = {
	TowerType.MINE: "Mine",
	TowerType.UNIVERSITY: "University",
	TowerType.FACTORY: "Factory",
	TowerType.FORTRESS: "Fortress",
	TowerType.TOWER: "Tower",
}

const RULER_SHIELD_BOOST: int = 10

class Tower:
	var tower_id: int
	var player_id: int = -1  # -1 = no player
	var units: = Unit.Units.new()
	var tower_type: int
	var delay: int = 0  # Delay until usable in ticks
	var inbound_forces: Array = []  # Will eventually arrive
	var outbound_forces: Array = []  # Mirrors inbound forces
	var supply_line = null  # Path for overflow units
	
	func _init(p_tower_id: int, p_tower_type: int = TowerType.TOWER) -> void:
		tower_id = p_tower_id
		tower_type = p_tower_type
	
	func has_player() -> bool:
		return player_id != -1
	
	func set_player(new_player_id: int) -> void:
		player_id = new_player_id
	
	func is_occupied() -> bool:
		return units.total() > 0 or has_player()
	
	func can_attack() -> bool:
		return delay == 0 and has_player()
	
	func set_delay_ticks(ticks: int) -> void:
		delay = ticks
	
	func tick() -> void:
		if delay > 0:
			delay -= 1
