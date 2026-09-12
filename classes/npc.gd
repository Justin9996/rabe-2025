class_name npc
extends Interactable

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var TalkFileName : String
@export var Name : String

var right : bool = true
var speed = 50
var use_talk : bool = true
#signal notalk
#signal talk

var list_of_scale = {
	"car0":0.6/2.3,
	
	"connectman0":2.0,
	"connectman1":2.0,
	"connectman3":2.0,
	
	"doctor0":1.0,
	"doctor1":1.0,
	"doctor3":1.0,
	
	"doctorweisn0": 1.0,
	
	"driver0":2.0,
	"driver1":2.0,
	"driver3":2.0,
	
	"german0":1.7,
	"german1":1.7,
	
	"gongjiuwang0": 1.7,
	"gongjiuwang3": 1.7,
	
	"labei0": 1.7,
	"labei1": 1.7,
	"labei2": 1.7,
	"labei3": 1.7,
	
	"nanmin0":1.7,
	"nanmin1":1.7,
	"nanmin20":1.7,
	"nanmin21":1.7,
	"nanmin23":1.7,
	"nanmin3":1.7,
	"nanmin30":1.7,
	"nanmin31":1.7,
	
	"principaldupley0":2.0,
	"principaldupley1":2.0,
	"principaldupley3":2.0,
	
	"ribing0":1.7,
	"ribing1":1.7,
	"ribing3":1.7,
	"ribingfanqiang":1.7,
	
	"steward0": 0.43,
	
	"xiaobing0": 1.7,
	"xiaobing3": 1.7,
	
	"xiashuqin0":1.7,
	"xiashuqin1":1.7,
	
	"yangcuiying0":1.7,
	"yangcuiying1":1.7,
	
	"zhouwenbin0":1.7,
	"zhouwenbin1":1.7,
	
	"historian0":1.7,
	"historian1":1.7,
	"historian3":1.7,
}

func _on_timer_timeout() -> void:
	right = not right
	speed *= -1


func _ready() -> void:
	var scale_of_animation = list_of_scale[Name + str("0")]
	animated_sprite.scale = Vector2(scale_of_animation,scale_of_animation)
	animated_sprite.play(Name + str("0"))
	Dialogic.signal_event.connect(timeline_signal)
	Dialogic.signal_event.connect(end)

func interact()->void:
	if(use_talk):
		super()
		print("Dialogic:Start Talkfile:",TalkFileName)
		Dialogic.start_timeline(TalkFileName)
		use_talk = false
	else:
		pass

func end(argument:String):
	if argument == 'ending':
		Game.emit_signal("notalk")

func timeline_signal(argument:String):
	if argument == 'talking':
		Game.emit_signal("talk")
	if argument == 'ending':
		Game.emit_signal("notalk")
