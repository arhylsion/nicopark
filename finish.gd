extends Area2D

var anim_time := 0.0
var show_warning := false
var warning_timer := 0.0

@onready var warning_label: Label = $WarningLabel

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	warning_label.text = ""

func _process(delta: float) -> void:
	anim_time += delta
	queue_redraw()
	
	if show_warning:
		warning_timer -= delta
		if warning_timer <= 0.0:
			show_warning = false
			warning_label.text = ""

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" or body.has_method("die"):
		call_deferred("_handle_finish")

func _handle_finish() -> void:
	var level = get_tree().current_scene
	if level and level.has_method("get_score"):
		var score = level.get_score()
		# minimal 8 coin dibutuhkan
		var required = 8
		if level.has_method("get_required_score"):
			required = level.get_required_score()
			
		if score >= required:
			if level.has_method("go_to_next_level"):
				level.go_to_next_level()
		else:
			show_warning = true
			warning_timer = 2.0
			warning_label.text = "NEED MINIMAL " + str(required) + " COINS!"

func _draw() -> void:
	draw_rect(Rect2(-2, -32, 4, 48), Color(0.65, 0.65, 0.7))
	draw_circle(Vector2(0, -32), 3.0, Color(1.0, 0.8, 0.2))
	
	var wave = sin(anim_time * 8.0) * 3.0
	var points = PackedVector2Array([
		Vector2(2.0, -32.0),
		Vector2(26.0 + wave, -22.0),
		Vector2(2.0, -12.0)
	])
	draw_polygon(points, [Color(0.4, 0.75, 0.5)])
