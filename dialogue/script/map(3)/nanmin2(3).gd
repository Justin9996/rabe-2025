extends npc

var walk:bool = false
signal ribing_show

func _ready() -> void:
	super()
	$Timer.connect("timeout",self._timeout)
	

func _next2() -> void:
	walk = true
	#print("5")
	Game.emit_signal("talk")
	$Timer.start()

func _process(delta: float) -> void:
	if (walk):
		self.position -= Vector2(speed * 15 * delta, 0)
		animated_sprite.play("nanmin23")
	else:
		animated_sprite.play("nanmin20")
	

func _timeout()-> void:
	walk = false
	$Timer.paused = true
	animated_sprite.flip_h = true
	Game.emit_signal("turn","right")
	Dialogic.start_timeline("fanqiang2")


func end(argument:String):
	if argument == 'ending2':
		Game.emit_signal("notalk")
		emit_signal("ribing_show")
