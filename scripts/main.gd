extends Node3D

@onready var timer = get_node("Timer")
@onready var throw_button = get_node("hud/Button")
@onready var level_label = get_node("hud/Label")
@onready var choice = get_node("hud/choice")
@onready var chopsticks = get_node("chopsticks")
@onready var answer_input = get_node("hud/choice/LineEdit")
@onready var win = get_node("hud/true")
@onready var loss = get_node("hud/false")


func _ready() -> void:
	update_text()
	randomize()


func _on_timer_timeout() -> void:
	choice.visible = true
	for chop in chopsticks.get_children():
		chop.free()


func _on_button_pressed() -> void:
	Global.N = randi_range(2*Global.LEVEL, 3*Global.LEVEL)
	timer.wait_time = Global.LEVEL * 0.5 + 1
	timer.start()
	throw_button.disabled = true
	win.visible = false
	loss.visible = false


func update_text():
	level_label.text = "level : "+str(Global.LEVEL)+"  ||  High score : "+str(Global.HIGH_SCORE)

func _on_confident_button_pressed() -> void:
	var answer = answer_input.text
	answer_input.text = ""
	choice.visible = false
	
	if (answer == str(Global.N)):
		win.visible = true
		Global.LEVEL += 1
	else:
		loss.visible = true
		if (Global.HIGH_SCORE < Global.LEVEL):
			Global.HIGH_SCORE = Global.LEVEL
		Global.LEVEL = 1
		
	update_text()
	throw_button.disabled = false
