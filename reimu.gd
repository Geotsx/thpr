extends CharacterBody2D
@onready var PlBullet = preload("res://Plbullet.tscn")
@onready var animation = $PlayerAnimation
@onready var hitbox = $Hitbox
@onready var slow_effect = $Sloweffect
signal shoot(bullet, location)

func _process(delta):
	var input_direction = Input.get_vector("left","right","up","down")
	var speed=delta*345
	slow_effect.rotate(0.5*PI*delta)
	slow_effect.hide()
	if Input.is_action_pressed("shoot"):
		shoot.emit(PlBullet, position)
	if Input.is_action_pressed("slow"):
		speed=speed/2
		slow_effect.show()
	if -0.69 < input_direction.x and input_direction.x<0:
		animation.play("left")
	else: if -0.69 >= input_direction.x:
		animation.play("left_loop")
	else: if 0 > input_direction.x and input_direction.x > 0.69:
		animation.play("right")
	else:if input_direction.x >= 0.69:
		animation.play("right_loop")
	else:
		animation.play("idle")
	position += input_direction * speed
func die():
	queue_free()
