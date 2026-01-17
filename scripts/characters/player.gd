extends CharacterBody2D
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

@export var speed = 200
const JUMP_VELOCITY = -300
const DASH_SPEED = 900
var jump_count = 0
var dashing = false
var can_dash = true
var dashing_direction = 0
@onready var dash_timer: Timer = $DashTimer
@onready var dash_cooldown: Timer = $DashCooldown


var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func get_input():
	if dashing:
		return
	
	var input_direction = Input.get_axis("left", "right")
	velocity.x = input_direction * speed
	
	if Input.is_action_just_pressed("jump") and jump_count < 2:
		jump_count += 1
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_just_pressed("dash") and can_dash and velocity.x !=0:
		dash(input_direction)
		return
		
	if input_direction > 0:
		animated_sprite.flip_h = false;
	elif input_direction < 0: 
		animated_sprite.flip_h = true;
		
	if is_on_floor():
		if input_direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("walk")
	else:
		animated_sprite.play("jump")	
			
func dash(direction):
	dashing = true
	can_dash = false
	dashing_direction = direction
	dash_timer.start()
	dash_cooldown.start()
	animated_sprite.play("dash")

func _physics_process(delta):
	if dashing:
		velocity.x = dashing_direction * DASH_SPEED
	else:
		if not is_on_floor():
			velocity.y += gravity * delta
			
		if is_on_floor():
			jump_count = 0
			
		get_input()
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	dashing = false


func _on_dash_cooldown_timeout() -> void:
	can_dash = true
