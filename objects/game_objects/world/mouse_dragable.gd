extends Dragable
class_name MouseDragable

@export var speed: float = 10.0
@export var gravityScale: bool = false


var listen : bool = false
var drag : bool = false

var w : float = 0
var dir : Vector2

func on_mouse_enter():
	listen = true
func on_mouse_exit():
	listen = false

func _ready() -> void:
	input_pickable = true
	gravity_scale = 0
	mouse_entered.connect(on_mouse_enter)
	mouse_exited.connect(on_mouse_exit)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion && Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) && listen:
		drag = true

	if !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		drag = false

func _physics_process(delta: float) -> void:
	if drag:
		dir = get_global_mouse_position() - global_position
	constant_force = dir.normalized()*speed*int(drag)
	constant_force.y *= int(yAxis)
	constant_force.x *= int(xAxis)
