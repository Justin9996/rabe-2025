extends CanvasLayer

signal video_finished

@export_file("*.tscn") var next_scene:String
@export var entry_point: String
@export_file("*.ogv") var video_path:String
@export var normal_end : bool = true

@onready var color_rect:ColorRect = $ColorRect
@onready var button:MyButton=$Button
@onready var video_player: VideoStreamPlayer = $VideoPlayer

var music_vol:float = Game.get_volume(Game.VOICE.Music)
#var video_vol:float = Game.get_volume(Game.VOICE.Video)

func _ready() -> void:
	#video_player.stretch_mode
	video_player.stream = load(video_path)
	button.connect("pressed",skip)
	button.visible=false
	color_rect.visible = false
	color_rect.color.a = 0
	


func direct_start()->void:
	music_vol = Game.get_volume(Game.VOICE.Music)
	color_rect.color.a = 1
	color_rect.visible = true
	Game.emit_signal("talk")
	button.visible=true
	Game.set_volume(Game.VOICE.Music,0)
	video_player.play()

func play_video() -> void:
	#Game.emit_signal("fullscreen_on")
	
	music_vol = Game.get_volume(Game.VOICE.Music)
	#video_vol = Game.get_volume(Game.VOICE.Video)
	Game.emit_signal("talk")
	
	color_rect.visible = true
	var tween_in := create_tween()
	tween_in.tween_property(color_rect,"color:a",1,1.0)
	await tween_in.finished
	#await get_tree().create_timer(1.0).timeout
	button.visible=true
	#Game.change_voice(Game.VOICE.Music,music_vol,-40.0)
	#Game.change_voice(Game.VOICE.Video,-40.0,video_vol)
	Game.set_volume(Game.VOICE.Music,0)
	#AudioServer.set_bus_volume_db(Game.VOICE.Video,video_vol)
	video_player.play()
	var tween_out := create_tween()
	tween_out.tween_property(color_rect,"color:a",0,1.0)
	await tween_out.finished

func _on_finished() -> void:
	button.visible = false
	Game.emit_signal("notalk")
	#Game.change_voice(Game.VOICE.Video,video_vol,-40.0)
	#Game.change_voice(Game.VOICE.Music,-40.0,music_vol)
	#assert(music_vol != null, "music_vol must be initialized")
	Game.set_volume(Game.VOICE.Music,music_vol)
	
	var tween_in := create_tween()
	tween_in.tween_property(color_rect,"color:a",1,1.0)
	await tween_in.finished
	
	
	if(next_scene.is_empty()):
		if(normal_end):
			var tween_out := create_tween()
			tween_out.tween_property(color_rect,"color:a",0,1.0)
			await tween_out.finished
			color_rect.visible = false
			#Game.emit_signal("fullscreen_off")
		else:
			emit_signal("video_finished")
			color_rect.visible = false
		#Game.emit_signal(relate_signal,true)
		
	else:
		Game.change_scene(next_scene,entry_point)



func skip() -> void:
	video_player.stop()
	_on_finished()
