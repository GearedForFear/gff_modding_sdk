shader_type spatial;
render_mode unshaded, blend_add;

const vec3 COLORS[] = { vec3(1.0, -1.0, -1.0), vec3(-1.0, 1.0, -1.0),
						vec3(-1.0, -1.0, 1.0), vec3(1.0, 1.0, -1.0),
						vec3(1.0, -1.0, 1.0), vec3(-1.0, 1.0, 1.0) };


void vertex() {
	COLOR.rgb = COLORS[INSTANCE_ID % 6];
}


void fragment() {
	ALBEDO = texture(SCREEN_TEXTURE, SCREEN_UV).rgb;
	ALBEDO *= COLOR.rgb;
}
