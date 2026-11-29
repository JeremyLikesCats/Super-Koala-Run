extends Control

var dialogue_box: AnimationPlayer
var dialogue_label: Label
var dialogue_character_left: AnimationPlayer
var dialogue_character_right: AnimationPlayer

var right_char_repeated = false
var left_char_repeated = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialogue_box = $Box/AnimationPlayer
	dialogue_label = $Box/Label
	dialogue_character_left = $CharacterLeft/AnimationPlayer
	dialogue_character_right = $CharacterRight/AnimationPlayer


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_dialogue_content(dialogue: Dialogue):
	dialogue_label.text = dialogue.text
	if dialogue.left_side:
		right_char_repeated = false
		dialogue_character_left.play(dialogue.character_id)
		if not left_char_repeated:
			dialogue_character_right.play("not_character_turn_transition")
			dialogue_character_left.play("character_turn_transition")
		else:
			dialogue_character_right.play("not_character_turn")
			dialogue_character_left.play("is_character_turn")
		
		dialogue_box.play(dialogue.box_id + "_left")
		left_char_repeated = true
	else:
		left_char_repeated = false
		dialogue_character_right.play(dialogue.character_id)
		print(right_char_repeated, left_char_repeated)
		if not right_char_repeated:
			dialogue_character_left.play("not_character_turn_transition")
			print('hi')
			dialogue_character_right.play("character_turn_transition")
		else:
			dialogue_character_left.play("not_character_turn")
			dialogue_character_right.play("is_character_turn")
		
		dialogue_box.play(dialogue.box_id + "_right")
		right_char_repeated = true
