extends RigidBody2D

@onready var _animation_player = $AnimationPlayer
@onready var speed = 700
@onready var grounded: bool = false
@onready var move_speed_max = 500
@onready var jump_speed = 800
func _init() -> void:
	contact_monitor = true
	max_contacts_reported = 4
	set_continuous_collision_detection_mode(CCDMode.CCD_MODE_CAST_RAY)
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
	if not grounded:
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
	if Input.is_action_just_pressed("Up") and grounded:
		grounded = false
		apply_central_impulse(Vector2(0,-jump_speed))


#func get_clicked_tile_power():
	#
	#if data:
		#return data.get_custom_data("power")
	#else:
		#return 0


#func _physics_process(delta: float) -> void:
func _on_area_2d_body_entered(body: Node2D) -> void:
	print("hel")
	if body is TileMapLayer:
		
		var collided_cell = body.local_to_map(body.to_local(position))
		var data = body.get_cell_tile_data(collided_cell)
		print(position)
		print(collided_cell)
		if data:
			print("data found")
			print(data.get_custom_data("kos_abok"))
		else:
			print("data not found")
	grounded = true
	pass # Replace with function body.
