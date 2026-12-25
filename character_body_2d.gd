extends CharacterBody2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gamepls.ay action
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction > 0:
		sprite.flip_h = false
	if direction < 0:
		sprite.flip_h = true
	if direction:
		velocity.x = direction * SPEED
		sprite.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		sprite.play("default")
	move_and_slide()


func _ready() -> void:
	$"../CanvasLayer/GameOver".hide()
	$"../CanvasLayer/GameOver/Button".pressed.connect(_on_retry_pressed)
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == self:
		$"../CanvasLayer/GameOver".show()
		get_tree().paused = true

func _on_retry_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_finish_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		get_tree().call_deferred("change_scene_to_file", "res://win.tscn")


func _on_finish_area_entered(area: Area2D) -> void:
	pass # Replace with function body.
