extends RigidBody2D

func _ready() -> void:
	if (Game.can_go_to_secondfloor == true):
		self.collision_layer = 1
	else:
		self.collision_layer = 0
