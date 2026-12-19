extends CharacterBody2D

@export var speed : float = 40

var dir : Vector2

func _input(event: InputEvent) -> void:
	if event.is_action("Left"):
		dir.x = -1
	elif event.is_action("Right"):
		dir.x = 1
	else:
		dir.x = 0
	if event.is_action("Up"):
		dir.y = -1
	if event.is_action("Down"):
		dir.y = 1

func _physics_process(delta: float) -> void:
	dir = Vector2.ZERO
	if Input.is_action_pressed("Up"):
		dir += Vector2.UP
	if Input.is_action_pressed("Right"):
		dir += Vector2.RIGHT
	if Input.is_action_pressed("Left"):
		dir += Vector2.LEFT
	if Input.is_action_pressed("Down"):
		dir += Vector2.DOWN

	velocity = dir.normalized() * speed

	var c := move_and_collide(velocity * delta)
	if c:
		velocity = velocity.slide(c.get_normal())
		if c.get_collider() is RigidBody2D:
			c.get_collider().apply_central_impulse(-c.get_normal())
	move_and_slide()
