extends Interactable


@export_file("*.ogv") var path:String

func _ready() -> void:
	$Video.video_path = path

func interact() -> void:
	$Video.video_path = path
	$Video.play_video()
