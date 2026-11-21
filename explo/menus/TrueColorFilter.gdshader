shader_type canvas_item;

// AI code from google. sorry

// Captures everything rendered behind this ColorRect
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform bool active = true;

// 0.0 = Off (6500K), 1.0 = Maximum warmth (~1200K)
uniform float strength : hint_range(0.0, 1.0) = 0.5;

// Adjusts how dark the blue light cut makes the screen feel
uniform float brightness_compensation : hint_range(0.8, 1.2) = 1.0;

void fragment() {
	if (active) {
	    vec4 tex_color = texture(screen_texture, SCREEN_UV);
	    
	    // Windows Night Light cuts blue heavily and green slightly to create amber
	    vec3 warm_tint = vec3(
	        1.0,                          // Red stays at 100%
	        mix(1.0, 0.72, strength),     // Green drops moderately
	        mix(1.0, 0.35, strength)      // Blue drops aggressively
	    );
	    
	    vec3 final_color = tex_color.rgb * warm_tint * brightness_compensation;
	    
	    COLOR = vec4(final_color, tex_color.a);
	}
}


//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
