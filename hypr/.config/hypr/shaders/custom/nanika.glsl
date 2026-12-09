#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;

uniform vec2 velocity;
uniform vec2 surface_size;

void main() {
    vec2 uv = v_texcoord;
    vec2 res = max(surface_size, vec2(1.0));

    // Fixed reference so full-width windows and small panes react consistently
    vec2 v = velocity / 1000.0;
    float speed = length(v);

    // Tight deadzone for clean stop, fast ramp for normal drag/scroll speeds
    float strength = smoothstep(0.04, 0.6, speed);
    strength = pow(strength, 0.75);

    if (strength <= 0.001) {
        fragColor = texture(tex, uv);
        return;
    }

    vec2 dir = v / speed;
    // Pixel-consistent split (up to 18px per channel at peak)
    vec2 shift = (dir * 18.0 * strength) / res;

    float r = texture(tex, clamp(uv + shift, 0.0, 1.0)).r;
    vec4 center = texture(tex, uv);
    float b = texture(tex, clamp(uv - shift, 0.0, 1.0)).b;

    fragColor = vec4(r, center.g, b, center.a);
}
