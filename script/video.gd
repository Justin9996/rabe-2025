extends CanvasLayer

signal video_finished

@export_file("*.tscn") var next_scene:String
@export var entry_point: String
@export_file("*.ogv") var video_path:String

@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var button: Button = $SettingsMenu/Button


var music_vol
var video_vol

func _ready() -> void:
	#$SettingsMenu/VideoPlayer.stream = load(video_path)
	self.visible = false
	button.visible = false
	button.connect("pressed",skip)
	#test()

func test() ->void:
	self.visible = true
	$SettingsMenu/VideoPlayer.play()
	
func play_video() -> void:
	$SettingsMenu/VideoPlayer.stream = load(video_path)
	music_vol = Game.get_volume(Game.VOICE.Music)
	video_vol = Game.get_volume(Game.VOICE.Video)
	print("MusicVol:",music_vol)
	print("VideoVol:",video_vol)
	Game.emit_signal("talk")
	#Game.change_voice(Game.VOICE.Music,music_vol,-40.0)
	#Game.change_voice(Game.VOICE.Video,-40.0,video_vol)
	AudioServer.set_bus_volume_db(Game.VOICE.Music,-40.0)
	#AudioServer.set_bus_volume_db(Game.VOICE.Video,video_vol)
	self.visible = true
	anim.play("enter")
	await anim.animation_finished
	button.visible = true
	$SettingsMenu/VideoPlayer.play()
	anim.play("tween")

func _on_finished() -> void:
	anim.play("out")
	await anim.animation_finished
	self.visible = false
	Game.emit_signal("notalk")
	#Game.change_voice(Game.VOICE.Video,video_vol,-40.0)
	#Game.change_voice(Game.VOICE.Music,-40.0,music_vol)
	AudioServer.set_bus_volume_db(Game.VOICE.Music,music_vol)

	if(next_scene.is_empty()):
		emit_signal("video_finished")
	else:
		Game.change_scene(next_scene,entry_point)


func _on_button_pressed() -> void:
	$SettingsMenu/VideoPlayer.stop()
	_on_finished()

func skip() -> void:
	$SettingsMenu/VideoPlayer.stop()
	_on_finished()
