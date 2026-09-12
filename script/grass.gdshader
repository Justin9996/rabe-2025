shader_type canvas_item;
varying float pressure; // 用于传递 custom 数据

void vertex() {
    pressure = clamp(INSTANCE_CUSTOM.r, -1.0, 1.0); // 固定压力值
}

void fragment() {
    // 将 UV 坐标归一化
    vec2 uv = UV;
	uv.x = uv.x/6.0;
	float offset = floor(6.0 * (pressure * 0.5 + 0.5))*(1.0)/6.0;
    uv.x = uv.x + offset;

    COLOR = texture(TEXTURE, uv);
}