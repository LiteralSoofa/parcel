shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_linear;
uniform float blur_size : hint_range(0.0, 20.0) = 5.0;
uniform vec2 blur_direction = vec2(1.0, 0.0);

void fragment() {
    vec2 offset = SCREEN_PIXEL_SIZE * blur_size * blur_direction;

    vec3 color = vec3(0.0);

    color += texture(screen_texture, SCREEN_UV) .rgb * 0.227027;

    color += texture(screen_texture, SCREEN_UV + offset).rgb * 0.194595;
    color += texture(screen_texture, SCREEN_UV - offset).rgb * 0.194595;

    color += texture(screen_texture, SCREEN_UV + offset * 2.0).rgb * 0.121622;
    color += texture(screen_texture, SCREEN_UV - offset * 2.0).rgb * 0.121622;

    color += texture(screen_texture, SCREEN_UV + offset * 3.0).rgb * 0.054054;
    color += texture(screen_texture, SCREEN_UV - offset * 3.0).rgb * 0.054054;

    color += texture(screen_texture, SCREEN_UV + offset * 4.0).rgb * 0.016216;
    color += texture(screen_texture, SCREEN_UV - offset * 4.0).rgb * 0.016216;

    COLOR = vec4(color, 1.0);
}