shader_type spatial;

uniform vec3 rotation_speed = vec3(0.5, 1.0, 0.3);

void vertex() {
	float t = TIME;

	mat3 rot_x = mat3(
		vec3(1.0, 0.0, 0.0),
		vec3(0.0, cos(t * rotation_speed.x), sin(t * rotation_speed.x)),
		vec3(0.0, -sin(t * rotation_speed.x), cos(t * rotation_speed.x))
	);

	mat3 rot_y = mat3(
		vec3(cos(t * rotation_speed.y), 0.0, -sin(t * rotation_speed.y)),
		vec3(0.0, 1.0, 0.0),
		vec3(sin(t * rotation_speed.y), 0.0, cos(t * rotation_speed.y))
	);

	mat3 rot_z = mat3(
		vec3(cos(t * rotation_speed.z), sin(t * rotation_speed.z), 0.0),
		vec3(-sin(t * rotation_speed.z), cos(t * rotation_speed.z), 0.0),
		vec3(0.0, 0.0, 1.0)
	);

	VERTEX = rot_y * rot_x * rot_z * VERTEX;
	NORMAL = normalize(rot_y * rot_x * rot_z * NORMAL);
}

void fragment() {
}