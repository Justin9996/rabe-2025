extends npc


var move : bool = true

func _ready() -> void:
	super()
	$"../Timer".connect("timeout",self._timeout)
	

func _timeout()-> void:
	move = false
