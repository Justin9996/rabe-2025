extends npc

func _ready() -> void:
	super()
	Game.emit_signal("visible",false)
	Game.emit_signal("talk")
	$Timer.connect("timeout",self._timeout)
	$Timer.start()

func end(argument:String):
	if argument == 'ending':
		#Game.change_scene("res://Maps/Map2.tscn","church")
		$Text.visible = true
		$Text.direct_start()

func _timeout()-> void:
	$Timer.paused = true
	Dialogic.start_timeline("shaozuo_gongjiuwang")
