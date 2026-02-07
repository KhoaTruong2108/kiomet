## Unit types enum - ported from Rust common/src/unit.rs

enum Unit {
	SHIELD,     # Least flexible - consume first
	FIGHTER,    # Counter bombers and other fighters
	CHOPPER,    # Defend bombers
	BOMBER,     # Take out ground forces
	TANK,       # Defend soldiers
	SOLDIER,    # Weakest - fight last
	SHELL,      # Special unit
	EMP,        # Special unit
	NUKE,       # Last resort
	RULER,      # Last resort
}

const UNIT_NAMES = {
	Unit.SHIELD: "Shield",
	Unit.FIGHTER: "Fighter",
	Unit.CHOPPER: "Chopper",
	Unit.BOMBER: "Bomber",
	Unit.TANK: "Tank",
	Unit.SOLDIER: "Soldier",
	Unit.SHELL: "Shell",
	Unit.EMP: "EMP",
	Unit.NUKE: "Nuke",
	Unit.RULER: "Ruler",
}

enum Speed {
	SLOW = 1,
	FAST = 2,
	FAST_FAST = 3,
}

class_name Units = {

## Array of unit counts for each Unit type
var counts: Array[int] = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
	
	func get_unit_count(unit: int) -> int:
		return counts[unit]
	
	func set_unit_count(unit: int, count: int) -> void:
		counts[unit] = count
	
	func add_units(unit: int, count: int) -> void:
		counts[unit] += count
	
	func remove_units(unit: int, count: int) -> bool:
		if counts[unit] >= count:
			counts[unit] -= count
			return true
		return false
	
	func total() -> int:
		var total = 0
		for count in counts:
			total += count
		return total
	
	func is_empty() -> bool:
		return total() == 0
	
	func clear() -> void:
		counts = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
}
