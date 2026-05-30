extends RigidBody2D

# kecepatan dan jarak enemy
@export var patrol_speed := 90.0
@export var patrol_distance := 180.0

var start_x: float
var patrol_dir := 1
var raycast: RayCast2D
var anim_time := 0.0
var turn_cooldown := 0.0

func _ready() -> void:
	lock_rotation = true
	contact_monitor = true
	max_contacts_reported = 4
	
	var pm = PhysicsMaterial.new()
	pm.friction = 0.0
	pm.rough = false
	physics_material_override = pm
	
	start_x = global_position.x
	
	raycast = RayCast2D.new()
	raycast.target_position = Vector2(20.0, 0.0)
	raycast.collision_mask = 1
	add_child(raycast)
	
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	anim_time += delta
	if turn_cooldown > 0.0:
		turn_cooldown -= delta
	
	var hit_wall = raycast.is_colliding()
	var current_dist = abs(global_position.x - start_x)
	
	if turn_cooldown <= 0.0 and (hit_wall or current_dist > patrol_distance):
		patrol_dir = -patrol_dir
		raycast.target_position = Vector2(20.0 * patrol_dir, 0.0)
		start_x = global_position.x
		turn_cooldown = 0.3
		
	linear_velocity.x = patrol_dir * patrol_speed
	
	queue_redraw()

func _on_body_entered(body: Node) -> void:
	if body.name == "Player" or body.has_method("die"):
		body.die()

func _draw() -> void:
	var body_color = Color(0.80, 0.35, 0.30)
	var eye_color = Color(1.0, 0.95, 0.90)
	var brow_color = Color(0.25, 0.15, 0.15)
	
	draw_rect(Rect2(-16, -16, 32, 32), body_color)
	
	var eye_shift = 3.0 * patrol_dir
	draw_rect(Rect2(eye_shift - 8, -6, 5, 5), eye_color)
	draw_rect(Rect2(eye_shift + 3, -6, 5, 5), eye_color)
	
	draw_line(Vector2(eye_shift - 10, -9), Vector2(eye_shift - 3, -5), brow_color, 2.0)
	draw_line(Vector2(eye_shift + 10, -9), Vector2(eye_shift + 3, -5), brow_color, 2.0)
