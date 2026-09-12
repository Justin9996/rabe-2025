extends Interactable

@onready var credit: Control = $CanvasLayer/CreditsMenu
@onready var back: MyButton = $CanvasLayer/CreditsMenu/CreditsMenu/Back
@onready var anim: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	back.connect("pressed",end)
	credit.visible = false

func interact()->void:
	credit.visible = true
	anim.play("enter")
	await anim.animation_finished
	
func end()->void:
	anim.play("out")
	await anim.animation_finished
	credit.visible = false
