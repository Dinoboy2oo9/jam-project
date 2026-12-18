extends CharacterBody3D
@export var camera:Camera3D
@export var move_speed: float = 5.0
@export var cross:Node3D
@export var bullet1:PackedScene
@export var gun_timer:Timer
@export var dash_timer:Timer
@export var dash_cooldown:Timer
@export var dash_distance:float = 3.0
@export var max_hp : float = 100
@export  var hp_bar : TextureProgressBar
@export var root:Node
var current_projectile1:Node3D

@onready var current_hp = max_hp
@onready var collision_shape_3d: CollisionShape3D = $CollisionShape3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var rich_text_label: RichTextLabel = $MarginContainer/TextureProgressBar/RichTextLabel

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _physics_process(_delta: float) -> void:
	
	if not animation_player.is_playing():
		collision_shape_3d.disabled = false
		animation_player.play("RESET")
	
	if Input.is_action_pressed("shoot_primary")  and gun_timer.is_stopped():
		shoot()
		gun_timer.start()

	
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction := Vector3(input_dir.x, 0.0, input_dir.y)
	
	if Input.is_action_just_pressed("dash"):
		dash_timer.start()
		collision_shape_3d.disabled = true
		animation_player.play("new_animation")
		
	if dash_timer.is_stopped():
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed
	else:
		if direction:
			velocity.x = direction.x * move_speed*dash_distance
			velocity.z = direction.z * move_speed*dash_distance
		else:
			velocity.x = ((cross.global_position-global_position).normalized()*move_speed*dash_distance).x
			velocity.z = ((cross.global_position-global_position).normalized()*move_speed*dash_distance).z
	
	look_at_cursor()
	
	move_and_slide()

func dash():
	pass

func look_at_cursor() -> void:
	if not camera:
		return
	
	# 1. Get the mouse position and project a ray from the camera
	var mouse_pos: Vector2 = get_viewport().get_mouse_position()
	var ray_origin: Vector3 = camera.project_ray_origin(mouse_pos)
	var ray_dir: Vector3 = camera.project_ray_normal(mouse_pos)

	# 2. Create an invisible horizontal plane at the character's current Y height
	var ground_plane := Plane(Vector3.UP, global_position.y)

	# 3. Find where the mouse ray hits that plane
	var intersection = ground_plane.intersects_ray(ray_origin, ray_dir)

	if intersection:
		# Keep the target on the exact same Y level so the character doesn't tilt up/down
		var target_pos := Vector3(intersection.x, global_position.y, intersection.z)
		
		# Prevent errors if the mouse is directly on top of the character's center
		if not global_position.is_equal_approx(target_pos):
			cross.global_position = target_pos
			look_at(target_pos, Vector3.UP)


func shoot() -> void:
	if not bullet1:
		return
		
	var bullet: CharacterBody3D = bullet1.instantiate()
	bullet.player()
	# Ignore collisions with the player since the bullet spawns inside the player's body
	bullet.add_collision_exception_with(self)
	
	get_tree().current_scene.add_child(bullet)
	
	# Match the player's origin position and forward (-Z) rotation
	bullet.global_transform = global_transform
	bullet.velocity = -global_transform.basis.z * bullet.speed

func take_damage(damage):
	print(damage)
	current_hp-= damage
	hp_bar.value = current_hp
	rich_text_label.text = str(int(current_hp))
	animation_player.play("damaged")
	if current_hp <=  0:
		if root.has_method("on_death"):
			root.on_death()
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		queue_free()


func _on_dash_timer_timeout() -> void:
	collision_shape_3d.disabled = false
