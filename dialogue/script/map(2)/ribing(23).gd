extends npc

var move : bool = false
signal can_leave

func _ready() -> void:
	$"../ChurchDoor2".collision_mask = 0
	super()
	

func _process(delta: float) -> void:
	if(move):
		animated_sprite.play("ribing3")
		animated_sprite.flip_h = false
		self.position -= Vector2(speed * 6 * delta, 0)
	else:
		animated_sprite.play("ribing0")
		animated_sprite.flip_h = true


func end(argument:String):
	if argument == 'ending':
		move = true
		$"../ChurchDoor2".collision_mask = 1
		emit_signal("can_leave")
