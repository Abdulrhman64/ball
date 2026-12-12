extends Area2D
@onready var hb = $CollisionShape2D
func _ready() -> void:
	setactive(false)
func setactive(enabled):
	hb.set_deferred("disabled", not enabled)
