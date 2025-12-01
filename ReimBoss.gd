extends Area2D

@onready var bullets = preload("res://Plbullet.tscn").instantiate()
@onready var BossAnimation = $AnimatedSprite2D
@onready var HPC = $Label
var BossHP
# Called when the node enters the scene tree for the first time.
func _ready():
	BossHP=10000
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	HPC.text=str(BossHP)
	BossAnimation.play("default")
	if BossHP<=0:
		queue_free()


func hit(damage):
	BossHP-=damage
	
func _on_hit_box_body_entered(body: Node2D) -> void:
	if body.has_method("die"):
		body.die()
