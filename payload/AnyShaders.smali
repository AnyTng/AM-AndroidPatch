.class final LAnyShaders;
.super Ljava/lang/Object;
.source "AnyShaders.java"


# static fields
.field static final GLASS:Ljava/lang/String; = "uniform shader content;\nuniform float4 ra;\nuniform float4 rb;\nuniform float4 pill;\nuniform float rad;\nuniform float k;\nuniform float u;\nuniform float2 mixl;\nuniform float lift;\nuniform float4 edge;\nuniform float2 shade;\nuniform float4 glow;\nuniform float3 glowA;\nuniform float3 glowB;\nuniform float2 limit;\nuniform float tone;\nuniform float4 beam;\nuniform float2 bright;\nuniform float3 mark;\nuniform float3 deep;\nuniform float4 dyea;\nuniform float4 dyeb;\nuniform float vis;\n\nfloat3 cap(float2 p, float4 r, float m) {\n    float2 c = (r.xy + r.zw) * 0.5;\n    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n    m = min(m, min(h.x, h.y));\n    float2 q = p - c;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float l = length(q);\n    return float3(l - m, q / max(l, 0.001));\n}\n\nfloat shine(float2 p, float2 at, float3 g) {\n    float2 d = (p - at) / max(g.z, 1.0);\n    return g.y + g.x * exp(-dot(d, d));\n}\n\nhalf4 main(float2 p) {\n    float own = 1.0;\n    float3 a = cap(p, ra, rad);\n    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n    if (k > 0.0) {\n        float3 b = cap(p, rb, 9999.0);\n        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n        ma = mix(mb, ma, w);\n        own = w;\n    }\n    float sd = a.x;\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    float sh = edge.z * exp(-max(sd, 0.0) / (edge.w * u)) * clamp(sd + 0.5, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * tone * vis);\n    float2 n = a.yz / max(length(a.yz), 0.001);\n    float d = max(-sd, 0.0);\n    float t = clamp(1.0 - d / mix(ma * 0.5, deep.x, deep.z), 0.0, 1.0);\n    float2 q = p - n * (mix(ma, deep.y, deep.z) * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n    float3 c = float3(content.eval(q).rgb);\n    float3 raw = c;\n    float l = dot(c, float3(0.299, 0.587, 0.114));\n    c = float3(l * mixl.x + lift) + (c - l) * mixl.y;\n    c -= 0.035 * smoothstep(0.9, 1.0, c);\n    float y = dot(pow(max(c, float3(0.0)), float3(2.2)), float3(0.2126, 0.7152, 0.0722));\n    if (y > limit.x) {\n        float room = limit.y - limit.x;\n        c *= pow((limit.x + room * (1.0 - exp((limit.x - y) / room))) / y, 1.0 / 2.2);\n    }\n    if (shade.x + shade.y > 0.0) {\n        float pc = clamp(0.5 - cap(p, pill, 9999.0).x, 0.0, 1.0);\n        c *= 1.0 - pc * (shade.x + shade.y * (1.0 - clamp(l * mixl.x + lift, 0.0, 1.0)));\n    }\n    float4 dye = mix(dyeb, dyea, own);\n    if (dye.a > 0.0) c = mix(c, dye.rgb / dye.a + (c - l) * 0.15, dye.a);\n    float e = mix(shine(p, glow.zw, glowB), shine(p, glow.xy, glowA), own);\n    c = mix(c * (1.0 + e) + 0.066 * e, mix(c, float3(1.0), min(0.17 * e, 0.6)), min(dye.a * 4.0, 1.0));\n    if (beam.w > 0.0 || mark.x != 0.0) {\n        float2 w = (p - beam.xy) / max(beam.z, 1.0);\n        float g = beam.w * exp(-dot(w, w));\n        float now = dot(c, float3(0.299, 0.587, 0.114));\n        float more = g * (bright.x + bright.y * now);\n        c = now + more + (c - now) * (1.0 + 3.0 * more);\n        c += mark.x * (1.0 + mark.y * g) * clamp(0.5 - cap(p, pill, mark.z).x, 0.0, 1.0);\n    }\n    c = mix(raw, c, tone);\n    float ny = n.y * n.y;\n    float lit = ny * (0.75 + 0.25 * n.x * sign(n.y));\n    c *= 1.0 - (edge.y * (1.0 - ny) + 0.06) * clamp(1.0 - d / (0.55 * u), 0.0, 1.0);\n    c += edge.x * lit * exp(-d / (0.75 * u));\n    c = clamp(c, 0.0, 1.0);\n    return half4(half3(c), 1.0) * half(cov * vis);\n}\n"

.field static final LENS:Ljava/lang/String; = "uniform shader content;\nuniform float4 ra;\nuniform float u;\nuniform float2 power;\nuniform float4 edge;\nuniform float vis;\n\nhalf4 main(float2 p) {\n    float2 c0 = (ra.xy + ra.zw) * 0.5;\n    float2 h = max((ra.zw - ra.xy) * 0.5, float2(0.01));\n    float m = min(h.x, h.y);\n    float2 q = p - c0;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float len = length(q);\n    float sd = len - m;\n    float2 n = q / max(len, 0.001);\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    float sh = edge.z * exp(-max(sd, 0.0) / (4.0 * u)) * clamp(sd + 0.5, 0.0, 1.0) * (0.6 + 0.4 * n.y);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * vis);\n    float d = max(-sd, 0.0);\n    float t = clamp(1.0 - d / (m * power.x), 0.0, 1.0);\n    float2 v = n * (m * power.y * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n    float s = edge.w * t;\n    half4 g = content.eval(p - v);\n    half4 c = g;\n    if (s > 0.0) {\n        half4 r1 = content.eval(p - v * (1.0 - s));\n        half4 r2 = content.eval(p - v * (1.0 - s * 0.5));\n        half4 b1 = content.eval(p - v * (1.0 + s * 0.5));\n        half4 b2 = content.eval(p - v * (1.0 + s));\n        c = half4((r1.r * 2.0 + r2.r) / 3.0, (r2.g + g.g * 2.0 + b1.g) / 4.0, (b1.b + b2.b * 2.0) / 3.0, 1.0);\n    }\n    float3 o = float3(c.rgb);\n    o *= 1.0 - edge.y * clamp(1.0 - d / (0.6 * u), 0.0, 1.0);\n    o += edge.x * n.y * n.y * exp(-d / (0.8 * u));\n    return half4(half3(clamp(o, 0.0, 1.0)), 1.0) * half(cov * vis);\n}\n"

.field static final ROWS:Ljava/lang/String; = "uniform shader content;\nuniform float4 ra;\nuniform float4 rb;\nuniform float rad;\nuniform float k;\nuniform float2 power;\nuniform float2 most;\nuniform float vis;\n\nfloat3 cap(float2 p, float4 r, float m) {\n    float2 c = (r.xy + r.zw) * 0.5;\n    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n    m = min(m, min(h.x, h.y));\n    float2 q = p - c;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float l = length(q);\n    return float3(l - m, q / max(l, 0.001));\n}\n\nhalf4 main(float2 p) {\n    float3 a = cap(p, ra, rad);\n    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n    if (k > 0.0) {\n        float3 b = cap(p, rb, 9999.0);\n        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n        ma = mix(mb, ma, w);\n    }\n    float sd = a.x;\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0);\n    float2 n = a.yz / max(length(a.yz), 0.001);\n    float t = clamp(1.0 - max(-sd, 0.0) / max(min(power.x * ma, most.x), 1.0), 0.0, 1.0);\n    return content.eval(p - n * (min(power.y * ma, most.y) * (1.0 - sqrt(max(1.0 - t * t, 0.0))))) * half(cov * vis);\n}\n"

.field private static final spare:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/graphics/RuntimeShader;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, LAnyShaders;->spare:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static give(Ljava/lang/String;Landroid/graphics/RuntimeShader;)V
    .registers 4

    sget-object v0, LAnyShaders;->spare:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_12

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x6

    if-ge p0, v0, :cond_1c

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1c
    return-void
.end method

.method static take(Ljava/lang/String;)Landroid/graphics/RuntimeShader;
    .registers 3

    sget-object v0, LAnyShaders;->spare:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1e

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_1e

    :cond_11
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-interface {v0, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RuntimeShader;

    goto :goto_24

    :cond_1e
    :goto_1e
    new-instance v0, Landroid/graphics/RuntimeShader;

    invoke-direct {v0, p0}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    move-object p0, v0

    :goto_24
    return-object p0
.end method
