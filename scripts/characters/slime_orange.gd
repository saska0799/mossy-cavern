extends CharacterBody2D

const SPEED = 60
var direction = 1

@onready var down_left: RayCast2D = $down_left
@onready var down_right: RayCast2D = $down_right
@onready var right: RayCast2D = $right
@onready var left: RayCast2D = $left

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	move_character(delta)
	
func move_character(delta):
	if right.is_colliding():
		direction = -1
		sprite.flip_h= true
		
	if left.is_colliding():
		direction = 1
		sprite.flip_h= false
		
	position.x += direction * SPEED * delta

#func turn_around():
	##if not down_right.is_colliding() and is_on_floor():
		##direction = -1
		##sprite.flip_h= true
		##print("turn around")
		##
	##if not down_left.is_colliding() and is_on_floor():
		##direction = 1
		##sprite.flip_h= false
		##print("turn around")
