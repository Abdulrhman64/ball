extends CharacterBody2D

@onready var anim = $AnimationPlayer
@onready var skeleton = $Skeleton2D2
@onready var ct = $clickt
@onready var coll = $CollisionShape2D
@onready var deatht: Timer = $deatht
@onready var healthb: TextureProgressBar = $healthb
@onready var animt: AnimationTree = $AnimationTree

@export var speed = 600
@export var acc = 1800
@export var friction = 2200

var health = 200
var moving = false
var clicking = false

func _physics_process(delta):

	healthb.max_value = 200
	healthb.value = health

	if not is_on_floor():
		velocity.y += 1800 * delta

	if Input.is_action_just_pressed("e"):
		clicking = true
		animt.get("parameters/playback").travel("click")
		ct.start()

	if Input.is_action_just_pressed("m1"):
		if is_on_floor():
			clicking = true
			animt.get("parameters/playback").travel("hit")
			ct.start()

	if Input.is_action_pressed("a"):
		skeleton.scale.x = -1
		velocity.x = move_toward(velocity.x, -speed, acc * delta)

	elif Input.is_action_pressed("d"):
		skeleton.scale.x = 1
		velocity.x = move_toward(velocity.x, speed, acc * delta)

	else:
		velocity.x = move_toward(velocity.x, 0, friction * delta)

	if is_on_floor():
		if Input.is_action_just_pressed("space"):
			velocity.y = -600


	if not is_on_floor ():
		animt.get("parameters/playback").travel("fall")

	elif abs(velocity.x) > 10:
		animt.get("parameters/playback").travel("walk")

	else:
		if not clicking:
			animt.get("parameters/playback").travel("idle")

	move_and_slide()

func _on_clickt_timeout() -> void:
	clicking = false

func damage(am):
	health -= am
	if health <= 0:
		die()

func die():
	health = 0
	modulate = Color.TOMATO
	rotate(deg_to_rad(-90))
	coll.queue_free()
	deatht.start()

func _on_deatht_timeout() -> void:
	get_tree().reload_current_scene()
