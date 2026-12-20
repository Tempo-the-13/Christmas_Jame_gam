shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform vec3 tint = vec3(0.01, 0.01, 0.2) ;
uniform float grain_amount:hint_range(0.0, 1.0) = 0.0;
uniform float grain_size: hint_range(0.0, 10.0) = 10.0;
uniform float saturation: hint_range(0.0, 2.0) = 0;
uniform float darken: hint_range(0.0, 1.0) = 0;

void fragment() {
    vec4 txt = textureLod(screen_texture, SCREEN_UV, 0.0); 
	vec4 color = vec4(txt.rgb +(txt.rgb * tint), txt.a)- vec4(0,0,0,darken);
	color.rgb = mix(vec3(dot(color.rgb, vec3(0.299, 0.587, 0.114))),color.rgb, saturation);
	
	float noise = (fract(sin(dot(UV, vec2(12.9898, 78.233))) * round(TIME*15.0) *8.5453) - 0.5) *1.5;
	color.rgb += noise * grain_amount * grain_size;
    COLOR = clamp(color, 0.0, 1.0);
}
	// Called for every pixel the material is visible on.

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
