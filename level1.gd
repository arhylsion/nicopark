extends Node2D

@export var coin_scene = preload("res://coin.tscn")
@export var enemy_scene = preload("res://enemy.tscn")
@export var finish_scene = preload("res://finish.tscn")
@export var player_scene = preload("res://player.tscn")

# set default 
var score := 0
var respawn_point := Vector2(0.0, 500.0)
var level_number := 1

@onready var tile_map: TileMap = $TileMap
@onready var score_label: Label = $CanvasLayer/UI/ScoreLabel
@onready var pause_button: Button = $CanvasLayer/UI/PauseButton
@onready var pause_menu: Control = $CanvasLayer/PauseMenu

var player: RigidBody2D
var game_camera: Camera2D

func _ready() -> void:
	if scene_file_path:
		var base_name = scene_file_path.get_file().get_basename()
		level_number = int(base_name.replace("level", ""))
		if level_number == 0:
			level_number = 1

	var bg = ColorRect.new()
	bg.name = "WarmBackground"
	bg.color = Color(0.96, 0.94, 0.90)
	bg.position = Vector2(-2000, -2000)
	bg.size = Vector2(8000, 5000)
	add_child(bg)
	move_child(bg, 0)

	AudioManager.play_level_bgm()
	setup_tilemap()
	spawn_level_elements()
	pause_button.pressed.connect(_on_pause_pressed)
	update_ui()

func _physics_process(_delta: float) -> void:
	if player and player.global_position.y > 750.0:
		respawn_player()

func _draw_platform(start_x: int, end_x: int, y: int) -> void:
	for x in range(start_x, end_x + 1):
		tile_map.set_cell(0, Vector2i(x, y), 1, Vector2i(0, 0))

func setup_tilemap() -> void:
	var tileset = TileSet.new()
	tileset.tile_size = Vector2i(32, 32)
	tileset.add_physics_layer()
	
	var img = Image.create(32, 32, false, Image.FORMAT_RGBA8)
	img.fill(Color(0.85, 0.65, 0.55))
	for i in range(32):
		img.set_pixel(i, 0, Color(0.70, 0.50, 0.40))
		img.set_pixel(i, 31, Color(0.70, 0.50, 0.40))
		img.set_pixel(0, i, Color(0.70, 0.50, 0.40))
		img.set_pixel(31, i, Color(0.70, 0.50, 0.40))
	var tex = ImageTexture.create_from_image(img)
	
	var source = TileSetAtlasSource.new()
	source.texture = tex
	source.texture_region_size = Vector2i(32, 32)
	source.create_tile(Vector2i(0, 0))
	
	tileset.add_source(source, 1)
	
	var tile_data = source.get_tile_data(Vector2i(0, 0), 0)
	var poly = PackedVector2Array([
		Vector2(-16.0, -16.0),
		Vector2(16.0, -16.0),
		Vector2(16.0, 16.0),
		Vector2(-16.0, 16.0)
	])
	tile_data.add_collision_polygon(0)
	tile_data.set_collision_polygon_points(0, 0, poly)
	
	tile_map.tile_set = tileset
	
	if level_number == 1:
		for x in range(-10, 71):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for y in range(5, 21):
			tile_map.set_cell(0, Vector2i(-6, y), 1, Vector2i(0, 0))
		for y in range(5, 21):
			tile_map.set_cell(0, Vector2i(66, y), 1, Vector2i(0, 0))
		_draw_platform(5, 12, 17)
		_draw_platform(16, 24, 14)
		_draw_platform(28, 36, 11)
		_draw_platform(42, 48, 15)
		_draw_platform(52, 58, 18)
	elif level_number == 2:
		for x in range(-10, 71):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for y in range(5, 21):
			tile_map.set_cell(0, Vector2i(-6, y), 1, Vector2i(0, 0))
			tile_map.set_cell(0, Vector2i(66, y), 1, Vector2i(0, 0))
		_draw_platform(4, 9, 16)
		_draw_platform(13, 17, 13)
		_draw_platform(22, 26, 10)
		_draw_platform(32, 38, 14)
		_draw_platform(44, 48, 11)
		_draw_platform(53, 58, 16)
	elif level_number == 3:
		for x in range(-10, 71):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for y in range(5, 21):
			tile_map.set_cell(0, Vector2i(-6, y), 1, Vector2i(0, 0))
			tile_map.set_cell(0, Vector2i(66, y), 1, Vector2i(0, 0))
		_draw_platform(3, 6, 16)
		_draw_platform(10, 13, 13)
		_draw_platform(18, 20, 10)
		_draw_platform(25, 28, 7)
		_draw_platform(33, 36, 11)
		_draw_platform(41, 43, 14)
		_draw_platform(48, 52, 17)
		_draw_platform(55, 58, 13)
	elif level_number == 4:
		for x in range(-10, 12):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for x in range(18, 30):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for x in range(37, 48):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for x in range(54, 71):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for y in range(5, 21):
			tile_map.set_cell(0, Vector2i(-6, y), 1, Vector2i(0, 0))
			tile_map.set_cell(0, Vector2i(66, y), 1, Vector2i(0, 0))
		_draw_platform(14, 16, 15)
		_draw_platform(22, 25, 12)
		_draw_platform(32, 35, 14)
		_draw_platform(40, 43, 11)
		_draw_platform(50, 52, 15)
	elif level_number == 5:
		for x in range(-10, 8):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for x in range(60, 71):
			tile_map.set_cell(0, Vector2i(x, 20), 1, Vector2i(0, 0))
		for y in range(5, 21):
			tile_map.set_cell(0, Vector2i(-6, y), 1, Vector2i(0, 0))
			tile_map.set_cell(0, Vector2i(66, y), 1, Vector2i(0, 0))
		_draw_platform(11, 12, 17)
		_draw_platform(15, 16, 14)
		_draw_platform(20, 21, 11)
		_draw_platform(26, 28, 8)
		_draw_platform(33, 34, 11)
		_draw_platform(38, 39, 14)
		_draw_platform(44, 46, 11)
		_draw_platform(51, 52, 14)
		_draw_platform(56, 57, 17)

func spawn_level_elements() -> void:
	player = player_scene.instantiate()
	player.name = "Player"
	player.global_position = respawn_point
	player.died.connect(respawn_player)
	add_child(player)
	
	game_camera = Camera2D.new()
	game_camera.name = "GameCamera"
	game_camera.limit_left = -320
	game_camera.limit_right = 2240
	game_camera.limit_top = -200
	game_camera.limit_bottom = 720
	game_camera.position_smoothing_enabled = true
	game_camera.position_smoothing_speed = 5.0
	player.add_child(game_camera)
	
	var coin_coords = []
	if level_number == 1:
		coin_coords = [
			Vector2i(8, 15), Vector2i(10, 15),
			Vector2i(18, 12), Vector2i(22, 12),
			Vector2i(30, 9), Vector2i(34, 9),
			Vector2i(26, 12), Vector2i(45, 13),
			Vector2i(55, 16), Vector2i(2, 18)
		]
	elif level_number == 2:
		coin_coords = [
			Vector2i(6, 13), Vector2i(8, 13),
			Vector2i(15, 10), Vector2i(24, 7),
			Vector2i(35, 11), Vector2i(46, 8),
			Vector2i(55, 13), Vector2i(28, 17),
			Vector2i(40, 18), Vector2i(2, 18)
		]
	elif level_number == 3:
		coin_coords = [
			Vector2i(4, 13), Vector2i(11, 10),
			Vector2i(19, 7), Vector2i(26, 4),
			Vector2i(34, 8), Vector2i(42, 11),
			Vector2i(50, 14), Vector2i(56, 10),
			Vector2i(14, 18), Vector2i(45, 18)
		]
	elif level_number == 4:
		coin_coords = [
			Vector2i(15, 12), Vector2i(23, 9),
			Vector2i(33, 11), Vector2i(41, 8),
			Vector2i(51, 12), Vector2i(5, 18),
			Vector2i(26, 18), Vector2i(44, 18),
			Vector2i(58, 18), Vector2i(62, 18)
		]
	elif level_number == 5:
		coin_coords = [
			Vector2i(11, 14), Vector2i(15, 11),
			Vector2i(20, 8), Vector2i(27, 5),
			Vector2i(33, 8), Vector2i(38, 11),
			Vector2i(45, 8), Vector2i(51, 11),
			Vector2i(56, 14), Vector2i(64, 18)
		]
		
	var index := 0
	for coord in coin_coords:
		var coin = coin_scene.instantiate()
		coin.name = "Coin_" + str(index)
		coin.global_position = Vector2(coord.x * 32 + 16, coord.y * 32 + 16)
		add_child(coin)
		index += 1
		
	var enemies_info = []
	if level_number == 1:
		enemies_info = [Vector3(20 * 32 + 16, 13 * 32 + 16, 180.0)]
	elif level_number == 2:
		enemies_info = [
			Vector3(15 * 32 + 16, 12 * 32 + 16, 100.0),
			Vector3(35 * 32 + 16, 13 * 32 + 16, 120.0)
		]
	elif level_number == 3:
		enemies_info = [
			Vector3(14 * 32 + 16, 19 * 32 + 16, 250.0),
			Vector3(34 * 32 + 16, 10 * 32 + 16, 100.0),
			Vector3(50 * 32 + 16, 16 * 32 + 16, 100.0)
		]
	elif level_number == 4:
		enemies_info = [
			Vector3(2 * 32 + 16, 19 * 32 + 16, 200.0),
			Vector3(22 * 32 + 16, 11 * 32 + 16, 100.0),
			Vector3(44 * 32 + 16, 17 * 32 + 16, 100.0),
			Vector3(60 * 32 + 16, 19 * 32 + 16, 150.0)
		]
	elif level_number == 5:
		enemies_info = [
			Vector3(3 * 32 + 16, 19 * 32 + 16, 150.0),
			Vector3(27 * 32 + 16, 7 * 32 + 16, 50.0),
			Vector3(45 * 32 + 16, 10 * 32 + 16, 50.0),
			Vector3(62 * 32 + 16, 19 * 32 + 16, 100.0),
			Vector3(66 * 32 + 16, 19 * 32 + 16, 100.0)
		]
		
	var index_e := 0
	for info in enemies_info:
		var enemy = enemy_scene.instantiate()
		enemy.name = "PatrolEnemy_" + str(index_e)
		enemy.global_position = Vector2(info.x, info.y)
		enemy.patrol_distance = info.z
		add_child(enemy)
		index_e += 1
	
	var finish_pos = Vector2(60 * 32 + 16, 20 * 32)
	if level_number == 2:
		finish_pos = Vector2(62 * 32 + 16, 20 * 32)
	elif level_number == 3:
		finish_pos = Vector2(61 * 32 + 16, 20 * 32)
	elif level_number == 4:
		finish_pos = Vector2(65 * 32 + 16, 20 * 32)
	elif level_number == 5:
		finish_pos = Vector2(68 * 32 + 16, 20 * 32)
		
	var finish = finish_scene.instantiate()
	finish.name = "FinishFlag"
	finish.global_position = finish_pos
	add_child(finish)

# tambahkan score 
func add_score(amount: int, pos: Vector2 = Vector2.ZERO) -> void:
	score += amount
	update_ui()
	
	if pos != Vector2.ZERO:
		spawn_coin_particles(pos)

func get_score() -> int:
	return score

func update_ui() -> void:
	score_label.text = "LEVEL " + str(level_number) + "  |  SCORE: " + str(score) + " / " + str(get_required_score()) + " 
	MAX COIN " + str(max_score())

func spawn_coin_particles(pos: Vector2) -> void:
	var p = CPUParticles2D.new()
	p.name = "CoinParticles"
	p.global_position = pos
	p.emitting = true
	p.one_shot = true
	p.amount = 15
	p.lifetime = 0.5
	p.explosiveness = 0.95
	p.spread = 180.0
	p.gravity = Vector2(0, 250)
	p.initial_velocity_min = 60.0
	p.initial_velocity_max = 120.0
	p.scale_amount_min = 3.0
	p.scale_amount_max = 6.0
	p.color = Color(1.0, 0.85, 0.2)
	add_child(p)
	
	await get_tree().create_timer(0.6).timeout
	p.queue_free()
	
	

	
	
func max_score() -> int:
	return 10

# membutuhkan 8 koin untuk next level
func get_required_score() -> int:
	return 8


func go_to_next_level() -> void:
	call_deferred("_change_scene_deferred")

func _change_scene_deferred() -> void:
	if level_number < 5:
		var next_scene = "res://level" + str(level_number + 1) + ".tscn"
		get_tree().change_scene_to_file(next_scene)
	else:
		AudioManager.final_score = score
		get_tree().change_scene_to_file("res://win_scene.tscn")

# shake camera jika mati
func shake_camera(duration: float, intensity: float) -> void:
	if not game_camera: return
	var elapsed := 0.0
	var original_offset = game_camera.offset
	while elapsed < duration:
		game_camera.offset = original_offset + Vector2(
			randf_range(-intensity, intensity),
			randf_range(-intensity, intensity)
		)
		elapsed += get_process_delta_time()
		await get_tree().process_frame
	game_camera.offset = original_offset

# respawn player
func respawn_player() -> void:
	AudioManager.play_hit()
	shake_camera(0.4, 8.0)
	
	player.set_deferred("global_position", respawn_point)
	player.set_deferred("linear_velocity", Vector2.ZERO)
	player.set_deferred("angular_velocity", 0.0)
	
	
# pause toggle 
func _on_pause_pressed() -> void:
	pause_menu.toggle_pause()
