extends Node2D

const ItemsDb = preload("res://Scripts/ItemsDB.gd")
@onready var texture_rect = $ScrollContainer/GridContainer/VBoxContainer1/TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for i in ItemsDb.Items["COMMON"]:
		if Files.file_exist("user://Collectables.json1","title",ItemsDb.Items["COMMON"][i]) == false:
			pass


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")
