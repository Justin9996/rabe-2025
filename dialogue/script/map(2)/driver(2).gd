extends npc

@onready var labei = $labei
signal move_ribing
var move_car : bool = true
var move_labei : bool = false
var inter : bool = false

func _ready() -> void:
	super()
	Game.emit_signal("visible",false)
	Game.emit_signal("talk")
	animated_sprite.play("driver1")
	
	$Timer.connect("timeout",self._timeout)
	$Timer2.connect("timeout",self._timeout2)
	$Timer3.connect("timeout",self._timeout3)
	$Timer.start()



func _process(delta: float) -> void:
	if(move_car):
		self.position += Vector2(speed * 8 * delta, 0)
	if(move_labei):
		labei.position -= Vector2(speed * 5.5 * delta, 0)
		labei.animated_sprite.play("labei3")
	if(inter):
		$"../Door".interact()
		labei.animated_sprite.play("labei2")
	else:
		$"../Door".interact2()


func _timeout()-> void:
	move_car = false
	$Timer.paused = true
	Dialogic.start_timeline("driver1")


func _timeout2()-> void:
	$Timer2.paused = true
	$Timer3.start()
	move_labei = false
	inter = true


func _timeout3()-> void:
	$Timer3.paused = true
	labei.visible = false
	inter = false
	emit_signal("move_ribing")


func end(argument:String):
	if argument == 'ending1':
		$Timer2.start()
		Game.emit_signal("talk")
		move_labei = true
	if argument == 'ending2':
		$Text.visible = true
		$Text.direct_start()
		Game.emit_signal("talk")
		#Game.change_scene("res://Maps/Map12.tscn","Lentry")
