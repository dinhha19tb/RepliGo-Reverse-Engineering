.class Lcom/cerience/reader/pdf/GfxSeparationColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxSeparationColorSpace.java"


# instance fields
.field private alt:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private func:Lcom/cerience/reader/pdf/Function;

.field private name:Ljava/lang/String;

.field private nonMarking:Z


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 164
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/cerience/reader/pdf/GfxColorSpace;Lcom/cerience/reader/pdf/Function;)V
    .locals 2
    .param p1, "nameA"    # Ljava/lang/String;
    .param p2, "altA"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p3, "funcA"    # Lcom/cerience/reader/pdf/Function;

    .prologue
    .line 29
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->name:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 33
    iput-object p3, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    .line 34
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->name:Ljava/lang/String;

    const-string v1, "None"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->nonMarking:Z

    .line 35
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 9
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    const/4 v8, 0x1

    const/4 v7, -0x1

    const/4 v5, 0x0

    .line 47
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    const/4 v6, 0x4

    if-eq v4, v6, :cond_0

    .line 48
    const-string v4, "Bad Separation color space"

    invoke-static {v7, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v4, v5

    .line 64
    :goto_0
    return-object v4

    .line 51
    :cond_0
    invoke-virtual {p0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj1":Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_1

    move-object v4, v3

    .line 52
    check-cast v4, Ljava/lang/String;

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 53
    :cond_1
    const-string v4, "Bad Separation color space (name)"

    invoke-static {v7, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v4, v5

    .line 54
    goto :goto_0

    .line 56
    :cond_2
    check-cast v3, Ljava/lang/String;

    .end local v3    # "obj1":Ljava/lang/Object;
    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "nameA":Ljava/lang/String;
    const/4 v4, 0x2

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    .local v0, "altA":Lcom/cerience/reader/pdf/GfxColorSpace;
    if-nez v0, :cond_3

    .line 58
    const-string v4, "Bad Separation color space (alternate color space)"

    invoke-static {v7, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v4, v5

    .line 59
    goto :goto_0

    .line 61
    :cond_3
    const/4 v4, 0x3

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v1

    .local v1, "funcA":Lcom/cerience/reader/pdf/Function;
    if-nez v1, :cond_4

    move-object v4, v5

    .line 62
    goto :goto_0

    .line 64
    :cond_4
    new-instance v4, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;

    invoke-direct {v4, v2, v0, v1}, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;-><init>(Ljava/lang/String;Lcom/cerience/reader/pdf/GfxColorSpace;Lcom/cerience/reader/pdf/Function;)V

    goto :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 170
    new-instance v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;-><init>()V

    .line 172
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxSeparationColorSpace;
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->name:Ljava/lang/String;

    .line 173
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 174
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/Function;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    .line 175
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->nonMarking:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->nonMarking:Z

    .line 177
    return-object v0
.end method

.method getAlt()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 154
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v6, 0x0

    .line 114
    const/4 v4, 0x1

    new-array v3, v4, [D

    .line 115
    .local v3, "x":[D
    const/16 v4, 0x20

    new-array v0, v4, [D

    .line 119
    .local v0, "c":[D
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v6

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    aput-wide v4, v3, v6

    .line 120
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v4, v3, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 121
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 122
    .local v1, "color2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    if-lt v2, v4, :cond_0

    .line 125
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v4

    return-object v4

    .line 123
    :cond_0
    iget-object v4, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v0, v2

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v2

    .line 122
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 4

    .prologue
    .line 139
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 141
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x0

    const/high16 v3, 0x10000

    aput v3, v1, v2

    .line 142
    return-object v0
.end method

.method getFunc()Lcom/cerience/reader/pdf/Function;
    .locals 1

    .prologue
    .line 158
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v6, 0x0

    .line 78
    const/4 v4, 0x1

    new-array v3, v4, [D

    .line 79
    .local v3, "x":[D
    const/16 v4, 0x20

    new-array v0, v4, [D

    .line 83
    .local v0, "c":[D
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v6

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    aput-wide v4, v3, v6

    .line 84
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v4, v3, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 85
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 86
    .local v1, "color2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    if-lt v2, v4, :cond_0

    .line 89
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v4

    return v4

    .line 87
    :cond_0
    iget-object v4, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v0, v2

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v2

    .line 86
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 71
    const/16 v0, 0x8

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 132
    const/4 v0, 0x1

    return v0
.end method

.method getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 150
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->name:Ljava/lang/String;

    return-object v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 7
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v6, 0x0

    .line 96
    const/4 v4, 0x1

    new-array v3, v4, [D

    .line 97
    .local v3, "x":[D
    const/16 v4, 0x20

    new-array v0, v4, [D

    .line 101
    .local v0, "c":[D
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v6

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    aput-wide v4, v3, v6

    .line 102
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->func:Lcom/cerience/reader/pdf/Function;

    invoke-virtual {v4, v3, v0}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 103
    new-instance v1, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 104
    .local v1, "color2":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v4

    if-lt v2, v4, :cond_0

    .line 107
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->alt:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v4

    return-object v4

    .line 105
    :cond_0
    iget-object v4, v1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-wide v5, v0, v2

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v5

    aput v5, v4, v2

    .line 104
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method isNonMarking()Z
    .locals 1

    .prologue
    .line 146
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->nonMarking:Z

    return v0
.end method
