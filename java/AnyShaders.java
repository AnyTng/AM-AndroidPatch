
import android.graphics.RuntimeShader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** The glass and the lens over the chosen tab, in Android's shader language. */
final class AnyShaders {
    private static final Map<String, List<RuntimeShader>> spare = new HashMap<>();

    /** Android compiles every new shader on the main thread, so a menu takes those of an earlier one if it can. */
    static RuntimeShader take(String code) {
        List<RuntimeShader> all = spare.get(code);
        return all == null || all.isEmpty() ? new RuntimeShader(code) : all.remove(all.size() - 1);
    }

    static void give(String code, RuntimeShader s) {
        List<RuntimeShader> all = spare.get(code);
        if (all == null) spare.put(code, all = new ArrayList<>());
        if (all.size() < 6) all.add(s);
    }

    static final String GLASS =
        "uniform shader content;\n" +
        "uniform float4 ra;\n" +
        "uniform float4 rb;\n" +
        "uniform float4 pill;\n" +
        "uniform float rad;\n" +
        "uniform float k;\n" +
        "uniform float u;\n" +
        "uniform float2 mixl;\n" +
        "uniform float lift;\n" +
        "uniform float4 edge;\n" +
        "uniform float2 shade;\n" +
        "uniform float4 glow;\n" +
        "uniform float3 glowA;\n" +
        "uniform float3 glowB;\n" +
        "uniform float2 limit;\n" +
        "uniform float tone;\n" +
        "uniform float4 beam;\n" +
        "uniform float2 bright;\n" +
        "uniform float3 mark;\n" +
        "uniform float3 deep;\n" +
        "uniform float4 dyea;\n" +
        "uniform float4 dyeb;\n" +
        "uniform float vis;\n" +
        "\n" +
        "float3 cap(float2 p, float4 r, float m) {\n" +
        "    float2 c = (r.xy + r.zw) * 0.5;\n" +
        "    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n" +
        "    m = min(m, min(h.x, h.y));\n" +
        "    float2 q = p - c;\n" +
        "    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n" +
        "    float l = length(q);\n" +
        "    return float3(l - m, q / max(l, 0.001));\n" +
        "}\n" +
        "\n" +
        "float shine(float2 p, float2 at, float3 g) {\n" +
        "    float2 d = (p - at) / max(g.z, 1.0);\n" +
        "    return g.y + g.x * exp(-dot(d, d));\n" +
        "}\n" +
        "\n" +
        "half4 main(float2 p) {\n" +
        "    float own = 1.0;\n" +
        "    float3 a = cap(p, ra, rad);\n" +
        "    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n" +
        "    if (k > 0.0) {\n" +
        "        float3 b = cap(p, rb, 9999.0);\n" +
        "        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n" +
        "        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n" +
        "        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n" +
        "        ma = mix(mb, ma, w);\n" +
        "        own = w;\n" +
        "    }\n" +
        "    float sd = a.x;\n" +
        "    float cov = clamp(0.5 - sd, 0.0, 1.0);\n" +
        "    float sh = edge.z * exp(-max(sd, 0.0) / (edge.w * u)) * clamp(sd + 0.5, 0.0, 1.0);\n" +
        "    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * tone * vis);\n" +
        "    float2 n = a.yz / max(length(a.yz), 0.001);\n" +
        "    float d = max(-sd, 0.0);\n" +
        "    float t = clamp(1.0 - d / mix(ma * 0.5, deep.x, deep.z), 0.0, 1.0);\n" +
        "    float2 q = p - n * (mix(ma, deep.y, deep.z) * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n" +
        "    float3 c = float3(content.eval(q).rgb);\n" +
        "    float3 raw = c;\n" +
        "    float l = dot(c, float3(0.299, 0.587, 0.114));\n" +
        "    c = float3(l * mixl.x + lift) + (c - l) * mixl.y;\n" +
        "    c -= 0.035 * smoothstep(0.9, 1.0, c);\n" +
        "    float y = dot(pow(max(c, float3(0.0)), float3(2.2)), float3(0.2126, 0.7152, 0.0722));\n" +
        "    if (y > limit.x) {\n" +
        "        float room = limit.y - limit.x;\n" +
        "        c *= pow((limit.x + room * (1.0 - exp((limit.x - y) / room))) / y, 1.0 / 2.2);\n" +
        "    }\n" +
        "    if (shade.x + shade.y > 0.0) {\n" +
        "        float pc = clamp(0.5 - cap(p, pill, 9999.0).x, 0.0, 1.0);\n" +
        "        c *= 1.0 - pc * (shade.x + shade.y * (1.0 - clamp(l * mixl.x + lift, 0.0, 1.0)));\n" +
        "    }\n" +
        "    float4 dye = mix(dyeb, dyea, own);\n" +
        "    if (dye.a > 0.0) c = mix(c, dye.rgb / dye.a + (c - l) * 0.15, dye.a);\n" +
        "    float e = mix(shine(p, glow.zw, glowB), shine(p, glow.xy, glowA), own);\n" +
        "    c = mix(c * (1.0 + e) + 0.066 * e, mix(c, float3(1.0), min(0.17 * e, 0.6)), min(dye.a * 4.0, 1.0));\n" +
        "    if (beam.w > 0.0 || mark.x != 0.0) {\n" +
        "        float2 w = (p - beam.xy) / max(beam.z, 1.0);\n" +
        "        float g = beam.w * exp(-dot(w, w));\n" +
        "        float now = dot(c, float3(0.299, 0.587, 0.114));\n" +
        "        float more = g * (bright.x + bright.y * now);\n" +
        "        c = now + more + (c - now) * (1.0 + 3.0 * more);\n" +
        "        c += mark.x * (1.0 + mark.y * g) * clamp(0.5 - cap(p, pill, mark.z).x, 0.0, 1.0);\n" +
        "    }\n" +
        "    c = mix(raw, c, tone);\n" +
        "    float ny = n.y * n.y;\n" +
        "    float lit = ny * (0.75 + 0.25 * n.x * sign(n.y));\n" +
        "    c *= 1.0 - (edge.y * (1.0 - ny) + 0.06) * clamp(1.0 - d / (0.55 * u), 0.0, 1.0);\n" +
        "    c += edge.x * lit * exp(-d / (0.75 * u));\n" +
        "    c = clamp(c, 0.0, 1.0);\n" +
        "    return half4(half3(c), 1.0) * half(cov * vis);\n" +
        "}\n";

    static final String LENS =
        "uniform shader content;\n" +
        "uniform float4 ra;\n" +
        "uniform float u;\n" +
        "uniform float2 power;\n" +
        "uniform float4 edge;\n" +
        "uniform float vis;\n" +
        "\n" +
        "half4 main(float2 p) {\n" +
        "    float2 c0 = (ra.xy + ra.zw) * 0.5;\n" +
        "    float2 h = max((ra.zw - ra.xy) * 0.5, float2(0.01));\n" +
        "    float m = min(h.x, h.y);\n" +
        "    float2 q = p - c0;\n" +
        "    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n" +
        "    float len = length(q);\n" +
        "    float sd = len - m;\n" +
        "    float2 n = q / max(len, 0.001);\n" +
        "    float cov = clamp(0.5 - sd, 0.0, 1.0);\n" +
        "    float sh = edge.z * exp(-max(sd, 0.0) / (4.0 * u)) * clamp(sd + 0.5, 0.0, 1.0) * (0.6 + 0.4 * n.y);\n" +
        "    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * vis);\n" +
        "    float d = max(-sd, 0.0);\n" +
        "    float t = clamp(1.0 - d / (m * power.x), 0.0, 1.0);\n" +
        "    float2 v = n * (m * power.y * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n" +
        "    float s = edge.w * t;\n" +
        "    half4 g = content.eval(p - v);\n" +
        "    half4 c = g;\n" +
        "    if (s > 0.0) {\n" +
        "        half4 r1 = content.eval(p - v * (1.0 - s));\n" +
        "        half4 r2 = content.eval(p - v * (1.0 - s * 0.5));\n" +
        "        half4 b1 = content.eval(p - v * (1.0 + s * 0.5));\n" +
        "        half4 b2 = content.eval(p - v * (1.0 + s));\n" +
        "        c = half4((r1.r * 2.0 + r2.r) / 3.0, (r2.g + g.g * 2.0 + b1.g) / 4.0, (b1.b + b2.b * 2.0) / 3.0, 1.0);\n" +
        "    }\n" +
        "    float3 o = float3(c.rgb);\n" +
        "    o *= 1.0 - edge.y * clamp(1.0 - d / (0.6 * u), 0.0, 1.0);\n" +
        "    o += edge.x * n.y * n.y * exp(-d / (0.8 * u));\n" +
        "    return half4(half3(clamp(o, 0.0, 1.0)), 1.0) * half(cov * vis);\n" +
        "}\n";

    /**
     * What lies in the glass, bent by its edge. [power] says from how far in and how strongly, in parts of the corner,
     * and [most] is the limit of both in pixels.
     */
    static final String ROWS =
        "uniform shader content;\n" +
        "uniform float4 ra;\n" +
        "uniform float4 rb;\n" +
        "uniform float rad;\n" +
        "uniform float k;\n" +
        "uniform float2 power;\n" +
        "uniform float2 most;\n" +
        "uniform float vis;\n" +
        "\n" +
        "float3 cap(float2 p, float4 r, float m) {\n" +
        "    float2 c = (r.xy + r.zw) * 0.5;\n" +
        "    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n" +
        "    m = min(m, min(h.x, h.y));\n" +
        "    float2 q = p - c;\n" +
        "    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n" +
        "    float l = length(q);\n" +
        "    return float3(l - m, q / max(l, 0.001));\n" +
        "}\n" +
        "\n" +
        "half4 main(float2 p) {\n" +
        "    float3 a = cap(p, ra, rad);\n" +
        "    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n" +
        "    if (k > 0.0) {\n" +
        "        float3 b = cap(p, rb, 9999.0);\n" +
        "        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n" +
        "        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n" +
        "        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n" +
        "        ma = mix(mb, ma, w);\n" +
        "    }\n" +
        "    float sd = a.x;\n" +
        "    float cov = clamp(0.5 - sd, 0.0, 1.0);\n" +
        "    if (cov <= 0.0) return half4(0.0);\n" +
        "    float2 n = a.yz / max(length(a.yz), 0.001);\n" +
        "    float t = clamp(1.0 - max(-sd, 0.0) / max(min(power.x * ma, most.x), 1.0), 0.0, 1.0);\n" +
        "    return content.eval(p - n * (min(power.y * ma, most.y) * (1.0 - sqrt(max(1.0 - t * t, 0.0))))) * half(cov * vis);\n" +
        "}\n";

    private AnyShaders() {}
}
