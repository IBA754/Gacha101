extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "Test 101"
	$Label.modulate = Color.CYAN


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Space") and $Label.modulate == Color.CYAN:
		$Label.modulate = Color.YELLOW
		
	elif event.is_action_pressed("Space") and $Label.modulate == Color.YELLOW:
		$Label.modulate = Color.MAGENTA
		
	elif event.is_action_pressed("Space") and $Label.modulate == Color.MAGENTA:
		$Label.modulate = Color.CYAN
	
	if event.is_action_pressed("W"):
		$Label.add_theme_font_size_override("font_size",$Label.get_theme_font_size("font_size") + 10)
	
	if event.is_action_pressed("S"):
		$Label.add_theme_font_size_override("font_size",$Label.get_theme_font_size("font_size") - 10)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
