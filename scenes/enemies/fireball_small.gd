extends Area2D

@export var knockback = Vector2(0, -300)
@export var damage = 1
@export var velocity = -200
@export var max_height_above_generator = -512
var id = "fireball"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y += velocity * delta
	if position.y <= max_height_above_generator:
		queue_free()
	
