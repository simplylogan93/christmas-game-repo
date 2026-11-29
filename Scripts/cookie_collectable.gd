extends Sprite2D

var cookieSpriteSelect = randi_range(0, 3)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.frame = cookieSpriteSelect


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Santa":
		print("Santa just ate a cookie!")
		queue_free()
