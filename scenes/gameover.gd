extends TextureButton

func _ready() -> void:
	visible = false
	disabled = true

func _on_pressed() -> void:
	print("pressed")
	get_tree().change_scene_to_file("res://scenes/node_3d.tscn")
