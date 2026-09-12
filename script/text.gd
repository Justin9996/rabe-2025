extends CanvasLayer

signal text_finished

@onready var color_rect: ColorRect = $ColorRect
@onready var contents:RichTextLabel=$Contents
@onready var hintwords:RichTextLabel=$Label
@onready var audio:AudioStreamPlayer = $AudioStreamPlayer

@export_file("*.tscn") var next_scene:String
@export var entry_point: String
@export var normal_end : bool = true
@export var line_number:int = 0
#@export var words: Array[String]


const duration = 0.1

var words
var acceptable:bool = false

func _ready() -> void:
	acceptable=false
	color_rect.color.a = 0
	hintwords.modulate. a = 0.0
	words = load_array_from_ini("res://resources/text.ini",line_number)
	print(line_number)
	#Game.connect("show_text", self.start)
	#start()
func direct_start() -> void:
	start_show_text(true)
func normal_start() ->void:
	start_show_text(false)

func start_show_text(direct:bool)->void:
	Game.emit_signal("talk")
	color_rect.visible = true
	hintwords.visible=true
	if(not direct):
		var tween_in := create_tween()
		tween_in.tween_property(color_rect,"color:a",1,1.0)
		await tween_in.finished
	else:
		color_rect.color.a = 1
	await get_tree().create_timer(1.0).timeout
	acceptable=true
	
	#show_words("测试开始")
var tween_words
func show_words(content:String)->void:
	#Game.emit_signal("fullscreen_on")
	contents.text = content
	contents.visible_ratio = 0
	contents.modulate.a=1
	#$Contents.size.x = get_theme_default_font().get_string_size(content).x
	
	audio.play()
	
	var l = content.length()
	tween_words = create_tween()
	tween_words.tween_property(contents,"visible_ratio",1,l * duration)
	await tween_words.finished
	
	await get_tree().create_timer(1.0).timeout
	var tween_hintwords := create_tween()
	tween_hintwords.tween_property(hintwords,"modulate:a",1,1)
	await tween_hintwords.finished
	
	audio.stop()
	
func _input(event: InputEvent) -> void:
	if acceptable and event.is_action_pressed("ui_accept"):
		if contents.visible_ratio!=1:
			tween_words.kill()
			audio.stop()
			contents.visible_ratio=1
			var tween_hintwords := create_tween()
			tween_hintwords.tween_property(hintwords,"modulate:a",1,1)
			await tween_hintwords.finished
			return
		if words.size() == 0:
			contents.visible = false
			complete()
			return
		var dia = words.pop_front()
		
		#await get_tree().create_timer(1.0).timeout
		#hintwords.modulate.a = 0
		var tween := create_tween()
		tween.tween_property(hintwords,"modulate:a",0,0.5)
		tween.tween_property(contents,"modulate:a",0,0.5)
		await tween.finished
		
		show_words(dia)
		
func complete() -> void:
	Game.emit_signal("notalk")
	
	if(next_scene.is_empty()):
		if(normal_end):
			var tween_out := create_tween()
			tween_out.tween_property(hintwords,"modulate:a",0,0.5)
			tween_out.tween_property(color_rect,"color:a",0,1.0)
			await tween_out.finished
			hintwords.visible = false
			color_rect.visible = false
			#Game.emit_signal("fullscreen_off")
		else:
			hintwords.visible = false
			color_rect.visible = false
		emit_signal("text_finished")
	else:
		Game.change_scene(next_scene,entry_point)

func load_array_from_ini(file_path: String, array_index: int) -> Array:
	var config = ConfigFile.new() # 创建一个新的 ConfigFile 对象
	var err = config.load(file_path) # 从文件加载 ConfigFile

	if err != OK:
		print("Error loading configuration:", err)
		return [] # 如果加载失败，返回一个空数组

	var sections = config.get_sections() # 获取配置文件中的所有节
	
	var section = sections[array_index]
	var array_string = config.get_value(section, "arrays", "") # 获取数组的字符串表示
	return array_string.split("|")  # 使用 split(",")把字符串转换成数组

	print("Array at index", array_index, "not found.") # 没有找到指定索引的数组
	return [] 
