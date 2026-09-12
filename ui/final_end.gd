extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect
@onready var start_button: MyButton = $Start
@onready var word: RichTextLabel = $RichTextLabel
@onready var back:MyButton = $Back
@onready var text: CanvasLayer = $Text
@onready var video: CanvasLayer = $Video




@export_file("*.tscn") var path
@export var entry:String


var flag = false
func _ready() -> void:
	text.connect("text_finished",video_start)
	video.connect("video_finished",show_words)
	Game.connect("end",start)
	start_button.connect("pressed",room)
	back.connect("pressed",menu)
	color_rect.visible = false
	start_button.visible = false
	word.visible = false
	back.visible = false
	
	color_rect.color.a=0
	start_button.modulate.a=0
	word.modulate.a=0
	back.modulate.a = 0
	
	start()

func _process(delta: float) -> void:
	video.button.visible = false
	if(video.video_player.get_stream_position() > 60.0):
		video.emit_signal("video_finished")
		video.visible = false
	
func start()->void:
	text.direct_start()

func video_start()->void:
	if flag:
		return
	flag = true
		
	video.video_path = "res://asserts/videos/end.ogv"
	print("VideoStart")
	#video.direct_start()
	await  get_tree().create_timer(3.0).timeout
	video.play_video()

func show_words() -> void:
	color_rect.visible = true
	start_button.visible = true
	word.visible = true
	back.visible = true
	var tween := create_tween()

	tween.tween_property(color_rect, "color:a", 1.0, 2.0).set_delay(1.0)
	await tween.finished

	var tween3 := create_tween()
	tween3.tween_property(word, "modulate:a", 1, 0.5)
	await tween3.finished
	
	var tween2 := create_tween()
	tween2.tween_property(back, "modulate:a", 1, 1).set_delay(1.0)
	tween2.tween_property(start_button, "modulate:a", 1, 1)
	await tween2.finished

func room():
	Game.change_scene(path,entry)

func menu()->void:
	Game.set_volume(Game.VOICE.Music,1)
	Game.change_scene("uid://d1sswa4phcylr","entry")
