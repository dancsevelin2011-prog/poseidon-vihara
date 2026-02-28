extends Node2D

var speed = -300

func _process(delta: float) -> void:
	position.x += delta * speed
	



func _on_area_2d_body_entered(body: Node2D) -> void:
	print(body.name)
	if "Ship" in body.name:
		body.die()
