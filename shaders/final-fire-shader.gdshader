shader_type spatial;
render_mode blend_add, unshaded, cull_disabled;

uniform sampler2D video_texture : source_color, hint_default_black;
uniform float black_threshold : hint_range(0.0, 1.0) = 0.1;
uniform float fade_range : hint_range(0.0, 0.5) = 0.1;
uniform float brightness : hint_range(0.0, 5.0) = 1.0;
uniform float alpha_power : hint_range(0.1, 5.0) = 1.0;

void fragment() {
    vec4 video_color = texture(video_texture, UV);

    // Calculate luminance (brightness) of the pixel
    float luminance = dot(video_color.rgb, vec3(0.299, 0.587, 0.114));

    // Create alpha based on luminance
    float alpha = smoothstep(black_threshold, black_threshold + fade_range, luminance);
    alpha = pow(alpha, alpha_power);

    // Apply brightness adjustment
    vec3 final_color = video_color.rgb * brightness;

    ALBEDO = final_color;
    ALPHA = alpha * video_color.a;
}