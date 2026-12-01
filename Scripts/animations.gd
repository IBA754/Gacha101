extends Node

class_name Animations

const signs = ["&","@","é","è","#","^","$","*","?","!",";",":"] 

func roll_anim(label) -> void:
	await get_tree().create_timer(0.5).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.5).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.5).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.5).timeout
	label.text = signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]+signs[randi_range(0,10)]
	await get_tree().create_timer(0.5).timeout
