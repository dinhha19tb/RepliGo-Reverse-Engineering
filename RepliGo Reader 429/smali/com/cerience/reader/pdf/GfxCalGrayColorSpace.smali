.class Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxCalGrayColorSpace.java"


# instance fields
.field private blackX:D

.field private blackY:D

.field private blackZ:D

.field private gamma:D

.field private whiteX:D

.field private whiteY:D

.field private whiteZ:D


# direct methods
.method constructor <init>()V
    .locals 4

    .prologue
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 29
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 30
    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteZ:D

    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteY:D

    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteX:D

    .line 31
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackZ:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackY:D

    iput-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackX:D

    .line 32
    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->gamma:D

    .line 33
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 11
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 43
    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v5, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v5, :cond_1

    .line 44
    const/4 v5, -0x1

    const-string v6, "Bad CalGray color space"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 45
    const/4 v1, 0x0

    .line 77
    .end local v2    # "obj1":Ljava/lang/Object;
    :cond_0
    :goto_0
    return-object v1

    .line 47
    .restart local v2    # "obj1":Ljava/lang/Object;
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;-><init>()V

    .local v1, "cs":Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;
    move-object v5, v2

    .line 48
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    const-string v6, "/WhitePoint"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_4

    move-object v5, v3

    .line 49
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-ne v5, v10, :cond_4

    move-object v0, v3

    .line 50
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 51
    .local v0, "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_2

    .line 52
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteX:D

    .line 54
    :cond_2
    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_3

    .line 55
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteY:D

    .line 57
    :cond_3
    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_4

    .line 58
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteZ:D

    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_4
    move-object v5, v2

    .line 61
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    const-string v6, "/BlackPoint"

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_7

    move-object v5, v3

    .line 62
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-ne v5, v10, :cond_7

    move-object v0, v3

    .line 63
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 64
    .restart local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_5

    .line 65
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackX:D

    .line 67
    :cond_5
    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_6

    .line 68
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackY:D

    .line 70
    :cond_6
    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_7

    .line 71
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackZ:D

    .line 74
    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    :cond_7
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj1":Ljava/lang/Object;
    const-string v5, "/Gamma"

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v5, v3, Ljava/lang/Number;

    if-eqz v5, :cond_0

    .line 75
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    iput-wide v5, v1, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->gamma:D

    goto/16 :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 157
    new-instance v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;-><init>()V

    .line 159
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteX:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteX:D

    .line 160
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteY:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteY:D

    .line 161
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteZ:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteZ:D

    .line 163
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackX:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackX:D

    .line 164
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackY:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackY:D

    .line 165
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackZ:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackZ:D

    .line 167
    iget-wide v1, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->gamma:D

    iput-wide v1, v0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->gamma:D

    .line 169
    return-object v0
.end method

.method getBlackX()D
    .locals 2

    .prologue
    .line 138
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackX:D

    return-wide v0
.end method

.method getBlackY()D
    .locals 2

    .prologue
    .line 142
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackY:D

    return-wide v0
.end method

.method getBlackZ()D
    .locals 2

    .prologue
    .line 146
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->blackZ:D

    return-wide v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 4
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v3, 0x0

    .line 108
    new-instance v0, Lcom/cerience/reader/pdf/GfxCMYK;

    const/high16 v1, 0x10000

    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v2, v2, v3

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->clip01(I)I

    move-result v1

    invoke-direct {v0, v3, v3, v3, v1}, Lcom/cerience/reader/pdf/GfxCMYK;-><init>(IIII)V

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 122
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    return-object v0
.end method

.method getGamma()D
    .locals 2

    .prologue
    .line 150
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->gamma:D

    return-wide v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 2
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 91
    iget-object v0, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->clip01(I)I

    move-result v0

    return v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 84
    const/4 v0, 0x1

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 115
    const/4 v0, 0x1

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 3
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 100
    iget-object v1, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->clip01(I)I

    move-result v0

    .line 101
    .local v0, "x":I
    new-instance v1, Lcom/cerience/reader/pdf/GfxRGB;

    invoke-direct {v1, v0, v0, v0}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v1
.end method

.method getWhiteX()D
    .locals 2

    .prologue
    .line 126
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteX:D

    return-wide v0
.end method

.method getWhiteY()D
    .locals 2

    .prologue
    .line 130
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteY:D

    return-wide v0
.end method

.method getWhiteZ()D
    .locals 2

    .prologue
    .line 134
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->whiteZ:D

    return-wide v0
.end method
