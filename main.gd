extends Node2D

var rng = RandomNumberGenerator.new()
var crystal_scene = preload("res://crystal.tscn")

func _ready():
	rng.randomize()
	spawn_crystal()

func spawn_crystal():
	var crystal = crystal_scene.instantiate()
	var size = get_viewport_rect().size
	var margin = min(size.x, size.y) * 0.1
	
	crystal.position = Vector2(
		rng.randi_range(margin, size.x - margin),
		rng.randi_range(margin, size.y - margin)
	)
	
	crystal.top_level = true
	crystal.z_index = 100
	crystal.crystal_popped.connect(_on_crystal_popped)
	add_child(crystal)
	print("Spawned crystal at ", crystal.position)
	
func _on_crystal_popped():
	spawn_crystal()
