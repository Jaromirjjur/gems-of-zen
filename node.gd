extends Area2D

var time := 0.0
var base_y := 0.0

signal crystal_popped

func _ready():
	base_y = position.y

func _process(delta):
	time += delta
	position.y = base_y + sin(time * 4)

func _input_event(viewport, event, shape_idx):
	if event is InputEventScreenTouch and event.pressed:
		tapped()
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		tapped()

func tapped():
	print("Crystal tapped")
	queue_free()
	crystal_popped.emit()
	
