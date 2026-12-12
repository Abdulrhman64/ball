extends CharacterBody2D

@onready var wmount = $Skeleton2D2/chest/arm2/wmount
@onready var anim = $AnimationPlayer
@onready var skeleton = $Skeleton2D2
@onready var coll = $CollisionShape2D
@onready var deatht: Timer = $deatht
@onready var healthb: TextureProgressBar = $healthb
@onready var animt: AnimationTree = $AnimationTree

@export var speed = 600
@export var acc = 1800
@export var friction = 2200

var currw: Node2D = null
var health = 200
var moving = false
var dead = false

func _physics_process(delta):
	var playback = animt.get("parameters/playback")
	var cstate = playback.get_current_node()

	if not is_on_floor():
		if Input.is_action_pressed("s"):
			velocity.y += 2300 * delta
		else:
			velocity.y += 1800 * delta

	if not dead:
		healthb.max_value = 200
		healthb.value = health

		if Input.is_action_just_pressed("m1"):
			if currw == null:
				if playback.get_current_node() != "click":
					playback.travel("click")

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
		if cstate != "click":
			var tstate = "idle"
			if not is_on_floor():
				tstate = "fall"
			elif abs(velocity.x) > 10:
				tstate = "walk"
			if cstate != tstate:
				playback.travel(tstate)
	move_and_slide()
	if dead:
		health = 0

func damage(am):
	health -= am
	if health <= 0:
		die()

func die():
	dead = true
	animt.get("parameters/playback").travel("death")
	health = 0
	coll.queue_free()
	deatht.start()

func _on_deatht_timeout() -> void:
	get_tree().reload_current_scene()
