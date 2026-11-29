extends Node

var colors = [Color.CYAN, Color.MAGENTA , Color.YELLOW]
var text = ["GOATed 101", "PEAK 101", "DUMBAHH 101", "EZZZZZ 101", "TEST 101"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Test 101"
	$Label.modulate = Color.CYAN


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
		$Label.modulate = colors[rng]
	
	if event.is_action_pressed("D"):
		$Label.text = text[rng2]
