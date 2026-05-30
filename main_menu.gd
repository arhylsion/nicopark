extends Control

@onready var play_button: Button = $VBox/PlayButton
@onready var quit_button: Button = $VBox/QuitButton

func _ready() -> void:
	# mainkan musik di main menu
	AudioManager.play_menu_bgm()
	
	await get_tree().process_frame
	play_button.pivot_offset = play_button.size / 2.0
	quit_button.pivot_offset = quit_button.size / 2.0
	
	play_button.pressed.connect(_on_play_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	
	play_button.mouse_entered.connect(func(): _scale_button(play_button, Vector2(1.05, 1.05)))
	play_button.mouse_exited.connect(func(): _scale_button(play_button, Vector2.ONE))
	quit_button.mouse_entered.connect(func(): _scale_button(quit_button, Vector2(1.05, 1.05)))
	quit_button.mouse_exited.connect(func(): _scale_button(quit_button, Vector2.ONE))

func _on_play_pressed() -> void:
	AudioManager.play_coin()
	# jika play button di klik direct ke scene level 1
	get_tree().change_scene_to_file("res://level1.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _scale_button(btn: Button, target_scale: Vector2) -> void:
	var tween = create_tween()
	tween.tween_property(btn, "scale", target_scale, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
