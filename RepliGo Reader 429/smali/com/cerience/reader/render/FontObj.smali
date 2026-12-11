.class public Lcom/cerience/reader/render/FontObj;
.super Ljava/lang/Object;
.source "FontObj.java"


# static fields
.field public static final FONTOBJ_BOLD:I = 0x1

.field public static final FONTOBJ_FILL:I = 0x10

.field public static final FONTOBJ_FILL_STROKE:I = 0x30

.field public static final FONTOBJ_FIXED:I = 0x8

.field public static final FONTOBJ_ITALIC:I = 0x2

.field public static final FONTOBJ_SERIF:I = 0x4

.field public static final FONTOBJ_STROKE:I = 0x20


# instance fields
.field public bUseSystemFont:Z

.field public baseTransform:[I

.field public color:I

.field public fontSize:I

.field public gfxFont:Lcom/cerience/reader/pdf/GfxFont;

.field public hashCode:I

.field public rotation:I

.field public strokeColor:I

.field public strokeWidth:F

.field public style:I


# direct methods
.method public constructor <init>(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;I)V
    .locals 2
    .param p1, "fontSizeA"    # I
    .param p2, "colorA"    # I
    .param p3, "bFilledA"    # Z
    .param p4, "bStrokedA"    # Z
    .param p5, "strokeColorA"    # I
    .param p6, "strokeWidthA"    # F
    .param p7, "AA"    # I
    .param p8, "BA"    # I
    .param p9, "CA"    # I
    .param p10, "DA"    # I
    .param p11, "rotationA"    # I
    .param p12, "gfxFontA"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p13, "hashCodeA"    # I

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x6

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    .line 44
    iput p1, p0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    .line 45
    iput p2, p0, Lcom/cerience/reader/render/FontObj;->color:I

    .line 46
    iput p5, p0, Lcom/cerience/reader/render/FontObj;->strokeColor:I

    .line 47
    iput p6, p0, Lcom/cerience/reader/render/FontObj;->strokeWidth:F

    .line 48
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v1, 0x0

    aput p7, v0, v1

    .line 49
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v1, 0x1

    aput p8, v0, v1

    .line 50
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v1, 0x2

    aput p9, v0, v1

    .line 51
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v1, 0x3

    aput p10, v0, v1

    .line 54
    iput p11, p0, Lcom/cerience/reader/render/FontObj;->rotation:I

    .line 55
    iput-object p12, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    .line 56
    iput p13, p0, Lcom/cerience/reader/render/FontObj;->hashCode:I

    .line 59
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->isBold()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    .line 62
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->isItalic()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    .line 66
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->isSerif()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 67
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    .line 69
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->isFixedWidth()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 70
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    .line 72
    :cond_3
    if-eqz p3, :cond_4

    .line 73
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    .line 75
    :cond_4
    if-eqz p4, :cond_5

    .line 76
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Lcom/cerience/reader/render/FontObj;->style:I

    .line 78
    :cond_5
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->getFontSrc()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    .line 79
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/render/FontObj;->bUseSystemFont:Z

    .line 81
    :cond_6
    return-void
.end method

.method public static makeHashCode(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;)I
    .locals 6
    .param p0, "fontSize"    # I
    .param p1, "color"    # I
    .param p2, "bFilled"    # Z
    .param p3, "bStroked"    # Z
    .param p4, "strokeColor"    # I
    .param p5, "strokeWidth"    # F
    .param p6, "A"    # I
    .param p7, "B"    # I
    .param p8, "C"    # I
    .param p9, "D"    # I
    .param p10, "rotation"    # I
    .param p11, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;

    .prologue
    .line 87
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    .line 88
    .local v2, "crcEngine":Ljava/util/zip/CRC32;
    const/16 v4, 0x20

    new-array v0, v4, [B

    .line 89
    .local v0, "buf":[B
    invoke-virtual/range {p11 .. p11}, Lcom/cerience/reader/pdf/GfxFont;->isBold()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    const/4 v5, 0x1

    aput-byte v5, v0, v4

    .line 90
    :cond_0
    invoke-virtual/range {p11 .. p11}, Lcom/cerience/reader/pdf/GfxFont;->isItalic()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x1

    const/4 v5, 0x1

    aput-byte v5, v0, v4

    .line 91
    :cond_1
    invoke-virtual/range {p11 .. p11}, Lcom/cerience/reader/pdf/GfxFont;->isSerif()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x2

    const/4 v5, 0x1

    aput-byte v5, v0, v4

    .line 92
    :cond_2
    invoke-virtual/range {p11 .. p11}, Lcom/cerience/reader/pdf/GfxFont;->isFixedWidth()Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x3

    const/4 v5, 0x1

    aput-byte v5, v0, v4

    .line 93
    :cond_3
    const/4 v4, 0x4

    int-to-byte v5, p0

    aput-byte v5, v0, v4

    .line 94
    const/4 v4, 0x5

    shr-int/lit8 v5, p0, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 95
    const/4 v4, 0x6

    int-to-byte v5, p6

    aput-byte v5, v0, v4

    .line 96
    const/4 v4, 0x7

    shr-int/lit8 v5, p6, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 97
    const/16 v4, 0x8

    int-to-byte v5, p7

    aput-byte v5, v0, v4

    .line 98
    const/16 v4, 0x9

    shr-int/lit8 v5, p7, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 99
    const/16 v4, 0xa

    int-to-byte v5, p8

    aput-byte v5, v0, v4

    .line 100
    const/16 v4, 0xb

    shr-int/lit8 v5, p8, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 101
    const/16 v4, 0xc

    int-to-byte v5, p9

    aput-byte v5, v0, v4

    .line 102
    const/16 v4, 0xd

    shr-int/lit8 v5, p9, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 103
    const/16 v4, 0xe

    int-to-byte v5, p1

    aput-byte v5, v0, v4

    .line 104
    const/16 v4, 0xf

    shr-int/lit8 v5, p1, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 105
    const/16 v4, 0x10

    shr-int/lit8 v5, p1, 0x10

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 106
    const/16 v4, 0x11

    shr-int/lit8 v5, p1, 0x18

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 107
    const/16 v4, 0x12

    invoke-virtual/range {p11 .. p11}, Ljava/lang/Object;->hashCode()I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 108
    const/16 v4, 0x13

    invoke-virtual/range {p11 .. p11}, Ljava/lang/Object;->hashCode()I

    move-result v5

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 109
    const/16 v4, 0x14

    invoke-virtual/range {p11 .. p11}, Ljava/lang/Object;->hashCode()I

    move-result v5

    shr-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 110
    const/16 v4, 0x15

    invoke-virtual/range {p11 .. p11}, Ljava/lang/Object;->hashCode()I

    move-result v5

    shr-int/lit8 v5, v5, 0x18

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 111
    if-eqz p2, :cond_4

    const/16 v4, 0x16

    const/4 v5, 0x1

    aput-byte v5, v0, v4

    .line 112
    :cond_4
    if-eqz p3, :cond_5

    const/16 v4, 0x17

    const/4 v5, 0x1

    aput-byte v5, v0, v4

    .line 113
    :cond_5
    const/16 v4, 0x18

    int-to-byte v5, p4

    aput-byte v5, v0, v4

    .line 114
    const/16 v4, 0x19

    shr-int/lit8 v5, p4, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 115
    const/16 v4, 0x1a

    shr-int/lit8 v5, p4, 0x10

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 116
    const/16 v4, 0x1b

    shr-int/lit8 v5, p4, 0x18

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 117
    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v4, p5

    float-to-int v3, v4

    .line 118
    .local v3, "temp":I
    const/16 v4, 0x1c

    int-to-byte v5, v3

    aput-byte v5, v0, v4

    .line 119
    const/16 v4, 0x1d

    shr-int/lit8 v5, v3, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 120
    const/16 v4, 0x1e

    shr-int/lit8 v5, v3, 0x10

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 121
    const/16 v4, 0x1f

    shr-int/lit8 v5, v3, 0x18

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 122
    invoke-virtual {v2, v0}, Ljava/util/zip/CRC32;->update([B)V

    .line 123
    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    long-to-int v1, v4

    .line 124
    .local v1, "crc":I
    return v1
.end method


# virtual methods
.method public clearGlyphCache()V
    .locals 1

    .prologue
    .line 128
    iget-object v0, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->clearGlyphCache()V

    .line 129
    return-void
.end method

.method public getFontSize()I
    .locals 1

    .prologue
    .line 132
    iget v0, p0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    return v0
.end method
