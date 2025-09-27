shader_type spatial;
render_mode unshaded;

varying vec3 loc_vertex;
uniform float grid_spacing = 10.0;
uniform float grid_line_width = 0.1;
uniform vec4 grid_colour = vec4(0.1, 0.1, 0.1, 1.0);

void vertex() {
	// Called for every vertex the material is visible on.
	loc_vertex = VERTEX;
}

void fragment() {
	// Called for every pixel the material is visible on.
	//if (mod(loc_vertex.x, grid_spacing) < (grid_spacing + grid_line_width) && mod(loc_vertex.x, grid_spacing) > (grid_spacing - grid_line_width)){
			//ALBEDO = grid_colour.rgb;
			//ALPHA = 1.0;
	//}
	//if (mod(loc_vertex.z, grid_spacing) < (grid_spacing + grid_line_width) && mod(loc_vertex.z, grid_spacing) > (grid_spacing - grid_line_width)){
		//ALBEDO = grid_colour.rgb;
		//ALPHA = 1.0;
	//}
	//else{
		//ALPHA = 0.0;
	//}
}


