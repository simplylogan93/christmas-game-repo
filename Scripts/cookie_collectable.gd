extends Sprite2D

var cookieSpriteSelect = randi_range(0, 3)
@onready var ui: Control = %UI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.frame = cookieSpriteSelect
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Santa":
		ui.updateCount()
		queue_free()
