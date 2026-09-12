extends Lamp

var video_played:bool = false

#signal play_video(name:String)

func _ready() -> void:
	flag = true
	$Video.connect("video_finished", $Text.direct_start)


func interact()->void:
	super()
	if(not video_played):
		video_played = true
		$Video.visible = true
		$Video.play_video()
