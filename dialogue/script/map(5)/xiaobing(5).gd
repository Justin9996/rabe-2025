extends fakenpc
var leave:bool = false

func _ready() -> void:
	super()
	$"..".connect("is_leave",self.leaving)
	animated_sprite.flip_h = true
	



func _process(delta: float) -> void:
	if(leave):
		animated_sprite.flip_h = false
		animated_sprite.play("ribing3")



func leaving() -> void:
	leave = true
