.class Lcom/cerience/reader/pdf/GfxShadingBitBuf;
.super Ljava/lang/Object;
.source "GfxShadingBitBuf.java"


# instance fields
.field private bitBuf:I

.field private nBits:I

.field private str:Lcom/cerience/reader/pdf/PDFStream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 2
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v1, 0x0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 22
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 23
    iput v1, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    .line 24
    iput v1, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    .line 25
    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 29
    return-void
.end method

.method flushBits()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    .line 65
    iput v0, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    .line 66
    return-void
.end method

.method getBits(I)Ljava/lang/Long;
    .locals 8
    .param p1, "n"    # I

    .prologue
    const/16 v7, 0x8

    const/4 v4, 0x1

    const/4 v6, 0x0

    .line 34
    iget v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    if-lt v2, p1, :cond_1

    .line 35
    iget v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    sub-int/2addr v3, p1

    shr-int/2addr v2, v3

    shl-int v3, v4, p1

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v2, v3

    int-to-long v0, v2

    .line 36
    .local v0, "x":J
    iget v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    sub-int/2addr v2, p1

    iput v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    .line 60
    :cond_0
    new-instance v2, Ljava/lang/Long;

    const-wide v3, 0xffffffffL

    and-long/2addr v3, v0

    invoke-direct {v2, v3, v4}, Ljava/lang/Long;-><init>(J)V

    :goto_0
    return-object v2

    .line 38
    .end local v0    # "x":J
    :cond_1
    const-wide/16 v0, 0x0

    .line 39
    .restart local v0    # "x":J
    iget v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    if-lez v2, :cond_2

    .line 40
    iget v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    shl-int v3, v4, v3

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v2, v3

    int-to-long v0, v2

    .line 41
    iget v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    sub-int/2addr p1, v2

    .line 42
    iput v6, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    .line 44
    :cond_2
    :goto_1
    if-lez p1, :cond_0

    .line 45
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    .line 46
    iput v6, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    .line 47
    const/4 v2, 0x0

    goto :goto_0

    .line 49
    :cond_3
    if-lt p1, v7, :cond_4

    .line 50
    shl-long v2, v0, v7

    iget v4, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    int-to-long v4, v4

    or-long v0, v2, v4

    .line 51
    add-int/lit8 p1, p1, -0x8

    .line 52
    goto :goto_1

    .line 53
    :cond_4
    shl-long v2, v0, p1

    iget v4, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->bitBuf:I

    rsub-int/lit8 v5, p1, 0x8

    shr-int/2addr v4, v5

    int-to-long v4, v4

    or-long v0, v2, v4

    .line 54
    rsub-int/lit8 v2, p1, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/GfxShadingBitBuf;->nBits:I

    .line 55
    const/4 p1, 0x0

    goto :goto_1
.end method
