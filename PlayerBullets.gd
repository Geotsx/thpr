extends Area2D

var speed = 1800
var damage = 10

func _ready():
	var timer = get_tree().create_timer(0.2)
	timer.timeout.connect(_on_timer_timeout)
func _on_timer_timeout():
	queue_free()
func _physics_process(delta):
	position -= transform.y * speed * delta


func _on_area_entered(area):
	if area.has_method("hit"):
		area.hit(damage)
	queue_free()
