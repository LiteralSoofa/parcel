shader_type canvas_item;

uniform sampler2D mask : source_color;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float mask_value = texture(mask, UV).r;

	COLOR = vec4(tex.rgb, tex.a * mask_value);
}