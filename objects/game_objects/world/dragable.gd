extends RigidBody2D
class_name Dragable


@export var xAxis: bool = true
@export var yAxis: bool = true

func push(force : Vector2):
	if !yAxis:
		force.y = 0
	if !xAxis:
		force.x = 0

	apply_central_impulse(force)

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if !yAxis:
		state.linear_velocity.y = 0
	if !xAxis:
		state.linear_velocity.x = 0

func _process(delta: float) -> void:
	print(global_position.x)
