.class abstract Lcom/cerience/reader/pdf/GfxColorSpace;
.super Ljava/lang/Object;
.source "GfxColorSpace.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field static final csCalGray:I = 0x1

.field static final csCalRGB:I = 0x3

.field static final csDeviceCMYK:I = 0x4

.field static final csDeviceGray:I = 0x0

.field static final csDeviceN:I = 0x9

.field static final csDeviceRGB:I = 0x2

.field static final csICCBased:I = 0x6

.field static final csIndexed:I = 0x7

.field static final csLab:I = 0x5

.field static final csPattern:I = 0xa

.field static final csSeparation:I = 0x8

.field private static final modeNames:[Ljava/lang/String;

.field static final nModes:I = 0xb


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 38
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 39
    const-string v2, "DeviceGray"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 40
    const-string v2, "CalGray"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 41
    const-string v2, "DeviceRGB"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 42
    const-string v2, "CalRGB"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 43
    const-string v2, "DeviceCMYK"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 44
    const-string v2, "Lab"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 45
    const-string v2, "ICCBased"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 46
    const-string v2, "Indexed"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 47
    const-string v2, "Separation"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 48
    const-string v2, "DeviceN"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 49
    const-string v2, "Pattern"

    aput-object v2, v0, v1

    .line 38
    sput-object v0, Lcom/cerience/reader/pdf/GfxColorSpace;->modeNames:[Ljava/lang/String;

    .line 50
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getColorSpaceModeName(I)Ljava/lang/String;
    .locals 1
    .param p0, "idx"    # I

    .prologue
    .line 186
    sget-object v0, Lcom/cerience/reader/pdf/GfxColorSpace;->modeNames:[Ljava/lang/String;

    aget-object v0, v0, p0

    return-object v0
.end method

.method static getNumColorSpaceModes()I
    .locals 1

    .prologue
    .line 182
    const/16 v0, 0xb

    return v0
.end method

.method static parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 6
    .param p0, "csObj"    # Ljava/lang/Object;

    .prologue
    const/4 v5, -0x1

    .line 60
    const/4 v1, 0x0

    .line 61
    .local v1, "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    instance-of v3, p0, Ljava/lang/String;

    if-eqz v3, :cond_7

    move-object v3, p0

    check-cast v3, Ljava/lang/String;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 62
    const-string v3, "/DeviceGray"

    if-eq p0, v3, :cond_0

    const-string v3, "/G"

    if-ne p0, v3, :cond_1

    .line 63
    :cond_0
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    .line 104
    .end local p0    # "csObj":Ljava/lang/Object;
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_0
    return-object v1

    .line 64
    .restart local p0    # "csObj":Ljava/lang/Object;
    :cond_1
    const-string v3, "/DeviceRGB"

    if-eq p0, v3, :cond_2

    const-string v3, "/RGB"

    if-ne p0, v3, :cond_3

    .line 65
    :cond_2
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    .line 66
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    :cond_3
    const-string v3, "/DeviceCMYK"

    if-eq p0, v3, :cond_4

    const-string v3, "/CMYK"

    if-ne p0, v3, :cond_5

    .line 67
    :cond_4
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    .line 68
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    :cond_5
    const-string v3, "/Pattern"

    if-ne p0, v3, :cond_6

    .line 69
    new-instance v1, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;-><init>(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 70
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    .line 71
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Bad color space \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/String;

    .end local p0    # "csObj":Ljava/lang/Object;
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 73
    .restart local p0    # "csObj":Ljava/lang/Object;
    :cond_7
    instance-of v3, p0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_17

    move-object v0, p0

    .line 74
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 75
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 76
    .local v2, "obj1":Ljava/lang/Object;
    const-string v3, "/DeviceGray"

    if-eq v2, v3, :cond_8

    const-string v3, "/G"

    if-ne v2, v3, :cond_9

    .line 77
    :cond_8
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    .line 78
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    :cond_9
    const-string v3, "/DeviceRGB"

    if-eq v2, v3, :cond_a

    const-string v3, "/RGB"

    if-ne v2, v3, :cond_b

    .line 79
    :cond_a
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    .line 80
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    :cond_b
    const-string v3, "/DeviceCMYK"

    if-eq v2, v3, :cond_c

    const-string v3, "/CMYK"

    if-ne v2, v3, :cond_d

    .line 81
    :cond_c
    new-instance v1, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    .line 82
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    :cond_d
    const-string v3, "/CalGray"

    if-ne v2, v3, :cond_e

    .line 83
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxCalGrayColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 84
    goto/16 :goto_0

    :cond_e
    const-string v3, "/CalRGB"

    if-ne v2, v3, :cond_f

    .line 85
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxCalRGBColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 86
    goto/16 :goto_0

    :cond_f
    const-string v3, "/Lab"

    if-ne v2, v3, :cond_10

    .line 87
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxLabColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 88
    goto/16 :goto_0

    :cond_10
    const-string v3, "/ICCBased"

    if-ne v2, v3, :cond_11

    .line 89
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxICCBasedColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 90
    goto/16 :goto_0

    :cond_11
    const-string v3, "/Indexed"

    if-eq v2, v3, :cond_12

    const-string v3, "/I"

    if-ne v2, v3, :cond_13

    .line 91
    :cond_12
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 92
    goto/16 :goto_0

    :cond_13
    const-string v3, "/Separation"

    if-ne v2, v3, :cond_14

    .line 93
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 94
    goto/16 :goto_0

    :cond_14
    const-string v3, "/DeviceN"

    if-ne v2, v3, :cond_15

    .line 95
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 96
    goto/16 :goto_0

    :cond_15
    const-string v3, "/Pattern"

    if-ne v2, v3, :cond_16

    .line 97
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->parse(Lcom/cerience/reader/pdf/PDFArray;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 98
    goto/16 :goto_0

    .line 99
    :cond_16
    const-string v3, "Bad color space"

    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 102
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v2    # "obj1":Ljava/lang/Object;
    :cond_17
    const-string v3, "Bad color space - expected name or array"

    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0
.end method


# virtual methods
.method protected clip01(D)D
    .locals 5
    .param p1, "x"    # D

    .prologue
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/16 v0, 0x0

    .line 194
    cmpg-double v4, p1, v0

    if-gez v4, :cond_1

    move-wide p1, v0

    .end local p1    # "x":D
    :cond_0
    :goto_0
    return-wide p1

    .restart local p1    # "x":D
    :cond_1
    cmpl-double v0, p1, v2

    if-lez v0, :cond_0

    move-wide p1, v2

    goto :goto_0
.end method

.method protected clip01(I)I
    .locals 1
    .param p1, "x"    # I

    .prologue
    const/high16 v0, 0x10000

    .line 190
    if-gez p1, :cond_1

    const/4 p1, 0x0

    .end local p1    # "x":I
    :cond_0
    :goto_0
    return p1

    .restart local p1    # "x":I
    :cond_1
    if-le p1, v0, :cond_0

    move p1, v0

    goto :goto_0
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 110
    const/4 v0, 0x0

    return-object v0
.end method

.method abstract getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
.end method

.method abstract getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
.end method

.method getDefaultDecodeLow(I)[D
    .locals 4
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 151
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v2

    new-array v0, v2, [D

    .line 152
    .local v0, "a":[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 155
    return-object v0

    .line 153
    :cond_0
    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    .line 152
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method getDefaultDecodeRange(I)[D
    .locals 4
    .param p1, "maxImgPixel"    # I

    .prologue
    .line 166
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v2

    new-array v0, v2, [D

    .line 167
    .local v0, "a":[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v2

    if-lt v1, v2, :cond_0

    .line 170
    return-object v0

    .line 168
    :cond_0
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    aput-wide v2, v0, v1

    .line 167
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method abstract getGray(Lcom/cerience/reader/pdf/GfxColor;)I
.end method

.method abstract getMode()I
.end method

.method abstract getNComps()I
.end method

.method abstract getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
.end method

.method isNonMarking()Z
    .locals 1

    .prologue
    .line 178
    const/4 v0, 0x0

    return v0
.end method
