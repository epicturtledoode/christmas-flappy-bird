extends CharacterBody2D

signal died

var SPEED = 250
const GRAVITY = 1500.0
const FLAP_STRENGTH = -500.0

var started = false
var alive = true

@onready var speed_label = get_parent().get_node("UI/MarginContainer2/VBoxContainer/Panel3/HBoxContainer/SpeedLabel")


func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("jump"):
		velocity.y = FLAP_STRENGTH
		$JumpSound.play()
		SPEED += 1
		speed_label.text = str(SPEED)
		started = true
	if not started:
		return
		
	velocity.x = SPEED
	velocity.y += GRAVITY * delta
	
	move_and_slide()
	
	$Sprite2D.rotation = clampf(velocity.y / 1000.0, -0.5, 0.8)

	if get_slide_collision_count() > 0:
		die()
	
func die() -> void:
	alive = false
	died.emit()
