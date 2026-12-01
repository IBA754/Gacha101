extends Node

class_name Animations

const signs = ["&","@","é","è","#","^","$","*","?","!",";",":"] 

func roll_anim(label,audio) -> void:
	audio.play(2.5)
	label.modulate = Color.WHITE
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.1).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.1).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.1).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.1).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.1).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.1).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.2).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.2).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.2).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.3).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.4).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.5).timeout

func new_anim(label, rare : bool,audio1,audio2) -> void:
	if rare == false:
		label.modulate = Color.YELLOW
		label.text = "You found a new Item!"
		audio1.play()
	if rare == true:
		label.modulate = Color.DARK_MAGENTA
		label.text = "Congratulations!
		 You found a new GREAT Item!"
		audio2.play()
