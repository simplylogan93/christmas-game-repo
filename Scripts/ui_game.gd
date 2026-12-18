extends Control

@onready var cookie_count: Label = $"CanvasLayer/Cookie Title/Cookie Count"
var counter_cookies: int = 0

func updateCount() -> void:
	counter_cookies += 1
	cookie_count.text = str(counter_cookies)
		
