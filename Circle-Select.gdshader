shader_type spatial;
render_mode unshaded;

uniform float divisions = 16.0;
uniform float ring_space_depth = 0.49;
uniform vec4 ring_col = vec4(1.0, 1.0, 1.0, 1.0);

varying vec3 loc_vertex;

void vertex() {
	// Called for every vertex the material is visible on.
	loc_vertex = VERTEX;
}

void fragment() {
	// Called for every pixel the material is visible on.
	if (sqrt(loc_vertex.x * loc_vertex.x + loc_vertex.z * loc_vertex.z) > ring_space_depth){
		float angle = mod(atan(loc_vertex.x, loc_vertex.z), PI / divisions);
			if (angle < PI / (2.0 * divisions)){
				ALBEDO = ring_col.rgb;
				ALPHA = ring_col.a;
			} else {
				ALPHA = 0.0;
			}
	} else {
		ALPHA = 0.0;
	}
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
