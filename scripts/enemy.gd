extends Node2D

@onready var rayr: RayCast2D = $rayr
@onready var rayl: RayCast2D = $rayl
@onready var sp: Sprite2D = $Sprite2D
@onready var healthb: TextureProgressBar = $healthb

var dir = 1
var mhealth = 100
var chealth = 100

func _process(delta: float) -> void:
	healthb.max_value = mhealth
	healthb.value = chealth
	if rayr.is_colliding():
		dir = -1
		sp.flip_h = true
	if rayl.is_colliding():
		dir = 1
		sp.flip_h = false
	position.x += dir * 600 * delta
