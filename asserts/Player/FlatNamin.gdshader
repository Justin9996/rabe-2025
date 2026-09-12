shader_type canvas_item;

uniform float flash_amount : hint_range(0.0, 1.0) = 0.0; // 闪烁强度
//varying float flash_amount;
uniform vec4 flash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0); // 闪烁颜色

void fragment() {
    vec4 base_color = texture(TEXTURE, UV);

    // 获取alpha值
    float alpha = base_color.a;

    // 根据alpha值混合颜色
    COLOR = mix(base_color, flash_color, flash_amount * alpha);
}
