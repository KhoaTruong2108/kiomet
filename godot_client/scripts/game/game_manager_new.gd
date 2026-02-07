## Main Game Manager
extends Node

const UnitType = preload("res://scripts/data/unit.gd")

var world: GameWorld
var game_running: bool = false
var game_speed: float = 1.0
var tick_timer: float = 0.0

func _ready() -> void:
	world = GameWorld.new(100, 100)
	game_running = true
	tick_timer = 0.0
	
	_setup_test_game()
	print("Game started! Press ESC to pause.")

func _setup_test_game() -> void:
	# Create two players
	var player1 = world.create_player(1)
	player1.set_name("Player 1")
	
	var player2 = world.create_player(2)
	player2.set_name("Player 2")
	
	# Create some towers
	var tower1 = world.create_tower(1, 10, 10, TowerData.TowerType.FORTRESS)
	var tower2 = world.create_tower(2, 50, 50, TowerData.TowerType.FACTORY)
	var tower3 = world.create_tower(3, 90, 90, TowerData.TowerType.MINE)
	
	# Players claim towers
	world.player_claim_tower(1, 1)
	world.player_claim_tower(2, 3)
	
	# Add some units
	tower1.units.add(UnitType.Unit.SOLDIER, 100)
	tower1.units.add(UnitType.Unit.TANK, 50)
	tower2.units.add(UnitType.Unit.FIGHTER, 30)
	
	print("=== Game Initialized ===")
	print("Players: %d" % world.players.size())
	print("Towers: %d" % world.towers.size())
	print("P1 towers: %d" % player1.get_tower_count())
	print("P2 towers: %d" % player2.get_tower_count())

func _process(delta: float) -> void:
	if not game_running:
		return
	
	# Game tick every 0.1 second (10 ticks/second)
	tick_timer += delta * game_speed
	
	if tick_timer >= 0.1:
		tick_timer -= 0.1
		world.tick()
		
		# Print game state every 10 ticks (1 second)
		if world.current_tick % 10 == 0:
			print("Tick: %d (%.1f sec)" % [world.current_tick, world.get_elapsed_time_seconds()])

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		game_running = !game_running
		var status = "PAUSED" if not game_running else "RUNNING"
		print("Game %s" % status)
	elif event.is_action_pressed("ui_accept"):
		# Press SPACE to increase game speed
		game_speed = minf(game_speed + 0.5, 5.0)
		print("Game speed: %.1fx" % game_speed)

func get_game_state() -> Dictionary:
	return {
		"current_tick": world.current_tick,
		"players": world.players.size(),
		"towers": world.towers.size(),
		"game_running": game_running,
		"game_speed": game_speed
	}
