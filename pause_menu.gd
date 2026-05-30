extends Control

@onready var resume_button: Button = $Panel/VBox/ResumeButton
@onready var menu_button: Button = $Panel/VBox/MenuButton

# pause menu
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	
	resume_button.pressed.connect(_on_resume_pressed)
	menu_button.pressed.connect(_on_menu_pressed)
	
	await get_tree().process_frame
	resume_button.pivot_offset = resume_button.size / 2.0
	menu_button.pivot_offset = menu_button.size / 2.0
	
	resume_button.mouse_entered.connect(func(): _scale_button(resume_button, Vector2(1.05, 1.05)))
	resume_button.mouse_exited.connect(func(): _scale_button(resume_button, Vector2.ONE))
	menu_button.mouse_entered.connect(func(): _scale_button(menu_button, Vector2(1.05, 1.05)))
	menu_button.mouse_exited.connect(func(): _scale_button(menu_button, Vector2.ONE))

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_pause()

func toggle_pause() -> void:
	var new_pause_state = !get_tree().paused
	get_tree().paused = new_pause_state
	visible = new_pause_state

func _on_resume_pressed() -> void:
	toggle_pause()

func _on_menu_pressed() -> void:
	get_tree().paused = false
	AudioManager.play_coin()
	# mainkan musik di main menu
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _scale_button(btn: Button, target_scale: Vector2) -> void:
	var tween = create_tween()
	tween.tween_property(btn, "scale", target_scale, 0.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
