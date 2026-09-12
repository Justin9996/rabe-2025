extends fakenpc

@onready var walk:bool = false

#@onready var text: CanvasLayer = $"../Text"

func _ready() -> void:
	super()
	#text.connect("text_finished",self.true_end)
	$"../Area2D".connect("walk",self.start_walk)
	$"../Timer".connect("timeout",self._timeout)
	Dialogic.signal_event.connect(timeline_signal)



func _process(delta: float) -> void:
	if(walk):
		self.position += Vector2(speed * 5 * delta, 0)
		animated_sprite.play(Name + str("1"))
	else:
		animated_sprite.play(Name + str("0"))


func start_walk() -> void:
	walk = true
	if Name == "nanmin":
		$"../Timer".start()


func _timeout()-> void:
	if Name == "nanmin":
		$"../Timer".paused = true
	walk = false
	Dialogic.start_timeline("matou2")


func timeline_signal(argument:String):
	if argument == 'talking':
		Game.emit_signal("talk")
	if argument == 'ending':
		Game.emit_signal("notalk")
	if argument == 'ending2' and Name == "nanmin":
		Game.change_scene("uid://do3hk5os6gtsn","Entry")
