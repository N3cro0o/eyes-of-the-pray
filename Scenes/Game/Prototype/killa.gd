class_name KillerBase extends CharacterBody2D

@onready var nav_agent: NavigationAgent2D = $NavigationAgent2D

var goal: PrayBaseV1
var speed = 80

func _physics_process(_delta):
	if goal != null:
		if !nav_agent.is_target_reached():
			#nav_agent.target_position = goal.global_position
			var nav_point = to_local(nav_agent.get_next_path_position()).normalized()
			velocity = nav_point * speed
			move_and_slide()
	if Input.is_action_just_pressed("debug_k"):
		if speed == 80:
			speed = 0
		else:
			speed = 80

func _recalc_path():
	nav_agent.target_position = goal.global_position
