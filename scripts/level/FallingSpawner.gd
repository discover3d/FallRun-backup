extends Node2D

@export var falling_scene: PackedScene          # ربطه بـ FallingItem.tscn
@export var spawn_interval := 1.0               # كل ثانية
@export var spawn_area := Rect2(Vector2(0,0), Vector2(800,100)) # المنطقة العلوية

var timer := 0.0

func _process(delta):
	timer += delta
	if timer >= spawn_interval:
		spawn_falling_item()
		timer = 0

func spawn_falling_item():
	if not falling_scene:
		return
	var item = falling_scene.instantiate()
	var rand_x = randf_range(spawn_area.position.x, spawn_area.position.x + spawn_area.size.x)
	item.position = Vector2(rand_x, spawn_area.position.y)
	add_child(item)
