extends Node

var final_score := 0
var bgm_player: AudioStreamPlayer

# musik dari assets/
var bgm_menu = preload("res://assets/audio/bgm_menu.wav")
var bgm_level = preload("res://assets/audio/bgm_level.wav")
var bgm_win = preload("res://assets/audio/bgm_win.wav")

var sfx_jump = preload("res://assets/audio/sfx_jump.wav")
var sfx_coin = preload("res://assets/audio/sfx_coin.wav")
var sfx_hit = preload("res://assets/audio/sfx_hit.wav")

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	bgm_player = AudioStreamPlayer.new()
	add_child(bgm_player)
	bgm_player.finished.connect(_on_bgm_finished)

func play_menu_bgm() -> void:
	_play_bgm_stream(bgm_menu)

func play_level_bgm() -> void:
	_play_bgm_stream(bgm_level)

func play_win_bgm() -> void:
	_play_bgm_stream(bgm_win)

func play_jump() -> void:
	_play_sfx_stream(sfx_jump)

func play_coin() -> void:
	_play_sfx_stream(sfx_coin)

func play_hit() -> void:
	_play_sfx_stream(sfx_hit)

func _play_bgm_stream(stream: AudioStream) -> void:
	if bgm_player.stream == stream and bgm_player.playing:
		return
	bgm_player.stop()
	bgm_player.stream = stream
	bgm_player.play()

func _play_sfx_stream(stream: AudioStream) -> void:
	var temp_player = AudioStreamPlayer.new()
	temp_player.stream = stream
	temp_player.volume_db = -2.0
	add_child(temp_player)
	temp_player.play()
	temp_player.finished.connect(temp_player.queue_free)

func _on_bgm_finished() -> void:
	if bgm_player.stream:
		bgm_player.play()
