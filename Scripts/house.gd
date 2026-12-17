extends Node2D

@onready var present_icon: AnimatedSprite2D = $"Present Icon"

func _ready() -> void:
	# Set random present
	present_icon.frame = randi_range(0, 3)
	
func _on_present_deposit_trigger_body_entered(body: Node2D) -> void:
	if body.name == "Santa":
		print("You entered a present deposit zone!")
	
