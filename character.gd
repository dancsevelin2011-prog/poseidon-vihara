extends CharacterBody2D
const SPEED=80
const JUMP = -1800
func ready() -> void:
	return

func _physics_process(_delta : float) -> void:
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		print("Jump")
		velocity.y = JUMP
		
	velocity += get_gravity()
		
	move_and_slide()
	


func die():
	print("Game over")
	get_tree().paused = true
	


func _on_retry_button_pressed() -> void:
	print("megnyomva")
	get_tree().paused = false
	get_tree().reload_current_scene()

var score = 0
func update_score_display():
	$Score/SubViewportContainer/DisplayLabel.text = "Score: " + str(score)
	
func _on_score_display():
		score += 1
		update_score_display()
		
		
	
