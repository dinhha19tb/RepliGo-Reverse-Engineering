.class Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxDeviceNColorSpace.java"


# instance fields
.field private alt:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private func:Lcom/cerience/reader/pdf/Function;

.field nComps:I

.field names:[Ljava/lang/String;

.field private nonMarking:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 200
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    return-void
.end method

.method constructor <init>(I[Ljava/lang/String;Lcom/cerience/reader/pdf/GfxColorSpace;Lcom/cerience/reader/pdf/Function;Z)V
    .locals 0
    .param p1, "nCompsA"    # I
    .param p2, "namesA"    # [Ljava/lang/String;
    .param p3, "altA"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p4, "funcA"    # Lcom/cerience/reader/pdf/Function;
    .param p5, "nonMarkingA"    # Z

    .prologue
    .line 32
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 34
    iput p1, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    .line 35
    iput-object p2, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->names:[Ljava/lang/String;

    .line 36
    iput-object p3, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 37
    iput-object p4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    .line 38
    iput-boolean p5, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nonMarking:Z

    .line 39
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 15
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    const/16 v14, 0x20

    const/4 v13, 0x1

    const/4 v0, 0x0

    const/4 v12, -0x1

    .line 55
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v10

    const/4 v11, 0x4

    if-eq v10, v11, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v10

    const/4 v11, 0x5

    if-eq v10, v11, :cond_1

    .line 56
    const-string v10, "Bad DeviceN color space"

    invoke-static {v12, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 91
    :cond_0
    :goto_0
    return-object v0

    .line 59
    :cond_1
    invoke-virtual {p0, v13}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .local v8, "obj1":Ljava/lang/Object;
    instance-of v10, v8, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v10, :cond_2

    .line 60
    const-string v10, "Bad DeviceN color space (names)"

    invoke-static {v12, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v6, v8

    .line 63
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    .line 64
    .local v6, "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v1

    .line 65
    .local v1, "nCompsA":I
    if-le v1, v14, :cond_3

    .line 66
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "DeviceN color space with too many ("

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " > "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ") components"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 66
    invoke-static {v12, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 68
    const/16 v1, 0x20

    .line 70
    :cond_3
    new-array v2, v1, [Ljava/lang/String;

    .line 71
    .local v2, "namesA":[Ljava/lang/String;
    const/4 v5, 0x1

    .line 72
    .local v5, "nonMarkingA":Z
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    if-lt v7, v1, :cond_4

    .line 83
    const/4 v10, 0x2

    invoke-virtual {p0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    .local v3, "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    if-nez v3, :cond_8

    .line 84
    const-string v10, "Bad DeviceN color space (alternate color space)"

    invoke-static {v12, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 73
    .end local v3    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_4
    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    .local v9, "obj2":Ljava/lang/Object;
    instance-of v10, v9, Ljava/lang/String;

    if-eqz v10, :cond_5

    move-object v10, v9

    .line 74
    check-cast v10, Ljava/lang/String;

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    .line 75
    :cond_5
    const-string v10, "Bad DeviceN color space (names)"

    invoke-static {v12, v10}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 78
    :cond_6
    check-cast v9, Ljava/lang/String;

    .end local v9    # "obj2":Ljava/lang/Object;
    invoke-virtual {v9, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v2, v7

    .line 79
    aget-object v10, v2, v7

    const-string v11, "None"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 80
    const/4 v5, 0x0

    .line 72
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 87
    .restart local v3    # "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_8
    const/4 v10, 0x3

    invoke-virtual {p0, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v4

    .local v4, "funcA":Lcom/cerience/reader/pdf/Function;
    if-eqz v4, :cond_0

    .line 90
    new-instance v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;-><init>(I[Ljava/lang/String;Lcom/cerience/reader/pdf/GfxColorSpace;Lcom/cerience/reader/pdf/Function;Z)V

    .line 91
    .local v0, "cs":Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;
    goto/16 :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 206
    new-instance v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;-><init>()V

    .line 208
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;
    iget v1, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    .line 209
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->names:[Ljava/lang/String;

    invoke-virtual {v1}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->names:[Ljava/lang/String;

    .line 210
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 211
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/Function;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    .line 212
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nonMarking:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nonMarking:Z

    .line 214
    return-object v0
.end method

.method getAlt()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/16 v4, 0x20

    .line 145
    new-array v3, v4, [D

    .line 146
    .local v3, "x":[D
    new-array v0, v4, [D

    .line 150
    .local v0, "c":[D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    if-lt v2, v4, :cond_0

    .line 153
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v4, v3, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 154
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 155
    .local v1, "color2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    :goto_1
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 158
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v4

    return-object v4

    .line 151
    .end local v1    # "color2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_0
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v2

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    aput-wide v4, v3, v2

    .line 150
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 156
    .restart local v1    # "color2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_1
    iget-object v4, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v0, v2

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v2

    .line 155
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method getColorantName(I)Ljava/lang/String;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 186
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->names:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 4

    .prologue
    .line 172
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 175
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    if-lt v1, v2, :cond_0

    .line 178
    return-object v0

    .line 176
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/high16 v3, 0x10000

    aput v3, v2, v1

    .line 175
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/16 v4, 0x20

    .line 105
    new-array v3, v4, [D

    .line 106
    .local v3, "x":[D
    new-array v0, v4, [D

    .line 110
    .local v0, "c":[D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    if-lt v2, v4, :cond_0

    .line 113
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v4, v3, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 114
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 115
    .local v1, "color2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    :goto_1
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 118
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v4

    return v4

    .line 111
    .end local v1    # "color2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_0
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v2

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    aput-wide v4, v3, v2

    .line 110
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 116
    .restart local v1    # "color2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_1
    iget-object v4, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v0, v2

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v2

    .line 115
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 98
    const/16 v0, 0x9

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 165
    iget v0, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/16 v4, 0x20

    .line 125
    new-array v3, v4, [D

    .line 126
    .local v3, "x":[D
    new-array v0, v4, [D

    .line 130
    .local v0, "c":[D
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nComps:I

    if-lt v2, v4, :cond_0

    .line 133
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v4, v3, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 134
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 135
    .local v1, "color2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    :goto_1
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 138
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v4

    return-object v4

    .line 131
    .end local v1    # "color2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_0
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v2

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    aput-wide v4, v3, v2

    .line 130
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 136
    .restart local v1    # "color2":Lcom/cerience/reader/pdf/GfxColor;
    :cond_1
    iget-object v4, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v0, v2

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v2

    .line 135
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method getTintTransformFunc()Lcom/cerience/reader/pdf/Function;
    .locals 1

    .prologue
    .line 194
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    return-object v0
.end method

.method isNonMarking()Z
    .locals 1

    .prologue
    .line 182
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->nonMarking:Z

    return v0
.end method
