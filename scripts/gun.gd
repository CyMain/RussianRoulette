extends StaticBody2D

var loadout:Array[int]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loadout.append(0)
	loadout.append(0)
	loadout.append(0)
	loadout.append(0)
	loadout.append(0)
	loadout.insert((randi() % 5), 1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func check_slot_is_bullet(ind):
	return loadout[ind]

func check_loadout():
	return loadout
