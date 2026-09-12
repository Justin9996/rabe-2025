extends Teleporter

func _ready() -> void:
	super()
	set_collision_mask_value(1, false)
	Game.connect("notalk",self.leave)

func leave() -> void:
	set_collision_mask_value(1, true)
