extends base_enemy

const BULLET = preload("uid://5a47qvsdx5lh")
var player :Node3D
@onready var shoot_rate: Timer = $"shoot rate"
@onready var shoot_interval: Timer = $"shoot interval"
@export var shoot:float

func _ready() -> void:
	if get_tree().current_scene.get_player():
		player = get_tree().current_scene.get_player()

func _on_shoot_rate_timeout() -> void:
	for n in 3:
		if player:
			look_at(player.global_position)
			shoot_()
			await get_tree().create_timer(shoot).timeout


func shoot_() -> void:
	if not BULLET:
		return
		
	var bullet: CharacterBody3D = BULLET.instantiate()
	
	# Ignore collisions with the player since the bullet spawns inside the player's body
	bullet.enemy()
	bullet.speed = 10
	bullet.add_collision_exception_with(self)
	
	get_tree().current_scene.add_child(bullet)
	
	# Match the player's origin position and forward (-Z) rotation
	bullet.global_transform = global_transform
	bullet.velocity = -global_transform.basis.z * bullet.speed
