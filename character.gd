extends RigidBody2D

@onready var _animation_player = $AnimationPlayer
@onready var speed = 700
@onready var left_leg = $left_leg
@onready var right_leg = $right_leg
@onready var move_speed_max = 500
@onready var jump_speed = 800
func _init() -> void:
	lock_rotation = true
	
	

func check_death():
	$Label.text = "DEATH COUNT:" + str(Points.death_score)
	if self.position.y > 600:
		Points.death_score += 1
		print(Points.death_score)
		self.position.x = 100
		self.position.y = -200
		var points = Points.death_score
		$Label.text = "DEATH COUNT:" + str(points)
		get_tree().change_scene_to_file("res://main_menu.tscn")
	#BOLAY UI BLEASE


	

func _process(delta: float) -> void:
	check_death()

	if not (left_leg.is_colliding() or right_leg.is_colliding()):
		if 0 > self.linear_velocity.y:
			$AnimatedSprite2D.play("jump")
		else: 
			$AnimatedSprite2D.play("Falling")
	elif Input.is_action_pressed("Forward") :
		$AnimatedSprite2D.play("Run")
	elif Input.is_action_pressed("Backward"):
		$AnimatedSprite2D.play("Run")
	else:
		$AnimatedSprite2D.play("Idle")
	if Input.is_action_pressed("Forward") :
		$AnimatedSprite2D.flip_h = false
		if self.linear_velocity.x < move_speed_max:
			apply_central_force(Vector2(speed,0))
	elif Input.is_action_pressed("Backward"):
		$AnimatedSprite2D.flip_h = true
		if self.linear_velocity.x > -move_speed_max:
			apply_central_force(Vector2(-speed,0))
	if Input.is_action_just_pressed("Up") and (left_leg.is_colliding() or right_leg.is_colliding()):
		apply_central_impulse(Vector2(0,-jump_speed))
