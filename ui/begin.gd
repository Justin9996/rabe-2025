extends CanvasLayer

@onready var video: CanvasLayer = $FullScreenVideo
@onready var text: CanvasLayer = $Text

func _ready()->void:
	text.visible = false
	video.connect("video_finished",show_text)
	video.play_video()
	
func show_text()->void:
	print("Show Text")
	text.visible = true
	text.direct_start()
