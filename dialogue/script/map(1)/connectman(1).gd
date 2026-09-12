extends npc

signal is_trauma

func _ready() -> void:
	super()
	$Timer.connect("timeout",self._timeout)

func end(argument:String):
	if argument == 'ending1':
		Game.emit_signal("talk")
		$Timer.start()
		emit_signal("is_trauma")
		$boob.playing = true
		#加一个音效！！！！(2秒)
	if argument == 'ending2':
		Game.emit_signal("notalk")
		$Text.visible = true
		$Text.direct_start()
		#Game.change_scene("res://Maps/Map22.tscn","Church")

func _timeout() -> void:
	$Timer.paused = true
	Dialogic.start_timeline("labei_connectman2")
