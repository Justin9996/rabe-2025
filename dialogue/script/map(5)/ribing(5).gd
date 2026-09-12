extends npc

var leave:bool = false
signal is_leave

func _ready() -> void:
	super()
	animated_sprite.flip_h = false
	set_collision_mask_value(1, false)
	$Timer.connect("timeout",self._timeout)


func timeline_signal(argument:String):
	if argument == 'talking':
		Game.emit_signal("talk")
		Game.emit_signal("turn","left")
	if argument == 'ending1':
		Game.emit_signal("notalk")
		set_collision_mask_value(1, true)
	if argument == 'ending2':
		Game.emit_signal("talk")
		$gunnoise.playing = true
		await $gunnoise.finished
		$Timer.start()
		$ship.playing = true
		#放音乐（汽笛声）
	if argument == 'ending3':
		Game.emit_signal("notalk")
		leave = true
		emit_signal("is_leave")
		$cheer.playing = true

func _process(delta: float) -> void:
	if(leave):
		self.position -= Vector2(speed * 2 * delta, 0)
		animated_sprite.flip_h = false
		animated_sprite.play("gongjiuwang3")



func _timeout()-> void:
	$Timer.paused = true
	Dialogic.start_timeline("protect3")
