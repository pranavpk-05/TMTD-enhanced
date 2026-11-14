shader_type spatial;
render_mode diffuse_burley;

uniform sampler2D surface_map : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D normal_map : hint_normal, filter_linear_mipmap, repeat_enable;
uniform vec4 tint : source_color = vec4(1.0);
uniform vec4 lower_paint : source_color = vec4(.24,.31,.27,1.0);
uniform float metres_per_tile = 2.0;
uniform float floor_level = 0.0;
uniform bool painted_wall = false;
uniform bool floor_tiles = false;
uniform bool local_projection = false;
varying vec3 world_point;
varying vec3 world_normal;

void vertex() {
	world_point = (MODEL_MATRIX * vec4(VERTEX,1.0)).xyz;
	world_normal = normalize(MODEL_NORMAL_MATRIX * NORMAL);
	if (local_projection) {
		world_point = VERTEX;
		world_normal = NORMAL;
	}
}
void fragment() {
	vec3 n = abs(world_normal);
	vec2 uv = world_point.xy;
	if (n.y > n.x && n.y > n.z) { uv = world_point.xz; }
	else if (n.x > n.z) { uv = world_point.zy; }
	uv /= metres_per_tile;
	vec4 tex = texture(surface_map,uv);
	vec3 base = tex.rgb * tint.rgb;
	// Broad, low-contrast wear breaks the two-metre repeat without another map.
	if (!local_projection) {
		float wear = sin(world_point.x*.21+world_point.z*.13)*sin(world_point.y*.47+world_point.z*.19);
		base *= 1.0+wear*.035;
	}
	if (painted_wall) {
		float height = world_point.y-floor_level;
		float border = smoothstep(1.03,1.055,height);
		base *= mix(lower_paint.rgb,vec3(1.0),border);
		float damp = (1.0-smoothstep(0.0,.38,height))*.26;
		base *= 1.0-damp;
	}
	if (floor_tiles) {
		vec2 edge = abs(fract(uv*2.0)-.5);
		float seam = smoothstep(.478,.49,max(edge.x,edge.y));
		base *= 1.0-seam*.28;
		vec2 cell = floor(uv*2.0);
		float tile_tint = fract(sin(dot(cell,vec2(12.9898,78.233)))*43758.5453);
		base *= .97+tile_tint*.06;
	}
	ALBEDO = base;
	ROUGHNESS = clamp(tex.a,.5,1.0);
	SPECULAR = .24;
	NORMAL_MAP = texture(normal_map,uv).rgb;
	NORMAL_MAP_DEPTH = .16;
}
