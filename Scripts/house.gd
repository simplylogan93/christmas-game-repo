extends Node2D

@onready var present_icon: AnimatedSprite2D = $"Present Icon"
@onready var present_spawn_point: Marker2D = $"Present Spawn Point"

const PRESENT_SCENE: PackedScene = preload("res://Assets/present.tscn")

func _ready() -> void:
	# Set random present
	present_icon.frame = randi_range(0, 3)
	
func _on_present_deposit_trigger_body_entered(body: Node2D) -> void:
	if(body.name == "Santa"):
		var present_instance = PRESENT_SCENE.instantiate()
		add_child(present_instance)
		present_instance.global_position = present_spawn_point.global_position
