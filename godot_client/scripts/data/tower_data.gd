## Tower class
class_name TowerData

enum TowerType {
	MINE,
	UNIVERSITY,
	FACTORY,
	FORTRESS,
	TOWER,
}

const RULER_SHIELD_BOOST: int = 10

var tower_id: int
var player_id: int = -1
var units: UnitsData
var tower_type: int
var delay: int = 0
var inbound_forces: Array = []
var outbound_forces: Array = []
var supply_line = null

func _init(p_tower_id: int, p_tower_type: int = TowerType.TOWER) -> void:
	tower_id = p_tower_id
	tower_type = p_tower_type
	units = UnitsData.new()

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
