extends Control

@onready var score_label: Label = $ScoreLabel
@onready var menu_button: Button = $MenuButton

func _ready() -> void:
	# mainkan musik win  
	AudioManager.play_win_bgm()
	
	# tambahkan teks di win_scene meliputi :
	# 1. Final score
	# 2. Jumlah coin yang terkumpul
	# 3. Jumlah coin yang bisa di ambil
	score_label.text = "FINAL SCORE: " + str(AudioManager.final_score) + " / 8" + "
	MAX COIN " + " 10 "
	
	# kalo button menu di klik maka direct ke main menu
	menu_button.pressed.connect(_on_menu_pressed)
	
	await get_tree().process_frame
	menu_button.pivot_offset = menu_button.size / 2.0
	menu_button.mouse_entered.connect(func(): _scale_button(menu_button, Vector2(1.05, 1.05)))
	menu_button.mouse_exited.connect(func(): _scale_button(menu_button, Vector2.ONE))

func _on_menu_pressed() -> void:
	AudioManager.play_coin()
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _scale_button(btn: Button, target_scale: Vector2) -> void:
	var tween = create_tween()
	tween.tween_property(btn, "scale", target_scale, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
