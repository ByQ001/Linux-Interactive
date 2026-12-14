shader_type canvas_item;

uniform bool flip = true;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float strength : hint_range(0.0, 1.0) = 1.0;
uniform vec4 tint : source_color = vec4(1.0);

void fragment() {
    float glass_alpha = COLOR.a;  // sprite alpha * modulate alpha
    vec3 behind = texture(screen_texture, SCREEN_UV).rgb;
    vec3 inverted = (vec3(1.0) - behind) * tint.rgb;
    COLOR = vec4(mix(behind, inverted, strength), glass_alpha);
}

void vertex() {
    if (flip) {
        VERTEX.y += sin(TIME * 2.0) * 3.0;
        VERTEX.x += sin(TIME * 2.0) * 3.0;
    } else {
        VERTEX.y -= sin(TIME * 2.0) * 3.0;
        VERTEX.x -= sin(TIME * 2.0) * 3.0;
    }
}