extends Interactable

@export var photo:Texture2D
@export var photo_filter:TextureFilter = TEXTURE_FILTER_LINEAR
@onready var texture_rect:TextureRect = $PaintingShow/SettingsMenu/TextureRect

func _ready() -> void:
	visible = false
	texture_rect.texture = photo
	texture_rect.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	$PaintingShow/SettingsMenu/TextureRect.texture_filter = photo_filter
func interact()->void:
	super()
	print(self.visible)
	if !self.visible:
		$PaintingShow.show_paint()
