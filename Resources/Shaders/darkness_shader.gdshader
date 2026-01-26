shader_type spatial;

struct polygon_data {
	int start;
	int end;
};

const vec2 middle_point = vec2(0, 0);

uniform vec2 size = vec2(64, 64);
uniform float scale = 2137;

uniform vec2[2048] polygon_verts;
uniform int polygon_verts_size = 0;

uniform ivec2[100] polygon_number;
uniform int polygon_number_size = 0;

vec2 _uv_to_position(vec2 uv) {
	vec2 uv_to_position = vec2(0.0, 0.0);
	vec2 real_size = vec2(size.x * scale, size.y * scale);
	vec2 start_pos = vec2(-real_size.x / 2.0, -real_size.y / 2.0);
	
	uv_to_position = start_pos;
	uv_to_position = uv_to_position + real_size * uv;
	
	return uv_to_position;
}

void vertex() {
	
}

void fragment() {
	vec2 uv_to_position = _uv_to_position(UV); // Get pixel
	
}