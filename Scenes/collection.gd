extends Node2D

const ItemsDb = preload("res://Scripts/ItemsDB.gd")
const path = "user://collectables.json1"
@export var scene : PackedScene
@onready var grid: GridContainer = $ScrollContainer/GridContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Save path: ", ProjectSettings.globalize_path(path))
	print("File contents: ", FileAccess.get_file_as_string(path))
	print("Yeti found? ", Files.file_exist(path, "title", "Yeti"))
	for rarity in ItemsDb.Items:
		var items = ItemsDb.Items[rarity]
		for i in items.size():
			var title = items[i]
			var item = scene.instantiate()
			item.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			grid.add_child(item)
			
			var tex = item.get_node("TextureRect")
			var lab = item.get_node("Label")
			
			if Files.file_exist(path,"title",title) == true:
				tex.texture = load(ItemsDb.CollItemsTxtr[rarity][i])
				lab.text = str(title)
				$ProgressBar.value += 1
			elif Files.file_exist(path,"title",title) == false:
				tex.texture = load(ItemsDb.UnCollItemsTxtr[rarity][i])
				lab.text = "?????"

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")
