.class Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxIndexedColorSpace.java"


# instance fields
.field private base:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private indexHigh:I

.field private lookup:[B


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 205
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/GfxColorSpace;I)V
    .locals 2
    .param p1, "baseA"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p2, "indexHighA"    # I

    .prologue
    .line 29
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 31
    iput p2, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    .line 32
    iget v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    .line 33
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 15
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    .line 48
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v12

    const/4 v13, 0x4

    if-eq v12, v13, :cond_1

    .line 49
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 50
    const/4 v1, 0x0

    .line 103
    :cond_0
    :goto_0
    return-object v1

    .line 52
    :cond_1
    const/4 v12, 0x1

    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    .local v0, "baseA":Lcom/cerience/reader/pdf/GfxColorSpace;
    if-nez v0, :cond_2

    .line 53
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space (base color space)"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 54
    const/4 v1, 0x0

    goto :goto_0

    .line 56
    :cond_2
    const/4 v12, 0x2

    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .local v8, "obj1":Ljava/lang/Object;
    instance-of v12, v8, Ljava/lang/Integer;

    if-nez v12, :cond_3

    .line 57
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space (hival)"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 58
    const/4 v1, 0x0

    goto :goto_0

    .line 60
    :cond_3
    check-cast v8, Ljava/lang/Integer;

    .end local v8    # "obj1":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 61
    .local v3, "indexHighA":I
    if-ltz v3, :cond_4

    const/16 v12, 0xff

    if-le v3, v12, :cond_5

    .line 66
    :cond_4
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space (invalid indexHigh value)"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 67
    const/4 v1, 0x0

    goto :goto_0

    .line 69
    :cond_5
    new-instance v1, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    invoke-direct {v1, v0, v3}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;-><init>(Lcom/cerience/reader/pdf/GfxColorSpace;I)V

    .line 70
    .local v1, "cs":Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
    const/4 v12, 0x3

    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .line 71
    .restart local v8    # "obj1":Ljava/lang/Object;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v7

    .line 72
    .local v7, "n":I
    instance-of v12, v8, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v12, :cond_9

    move-object v10, v8

    .line 73
    check-cast v10, Lcom/cerience/reader/pdf/PDFStream;

    .line 74
    .local v10, "stream":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 75
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-le v2, v3, :cond_6

    .line 85
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto :goto_0

    .line 76
    :cond_6
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_2
    if-lt v4, v7, :cond_7

    .line 75
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 77
    :cond_7
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v11

    .local v11, "x":I
    const/4 v12, -0x1

    if-ne v11, v12, :cond_8

    .line 78
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space (lookup table stream too short)"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 80
    const/4 v1, 0x0

    goto :goto_0

    .line 82
    :cond_8
    iget-object v12, v1, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    mul-int v13, v2, v7

    add-int/2addr v13, v4

    int-to-byte v14, v11

    aput-byte v14, v12, v13

    .line 76
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 86
    .end local v2    # "i":I
    .end local v4    # "j":I
    .end local v10    # "stream":Lcom/cerience/reader/pdf/PDFStream;
    .end local v11    # "x":I
    :cond_9
    instance-of v12, v8, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v12, :cond_c

    .line 87
    check-cast v8, Lcom/cerience/reader/pdf/PDFString;

    .end local v8    # "obj1":Ljava/lang/Object;
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v9

    .line 88
    .local v9, "s":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    add-int/lit8 v13, v3, 0x1

    mul-int/2addr v13, v7

    if-ge v12, v13, :cond_a

    .line 89
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space (lookup table string too short)"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 91
    const/4 v1, 0x0

    goto/16 :goto_0

    .line 93
    :cond_a
    const/4 v5, 0x0

    .line 94
    .local v5, "k":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_3
    if-gt v2, v3, :cond_0

    .line 95
    const/4 v4, 0x0

    .restart local v4    # "j":I
    move v6, v5

    .end local v5    # "k":I
    .local v6, "k":I
    :goto_4
    if-lt v4, v7, :cond_b

    .line 94
    add-int/lit8 v2, v2, 0x1

    move v5, v6

    .end local v6    # "k":I
    .restart local v5    # "k":I
    goto :goto_3

    .line 96
    .end local v5    # "k":I
    .restart local v6    # "k":I
    :cond_b
    iget-object v12, v1, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    mul-int v13, v2, v7

    add-int/2addr v13, v4

    add-int/lit8 v5, v6, 0x1

    .end local v6    # "k":I
    .restart local v5    # "k":I
    invoke-virtual {v9, v6}, Ljava/lang/String;->charAt(I)C

    move-result v14

    int-to-byte v14, v14

    aput-byte v14, v12, v13

    .line 95
    add-int/lit8 v4, v4, 0x1

    move v6, v5

    .end local v5    # "k":I
    .restart local v6    # "k":I
    goto :goto_4

    .line 100
    .end local v2    # "i":I
    .end local v4    # "j":I
    .end local v6    # "k":I
    .end local v9    # "s":Ljava/lang/String;
    .restart local v8    # "obj1":Ljava/lang/Object;
    :cond_c
    const/4 v12, -0x1

    const-string v13, "Bad Indexed color space (lookup table)"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 101
    const/4 v1, 0x0

    goto/16 :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 211
    new-instance v0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;-><init>()V

    .line 213
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 214
    iget v1, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    .line 215
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    .line 217
    return-object v0
.end method

.method getBase()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 191
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 2
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 149
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->mapColorToBase(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v0

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 163
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    return-object v0
.end method

.method getDefaultDecodeLow(I)[D
    .locals 4
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 173
    const/4 v1, 0x1

    new-array v0, v1, [D

    .line 174
    .local v0, "a":[D
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    .line 175
    return-object v0
.end method

.method getDefaultDecodeRange(I)[D
    .locals 4
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 185
    const/4 v1, 0x1

    new-array v0, v1, [D

    .line 186
    .local v0, "a":[D
    const/4 v1, 0x0

    int-to-double v2, p1

    aput-wide v2, v0, v1

    .line 187
    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 2
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 135
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->mapColorToBase(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v0

    return v0
.end method

.method getIndexHigh()I
    .locals 1

    .prologue
    .line 195
    iget v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    return v0
.end method

.method getLookup()[B
    .locals 1

    .prologue
    .line 199
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    return-object v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 110
    const/4 v0, 0x7

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 156
    const/4 v0, 0x1

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 2
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 142
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->mapColorToBase(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v0

    return-object v0
.end method

.method mapColorToBase(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxColor;
    .locals 13
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 119
    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    .line 120
    .local v4, "n":I
    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget v7, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeLow(I)[D

    move-result-object v3

    .line 121
    .local v3, "low":[D
    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->base:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget v7, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->indexHigh:I

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeRange(I)[D

    move-result-object v5

    .line 122
    .local v5, "range":[D
    iget-object v6, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v7, 0x0

    aget v6, v6, v7

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v6

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    double-to-int v6, v6

    mul-int v2, v6, v4

    .line 123
    .local v2, "idx":I
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 124
    .local v0, "baseColor":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v4, :cond_0

    .line 128
    return-object v0

    .line 125
    :cond_0
    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v7, v3, v1

    .line 126
    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->lookup:[B

    add-int v10, v2, v1

    aget-byte v9, v9, v10

    int-to-double v9, v9

    const-wide v11, 0x406fe00000000000L    # 255.0

    div-double/2addr v9, v11

    aget-wide v11, v5, v1

    mul-double/2addr v9, v11

    add-double/2addr v7, v9

    .line 125
    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v6, v1

    .line 124
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
