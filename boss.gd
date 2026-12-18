extends base_enemy

@export var spawners:Array[Node3D]

func spawn():
	for x in spawners:
		x.spawn()



func _tkdmg():
	if hp<=75:
		spawn()
	elif hp <= 50:
		spawn()
	elif hp <= 25:
		spawn()
