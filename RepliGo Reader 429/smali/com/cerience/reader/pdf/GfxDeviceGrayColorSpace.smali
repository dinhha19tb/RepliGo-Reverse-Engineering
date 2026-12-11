.class Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxDeviceGrayColorSpace.java"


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
    .line 70
    new-instance v0, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    .line 72
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;
    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 4
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v3, 0x0

    .line 49
    new-instance v0, Lcom/cerience/reader/pdf/GfxCMYK;

    const/high16 v1, 0x10000

    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v2, v2, v3

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;->clip01(I)I

    move-result v1

    invoke-direct {v0, v3, v3, v3, v1}, Lcom/cerience/reader/pdf/GfxCMYK;-><init>(IIII)V

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 63
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 2
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 32
    iget-object v0, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;->clip01(I)I

    move-result v0

    return v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x0

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 56
    const/4 v0, 0x1

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 3
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 41
    iget-object v1, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;->clip01(I)I

    move-result v0

    .line 42
    .local v0, "x":I
    new-instance v1, Lcom/cerience/reader/pdf/GfxRGB;

    invoke-direct {v1, v0, v0, v0}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v1
.end method
