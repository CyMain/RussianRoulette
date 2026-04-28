extends Node2D


signal shoot_blank
signal shoot_ded
signal skip_turn
signal use_powerup

@onready var MainGame:Node = get_parent()
@onready var my_player:CharacterBody2D = $Player
@onready var my_button:Button = $P2Button
@onready var my_turn:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	my_turn = MainGame.get_turn("p2")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	my_turn = MainGame.get_turn("p2")
	if my_turn:
		my_button.disabled = true
	else:
		my_button.disabled = false

func _on_p_2_button_pressed() -> void:
	MainGame.emit_signal("shoot")
	MainGame.emit_signal("turn_change")


func _on_shoot_ded() -> void:
	my_player.emit_signal("ded")
