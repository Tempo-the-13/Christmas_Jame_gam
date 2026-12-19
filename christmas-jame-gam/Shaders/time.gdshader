shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform vec3 tint = vec3(0.01, 0.01, 0.2) ;

void fragment() {
    vec4 txt = textureLod(screen_texture, SCREEN_UV, 0.0); 
    //COLOR = vec4(txt.rgb +(txt.rgb * tint), txt.a);
	COLOR = vec4(tint,txt.a);
}
	// Called for every pixel the material is visible on.

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
