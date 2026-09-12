extends npc

var walk:bool = false
var leave:bool = false
var fanqiang:bool = false
var speed_y:float = 100
var viewport_size = Vector2(800, 600)

func _ready() -> void:
	super()
	self.visible = false
	set_collision_mask_value(1, false)
	$"../Door".collision_mask = 0
	$Timer.connect("timeout",self._timeout)
	$Timer2.connect("timeout",self._timeout2)
	$Timer3.connect("timeout",self._timeout3)
	
	viewport_size = get_viewport_rect().size


func _on_nanmin_2_ribing_show() -> void:
	self.visible = true
	set_collision_mask_value(1, true)


func timeline_signal(argument:String):
	if argument == 'talking':
		Game.emit_signal("talk")
	if argument == 'ending3':
		$Timer.start()
		walk = true
	if argument == 'ending4':
		$Timer2.start()
		walk = true
		leave = true
		Game.emit_signal("notalk")
		Game.can_go_to_secondfloor = true
		$"../Door".collision_mask = 1
		#overoveroveroveroveroveroverover


func _physics_process(delta: float) -> void:
	if (walk):
		if(!leave):
			self.position -= Vector2(speed * 15 * delta, 0)
			animated_sprite.play("ribing3")
		else:
			self.position += Vector2(speed * 15 * delta, 0)
			animated_sprite.flip_h = true
			animated_sprite.play("ribing3")
	elif(fanqiang):
		speed_y -= 100 * delta 
		self.position -= Vector2(0,speed_y * 10 * delta)
		animated_sprite.play("ribingfanqiang")
	else :
		speed_y = 102
		animated_sprite.play("ribing0")
	


func _timeout()-> void:
	walk = false
	$Timer.paused = true
	Game.emit_signal("turn","left")
	Dialogic.start_timeline("fanqiang4")


func _timeout2()-> void:
	walk = false
	fanqiang = true
	$Timer2.paused = true
	$Timer3.start()

func _timeout3()-> void:
	self.visible = false
	$Timer3.paused = true
	
