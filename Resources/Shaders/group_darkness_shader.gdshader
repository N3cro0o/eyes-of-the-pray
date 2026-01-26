shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

void fragment() {
	vec4 c = texture(screen_texture, SCREEN_UV);
	if (c.r == 1.0 && c.g == 1.0 && c.b == 1.0){
		c.a = 0.0;
	}
	//else {
		//c = vec4(0, 0, 0, 1);
	//}
	COLOR = c;
}