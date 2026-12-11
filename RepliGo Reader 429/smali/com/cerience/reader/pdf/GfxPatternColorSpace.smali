.class Lcom/cerience/reader/pdf/GfxPatternColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxPatternColorSpace.java"


# instance fields
.field private under:Lcom/cerience/reader/pdf/GfxColorSpace;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 97
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/GfxColorSpace;)V
    .locals 0
    .param p1, "underA"    # Lcom/cerience/reader/pdf/GfxColorSpace;

    .prologue
    .line 21
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->under:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 23
    return-void
.end method

.method static parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 6
    .param p0, "arr"    # Lcom/cerience/reader/pdf/PDFArray;

    .prologue
    const/4 v0, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, -0x1

    .line 32
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-eq v2, v4, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-eq v2, v5, :cond_0

    .line 33
    const-string v2, "Bad Pattern color space"

    invoke-static {v3, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 44
    :goto_0
    return-object v0

    .line 36
    :cond_0
    const/4 v1, 0x0

    .line 37
    .local v1, "underA":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ne v2, v5, :cond_1

    .line 38
    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    if-nez v1, :cond_1

    .line 39
    const-string v2, "Bad Pattern color space (underlying color space)"

    invoke-static {v3, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 43
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;-><init>(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 44
    .local v0, "cs":Lcom/cerience/reader/pdf/GfxPatternColorSpace;
    goto :goto_0
.end method


# virtual methods
.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 103
    new-instance v0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;-><init>()V

    .line 105
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxPatternColorSpace;
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->under:Lcom/cerience/reader/pdf/GfxColorSpace;

    if-eqz v1, :cond_0

    .line 106
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->under:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->under:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 109
    :cond_0
    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 3
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v2, 0x0

    .line 72
    new-instance v0, Lcom/cerience/reader/pdf/GfxCMYK;

    const/4 v1, 0x1

    invoke-direct {v0, v2, v2, v2, v1}, Lcom/cerience/reader/pdf/GfxCMYK;-><init>(IIII)V

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 87
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 1
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 58
    const/4 v0, 0x0

    return v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 51
    const/16 v0, 0xa

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 2
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    const/4 v1, 0x0

    .line 65
    new-instance v0, Lcom/cerience/reader/pdf/GfxRGB;

    invoke-direct {v0, v1, v1, v1}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v0
.end method

.method getUnder()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->under:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method
