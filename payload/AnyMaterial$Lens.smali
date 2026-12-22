.class final LAnyMaterial$Lens;
.super Ljava/lang/Object;
.source "AnyMaterial.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LAnyMaterial;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Lens"
.end annotation


# instance fields
.field final node:Landroid/graphics/RenderNode;

.field final shader:Landroid/graphics/RuntimeShader;

.field final synthetic this$0:LAnyMaterial;


# direct methods
.method constructor <init>(LAnyMaterial;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, LAnyMaterial$Lens;->this$0:LAnyMaterial;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/RenderNode;

    const-string v0, "glass lens"

    invoke-direct {p1, v0}, Landroid/graphics/RenderNode;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, LAnyMaterial$Lens;->node:Landroid/graphics/RenderNode;

    new-instance p1, Landroid/graphics/RuntimeShader;

    const-string v0, "uniform shader content;\nuniform float4 ra;\nuniform float u;\nuniform float2 power;\nuniform float4 edge;\nuniform float vis;\n\nhalf4 main(float2 p) {\n    float2 c0 = (ra.xy + ra.zw) * 0.5;\n    float2 h = max((ra.zw - ra.xy) * 0.5, float2(0.01));\n    float m = min(h.x, h.y);\n    float2 q = p - c0;\n    q = sign(q) * max(abs(q) - (h - m), float2(0.0));\n    float len = length(q);\n    float sd = len - m;\n    float2 n = q / max(len, 0.001);\n    float cov = clamp(0.5 - sd, 0.0, 1.0);\n    float sh = edge.z * exp(-max(sd, 0.0) / (4.0 * u)) * clamp(sd + 0.5, 0.0, 1.0) * (0.6 + 0.4 * n.y);\n    if (cov <= 0.0) return half4(0.0, 0.0, 0.0, sh * vis);\n    float d = max(-sd, 0.0);\n    float t = clamp(1.0 - d / (m * power.x), 0.0, 1.0);\n    float2 v = n * (m * power.y * (1.0 - sqrt(max(1.0 - t * t, 0.0))));\n    float s = edge.w * t;\n    half4 g = content.eval(p - v);\n    half4 c = g;\n    if (s > 0.0) {\n        half4 r1 = content.eval(p - v * (1.0 - s));\n        half4 r2 = content.eval(p - v * (1.0 - s * 0.5));\n        half4 b1 = content.eval(p - v * (1.0 + s * 0.5));\n        half4 b2 = content.eval(p - v * (1.0 + s));\n        c = half4((r1.r * 2.0 + r2.r) / 3.0, (r2.g + g.g * 2.0 + b1.g) / 4.0, (b1.b + b2.b * 2.0) / 3.0, 1.0);\n    }\n    float3 o = float3(c.rgb);\n    o *= 1.0 - edge.y * clamp(1.0 - d / (0.6 * u), 0.0, 1.0);\n    o += edge.x * n.y * n.y * exp(-d / (0.8 * u));\n    return half4(half3(clamp(o, 0.0, 1.0)), 1.0) * half(cov * vis);\n}\n"

    invoke-direct {p1, v0}, Landroid/graphics/RuntimeShader;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    return-void
.end method


# virtual methods
.method set(Landroid/graphics/RectF;FF)V
    .registers 14

    iget-object v0, p0, LAnyMaterial$Lens;->this$0:LAnyMaterial;

    iget v0, v0, LAnyMaterial;->dark:F

    iget-object v1, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget v4, p1, Landroid/graphics/RectF;->top:F

    iget v5, p1, Landroid/graphics/RectF;->right:F

    iget v6, p1, Landroid/graphics/RectF;->bottom:F

    const-string v2, "ra"

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object p1, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    iget-object v1, p0, LAnyMaterial$Lens;->this$0:LAnyMaterial;

    iget v1, v1, LAnyMaterial;->dp:F

    const-string v2, "u"

    invoke-virtual {p1, v2, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p1, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    const v1, 0x3f59999a    # 0.85f

    mul-float/2addr v1, p2

    const-string v2, "power"

    const v3, 0x3ecccccd    # 0.4f

    invoke-virtual {p1, v2, v3, v1}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FF)V

    iget-object v4, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    const p1, 0x3e0f5c29    # 0.14f

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {p1, v1, v0}, LAnyMaterial;->mix(FFF)F

    move-result p1

    mul-float v6, p1, p2

    const p1, 0x3f0ccccd    # 0.55f

    mul-float v7, p2, p1

    const p1, 0x3e3851ec    # 0.18f

    invoke-static {v1, p1, v0}, LAnyMaterial;->mix(FFF)F

    move-result p1

    mul-float v8, p1, p2

    const/high16 p1, 0x3f000000    # 0.5f

    mul-float v9, p2, p1

    const-string v5, "edge"

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;FFFF)V

    iget-object p1, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    const-string p2, "vis"

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RuntimeShader;->setFloatUniform(Ljava/lang/String;F)V

    iget-object p1, p0, LAnyMaterial$Lens;->node:Landroid/graphics/RenderNode;

    iget-object p2, p0, LAnyMaterial$Lens;->shader:Landroid/graphics/RuntimeShader;

    const-string p3, "content"

    invoke-static {p2, p3}, Landroid/graphics/RenderEffect;->createRuntimeShaderEffect(Landroid/graphics/RuntimeShader;Ljava/lang/String;)Landroid/graphics/RenderEffect;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/RenderNode;->setRenderEffect(Landroid/graphics/RenderEffect;)Z

    return-void
.end method
