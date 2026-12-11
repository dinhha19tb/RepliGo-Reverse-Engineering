.class Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxCalRGBColorSpace.java"


# instance fields
.field private blackX:D

.field private blackY:D

.field private blackZ:D

.field private gammaB:D

.field private gammaG:D

.field private gammaR:D

.field private mat:[D

.field private whiteX:D

.field private whiteY:D

.field private whiteZ:D


# direct methods
.method constructor <init>()V
    .locals 6

    .prologue
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide/16 v2, 0x0

    .line 32
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 30
    const/16 v0, 0x9

    new-array v0, v0, [D

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    .line 33
    iput-wide v4, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteZ:D

    iput-wide v4, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteY:D

    iput-wide v4, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteX:D

    .line 34
    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackZ:D

    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackY:D

    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackX:D

    .line 35
    iput-wide v4, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaB:D

    iput-wide v4, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaG:D

    iput-wide v4, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaR:D

    .line 36
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x0

    aput-wide v4, v0, v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x1

    aput-wide v2, v0, v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x2

    aput-wide v2, v0, v1

    .line 37
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x3

    aput-wide v2, v0, v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x4

    aput-wide v4, v0, v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x5

    aput-wide v2, v0, v1

    .line 38
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x6

    aput-wide v2, v0, v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/4 v1, 0x7

    aput-wide v2, v0, v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    const/16 v1, 0x8

    aput-wide v4, v0, v1

    .line 39
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 13
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    const/16 v12, 0x9

    const/4 v11, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 50
    invoke-virtual {p0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v6, v3, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v6, :cond_1

    .line 51
    const/4 v6, -0x1

    const-string v7, "Bad CalRGB color space"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 52
    const/4 v1, 0x0

    .line 103
    .end local v3    # "obj1":Ljava/lang/Object;
    :cond_0
    return-object v1

    .line 54
    .restart local v3    # "obj1":Ljava/lang/Object;
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;-><init>()V

    .local v1, "cs":Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;
    move-object v6, v3

    .line 55
    check-cast v6, Lcom/cerience/reader/pdf/PDFDict;

    const-string v7, "/WhitePoint"

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj2":Ljava/lang/Object;
    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_4

    move-object v6, v4

    .line 56
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    if-ne v6, v11, :cond_4

    move-object v0, v4

    .line 57
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 58
    .local v0, "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .local v5, "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_2

    .line 59
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteX:D

    .line 61
    :cond_2
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_3

    .line 62
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteY:D

    .line 64
    :cond_3
    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_4

    .line 65
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteZ:D

    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_4
    move-object v6, v3

    .line 68
    check-cast v6, Lcom/cerience/reader/pdf/PDFDict;

    const-string v7, "/BlackPoint"

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_7

    move-object v6, v4

    .line 69
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    if-ne v6, v11, :cond_7

    move-object v0, v4

    .line 70
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 71
    .restart local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_5

    .line 72
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackX:D

    .line 74
    :cond_5
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_6

    .line 75
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackY:D

    .line 77
    :cond_6
    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_7

    .line 78
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackZ:D

    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_7
    move-object v6, v3

    .line 81
    check-cast v6, Lcom/cerience/reader/pdf/PDFDict;

    const-string v7, "/Gamma"

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_a

    move-object v6, v4

    .line 82
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    if-ne v6, v11, :cond_a

    move-object v0, v4

    .line 83
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 84
    .restart local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_8

    .line 85
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaR:D

    .line 87
    :cond_8
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_9

    .line 88
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaG:D

    .line 90
    :cond_9
    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_a

    .line 91
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaB:D

    .line 94
    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_a
    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    .end local v3    # "obj1":Ljava/lang/Object;
    const-string v6, "/Matrix"

    invoke-virtual {v3, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_0

    move-object v6, v4

    .line 95
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    if-ne v6, v12, :cond_0

    move-object v0, v4

    .line 96
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 97
    .restart local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v12, :cond_0

    .line 98
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "obj3":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_b

    .line 99
    iget-object v6, v1, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj3":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    aput-wide v7, v6, v2

    .line 97
    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 208
    new-instance v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;-><init>()V

    .line 210
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteX:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteX:D

    .line 211
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteY:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteY:D

    .line 212
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteZ:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteZ:D

    .line 214
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackX:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackX:D

    .line 215
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackY:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackY:D

    .line 216
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackZ:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackZ:D

    .line 218
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaR:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaR:D

    .line 219
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaG:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaG:D

    .line 220
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaB:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaB:D

    .line 222
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    .line 224
    return-object v0
.end method

.method getBlackX()D
    .locals 2

    .prologue
    .line 177
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackX:D

    return-wide v0
.end method

.method getBlackY()D
    .locals 2

    .prologue
    .line 181
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackY:D

    return-wide v0
.end method

.method getBlackZ()D
    .locals 2

    .prologue
    .line 185
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->blackZ:D

    return-wide v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 8
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/high16 v6, 0x10000

    .line 137
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    sub-int v4, v6, v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v0

    .line 138
    .local v0, "c":I
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    sub-int v4, v6, v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v2

    .line 139
    .local v2, "m":I
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    sub-int v4, v6, v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v3

    .line 140
    .local v3, "y":I
    move v1, v0

    .line 141
    .local v1, "k":I
    if-ge v2, v1, :cond_0

    .line 142
    move v1, v2

    .line 144
    :cond_0
    if-ge v3, v1, :cond_1

    .line 145
    move v1, v3

    .line 147
    :cond_1
    new-instance v4, Lcom/cerience/reader/pdf/GfxCMYK;

    sub-int v5, v0, v1

    sub-int v6, v2, v1

    sub-int v7, v3, v1

    invoke-direct {v4, v5, v6, v7, v1}, Lcom/cerience/reader/pdf/GfxCMYK;-><init>(IIII)V

    return-object v4
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 161
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    return-object v0
.end method

.method getGammaB()D
    .locals 2

    .prologue
    .line 197
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaB:D

    return-wide v0
.end method

.method getGammaG()D
    .locals 2

    .prologue
    .line 193
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaG:D

    return-wide v0
.end method

.method getGammaR()D
    .locals 2

    .prologue
    .line 189
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->gammaR:D

    return-wide v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 6
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 117
    const-wide v0, 0x3fd322d0e5604189L    # 0.299

    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    int-to-double v2, v2

    mul-double/2addr v0, v2

    .line 118
    const-wide v2, 0x3fe2c8b439581062L    # 0.587

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 119
    const-wide v2, 0x3fbd2f1a9fbe76c9L    # 0.114

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int v0, v0

    .line 117
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v0

    return v0
.end method

.method getMatrix()[D
    .locals 1

    .prologue
    .line 201
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->mat:[D

    return-object v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 110
    const/4 v0, 0x3

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 154
    const/4 v0, 0x3

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 5
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 126
    new-instance v0, Lcom/cerience/reader/pdf/GfxRGB;

    iget-object v1, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v1

    .line 127
    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v2

    .line 128
    iget-object v3, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->clip01(I)I

    move-result v3

    .line 126
    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v0
.end method

.method getWhiteX()D
    .locals 2

    .prologue
    .line 165
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteX:D

    return-wide v0
.end method

.method getWhiteY()D
    .locals 2

    .prologue
    .line 169
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteY:D

    return-wide v0
.end method

.method getWhiteZ()D
    .locals 2

    .prologue
    .line 173
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->whiteZ:D

    return-wide v0
.end method
