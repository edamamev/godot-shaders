shader_type canvas_item;

// https://www.youtube.com/watch?v=peQaxcQ89SA

float draw_grid(vec2 uv){
	vec2 grid_uv = fract(uv);
	return grid_uv.x;
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 uv = UV - 0.5;
	vec3 color = vec3(draw_grid(uv));
	COLOR = vec4(color, 1.0);
}
