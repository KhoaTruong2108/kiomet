## Combat system - ported from Rust common/src/combatants.rs

var Unit = preload("res://scripts/data/unit.gd")

class Combatant:
	var units: = Unit.Units.new()
	var attack_power: int
	var defense_power: int
	
	func _init(p_units: Unit.Units) -> void:
		units = p_units
		_calculate_power()
	
	func _calculate_power() -> void:
		# Based on Rust implementation
		attack_power = 0
		defense_power = 0
		
		var shield_count = units.get_unit_count(Unit.Unit.SHIELD)
		var soldier_count = units.get_unit_count(Unit.Unit.SOLDIER)
		var tank_count = units.get_unit_count(Unit.Unit.TANK)
		var fighter_count = units.get_unit_count(Unit.Unit.FIGHTER)
		var bomber_count = units.get_unit_count(Unit.Unit.BOMBER)
		
		# Defense based on Shield units and Tanks
		defense_power = shield_count * 10 + tank_count * 5
		
		# Attack based on combat units
		attack_power = (soldier_count * 2 + fighter_count * 8 + bomber_count * 10)
	
	func get_total_units() -> int:
		return units.total()

class CombatResult:
	var attacker_losses: = Unit.Units.new()
	var defender_losses: = Unit.Units.new()
	var attacker_wins: bool
	
	func _init() -> void:
		attacker_wins = false

# Combat simulation
static func simulate_combat(attacker: Combatant, defender: Combatant) -> CombatResult:
	var result = CombatResult.new()
	
	# Simple combat model: attacker power vs defender power
	var attacker_power = attacker.attack_power
	var defender_power = defender.defense_power
	
	if attacker_power > defender_power:
		result.attacker_wins = true
		# Attacker takes some losses proportional to defender power
		var losses = int(attacker.get_total_units() * float(defender_power) / (attacker_power + 1))
		_distribute_losses(result.attacker_losses, attacker.units, losses)
	else:
		result.attacker_wins = false
		# Defender takes losses proportional to attacker power
		var losses = int(defender.get_total_units() * float(attacker_power) / (defender_power + 1))
		_distribute_losses(result.defender_losses, defender.units, losses)
	
	return result

static func _distribute_losses(losses_units: Unit.Units, original_units: Unit.Units, total_losses: int) -> void:
	var remaining = total_losses
	
	# Distribute losses proportionally
	for unit_type in range(10):
		var count = original_units.get_unit_count(unit_type)
		if count == 0:
			continue
		
		var loss_rate = float(total_losses) / original_units.total()
		var loss_count = mini(int(count * loss_rate), remaining)
		losses_units.add_units(unit_type, loss_count)
		remaining -= loss_count
		
		if remaining <= 0:
			break
