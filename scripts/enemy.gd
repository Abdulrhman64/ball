extends Node2D

@onready var rayr: RayCast2D = $rayr
@onready var rayl: RayCast2D = $rayl
@onready var sp: Sprite2D = $Sprite2D
@onready var healthb: TextureProgressBar = $healthb
@onready var anim: AnimationPlayer = $AnimationPlayer

var dir = 1
var mhealth = 100
var chealth = 100

func _process(delta: float) -> void:
	healthb.max_value = mhealth
	healthb.value = chealth
	if chealth <= 0:
		anim.play("die")
	else:
		position.x += dir * 400 * delta
	if rayr.is_colliding():
		dir = -1
		sp.flip_h = true
	if rayl.is_colliding():
		dir = 1
		sp.flip_h = false

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("weapon"):
		chealth -= 10
		healthb.value = chealth

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.damage(20)
