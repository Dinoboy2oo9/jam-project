class_name base_enemy extends CharacterBody3D 

const DEATH_EXPLOSION = preload("uid://djkf2wfs5xrbs")
@export var hp:float = 20



func take_damage(damage):
	hp -= damage
	if hp <= 0:
		var p :Node3D = DEATH_EXPLOSION.instantiate()
		p.global_position = global_position
		get_tree().root.add_child(p)
		if get_parent_node_3d().has_method("died"):
			get_parent_node_3d().died()
		queue_free()
	_tkdmg()
func _tkdmg():
	pass
