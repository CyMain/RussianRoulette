extends Node


signal turn_change
signal shoot

var turn = 0
var p1turn:bool

@onready var gun:StaticBody2D = $Gun
@onready var slot_is_bullet = gun.check_slot_is_bullet(turn)
@onready var results_label:Label = $ResultsLabel
@onready var curr_shooter:Node2D = $Player1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	results_label.text = "Waiting..."
	p1turn = true


## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#pass


func _on_turn_change() -> void:
	p1turn = not p1turn
	if curr_shooter == $Player1:
		curr_shooter = $Player2
	else:
		curr_shooter = $Player1
	print("Turn Changed")
	var ans = "no"
	if slot_is_bullet == 1:
		ans = "yes"
	print("\nCurr Slot is Bullet: " + ans + str(turn))
	print(gun.check_loadout())
	print("P1Turn: " + str(p1turn))
	turn += 1
	if turn == 6:
		turn = 0
	slot_is_bullet = gun.check_slot_is_bullet(turn)


func _on_shoot() -> void:
	if slot_is_bullet == 1:
		results_label.text = "Dead."
		curr_shooter.emit_signal("shoot_ded")
	else:
		results_label.text = "Safe."

func get_turn(player_to_check:String):
	if player_to_check == "p1":
		return p1turn
	else:
		return not p1turn
