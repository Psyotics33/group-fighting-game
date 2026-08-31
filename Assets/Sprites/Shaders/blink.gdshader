shader_type canvas_item;

uniform vec4 blink_colour: source_color;
uniform float blink_intensity = 0;

void fragment() {
	vec4 colour = texture(TEXTURE, UV);
	colour = mix(colour, blink_colour, blink_intensity * colour.a);
	COLOR = colour;
}
