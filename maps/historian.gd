extends npc
@export var speed0 : int = 50
var direction : int = -1 #左-1右1

var move:bool=true
func _ready() -> void:
	$TalkUI.visible = false
	super()
	$Timer.connect("timeout",self.time_out)
	Game.connect("notalk",restart)

func  _process(delta: float) -> void:
	if direction == -1 :
		animated_sprite.play(Name + str("3"))
	else:
		animated_sprite.play(Name + str("1"))
	if move:
		self.position += Vector2(direction * delta * speed0,0)

func time_out() -> void:
	direction = -direction
	
func interact() -> void:
	super()
	move = false
	animated_sprite.stop()
	Game.emit_signal("talk")
	$TalkUI.start()

func restart() -> void:
	move = true
