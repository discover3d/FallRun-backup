extends Area2D

@export var fall_speed := 200.0 # سرعة السقوط بالبيكسل/ثانية

func _process(delta):
	position.y += fall_speed * delta
	if position.y > 1200: # إذا وصل أسفل الشاشة
		queue_free()
