extends Control

@onready var counter_text: Label = %"Counter Text"
var counter: int = 0

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_up"):
		counter += 1
		counter_text.text = str(counter)
		
	if Input.is_action_just_pressed("ui_down"):
		if counter == 0:
			counter = 0
		else:
			counter -= 1
			counter_text.text = str(counter)
		
		
