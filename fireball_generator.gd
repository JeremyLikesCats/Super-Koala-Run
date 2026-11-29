extends Node2D

@export var fireball_size = 32
@export var FIREBALL_PERIOD = 1
@export var fireball: PackedScene

var timer = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer > FIREBALL_PERIOD:
		print('hi')
		var new_fireball = fireball.instantiate()
		add_child(new_fireball)
		timer = 0
