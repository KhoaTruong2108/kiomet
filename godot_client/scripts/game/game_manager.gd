## Main Game Manager
extends Node

var Unit = preload("res://scripts/data/unit.gd")
var Tower = preload("res://scripts/data/tower.gd")
var Player = preload("res://scripts/data/player.gd")
var World = preload("res://scripts/game/world.gd")
var Combat = preload("res://scripts/game/combat.gd")

var world: Object
var game_running: bool = false
var game_speed: float = 1.0  # Can be modified for fast/slow gameplay

func _ready() -> void:
	world = World.new(100, 100)
	game_running = true
	
	# Initialize test game
	_setup_test_game()

func _setup_test_game() -> void:
	# Create two players
	var player1 = world.create_player(1)
	player1.set_name("Player 1")
	
	var player2 = world.create_player(2)
	player2.set_name("Player 2")
	
	# Create some towers
	var tower1 = world.create_tower(1, 10, 10, Tower.TowerType.FORTRESS)
	var tower2 = world.create_tower(2, 50, 50, Tower.TowerType.FACTORY)
	var tower3 = world.create_tower(3, 90, 90, Tower.TowerType.MINE)
	
	# Players claim towers
	world.player_claim_tower(1, 1)
	world.player_claim_tower(2, 3)
	
	# Add some units
	tower1.units.add_units(Unit.Unit.SOLDIER, 100)
	tower1.units.add_units(Unit.Unit.TANK, 50)
	tower2.units.add_units(Unit.Unit.FIGHTER, 30)
	
	print("Game initialized - Players: %d, Towers: %d" % [world.players.size(), world.towers.size()])

func _process(delta: float) -> void:
	if not game_running:
		return
	
	# TODO: Handle game ticks based on delta time
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		game_running = !game_running
		print("Game paused: ", not game_running)

func get_game_state() -> Dictionary:
	return {
		"current_tick": world.current_tick,
		"players": world.players.size(),
		"towers": world.towers.size(),
		"game_running": game_running
	}
