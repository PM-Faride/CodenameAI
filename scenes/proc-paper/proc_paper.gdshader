shader_type spatial;
render_mode unshaded, cull_back, depth_draw_opaque;

uniform sampler2D noise_tex : source_color, repeat_enable;
/* --- wind‑flutter controls --- */
uniform float wind_amp   : hint_range(0.0,0.4) = 0.12;   // vertical bend (m)
uniform float wind_freq  : hint_range(0.1,10.0) = 2.0;   // speed (Hz)
uniform vec2  wind_dir   = vec2(1.0, 0.0);               // X‑Z dir (unit)

/* --- orbit controls --- */
uniform vec2  orbit_center = vec2(0.0, 0.0);             // world X‑Z
uniform float orbit_radius = 2.0;                        // metres
uniform float orbit_speed  = 0.25;                       // revs / sec


void vertex() {
    vec3 p = VERTEX;

    /* 1. noise‑driven flutter */
    float n = texture(noise_tex,
                      p.xz * 0.5 + TIME * wind_dir * wind_freq).r;
    p.y += (n - 0.5) * 2.0 * wind_amp;

    /* 2. orbit around a point in world space */
    float angle = TIME * orbit_speed * TAU;
    vec2 orbit_offset = vec2(cos(angle), sin(angle)) * orbit_radius;
    p.xz += orbit_center + orbit_offset;

    VERTEX = p;   // Godot applies model/view/projection after this
}

void fragment() {
    ALBEDO = vec3(1.0);   // plain white paper
    ALPHA  = 1.0;
}
