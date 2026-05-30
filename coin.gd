extends Area2D

var anim_time := 0.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
	anim_time += delta
	queue_redraw()

# jika body player mengenai coin maka tambahkan score
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player" or body.has_method("die"):
		var level = get_tree().current_scene
		if level and level.has_method("add_score"):
			level.add_score(1, global_position)
		AudioManager.play_coin()
		call_deferred("queue_free")

# menggambar coin
func _draw() -> void:
	var rotation_scale = abs(cos(anim_time * 4.0))
	var float_offset = sin(anim_time * 5.0) * 4.0
	
	draw_set_transform(Vector2(0.0, float_offset), 0.0, Vector2(rotation_scale, 1.0))
	
	draw_circle(Vector2.ZERO, 12.0, Color(0.96, 0.78, 0.25))
	draw_arc(Vector2.ZERO, 12.0, 0.0, PI * 2.0, 16, Color(1.0, 0.90, 0.50), 1.8)
	draw_rect(Rect2(-2.0, -6.0, 4.0, 12.0), Color(0.82, 0.58, 0.15))
