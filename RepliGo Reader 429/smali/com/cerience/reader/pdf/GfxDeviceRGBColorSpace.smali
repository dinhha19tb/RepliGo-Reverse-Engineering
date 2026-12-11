.class Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxDeviceRGBColorSpace.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 19
    return-void
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 83
    new-instance v0, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    .line 85
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;
    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 8
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/high16 v6, 0x10000

    .line 52
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    sub-int v4, v6, v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v0

    .line 53
    .local v0, "c":I
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    sub-int v4, v6, v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v2

    .line 54
    .local v2, "m":I
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    sub-int v4, v6, v4

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v3

    .line 55
    .local v3, "y":I
    move v1, v0

    .line 56
    .local v1, "k":I
    if-ge v2, v1, :cond_0

    .line 57
    move v1, v2

    .line 59
    :cond_0
    if-ge v3, v1, :cond_1

    .line 60
    move v1, v3

    .line 62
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
    .line 76
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 6
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 32
    const-wide v0, 0x3fd3333333333333L    # 0.3

    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    int-to-double v2, v2

    mul-double/2addr v0, v2

    .line 33
    const-wide v2, 0x3fe2e147ae147ae1L    # 0.59

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    .line 34
    const-wide v2, 0x3fbc28f5c28f5c29L    # 0.11

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int v0, v0

    .line 32
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v0

    return v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x2

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 69
    const/4 v0, 0x3

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 5
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 41
    new-instance v0, Lcom/cerience/reader/pdf/GfxRGB;

    iget-object v1, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v1

    .line 42
    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v2

    .line 43
    iget-object v3, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;->clip01(I)I

    move-result v3

    .line 41
    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v0
.end method
