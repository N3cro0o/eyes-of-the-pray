class_name PrayBaseV1 extends CharacterBody2D

var movement_x = 0
var movement_y = 0
var speed = 100

func _physics_process(_delta: float):
	_check_movement()
	velocity = Vector2(movement_x, movement_y) * speed
	move_and_slide()

func _check_movement():
	movement_y = 0
	movement_x = 0
	if Input.is_key_pressed(KEY_A):
		movement_x -= 1 
	if Input.is_key_pressed(KEY_D):
		movement_x += 1
	if Input.is_key_pressed(KEY_W):
		movement_y -= 1
	if Input.is_key_pressed(KEY_S):
		movement_y += 1
