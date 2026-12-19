extends RigidBody2D
class_name Dragable


@export var xAxis: bool = true
@export var yAxis: bool = true

@export var gravityScale: bool = false



var init_x : float
var init_y : float
var init_rotation : float

func _ready() -> void:
	input_pickable = true
	gravity_scale = int(gravityScale)
	init_rotation = rotation
	init_x = global_position.x
	init_y = global_position.y
	_on_ready()

func _on_ready() -> void:
	pass

func push(force : Vector2):
	if !yAxis:
		force.y = 0
	if !xAxis:
		force.x = 0

	apply_central_impulse(force)

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if !yAxis:
		state.linear_velocity.y = 0
		global_position.y = init_y
	if !xAxis:
		state.linear_velocity.x = 0
		global_position.x = init_x
	rotation = init_rotation


func _process(delta: float) -> void:
	print(global_position.x)
