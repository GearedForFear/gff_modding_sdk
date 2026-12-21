extends Node


func _ready():
	var timer: Timer
	if name.begins_with("Reverse"):
		timer = get_node("../ReverseHazeTimer")
	else:
		timer = get_node("../HazeTimer")
	timer.connect("timeout", self, "_on_Timer_timeout")


func _on_Timer_timeout():
	for n in get_children():
		n.emitting = false
