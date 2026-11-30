extends Node

var colors = [Color.CYAN, Color.MAGENTA , Color.YELLOW]
var text = ["GOATed 101", "PEAK 101", "DUMBAHH 101", "EZZZZZ 101", "TEST 101"]
var test = {"title": "Bread!", "rarity": 0}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Test 101"
	$Label.modulate = Color.CYAN

func  file_save(data : Dictionary) -> void :
	var file := FileAccess.open("user://collectables.json1",FileAccess.READ_WRITE)
	if file:
		file.seek_end()
		file.store_line(JSON.stringify(test))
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

func _input(event: InputEvent) -> void:
	var size = $Label.get_theme_font_size("font_size")
	var roll = randf()
	var rng = randi_range(0,2)
	var rng2 = randi_range(0,4)
	
	if event.is_action_pressed("Space") and (roll <= 0.5):
		$Label.modulate = Color.YELLOW
		
	elif event.is_action_pressed("Space") and (0.5 < roll and roll < 0.55) :
		$Label.modulate = Color.MAGENTA
		
	elif event.is_action_pressed("Space") and (roll >= 0.55) :
		$Label.modulate = Color.CYAN
	
	if event.is_action_pressed("W"):
		$Label.add_theme_font_size_override("font_size", size + 10)
	
	if event.is_action_pressed("S"):
		$Label.add_theme_font_size_override("font_size", size - 10)
	
	if event.is_action_pressed("A"):
		file_save(test)

	if event.is_action_pressed("D"):
		$Label.text = text[rng2]

func _on_button_pressed() -> void:
	file_reset()

func _on_button_2_pressed() -> void:
	file_load()
