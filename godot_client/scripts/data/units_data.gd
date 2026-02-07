## Units container - holds count of each unit type
class_name UnitsData

const UNIT_COUNT = 10

var counts: Array[int] = []

func _init() -> void:
	counts.resize(UNIT_COUNT)
	counts.fill(0)

func get_count(unit_type: int) -> int:
	if unit_type >= 0 and unit_type < UNIT_COUNT:
		return counts[unit_type]
	return 0

func set_count(unit_type: int, count: int) -> void:
	if unit_type >= 0 and unit_type < UNIT_COUNT:
		counts[unit_type] = count

func add(unit_type: int, count: int) -> void:
	if unit_type >= 0 and unit_type < UNIT_COUNT:
		counts[unit_type] += count

func remove(unit_type: int, count: int) -> bool:
	if unit_type >= 0 and unit_type < UNIT_COUNT and counts[unit_type] >= count:
		counts[unit_type] -= count
		return true
	return false

func total() -> int:
	var sum = 0
	for count in counts:
		sum += count
	return sum

func is_empty() -> bool:
	return total() == 0

func clear() -> void:
	counts.fill(0)
