extends Node3D


	

func _ready() -> void:
	for x in get_children():
		
		process_mode = Node.PROCESS_MODE_DISABLED

func enable():
	for x in get_children():
		if x.has_method("_visible"):
			x._visible()
		if x.has_method("spawn"):
			x.spawn()
		process_mode = Node.PROCESS_MODE_INHERIT

func died():
	if (get_children().size()-1)==0:
		get_tree().current_scene.next_wave()
		print("wave fin")
