extends Camera2D

@export var decay: float = 0.3
@export var max_offset: Vector2 = Vector2(100,75)
@export var max_roll: float = 0.1
@export var follow_node: Node2D

var trauma : float = 0.0
var trauma_power : int = 2
#
#func _input(event: InputEvent) -> void:
	##add_trauma(0.4)

func _ready() -> void:
	$"../../connectman".connect("is_trauma",self.add_trauma)
	randomize()

func _process(delta: float) -> void:
	if follow_node:
		global_position = follow_node.global_position
		
	if trauma:
		trauma = max(trauma - decay *delta,0)
		shake()

func add_trauma()-> void:
	trauma = min(trauma + 0.4,1.0)

func shake() -> void:
	var amount = pow(trauma,trauma_power)
	rotation = max_roll * amount *randf_range(-1,1)
	offset.x = max_offset.x * amount *randf_range(-1,1)
	offset.y = max_offset.y * amount *randf_range(-1,1)
 
