extends Area2D

@export var next_scene: PackedScene
@export var player: CharacterBody2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		var transition_player = player.GUI.get_node("Transition/AnimationPlayer")
		transition_player.play("close")
		await transition_player.animation_finished
		body.save_data_to_globals()
		get_tree().change_scene_to_packed(next_scene)
