extends CharacterBody3D
const BULLET_PARTICLE = preload("res://scenes/bulpart_1.tscn")
@export var area_3d: Area3D 


@export var speed: float = 30.0
@export var damage: int = 5
@export var gravity: float = 0.0 # Set above 0 (e.g., 9.8) for bullet drop

func enemy():
	area_3d.set_collision_layer_value(1,true)
	area_3d.set_collision_layer_value(2,false)
	area_3d.set_collision_mask_value(1,true)
	area_3d.set_collision_mask_value(2,false)
	damage = 15
func player():
	area_3d.set_collision_layer_value(2,true)
	area_3d.set_collision_layer_value(1,false)
	area_3d.set_collision_mask_value(2,true)
	area_3d.set_collision_mask_value(1,false)

func _physics_process(delta: float) -> void:
	
	
	velocity.y -= gravity * delta
	move_and_slide()


func _on_timer_timeout() -> void:
	queue_free()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
	var b:Node3D = BULLET_PARTICLE.instantiate()
	b.global_position = global_position
	get_tree().root.add_child(b)
	queue_free()
