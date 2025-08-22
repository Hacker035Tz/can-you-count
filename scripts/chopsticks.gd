extends Node3D


func drop() -> void:
	# clear
	for chop in get_children():
		chop.free()
	# draw
	var n = Global.N
	var pos_range = 10
	var scene = preload("res://scenes/chopstick.tscn")
	for i in range(n):
		var chopstick = scene.instantiate()
		chopstick.position = Vector3(randf_range(-pos_range, pos_range), 0, randf_range(-pos_range, pos_range))
		chopstick.rotation = Vector3(randf_range(-PI, PI), randf_range(-PI, PI), randf_range(-PI, PI))
		add_child(chopstick)


func _on_button_pressed():
	drop()
