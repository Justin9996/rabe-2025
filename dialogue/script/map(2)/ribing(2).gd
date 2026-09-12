extends npc

var move : bool = false

func _ready() -> void:
	super()
	$"../driver".connect("move_ribing",self.move1)
	$Timer.connect("timeout",self._timeout)



func _process(delta: float) -> void:
	if(move):
		animated_sprite.play("ribing3")
		self.position -= Vector2(speed * 6 * delta, 0)
	else:
		animated_sprite.play("ribing0")


func _timeout()-> void:
	move = false
	$Timer.paused = true
	Dialogic.start_timeline("driver2")


func move1() -> void :
	move = true
	$Timer.start()
