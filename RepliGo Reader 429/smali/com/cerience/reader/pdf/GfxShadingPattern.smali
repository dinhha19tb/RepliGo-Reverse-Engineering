.class Lcom/cerience/reader/pdf/GfxShadingPattern;
.super Lcom/cerience/reader/pdf/GfxPattern;
.source "GfxShadingPattern.java"


# instance fields
.field private matrix:[F

.field private shading:Lcom/cerience/reader/pdf/GfxShading;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 76
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxPattern;-><init>()V

    .line 21
    const/4 v0, 0x6

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->matrix:[F

    .line 76
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/GfxShading;[F)V
    .locals 4
    .param p1, "shadingA"    # Lcom/cerience/reader/pdf/GfxShading;
    .param p2, "matrixA"    # [F

    .prologue
    const/4 v3, 0x6

    .line 55
    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/cerience/reader/pdf/GfxPattern;-><init>(I)V

    .line 21
    new-array v1, v3, [F

    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->matrix:[F

    .line 59
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->shading:Lcom/cerience/reader/pdf/GfxShading;

    .line 60
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v3, :cond_0

    .line 63
    return-void

    .line 61
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->matrix:[F

    aget v2, p2, v0

    aput v2, v1, v0

    .line 60
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static parse2(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxShadingPattern;
    .locals 11
    .param p0, "patObj"    # Ljava/lang/Object;

    .prologue
    const/4 v6, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v9, 0x6

    const/4 v8, 0x0

    .line 26
    new-array v2, v9, [F

    .line 30
    .local v2, "matrixA":[F
    instance-of v7, p0, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v7, :cond_1

    .line 51
    :cond_0
    :goto_0
    return-object v6

    :cond_1
    move-object v0, p0

    .line 33
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 35
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v7, "/Shading"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/cerience/reader/pdf/GfxShading;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxShading;

    move-result-object v5

    .local v5, "shadingA":Lcom/cerience/reader/pdf/GfxShading;
    if-eqz v5, :cond_0

    .line 39
    const/4 v6, 0x0

    aput v10, v2, v6

    const/4 v6, 0x1

    aput v8, v2, v6

    .line 40
    const/4 v6, 0x2

    aput v8, v2, v6

    const/4 v6, 0x3

    aput v10, v2, v6

    .line 41
    const/4 v6, 0x4

    aput v8, v2, v6

    const/4 v6, 0x5

    aput v8, v2, v6

    .line 42
    const-string v6, "/Matrix"

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v6, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_2

    move-object v6, v3

    .line 43
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    if-ne v6, v9, :cond_2

    .line 44
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v9, :cond_3

    .line 51
    .end local v1    # "i":I
    :cond_2
    new-instance v6, Lcom/cerience/reader/pdf/GfxShadingPattern;

    invoke-direct {v6, v5, v2}, Lcom/cerience/reader/pdf/GfxShadingPattern;-><init>(Lcom/cerience/reader/pdf/GfxShading;[F)V

    goto :goto_0

    .restart local v1    # "i":I
    :cond_3
    move-object v6, v3

    .line 45
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj2":Ljava/lang/Object;
    instance-of v6, v4, Ljava/lang/Number;

    if-eqz v6, :cond_4

    .line 46
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj2":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v6

    aput v6, v2, v1

    .line 44
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 82
    new-instance v0, Lcom/cerience/reader/pdf/GfxShadingPattern;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxShadingPattern;-><init>()V

    .line 83
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxShadingPattern;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/GfxPattern;->clone(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 85
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->shading:Lcom/cerience/reader/pdf/GfxShading;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxShading;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxShading;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxShadingPattern;->shading:Lcom/cerience/reader/pdf/GfxShading;

    .line 86
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->matrix:[F

    invoke-virtual {v1}, [F->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxShadingPattern;->matrix:[F

    .line 88
    return-object v0
.end method

.method getMatrix()[F
    .locals 1

    .prologue
    .line 70
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->matrix:[F

    return-object v0
.end method

.method getShading()Lcom/cerience/reader/pdf/GfxShading;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShadingPattern;->shading:Lcom/cerience/reader/pdf/GfxShading;

    return-object v0
.end method
