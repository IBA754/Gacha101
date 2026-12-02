extends Node

const ItemsDb = preload("res://Scripts/ItemsDB.gd")
@onready var audio3: AudioStreamPlayer = $Label/AudioStreamPlayer2
@onready var audio: AudioStreamPlayer = $Label/AudioStreamPlayer
@onready var audio1: AudioStreamPlayer = $Label2/AudioStreamPlayer
@onready var audio2: AudioStreamPlayer = $Label2/AudioStreamPlayer2
var animations := Animations.new()

func _ready() -> void:
	$Label.text = "Click Space"
	$Label.modulate = Color.WHITE
	$Label2.text = ""
	add_child(animations)

func _input(event: InputEvent) -> void:
	var roll = randf()
	var rng1 = randi_range(0,6)
	var rng2 = randi_range(0,5)
	var rng3 = randi_range(0,3)
	var rng4 = randi_range(0,10)
	var rng5 = randi_range(0,13)
	var rng6 = randi_range(0,4)
	
	if event.is_action_pressed("Space") and (roll <= 0.6):
		animations.roll_anim($Label,audio3)
		await get_tree().create_timer(2.5).timeout
		audio.play()
		$Label.modulate = Color.DARK_GRAY
		$Label.text = ItemsDb.Items["COMMON"][rng1]
		if Files.file_exist("user://collectables.json1","title",ItemsDb.Items["COMMON"][rng1]) == false:
			animations.new_anim($Label2,false,audio1,audio2)
			var dict = {"title" : ItemsDb.Items["COMMON"][rng1] , "rarity" : 0}
			Files.file_save("user://collectables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.8) :
		animations.roll_anim($Label,audio3)
		await get_tree().create_timer(2.5).timeout
		audio.play()
		$Label.modulate = Color.GREEN
		$Label.text = ItemsDb.Items["UNCOMMON"][rng2]
		if Files.file_exist("user://collectables.json1","title",ItemsDb.Items["UNCOMMON"][rng2]) == false:
			animations.new_anim($Label2,false,audio1,audio2)
			var dict = {"title" : ItemsDb.Items["UNCOMMON"][rng2] , "rarity" : 1}
			Files.file_save("user://collectables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.9) :
		animations.roll_anim($Label,audio3)
		await get_tree().create_timer(2.5).timeout
		audio.play()
		$Label.modulate = Color.BLUE
		$Label.text = ItemsDb.Items["RARE"][rng3]
		if Files.file_exist("user://collectables.json1","title",ItemsDb.Items["RARE"][rng3]) == false:
			animations.new_anim($Label2,false,audio1,audio2)
			var dict = {"title" : ItemsDb.Items["RARE"][rng3] , "rarity" : 2}
			Files.file_save("user://collectables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.96) :
		animations.roll_anim($Label,audio3)
		await get_tree().create_timer(2.5).timeout
		audio.play()
		$Label.modulate = Color.GOLD
		$Label.text = ItemsDb.Items["LEGENDARY"][rng4]
		if Files.file_exist("user://collectables.json1","title",ItemsDb.Items["LEGENDARY"][rng4]) == false:
			animations.new_anim($Label2,true,audio1,audio2)
			var dict = {"title" : ItemsDb.Items["LEGENDARY"][rng4] , "rarity" : 3}
			Files.file_save("user://collectables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and (roll <= 0.99) :
		animations.roll_anim($Label,audio3)
		await get_tree().create_timer(2.5).timeout
		audio.play()
		$Label.modulate = Color.RED
		$Label.text = ItemsDb.Items["MYTHIC"][rng5]
		if Files.file_exist("user://collectables.json1","title",ItemsDb.Items["MYTHIC"][rng5]) == false:
			animations.new_anim($Label2,true,audio1,audio2)
			var dict = {"title" : ItemsDb.Items["MYTHIC"][rng5] , "rarity" : 4}
			Files.file_save("user://collectables.json1",dict)
		else:
			$Label2.text = ""
		
	elif event.is_action_pressed("Space") and roll > 0.99:
		animations.roll_anim($Label,audio3)
		await get_tree().create_timer(2.5).timeout
		audio.play()
		$Label.modulate = Color.PURPLE
		$Label.text = ItemsDb.Items["SPECIAL"][rng6]
		if Files.file_exist("user://collectables.json1","title",ItemsDb.Items["SPECIAL"][rng6]) == false:
			animations.new_anim($Label2,true,audio1,audio2)
			var dict = {"title" : ItemsDb.Items["SPECIAL"][rng6] , "rarity" : 5}
			Files.file_save("user://collectables.json1",dict)
		else:
			$Label2.text = ""
	
	if event.is_action_pressed("A"):
		print(Files.file_exist("user://collectables.json1","title","Bread"))

func _on_button_pressed() -> void:
	Files.file_reset("user://collectables.json1")

func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Collection.tscn")
