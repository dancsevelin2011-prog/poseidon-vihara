extends Node2D
@export var obstacle : PackedScene

var time = 3.5
var timer = 0

func _process(delta: float) -> void:
	timer -= delta
	if timer < 0:
		timer = time
		var scene = obstacle.instantiate()
		scene.position.x = get_window().size.x + 10
		add_child(scene)
