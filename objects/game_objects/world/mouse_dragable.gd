extends CharacterBody2D

@export var speed: float = 10.0
@export var xAxis: bool = true
@export var yAxis: bool = true

func _ready() -> void:
	input_pickable = true
	input_event.connect(_on_character_input_event)

func _on_character_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		velocity = event.relative * speed
		velocity.y *= int(yAxis)
		velocity.x *= int(xAxis)
		print(velocity)

func _physics_process(delta: float) -> void:
	move_and_slide()
