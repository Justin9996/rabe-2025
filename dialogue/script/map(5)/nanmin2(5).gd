extends npc

func _ready() -> void:
	super()
	animated_sprite.flip_h = true
	set_collision_mask_value(1, false)



func end(argument:String):
	if argument == 'ending3':
		set_collision_mask_value(1, true)
	if argument == 'ending4':
		$Text.visible = true
		$Text.direct_start()
		
