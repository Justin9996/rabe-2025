extends CanvasLayer


const API_KEY = "sk-d404cda327fa4eefb50b91135fce6bf9"
const BASE_URL = "https://api.deepseek.com/v1/chat/completions"

var conversation_history = []

@onready var chat_history_label = $Control/ChatHistory
@onready var input_line = $Control/Input
@onready var send_button = $Control/Send
@onready var message = $Control/SendSFX
@onready var anim = $AnimationPlayer

func style_links(bbcode_text:String):
	var regex = RegEx.new()
	regex.compile("\\[url=(.*?)\\](.*?)\\[/url\\]")
	var matches = regex.search_all(bbcode_text)

	for match in matches:
		var url = match.get_string(1)
		var text = match.get_string(2)
		var styled_text = "[color=#e9d4ab]" + text + "[/color]"  # 应用 wave 样式
		bbcode_text = bbcode_text.replace("[url=%s]%s[/url]" % [url, text], "[url=%s]%s[/url]" % [url, styled_text])

	return bbcode_text

func _ready():
	# 初始化对话
	conversation_history = [{"role": "system", "content": "你是一个历史学家,特别了解对于拉贝和南京大屠杀.使用Godot的RichTextLabel节点支持的BBCode来格式化你的输出.正文的默认字号为16,粗体的默认字号为20,不需要你调整.不要使用[quote]语法和[hr]语法.可以使用[wave]来突出强调.可以使用[url]来展示资料.你不能展示[img]使用[url]代替.不要使用Markdown语法.注意使用[color=#e9d4ab]来突出显示超链接的文本"}]
	chat_history_label.text = "[b][font_size=20]芥末[/font_size][/b]:你好呀，我是芥末,是个[wave]历史专家[/wave],如果你想了解更多关于拉贝或者南京大屠杀的历史,可以随便问我哟!"
	
	# 连接按钮
	send_button.pressed.connect(_on_send_button_pressed)
func start()->void:
	visible = true
	anim.play("enter")
	await anim.animation_finished
	await get_tree().create_timer(0.5).timeout
	chat_history_label.text = "[b][font_size=20]芥末[/font_size][/b]:你好呀，我是芥末,是个[wave]历史专家[/wave],如果你想了解更多关于拉贝或者南京大屠杀的历史,可以随便问我哟!"
	message.play()
func _on_send_button_pressed():
	var user_input = input_line.text.strip_edges()
	if user_input == "":
		return  # 空输入不处理

	if user_input.to_lower() == "quit":
		get_tree().quit()
		return

	# 显示用户信息
	append_chat("[b][font_size=20]你[/font_size][/b]", user_input)
	conversation_history.append({"role": "user", "content": user_input})
	message.play()

	# 发送请求
	send_to_deepseek(user_input)

	# 清空输入
	input_line.text = ""

func append_chat(sender, messager):
	#chat_history_label.text += "\n%s: %s" % [sender, message]
	chat_history_label.append_text("\n%s: %s" % [sender, messager])

func send_to_deepseek(user_message):
	var http_request = HTTPRequest.new()
	add_child(http_request)

	var headers = [
		"Content-Type: application/json",
		"Authorization: Bearer " + API_KEY
	]
	var payload = {
		"model": "deepseek-chat",
		"messages": conversation_history,
		"stream": false
	}
	var json_payload = JSON.stringify(payload)

	# 使用bind传递额外参数
	http_request.request_completed.connect(_on_request_completed.bind(http_request))
	var error = http_request.request(BASE_URL, headers, HTTPClient.METHOD_POST, json_payload)

	if error != OK:
		append_chat("系统", "请求发送失败: " + str(error))
		http_request.queue_free()

func _on_request_completed(result, response_code, headers, body, http_request):
	# 确保释放HTTPRequest节点
	http_request.queue_free()

	# 处理网络错误
	if result != HTTPRequest.RESULT_SUCCESS:
		append_chat("系统", "网络请求失败: " + str(result))
		return

	# 处理空响应体
	var body_str = body.get_string_from_utf8()
	if body_str == null or body_str.is_empty():
		append_chat("系统", "服务器返回空响应")
		return

	# 解析JSON响应
	var json = JSON.new()
	var parse_result = json.parse(body_str)
	if parse_result != OK:
		append_chat("系统", "响应解析失败: " + json.get_error_message())
		return

	var json_response = json.get_data()

	# 处理非200状态码
	if response_code != 200:
		var error_msg = "请求失败，状态码：%d" % response_code
		if typeof(json_response) == TYPE_DICTIONARY and json_response.has("error"):
			error_msg += "\n错误信息：" + json_response["error"].get("message", "未知错误")
		append_chat("系统", error_msg)
		return

	# 验证响应结构
	if typeof(json_response) != TYPE_DICTIONARY:
		append_chat("系统", "无效的响应格式")
		return

	if not json_response.has("choices") or json_response["choices"].is_empty():
		append_chat("系统", "响应中缺少有效回复")
		return

	# 提取并显示回复内容
	var choice = json_response["choices"][0]
	if typeof(choice) != TYPE_DICTIONARY or not choice.has("message"):
		append_chat("系统", "无效的回复格式")
		return

	var reply_content = choice["message"].get("content", "")
	if reply_content.is_empty():
		append_chat("[b]系统[/b]", "空回复内容")
		return

	append_chat("[b]芥末[/b]", reply_content)
	
	#reply_content = style_links(reply_content)
	#print(reply_content)
	conversation_history.append({"role": "assistant", "content": reply_content})
	message.play()

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if visible:
			if event.keycode ==KEY_ESCAPE and event.pressed:
				Game.audio_play(Game.AUDIO.UIClick)
				back()
			if event.keycode ==KEY_ENTER and event.pressed:
				Game.audio_play(Game.AUDIO.UIClick)
				_on_send_button_pressed()
		
func back()->void:
	anim.play("out")
	await anim.animation_finished
	self.visible=false
	Game.emit_signal("notalk")
	#queue_free()


func _on_chat_history_meta_clicked(meta: Variant) -> void:
	OS.shell_open(str(meta))
