extends Node3D

@export var ship:PackedScene
var x : Node3D

func spawn():
	if not x:
		x = ship.instantiate()
		x.global_position = global_position
		if x.has_method("_visible"):
			x._visible()
		add_child(x)
		x.global_position = global_position
	
