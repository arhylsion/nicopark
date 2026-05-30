extends RigidBody2D

signal died

# kecepatan dan tinggi player
@export var speed := 280.0
@export var jump_force := 600.0

var raycast: RayCast2D
var anim_time := 0.0
var anim_state := "idle"
var facing_dir := 1
var is_on_ground := false
var jump_count := 0

func _ready() -> void:
	_setup_inputs()
	lock_rotation = true
	contact_monitor = true
	max_contacts_reported = 4
	
	var pm = PhysicsMaterial.new()
	pm.friction = 0.0
	pm.rough = false
	physics_material_override = pm
	
	raycast = RayCast2D.new()
	raycast.target_position = Vector2(0, 18)
	raycast.collision_mask = 1
	add_child(raycast)

# setup inputs untuk movement player
func _setup_inputs() -> void:
	var inputs = {
		"move_left": [KEY_A, KEY_LEFT],
		"move_right": [KEY_D, KEY_RIGHT],
		"jump": [KEY_W, KEY_SPACE, KEY_UP],
		"pause": [KEY_ESCAPE, KEY_P]
	}
	
	for action in inputs:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
			for key in inputs[action]:
				var ev = InputEventKey.new()
				ev.physical_keycode = key
				InputMap.action_add_event(action, ev)

# gravitasi dan agar objek tidak melayang
func _physics_process(delta: float) -> void:
	is_on_ground = raycast.is_colliding()
	if is_on_ground:
		jump_count = 0
	
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction != 0:
		linear_velocity.x = direction * speed
		facing_dir = 1 if direction > 0 else -1
		if is_on_ground:
			anim_state = "run"
		else:
			anim_state = "jump"
	else:
		linear_velocity.x = move_toward(linear_velocity.x, 0.0, speed * 12.0 * delta)
		if is_on_ground:
			anim_state = "idle"
		else:
			anim_state = "jump"
			
	# action untuk melompat
	if Input.is_action_just_pressed("jump"):
		if is_on_ground:
			linear_velocity.y = -jump_force
			jump_count = 1
			AudioManager.play_jump()
			anim_state = "jump"
		elif jump_count < 2:
			linear_velocity.y = -jump_force * 0.95
			jump_count += 1
			AudioManager.play_jump()
			anim_state = "jump"
		
	queue_redraw()

func die() -> void:
	died.emit()

func _draw() -> void:
	anim_time += get_process_delta_time()
	
	# karakter kostumisasi
	var body_color = Color(0.95, 0.55, 0.65)
	var eye_color = Color(1.0, 1.0, 1.0)
	var pupil_color = Color(0.2, 0.18, 0.22)
	var foot_color = Color(0.80, 0.45, 0.55)
	
	var body_rect = Rect2(-16, -16, 32, 32)
	var foot_l_pos = Vector2(-9, 16)
	var foot_r_pos = Vector2(9, 16)
	var eye_l_pos = Vector2(4 * facing_dir - 6, -4)
	var eye_r_pos = Vector2(4 * facing_dir + 6, -4)
	
	if anim_state == "idle":
		var breathing = sin(anim_time * 5.0) * 0.8
		body_rect = Rect2(-16, -16 + breathing, 32, 32 - breathing)
		eye_l_pos.y += breathing
		eye_r_pos.y += breathing
	elif anim_state == "run":
		var bobbing = abs(sin(anim_time * 12.0)) * 2.0
		body_rect = Rect2(-16, -16 + bobbing, 32, 32 - bobbing)
		eye_l_pos.y += bobbing
		eye_r_pos.y += bobbing
		
		var feet_cycle = sin(anim_time * 12.0) * 8.0
		foot_l_pos.x += feet_cycle
		foot_r_pos.x -= feet_cycle
		foot_l_pos.y -= abs(feet_cycle) * 0.4
		foot_r_pos.y -= abs(feet_cycle) * 0.4
	elif anim_state == "jump":
		body_rect = Rect2(-14, -20, 28, 36)
		eye_l_pos.y -= 2
		eye_r_pos.y -= 2
		foot_l_pos.y += 2
		foot_r_pos.y += 2
		
	draw_rect(Rect2(foot_l_pos.x - 4, foot_l_pos.y - 4, 8, 8), foot_color)
	draw_rect(Rect2(foot_r_pos.x - 4, foot_r_pos.y - 4, 8, 8), foot_color)
	
	var ear_y = body_rect.position.y
	draw_polygon(PackedVector2Array([
		Vector2(-13, ear_y + 1),
		Vector2(-13, ear_y - 6),
		Vector2(-5, ear_y + 1)
	]), [body_color])
	draw_polygon(PackedVector2Array([
		Vector2(5, ear_y + 1),
		Vector2(13, ear_y - 6),
		Vector2(13, ear_y + 1)
	]), [body_color])
	
	draw_rect(body_rect, body_color)
	
	draw_rect(Rect2(eye_l_pos.x - 3, eye_l_pos.y - 3, 6, 6), eye_color)
	draw_rect(Rect2(eye_r_pos.x - 3, eye_r_pos.y - 3, 6, 6), eye_color)
	
	var pupil_offset = Vector2(facing_dir, 0)
	draw_rect(Rect2(eye_l_pos.x - 1 + pupil_offset.x, eye_l_pos.y - 1, 2, 2), pupil_color)
	draw_rect(Rect2(eye_r_pos.x - 1 + pupil_offset.x, eye_r_pos.y - 1, 2, 2), pupil_color)
