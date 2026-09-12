shader_type canvas_item;
render_mode blend_mix;

uniform sampler2D Texture2DParameter2 : repeat_enable;
uniform sampler2D Texture2DParameter : repeat_enable, hint_screen_texture;



void fragment() {
// Input:11
	vec2 n_out11p0 = UV;


// Input:13
	float n_out13p0 = TIME;


// FloatOp:14
	float n_in14p1 = 0.10000;
	float n_out14p0 = n_out13p0 * n_in14p1;


// UVFunc:12
	vec2 n_in12p1 = vec2(1.00000, 1.00000);
	vec2 n_out12p0 = vec2(n_out14p0) * n_in12p1 + n_out11p0;


	vec4 n_out8p0;
// Texture2D:8
	n_out8p0 = texture(Texture2DParameter2, n_out12p0);


// FloatOp:9
	float n_in9p1 = 0.05000;
	float n_out9p0 = n_out8p0.x * n_in9p1;


// Input:4
	vec2 n_out4p0 = UV;


// UVFunc:5
	vec2 n_in5p1 = vec2(1.00000, 0.70000);
	vec2 n_in5p2 = vec2(0.00000, 0.00000);
	vec2 n_out5p0 = (n_out4p0 - n_in5p2) * n_in5p1 + n_in5p2;


// UVFunc:6
	vec2 n_in6p1 = vec2(1.00000, 1.10000);
	vec2 n_in6p2 = vec2(0.00000, 1.00000);
	vec2 n_out6p0 = n_in6p2 * n_in6p1 + n_out5p0;


// VectorOp:10
	vec2 n_out10p0 = vec2(n_out9p0) + n_out6p0;


	vec4 n_out3p0;
// Texture2D:3
	n_out3p0 = texture(Texture2DParameter, n_out10p0);


// Input:15
	vec2 n_out15p0 = UV;
	float n_out15p2 = n_out15p0.g;


// FloatFunc:16
	float n_out16p0 = 1.0 - n_out15p2;


// FloatOp:17
	float n_in17p1 = 5.00000;
	float n_out17p0 = n_out16p0 * n_in17p1;


// Output:0
	COLOR.rgb = vec3(n_out3p0.xyz);
	COLOR.a = n_out17p0;


}