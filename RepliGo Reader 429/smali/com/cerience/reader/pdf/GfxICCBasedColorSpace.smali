.class Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxICCBasedColorSpace.java"


# instance fields
.field private alt:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private iccProfileStream:Lcom/cerience/reader/pdf/PDFRef;

.field private nComps:I

.field private rangeMax:[D

.field private rangeMin:[D


# direct methods
.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x4

    .line 186
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 28
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    .line 31
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    .line 186
    return-void
.end method

.method constructor <init>(ILcom/cerience/reader/pdf/GfxColorSpace;Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 10
    .param p1, "nCompsA"    # I
    .param p2, "altA"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p3, "iccProfileStreamA"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    const/4 v1, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 36
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 28
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    .line 31
    new-array v0, v1, [D

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    .line 38
    iput p1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->nComps:I

    .line 39
    iput-object p2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 40
    iput-object p3, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->iccProfileStream:Lcom/cerience/reader/pdf/PDFRef;

    .line 41
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    const-wide/16 v4, 0x0

    aput-wide v4, v3, v9

    aput-wide v4, v2, v8

    aput-wide v4, v1, v7

    aput-wide v4, v0, v6

    .line 42
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    aput-wide v4, v3, v9

    aput-wide v4, v2, v8

    aput-wide v4, v1, v7

    aput-wide v4, v0, v6

    .line 43
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 14
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    const/16 v13, 0x20

    const/4 v12, 0x1

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v11, -0x1

    .line 58
    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v7

    .local v7, "obj1":Ljava/lang/Object;
    instance-of v9, v7, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v9, :cond_1

    move-object v5, v7

    .line 59
    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    .line 63
    .local v5, "iccProfileStreamA":Lcom/cerience/reader/pdf/PDFRef;
    :goto_0
    invoke-virtual {p0, v12}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v9, v7, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v9, :cond_2

    .line 64
    const-string v9, "Bad ICCBased color space (stream)"

    invoke-static {v11, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 108
    .end local v7    # "obj1":Ljava/lang/Object;
    :cond_0
    :goto_1
    return-object v2

    .line 61
    .end local v5    # "iccProfileStreamA":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v7    # "obj1":Ljava/lang/Object;
    :cond_1
    new-instance v5, Lcom/cerience/reader/pdf/PDFRef;

    invoke-direct {v5, v10, v10}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    .restart local v5    # "iccProfileStreamA":Lcom/cerience/reader/pdf/PDFRef;
    goto :goto_0

    .line 67
    :cond_2
    check-cast v7, Lcom/cerience/reader/pdf/PDFStream;

    .end local v7    # "obj1":Ljava/lang/Object;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    .line 68
    .local v3, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v9, "/N"

    invoke-virtual {v3, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .local v8, "obj2":Ljava/lang/Object;
    instance-of v9, v8, Ljava/lang/Integer;

    if-nez v9, :cond_3

    .line 69
    const-string v9, "Bad ICCBased color space (N)"

    invoke-static {v11, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 72
    :cond_3
    check-cast v8, Ljava/lang/Integer;

    .end local v8    # "obj2":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 73
    .local v6, "nCompsA":I
    if-le v6, v13, :cond_4

    .line 74
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "ICCBased color space with too many ("

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " > "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") components"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 74
    invoke-static {v11, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 76
    const/16 v6, 0x20

    .line 78
    :cond_4
    const-string v9, "/Alternate"

    invoke-virtual {v3, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .restart local v8    # "obj2":Ljava/lang/Object;
    if-eqz v8, :cond_5

    .line 79
    invoke-static {v8}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .local v1, "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    if-nez v1, :cond_6

    .line 80
    .end local v1    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_5
    packed-switch v6, :pswitch_data_0

    .line 91
    :pswitch_0
    const-string v9, "Bad ICCBased color space - invalid N"

    invoke-static {v11, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 82
    :pswitch_1
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    .line 95
    .restart local v1    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_6
    :goto_2
    new-instance v2, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;

    invoke-direct {v2, v6, v1, v5}, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;-><init>(ILcom/cerience/reader/pdf/GfxColorSpace;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 96
    .local v2, "cs":Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;
    const-string v9, "/Range"

    invoke-virtual {v3, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v9, :cond_0

    move-object v9, v8

    .line 97
    check-cast v9, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v9

    mul-int/lit8 v10, v6, 0x2

    if-ne v9, v10, :cond_0

    move-object v0, v8

    .line 98
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 99
    .local v0, "a2":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    if-ge v4, v6, :cond_0

    .line 100
    mul-int/lit8 v9, v4, 0x2

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Ljava/lang/Number;

    if-eqz v9, :cond_7

    .line 101
    iget-object v9, v2, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    check-cast v8, Ljava/lang/Number;

    .end local v8    # "obj2":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v10

    aput-wide v10, v9, v4

    .line 103
    :cond_7
    mul-int/lit8 v9, v4, 0x2

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .restart local v8    # "obj2":Ljava/lang/Object;
    instance-of v9, v8, Ljava/lang/Number;

    if-eqz v9, :cond_8

    .line 104
    iget-object v10, v2, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    aput-wide v11, v10, v4

    .line 99
    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 85
    .end local v0    # "a2":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v2    # "cs":Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;
    .end local v4    # "i":I
    :pswitch_2
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    .line 86
    .restart local v1    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_2

    .line 88
    .end local v1    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    :pswitch_3
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    .line 89
    .restart local v1    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_2

    .line 80
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 192
    new-instance v0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;-><init>()V

    .line 194
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;
    iget v1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->nComps:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->nComps:I

    .line 195
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 196
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    .line 197
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    invoke-virtual {v1}, [D->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    .line 198
    new-instance v1, Lcom/cerience/reader/pdf/PDFRef;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->iccProfileStream:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->iccProfileStream:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->iccProfileStream:Lcom/cerience/reader/pdf/PDFRef;

    .line 200
    return-object v0
.end method

.method getAlt()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 180
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 1
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 136
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v0

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 7

    .prologue
    const-wide/16 v5, 0x0

    .line 150
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 153
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->nComps:I

    if-lt v1, v2, :cond_0

    .line 160
    return-object v0

    .line 154
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    aget-wide v2, v2, v1

    cmpl-double v2, v2, v5

    if-lez v2, :cond_2

    .line 155
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMin:[D

    aget-wide v3, v3, v1

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 153
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 156
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    aget-wide v2, v2, v1

    cmpg-double v2, v2, v5

    if-gez v2, :cond_1

    .line 157
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->rangeMax:[D

    aget-wide v3, v3, v1

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    goto :goto_1
.end method

.method getDefaultDecodeLow(I)[D
    .locals 1
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 168
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeLow(I)[D

    move-result-object v0

    return-object v0
.end method

.method getDefaultDecodeRange(I)[D
    .locals 1
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 176
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeRange(I)[D

    move-result-object v0

    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 1
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 122
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v0

    return v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 115
    const/4 v0, 0x6

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 143
    iget v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->nComps:I

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 1
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 129
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v0

    return-object v0
.end method
