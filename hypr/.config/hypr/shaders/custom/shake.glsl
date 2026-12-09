#version 320 es
// @duration 0.25
// @settle 0.45
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;
uniform sampler2D tex;

uniform float progress;
uniform float settle;
uniform vec2 velocity;
uniform vec2 peak_velocity;
uniform vec2 surface_size;

void main() {
    vec2 uv = v_texcoord;
    vec2 res = max(surface_size, vec2(1.0));

    // Damped harmonic spring driven by peak_velocity after stop
    float spring = sin(settle * 25.0) * exp(-settle * 6.0);
    vec2 v = (velocity + peak_velocity * spring * 0.65) / res;

    // Parabolic edge lag: center moves first, corners trail behind
    vec2 centered = (uv - 0.5) * 2.0;
    float edge_lag = dot(centered, centered) * 0.5;
    vec2 shear = vec2(-v.x * centered.y, -v.y * centered.x) * 0.07;
    vec2 drag = -v * edge_lag * 0.05;

    vec2 warped = uv + clamp(shear + drag, -0.06, 0.06);
    if (warped.x < 0.0 || warped.x > 1.0 || warped.y < 0.0 || warped.y > 1.0) {
        fragColor = vec4(0.0);
        return;
    }

    fragColor = texture(tex, warped);
}
