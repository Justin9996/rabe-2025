extends npc

func _ready() -> void:
	super()
	animated_sprite.flip_h = true

func end(argument:String):
	if argument == 'ending':
		$Text.visible = true
		$Text.direct_start()
		#Game.change_scene("res://Maps/Map4.tscn","FirstFloor")
