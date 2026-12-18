extends base_enemy
@onready var area2: Area3D = $Node3D/LaserTurret2/lasers/MeshInstance3D/Area3D
@onready var area1: Area3D = $Node3D/LaserTurret2/lasers/MeshInstance3D2/Area3D
@export var mesh1: MeshInstance3D 
@export var mesh2: MeshInstance3D
@export var is_reversed:bool = false
@export var animation_player: AnimationPlayer 

func _visible():
	mesh1.visible = true
	mesh2.visible = true
	animation_player.play("laser")

func _ready() -> void:
	if is_reversed:
		animation_player.speed_scale *= -1
		mesh1.visible = false
		mesh2.visible = false
		
