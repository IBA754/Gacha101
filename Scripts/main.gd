extends Node

const ItemsDb = preload("res://Scripts/ItemsDB.gd")

var colors = [Color.CYAN, Color.MAGENTA , Color.YELLOW]
var test = {"title": "Devine Intervention", "rarity": 3}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Click Space"
	$Label.modulate = Color.GREEN
	$Label2.text = ""

#File Management:
func  file_save(data : Dictionary) -> void :
	var file := FileAccess.open("user://collectables.json1",FileAccess.READ_WRITE)
	if file:
		file.seek_end()
		file.store_line(JSON.stringify(data))
		file.close()

func file_reset() -> void:
	var file := FileAccess.open("user://collectables.json1",FileAccess.WRITE)
	if file:
		file.close()

func file_load():
	var file := FileAccess.open("user://collectables.json1",FileAccess.READ)
	while file.get_position() < file.get_length():
		var line = file.get_line()
		if line != "":
			var dict = JSON.parse_string(line)
			print(dict)
	file.close()

func file_exist(title : String, value : String) -> bool :
	if not FileAccess.file_exists("user://collectables.json1"):
		return false
	var file = FileAccess.open("user://collectables.json1",FileAccess.READ)
	if not file:
		return false
	while not file.eof_reached():
		var line = file.get_line().strip_edges()
		if line.is_empty():
			continue
		var parsed_data = JSON.parse_string(line)
		if typeof(parsed_data) == TYPE_DICTIONARY and parsed_data.has(title):
			if parsed_data[title] == value:
				file.close()
				return true
	file.close()
	return false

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
		if file_exist("title",ItemsDb.Items["COMMON"][rng1]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["COMMON"][rng1] , "rarity" : 0}
			file_save(dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.8) :
		$Label.modulate = Color.GREEN
		$Label.text = ItemsDb.Items["UNCOMMON"][rng2]
		if file_exist("title",ItemsDb.Items["UNCOMMON"][rng2]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["UNCOMMON"][rng2] , "rarity" : 1}
			file_save(dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.9) :
		$Label.modulate = Color.BLUE
		$Label.text = ItemsDb.Items["RARE"][rng3]
		if file_exist("title",ItemsDb.Items["RARE"][rng3]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["RARE"][rng3] , "rarity" : 2}
			file_save(dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.96) :
		$Label.modulate = Color.PURPLE
		$Label.text = ItemsDb.Items["EPIC"][rng4]
		if file_exist("title",ItemsDb.Items["EPIC"][rng4]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["EPIC"][rng4] , "rarity" : 3}
			file_save(dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.99) :
		$Label.modulate = Color.GOLD
		$Label.text = ItemsDb.Items["LEGENDARY"][rng5]
		if file_exist("title",ItemsDb.Items["LEGENDARY"][rng5]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["LEGENDARY"][rng5] , "rarity" : 4}
			file_save(dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and roll > 0.99:
		$Label.modulate = Color.RED
		$Label.text = ItemsDb.Items["MYTHIC"][rng6]
		if file_exist("title",ItemsDb.Items["MYTHIC"][rng6]) == false:
			$Label2.text = "New Item Found!"
			var dict = {"title" : ItemsDb.Items["MYTHIC"][rng6] , "rarity" : 5}
			file_save(dict)
		else:
			$Label2.text = ""
	
	if event.is_action_pressed("A"):
		print(file_exist("title","Bread"))

func _on_button_pressed() -> void:
	file_reset()

func _on_button_2_pressed() -> void:
	file_load()
