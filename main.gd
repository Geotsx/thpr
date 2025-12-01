class_name plbullets
extends Node2D
var time;
func _ready():
	time = $Timer
	time.start(5);
func _init():
	pass
func _process(_delta):
	pass

func _on_player_shoot(Bullet, location):
	var offset = 7
	var spawned_bullet1 = Bullet.instantiate()
	add_child(spawned_bullet1)
	spawned_bullet1.position = Vector2(location[0]-offset, location[1]+10)
	var spawned_bullet2 = Bullet.instantiate()
	add_child(spawned_bullet2)
	spawned_bullet2.position = Vector2(location[0]+offset, location[1]+10)


func _on_timer_timeout() -> void:
	print("TimeOut!")
	remove_child($boss)
	time.stop()
	
