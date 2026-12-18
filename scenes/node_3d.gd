extends Node3D
@onready var texture_button: TextureButton = $HBoxContainer/TextureButton
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var player:Node3D
var current_wave:int = 1
var waves:Array
func on_death():
	texture_button.visible = true
	texture_button.disabled = false
	
func get_player():
	return player

func next_wave():
	
	match current_wave:
		1:
			animation_player.play("wave 2")
		2:
			animation_player.play("wave 3")
		3:
			animation_player.play("wave 4")
		4:
			animation_player.play("wave 5")
		_:
			on_death()
	current_wave +=1 
	
