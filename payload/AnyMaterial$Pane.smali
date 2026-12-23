.class final LAnyMaterial$Pane;
.super Ljava/lang/Object;
.source "AnyMaterial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMaterial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Pane"
.end annotation


# instance fields
.field private body:F

.field private fine:Landroid/graphics/RenderEffect;

.field private menu:Z

.field final node:Landroid/graphics/RenderNode;

.field private option:Landroid/graphics/RectF;

.field final shader:Landroid/graphics/RuntimeShader;

.field final synthetic this$0:LAnyMaterial;

.field private tone:F


# direct methods
.method constructor <init>(LAnyMaterial;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/RenderNode;

    const-string v1, "glass pane"

    invoke-direct {v0, v1}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    const-string v0, "uniform shader content;\nuniform float4 ra;\nuniform float4 rb;\nuniform float4 pill;\nuniform float rad;\nuniform float k;\nuniform float u;\nuniform float2 mixl;\nuniform float lift;\nuniform float4 edge;\nuniform float2 shade;\nuniform float4 glow;\nuniform float3 glowA;\nuniform float3 glowB;\nuniform float2 limit;\nuniform float tone;\nuniform float4 beam;\nuniform float2 bright;\nuniform float3 mark;\nuniform float3 deep;\nuniform float4 dyea;\nuniform float4 dyeb;\nuniform float vis;\n\nfloat3 cap(float2 p, float4 r, float m) {\n    float2 c = (r.xy + r.zw) * 0.5;\n    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n    m = min(m, min(h.x, h.y));\n    float2 q = p - c;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float l = length(q);\n    return float3(l - m, q / max(l, 0.001));\n}\n\nfloat shine(float2 p, float2 at, float3 g) {\n    float2 d = (p - at) / max(g.z, 1.0);\n    return g.y + g.x * exp(-dot(d, d));\n}\n\nhalf4 main(float2 p) {\n    float own = 1.0;\n    float3 a = cap(p, ra, rad);\n    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n    if (k > 0.0) {\n        float3 b = cap(p, rb, 9999.0);\n        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n        ma = mix(mb, ma, w);\n        own = w;\n    }\n    float sd = a.x;\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    float sh = edge.z * exp(-max(sd, 0.0) / (edge.w * u)) * clamp(sd + 0.5, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * tone * vis);\n    float2 n = a.yz / max(length(a.yz), 0.001);\n    float d = max(-sd, 0.0);\n    float t = clamp(1.0 - d / mix(ma * 0.5, deep.x, deep.z), 0.0, 1.0);\n    float2 q = p - n * (mix(ma, deep.y, deep.z) * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n    float3 c = float3(content.eval(q).rgb);\n    float3 raw = c;\n    float l = dot(c, float3(0.299, 0.587, 0.114));\n    c = float3(l * mixl.x + lift) + (c - l) * mixl.y;\n    c -= 0.035 * smoothstep(0.9, 1.0, c);\n    float y = dot(pow(max(c, float3(0.0)), float3(2.2)), float3(0.2126, 0.7152, 0.0722));\n    if (y > limit.x) {\n        float room = limit.y - limit.x;\n        c *= pow((limit.x + room * (1.0 - exp((limit.x - y) / room))) / y, 1.0 / 2.2);\n    }\n    if (shade.x + shade.y > 0.0) {\n        float pc = clamp(0.5 - cap(p, pill, 9999.0).x, 0.0, 1.0);\n        c *= 1.0 - pc * (shade.x + shade.y * (1.0 - clamp(l * mixl.x + lift, 0.0, 1.0)));\n    }\n    float4 dye = mix(dyeb, dyea, own);\n    if (dye.a > 0.0) c = mix(c, dye.rgb / dye.a + (c - l) * 0.15, dye.a);\n    float e = mix(shine(p, glow.zw, glowB), shine(p, glow.xy, glowA), own);\n    c = mix(c * (1.0 + e) + 0.066 * e, mix(c, float3(1.0), min(0.17 * e, 0.6)), min(dye.a * 4.0, 1.0));\n    if (beam.w > 0.0 || mark.x != 0.0) {\n        float2 w = (p - beam.xy) / max(beam.z, 1.0);\n        float g = beam.w * exp(-dot(w, w));\n        float now = dot(c, float3(0.299, 0.587, 0.114));\n        float more = g * (bright.x + bright.y * now);\n        c = now + more + (c - now) * (1.0 + 3.0 * more);\n        c += mark.x * (1.0 + mark.y * g) * clamp(0.5 - cap(p, pill, mark.z).x, 0.0, 1.0);\n    }\n    c = mix(raw, c, tone);\n    float ny = n.y * n.y;\n    float lit = ny * (0.75 + 0.25 * n.x * sign(n.y));\n    c *= 1.0 - (edge.y * (1.0 - ny) + 0.06) * clamp(1.0 - d / (0.55 * u), 0.0, 1.0);\n    c += edge.x * lit * exp(-d / (0.75 * u));\n    c = clamp(c, 0.0, 1.0);\n    return half4(half3(c), 1.0) * half(cov * vis);\n}\n"

    invoke-static {v0}, LAnyShaders;->take(Ljava/lang/String;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    iput-object v0, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const v0, 0x3f4ccccd    # 0.8f

    iget p1, p1, LAnyMaterial;->dp:F

    mul-float/2addr p1, v0

    invoke-static {p1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object p1

    iput-object p1, p0, LAnyMaterial$Pane;->fine:Landroid/graphics/RenderEffect;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, LAnyMaterial$Pane;->tone:F

    iput p1, p0, LAnyMaterial$Pane;->body:F

    return-void
.end method


# virtual methods
.method bend(F)V
    .registers 6

    iget-object v0, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v1, v1, LAnyMaterial;->dp:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    iget-object v2, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v2, v2, LAnyMaterial;->dp:F

    const/high16 v3, 0x42400000    # 48.0f

    mul-float/2addr v2, v3

    const-string v3, "deep"

    invoke-virtual {v0, v3, v1, v2, p1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    return-void
.end method

.method clear(F)V
    .registers 3

    iget-object v0, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v0, v0, LAnyMaterial;->dp:F

    mul-float/2addr p1, v0

    invoke-static {p1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object p1

    iput-object p1, p0, LAnyMaterial$Pane;->fine:Landroid/graphics/RenderEffect;

    return-void
.end method

.method dye(IFIF)V
    .registers 16

    iget-object v0, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    # invokes: LAnyMaterial;->red(I)F
    invoke-static {p1}, LAnyMaterial;->access$200(I)F

    move-result v1

    mul-float v2, v1, p2

    # invokes: LAnyMaterial;->green(I)F
    invoke-static {p1}, LAnyMaterial;->access$300(I)F

    move-result v1

    mul-float v3, v1, p2

    # invokes: LAnyMaterial;->blue(I)F
    invoke-static {p1}, LAnyMaterial;->access$400(I)F

    move-result p1

    mul-float v4, p1, p2

    const-string v1, "dyea"

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v5, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    # invokes: LAnyMaterial;->red(I)F
    invoke-static {p3}, LAnyMaterial;->access$200(I)F

    move-result p1

    mul-float v7, p1, p4

    # invokes: LAnyMaterial;->green(I)F
    invoke-static {p3}, LAnyMaterial;->access$300(I)F

    move-result p1

    mul-float v8, p1, p4

    # invokes: LAnyMaterial;->blue(I)F
    invoke-static {p3}, LAnyMaterial;->access$400(I)F

    move-result p1

    mul-float v9, p1, p4

    const-string v6, "dyeb"

    move v10, p4

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    return-void
.end method

.method finger(LAnyGlow;FFLandroid/graphics/RectF;FF)V
    .registers 14

    iget-object v0, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v0, v0, LAnyMaterial;->dark:F

    const v1, 0x3b83126f    # 0.004f

    cmpl-float v1, p6, v1

    if-lez v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 p4, 0x0

    :goto_d
    iput-object p4, p0, LAnyMaterial$Pane;->option:Landroid/graphics/RectF;

    iget-object v1, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const/high16 p4, 0x42fe0000    # 127.0f

    invoke-virtual {p1, p4}, LAnyGlow;->reach(F)F

    move-result p4

    iget-object v2, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v2, v2, LAnyMaterial;->dp:F

    mul-float v5, p4, v2

    invoke-virtual {p1}, LAnyGlow;->amount()F

    move-result v6

    const-string v2, "beam"

    move v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object p1, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const p2, 0x3ca3d70a    # 0.02f

    const p3, 0x3d48b439    # 0.049f

    invoke-static {p2, p3, v0}, LAnyMaterial;->mix(FFF)F

    move-result p2

    const p3, 0x3dd4fdf4    # 0.104f

    const-string p4, "bright"

    invoke-virtual {p1, p4, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object p1, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget-object p2, p0, LAnyMaterial$Pane;->option:Landroid/graphics/RectF;

    const/4 p3, 0x0

    const/high16 p4, 0x3f000000    # 0.5f

    if-nez p2, :cond_47

    move p2, p3

    goto :goto_59

    :cond_47
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p6}, Ljava/lang/Math;->min(FF)F

    move-result p2

    cmpl-float p6, v0, p4

    if-lez p6, :cond_55

    const p6, 0x3dc08312    # 0.094f

    goto :goto_58

    :cond_55
    const p6, -0x41e872b0    # -0.148f

    :goto_58
    mul-float/2addr p2, p6

    :goto_59
    cmpl-float p4, v0, p4

    if-lez p4, :cond_60

    const p3, 0x3f2b851f    # 0.67f

    :cond_60
    const-string p4, "mark"

    invoke-virtual {p1, p4, p2, p3, p5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    return-void
.end method

.method free()V
    .registers 7

    iget-object v0, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const-string v1, "beam"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v0, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const-string v1, "mark"

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    iget-object v0, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const-string v1, "deep"

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v2, v0, v2}, LAnyMaterial$Pane;->dye(IFIF)V

    const-string v0, "uniform shader content;\nuniform float4 ra;\nuniform float4 rb;\nuniform float4 pill;\nuniform float rad;\nuniform float k;\nuniform float u;\nuniform float2 mixl;\nuniform float lift;\nuniform float4 edge;\nuniform float2 shade;\nuniform float4 glow;\nuniform float3 glowA;\nuniform float3 glowB;\nuniform float2 limit;\nuniform float tone;\nuniform float4 beam;\nuniform float2 bright;\nuniform float3 mark;\nuniform float3 deep;\nuniform float4 dyea;\nuniform float4 dyeb;\nuniform float vis;\n\nfloat3 cap(float2 p, float4 r, float m) {\n    float2 c = (r.xy + r.zw) * 0.5;\n    float2 h = max((r.zw - r.xy) * 0.5, float2(0.01));\n    m = min(m, min(h.x, h.y));\n    float2 q = p - c;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float l = length(q);\n    return float3(l - m, q / max(l, 0.001));\n}\n\nfloat shine(float2 p, float2 at, float3 g) {\n    float2 d = (p - at) / max(g.z, 1.0);\n    return g.y + g.x * exp(-dot(d, d));\n}\n\nhalf4 main(float2 p) {\n    float own = 1.0;\n    float3 a = cap(p, ra, rad);\n    float ma = min(rad, min(ra.z - ra.x, ra.w - ra.y) * 0.5);\n    if (k > 0.0) {\n        float3 b = cap(p, rb, 9999.0);\n        float mb = min(rb.z - rb.x, rb.w - rb.y) * 0.5;\n        float w = clamp(0.5 + 0.5 * (b.x - a.x) / k, 0.0, 1.0);\n        a = float3(mix(b.x, a.x, w) - k * w * (1.0 - w), mix(b.yz, a.yz, w));\n        ma = mix(mb, ma, w);\n        own = w;\n    }\n    float sd = a.x;\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    float sh = edge.z * exp(-max(sd, 0.0) / (edge.w * u)) * clamp(sd + 0.5, 0.0, 1.0);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * tone * vis);\n    float2 n = a.yz / max(length(a.yz), 0.001);\n    float d = max(-sd, 0.0);\n    float t = clamp(1.0 - d / mix(ma * 0.5, deep.x, deep.z), 0.0, 1.0);\n    float2 q = p - n * (mix(ma, deep.y, deep.z) * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n    float3 c = float3(content.eval(q).rgb);\n    float3 raw = c;\n    float l = dot(c, float3(0.299, 0.587, 0.114));\n    c = float3(l * mixl.x + lift) + (c - l) * mixl.y;\n    c -= 0.035 * smoothstep(0.9, 1.0, c);\n    float y = dot(pow(max(c, float3(0.0)), float3(2.2)), float3(0.2126, 0.7152, 0.0722));\n    if (y > limit.x) {\n        float room = limit.y - limit.x;\n        c *= pow((limit.x + room * (1.0 - exp((limit.x - y) / room))) / y, 1.0 / 2.2);\n    }\n    if (shade.x + shade.y > 0.0) {\n        float pc = clamp(0.5 - cap(p, pill, 9999.0).x, 0.0, 1.0);\n        c *= 1.0 - pc * (shade.x + shade.y * (1.0 - clamp(l * mixl.x + lift, 0.0, 1.0)));\n    }\n    float4 dye = mix(dyeb, dyea, own);\n    if (dye.a > 0.0) c = mix(c, dye.rgb / dye.a + (c - l) * 0.15, dye.a);\n    float e = mix(shine(p, glow.zw, glowB), shine(p, glow.xy, glowA), own);\n    c = mix(c * (1.0 + e) + 0.066 * e, mix(c, float3(1.0), min(0.17 * e, 0.6)), min(dye.a * 4.0, 1.0));\n    if (beam.w > 0.0 || mark.x != 0.0) {\n        float2 w = (p - beam.xy) / max(beam.z, 1.0);\n        float g = beam.w * exp(-dot(w, w));\n        float now = dot(c, float3(0.299, 0.587, 0.114));\n        float more = g * (bright.x + bright.y * now);\n        c = now + more + (c - now) * (1.0 + 3.0 * more);\n        c += mark.x * (1.0 + mark.y * g) * clamp(0.5 - cap(p, pill, mark.z).x, 0.0, 1.0);\n    }\n    c = mix(raw, c, tone);\n    float ny = n.y * n.y;\n    float lit = ny * (0.75 + 0.25 * n.x * sign(n.y));\n    c *= 1.0 - (edge.y * (1.0 - ny) + 0.06) * clamp(1.0 - d / (0.55 * u), 0.0, 1.0);\n    c += edge.x * lit * exp(-d / (0.75 * u));\n    c = clamp(c, 0.0, 1.0);\n    return half4(half3(c), 1.0) * half(cov * vis);\n}\n"

    iget-object v1, p0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    invoke-static {v0, v1}, LAnyShaders;->give(Ljava/lang/String;Landroid/graphics/RuntimeShader;)V

    return-void
.end method

.method record(IIFFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V
    .registers 15

    iget-object v0, p0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/RenderNode;->setPosition(IIII)Z

    iget-object p1, p0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->beginRecording()Landroid/graphics/RecordingCanvas;

    move-result-object v1

    iget-object v0, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    move v2, p3

    move v3, p4

    move-object v4, p5

    move-object v5, p6

    move v6, p7

    invoke-virtual/range {v0 .. v6}, LAnyMaterial;->behind(Landroid/graphics/Canvas;FFLAnyMaterial$Soft;Landroid/graphics/RenderNode;F)V

    iget-object p1, p0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    invoke-virtual {p1}, Landroid/graphics/RenderNode;->endRecording()V

    return-void
.end method

.method set(Landroid/graphics/RectF;FLandroid/graphics/RectF;FLandroid/graphics/RectF;FLAnyMaterial$Light;LAnyMaterial$Light;F)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    iget-object v4, v0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v4, v4, LAnyMaterial;->dark:F

    iget-object v5, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget v7, v1, Landroid/graphics/RectF;->left:F

    iget v8, v1, Landroid/graphics/RectF;->top:F

    iget v9, v1, Landroid/graphics/RectF;->right:F

    iget v10, v1, Landroid/graphics/RectF;->bottom:F

    const-string v6, "ra"

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    if-nez p3, :cond_1f

    move-object v5, v1

    goto :goto_21

    :cond_1f
    move-object/from16 v5, p3

    :goto_21
    iget-object v6, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget v8, v5, Landroid/graphics/RectF;->left:F

    iget v9, v5, Landroid/graphics/RectF;->top:F

    iget v10, v5, Landroid/graphics/RectF;->right:F

    iget v11, v5, Landroid/graphics/RectF;->bottom:F

    const-string v7, "rb"

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v5, v0, LAnyMaterial$Pane;->option:Landroid/graphics/RectF;

    if-eqz v5, :cond_36

    move-object v1, v5

    goto :goto_3b

    :cond_36
    if-nez p5, :cond_39

    goto :goto_3b

    :cond_39
    move-object/from16 v1, p5

    :goto_3b
    iget-object v5, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget v7, v1, Landroid/graphics/RectF;->left:F

    iget v8, v1, Landroid/graphics/RectF;->top:F

    iget v9, v1, Landroid/graphics/RectF;->right:F

    iget v10, v1, Landroid/graphics/RectF;->bottom:F

    const-string v6, "pill"

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const-string v5, "rad"

    move/from16 v6, p2

    invoke-virtual {v1, v5, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const/4 v5, 0x0

    if-nez p3, :cond_5a

    move v6, v5

    goto :goto_5c

    :cond_5a
    move/from16 v6, p4

    :goto_5c
    const-string v7, "k"

    invoke-virtual {v1, v7, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget-object v6, v0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v6, v6, LAnyMaterial;->dp:F

    const-string v7, "u"

    invoke-virtual {v1, v7, v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-boolean v1, v0, LAnyMaterial$Pane;->menu:Z

    if-eqz v1, :cond_73

    iget v1, v0, LAnyMaterial$Pane;->body:F

    goto :goto_74

    :cond_73
    move v1, v5

    :goto_74
    iget-object v6, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const v7, 0x3f147ae1    # 0.58f

    const v8, 0x3f1eb852    # 0.62f

    invoke-static {v7, v8, v4}, LAnyMaterial;->mix(FFF)F

    move-result v7

    const v8, 0x3ec28f5c    # 0.38f

    const v9, 0x3f733333    # 0.95f

    invoke-static {v8, v9, v4}, LAnyMaterial;->mix(FFF)F

    move-result v8

    invoke-static {v7, v8, v1}, LAnyMaterial;->mix(FFF)F

    move-result v7

    const v8, 0x3f99999a    # 1.2f

    invoke-static {v8, v9, v4}, LAnyMaterial;->mix(FFF)F

    move-result v10

    const v11, 0x3f0ccccd    # 0.55f

    invoke-static {v11, v9, v4}, LAnyMaterial;->mix(FFF)F

    move-result v9

    invoke-static {v10, v9, v1}, LAnyMaterial;->mix(FFF)F

    move-result v9

    const-string v10, "mixl"

    invoke-virtual {v6, v10, v7, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v6, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const/high16 v7, 0x42d80000    # 108.0f

    const/high16 v9, 0x422c0000    # 43.0f

    invoke-static {v7, v9, v4}, LAnyMaterial;->mix(FFF)F

    move-result v7

    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x41e80000    # 29.0f

    invoke-static {v9, v10, v4}, LAnyMaterial;->mix(FFF)F

    move-result v9

    invoke-static {v7, v9, v1}, LAnyMaterial;->mix(FFF)F

    move-result v7

    const/high16 v9, 0x437f0000    # 255.0f

    div-float/2addr v7, v9

    const-string v9, "lift"

    invoke-virtual {v6, v9, v7}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v6, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const-string v7, "tone"

    iget v9, v0, LAnyMaterial$Pane;->tone:F

    invoke-virtual {v6, v7, v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v6, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const v7, 0x3db851ec    # 0.09f

    const v9, 0x3cf5c28f    # 0.03f

    invoke-static {v7, v9, v1}, LAnyMaterial;->mix(FFF)F

    move-result v7

    invoke-static {v8, v7, v4}, LAnyMaterial;->mix(FFF)F

    move-result v7

    const v8, 0x3fb33333    # 1.4f

    const v9, 0x3e3b645a    # 0.183f

    invoke-static {v8, v9, v4}, LAnyMaterial;->mix(FFF)F

    move-result v8

    const-string v9, "limit"

    invoke-virtual {v6, v9, v7, v8}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v10, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const v6, 0x3e851eb8    # 0.26f

    const v7, 0x3e4ccccd    # 0.2f

    invoke-static {v6, v7, v4}, LAnyMaterial;->mix(FFF)F

    move-result v12

    const v6, 0x3ecccccd    # 0.4f

    const v7, 0x3df5c28f    # 0.12f

    invoke-static {v6, v7, v1}, LAnyMaterial;->mix(FFF)F

    move-result v6

    const v7, 0x3ee66666    # 0.45f

    invoke-static {v6, v7, v4}, LAnyMaterial;->mix(FFF)F

    move-result v13

    const v6, 0x3d0f5c29    # 0.035f

    const v7, 0x3d4ccccd    # 0.05f

    invoke-static {v6, v7, v4}, LAnyMaterial;->mix(FFF)F

    move-result v6

    const v7, 0x3e051eb8    # 0.13f

    const v8, 0x3e75c28f    # 0.24f

    invoke-static {v7, v8, v4}, LAnyMaterial;->mix(FFF)F

    move-result v7

    invoke-static {v6, v7, v1}, LAnyMaterial;->mix(FFF)F

    move-result v14

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v6, v7, v1}, LAnyMaterial;->mix(FFF)F

    move-result v15

    const-string v11, "edge"

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const v6, 0x3d3851ec    # 0.045f

    const v7, 0x3ed70a3d    # 0.42f

    invoke-static {v6, v7, v4}, LAnyMaterial;->mix(FFF)F

    move-result v6

    mul-float v6, v6, p6

    const v7, 0x3e8f5c29    # 0.28f

    invoke-static {v7, v5, v4}, LAnyMaterial;->mix(FFF)F

    move-result v4

    mul-float v4, v4, p6

    const-string v5, "shade"

    invoke-virtual {v1, v5, v6, v4}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget v4, v2, LAnyMaterial$Light;->x:F

    iget v5, v2, LAnyMaterial$Light;->y:F

    iget v6, v3, LAnyMaterial$Light;->x:F

    iget v7, v3, LAnyMaterial$Light;->y:F

    const-string v8, "glow"

    move-object/from16 p1, v1

    move-object/from16 p2, v8

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget v4, v2, LAnyMaterial$Light;->spot:F

    iget v5, v2, LAnyMaterial$Light;->all:F

    iget v2, v2, LAnyMaterial$Light;->reach:F

    iget-object v6, v0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v6, v6, LAnyMaterial;->dp:F

    mul-float/2addr v2, v6

    const-string v6, "glowA"

    invoke-virtual {v1, v6, v4, v5, v2}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    iget v2, v3, LAnyMaterial$Light;->spot:F

    iget v4, v3, LAnyMaterial$Light;->all:F

    iget v3, v3, LAnyMaterial$Light;->reach:F

    iget-object v5, v0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget v5, v5, LAnyMaterial;->dp:F

    mul-float/2addr v3, v5

    const-string v5, "glowB"

    invoke-virtual {v1, v5, v2, v4, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFF)V

    iget-object v1, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const-string v2, "vis"

    move/from16 v3, p9

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object v1, v0, LAnyMaterial$Pane;->node:Landroid/graphics/RenderNode;

    iget-object v2, v0, LAnyMaterial$Pane;->shader:Landroid/graphics/RuntimeShader;

    const-string v3, "content"

    invoke-static {v2, v3}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object v2

    iget-object v3, v0, LAnyMaterial$Pane;->fine:Landroid/graphics/RenderEffect;

    invoke-static {v2, v3}, Landroid/graphics/RenderEffect;->createChainEffect(Landroid/graphics/RenderEffect;Landroid/graphics/RenderEffect;)Landroid/graphics/RenderEffect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    return-void
.end method

.method thick(FFF)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, LAnyMaterial$Pane;->menu:Z

    iput p2, p0, LAnyMaterial$Pane;->tone:F

    iput p3, p0, LAnyMaterial$Pane;->body:F

    const/high16 p2, 0x3f000000    # 0.5f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, LAnyMaterial$Pane;->this$0:LAnyMaterial;

    iget p2, p2, LAnyMaterial;->dp:F

    mul-float/2addr p1, p2

    invoke-static {p1}, LAnyMaterial;->blur(F)Landroid/graphics/RenderEffect;

    move-result-object p1

    iput-object p1, p0, LAnyMaterial$Pane;->fine:Landroid/graphics/RenderEffect;

    return-void
.end method
