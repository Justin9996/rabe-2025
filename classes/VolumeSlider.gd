extends HSlider

@export var bus: Game.VOICE = Game.VOICE.Master

#@onready var bus_index := AudioServer.get_bus_index(bus)

func _ready() ->void:
	value = Game.get_volume(bus)
	self.connect("visibility_changed",self.update)
	value_changed.connect(func(v:float):
		Game.set_volume(bus,v)
		Game.save_config()
	)


func update()->void:
	value = Game.get_volume(bus)
