extends Node

const ItemsDb = preload("res://Scripts/ItemsDB.gd")

var colors = [Color.CYAN, Color.MAGENTA , Color.YELLOW]
var test = {"title": "Devine Intervention", "rarity": 3}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Click Space"
	$Label.modulate = Color.GREEN
	$Label2.text = ""

func _input(event: InputEvent) -> void:
	var roll = randf()
	var rng1 = randi_range(0,6)
	var rng2 = randi_range(0,3)
	var rng3 = randi_range(0,6)
	var rng4 = randi_range(0,4)
	var rng5 = randi_range(0,5)
	var rng6 = randi_range(0,2)
	
	if event.is_action_pressed("Space") and (roll <= 0.6):
		$Label.modulate = Color.DARK_GRAY
		$Label.text = ItemsDb.Items["COMMON"][rng1]
		if Files.file_exist("user://collactables.json1","title",ItemsDb.Items["COMMON"][rng1]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["COMMON"][rng1] , "rarity" : 0}
			Files.file_save("user://collactables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.8) :
		$Label.modulate = Color.GREEN
		$Label.text = ItemsDb.Items["UNCOMMON"][rng2]
		if Files.file_exist("user://collactables.json1","title",ItemsDb.Items["UNCOMMON"][rng2]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["UNCOMMON"][rng2] , "rarity" : 1}
			Files.file_save("user://collactables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.9) :
		$Label.modulate = Color.BLUE
		$Label.text = ItemsDb.Items["RARE"][rng3]
		if Files.file_exist("user://collactables.json1","title",ItemsDb.Items["RARE"][rng3]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["RARE"][rng3] , "rarity" : 2}
			Files.file_save("user://collactables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.96) :
		$Label.modulate = Color.PURPLE
		$Label.text = ItemsDb.Items["EPIC"][rng4]
		if Files.file_exist("user://collactables.json1","title",ItemsDb.Items["EPIC"][rng4]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["EPIC"][rng4] , "rarity" : 3}
			Files.file_save("user://collactables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.99) :
		$Label.modulate = Color.GOLD
		$Label.text = ItemsDb.Items["LEGENDARY"][rng5]
		if Files.file_exist("user://collactables.json1","title",ItemsDb.Items["LEGENDARY"][rng5]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["LEGENDARY"][rng5] , "rarity" : 4}
			Files.file_save("user://collactables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and roll > 0.99:
		$Label.modulate = Color.RED
		$Label.text = ItemsDb.Items["MYTHIC"][rng6]
		if Files.file_exist("user://collactables.json1","title",ItemsDb.Items["MYTHIC"][rng6]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["MYTHIC"][rng6] , "rarity" : 5}
			Files.file_save("user://collactables.json1",dict)
		else:
			$Label2.text = ""
	
	if event.is_action_pressed("A"):
		print(Files.file_exist("user://collactables.json1","title","Bread"))

func _on_button_pressed() -> void:
	Files.file_reset("user://collactables.json1")

func _on_button_2_pressed() -> void:
	Files.file_load("user://collactables.json1")
