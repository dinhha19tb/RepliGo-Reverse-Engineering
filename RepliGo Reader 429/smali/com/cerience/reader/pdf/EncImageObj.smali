.class public Lcom/cerience/reader/pdf/EncImageObj;
.super Ljava/lang/Object;
.source "EncImageObj.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    }
.end annotation


# static fields
.field private static final CMP_QUALITY:I = 0x50

.field private static final RESOLUTION:I = 0x12c


# instance fields
.field bHasSpecialDecode:Z

.field private bImageMask:Z

.field private bInvert:Z

.field colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

.field private colorMatrixArray:[F

.field private encImg:Lcom/cerience/reader/render/EncodedImage;

.field private height:I

.field public maskColors:[I

.field public maskHeight:I

.field maskStr:Lcom/cerience/reader/pdf/PDFStream;

.field public maskWidth:I

.field public minCmpImageScaleFactor:I

.field public rotationMirror:I

.field str:Lcom/cerience/reader/pdf/PDFStream;

.field private width:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V
    .locals 7
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "widthA"    # I
    .param p3, "heightA"    # I
    .param p4, "colorMapA"    # Lcom/cerience/reader/pdf/GfxImageColorMap;
    .param p5, "maskColorsA"    # [I
    .param p6, "bImageMaskA"    # Z
    .param p7, "bInvertA"    # Z
    .param p8, "rotationMirrorA"    # I
    .param p9, "maskStrA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p10, "maskWidthA"    # I
    .param p11, "maskHeightA"    # I

    .prologue
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->bHasSpecialDecode:Z

    .line 50
    iput-object p1, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 51
    iput p2, p0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 52
    iput p3, p0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    .line 53
    iput-object p4, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    .line 54
    if-eqz p5, :cond_0

    .line 55
    invoke-virtual {p5}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    iput-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    .line 57
    :cond_0
    iput-boolean p6, p0, Lcom/cerience/reader/pdf/EncImageObj;->bImageMask:Z

    .line 58
    iput-boolean p7, p0, Lcom/cerience/reader/pdf/EncImageObj;->bInvert:Z

    .line 59
    iput p8, p0, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    .line 60
    move-object/from16 v0, p9

    iput-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 61
    move/from16 v0, p10

    iput v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskWidth:I

    .line 62
    move/from16 v0, p11

    iput v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskHeight:I

    .line 63
    const/4 v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    .line 65
    iget-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    if-eqz v3, :cond_1

    .line 66
    iget-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v2

    .line 67
    .local v2, "numPixComps":I
    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 68
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v2, :cond_2

    .line 76
    .end local v1    # "i":I
    .end local v2    # "numPixComps":I
    :cond_1
    :goto_1
    return-void

    .line 69
    .restart local v1    # "i":I
    .restart local v2    # "numPixComps":I
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    aget-wide v3, v3, v1

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    aget-wide v3, v3, v1

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v3, v5

    if-eqz v3, :cond_4

    .line 70
    :cond_3
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/cerience/reader/pdf/EncImageObj;->bHasSpecialDecode:Z

    goto :goto_1

    .line 68
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static downsampleBinaryLineToGray([BII[BIIZ)V
    .locals 6
    .param p0, "inputBuf"    # [B
    .param p1, "inputOffset"    # I
    .param p2, "width"    # I
    .param p3, "imgData"    # [B
    .param p4, "imgDataOffset"    # I
    .param p5, "horScaleFactor"    # I
    .param p6, "blackIs1"    # Z

    .prologue
    .line 2975
    add-int/lit8 v5, p2, 0x7

    div-int/lit8 v4, v5, 0x8

    .line 2976
    .local v4, "widthBytes":I
    move v3, p4

    .line 2977
    .local v3, "k":I
    const/4 v5, 0x2

    if-ne p5, v5, :cond_15

    .line 2978
    if-eqz p6, :cond_b

    .line 2979
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_0
    if-lt v2, v4, :cond_1

    .line 3123
    .end local v2    # "j":I
    :cond_0
    return-void

    .line 2980
    .restart local v2    # "j":I
    :cond_1
    add-int v5, v2, p1

    aget-byte v0, p0, v5

    .line 2981
    .local v0, "b":B
    if-eqz v0, :cond_a

    .line 2982
    and-int/lit16 v5, v0, 0x80

    if-eqz v5, :cond_2

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2983
    :cond_2
    and-int/lit8 v5, v0, 0x40

    if-eqz v5, :cond_3

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2984
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 2985
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_4

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2986
    :cond_4
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_5

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2987
    :cond_5
    add-int/lit8 v3, v3, 0x1

    .line 2988
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_6

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2989
    :cond_6
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_7

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2990
    :cond_7
    add-int/lit8 v3, v3, 0x1

    .line 2991
    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_8

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2992
    :cond_8
    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_9

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 2993
    :cond_9
    add-int/lit8 v3, v3, 0x1

    .line 2979
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2996
    :cond_a
    add-int/lit8 v3, v3, 0x4

    goto :goto_1

    .line 3000
    .end local v0    # "b":B
    .end local v2    # "j":I
    :cond_b
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_2
    if-ge v2, v4, :cond_0

    .line 3001
    add-int v5, v2, p1

    aget-byte v0, p0, v5

    .line 3002
    .restart local v0    # "b":B
    const/4 v5, -0x1

    if-eq v0, v5, :cond_14

    .line 3003
    and-int/lit16 v5, v0, 0x80

    if-nez v5, :cond_c

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3004
    :cond_c
    and-int/lit8 v5, v0, 0x40

    if-nez v5, :cond_d

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3005
    :cond_d
    add-int/lit8 v3, v3, 0x1

    .line 3006
    and-int/lit8 v5, v0, 0x20

    if-nez v5, :cond_e

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3007
    :cond_e
    and-int/lit8 v5, v0, 0x10

    if-nez v5, :cond_f

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3008
    :cond_f
    add-int/lit8 v3, v3, 0x1

    .line 3009
    and-int/lit8 v5, v0, 0x8

    if-nez v5, :cond_10

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3010
    :cond_10
    and-int/lit8 v5, v0, 0x4

    if-nez v5, :cond_11

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3011
    :cond_11
    add-int/lit8 v3, v3, 0x1

    .line 3012
    and-int/lit8 v5, v0, 0x2

    if-nez v5, :cond_12

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x40

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3013
    :cond_12
    and-int/lit8 v5, v0, 0x1

    if-nez v5, :cond_13

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3014
    :cond_13
    add-int/lit8 v3, v3, 0x1

    .line 3000
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 3017
    :cond_14
    add-int/lit8 v3, v3, 0x4

    goto :goto_3

    .line 3022
    .end local v0    # "b":B
    .end local v2    # "j":I
    :cond_15
    const/4 v5, 0x3

    if-ne p5, v5, :cond_3d

    .line 3023
    const/4 v1, 0x0

    .line 3024
    .local v1, "bitPos":I
    if-eqz p6, :cond_29

    .line 3025
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_4
    if-ge v2, v4, :cond_0

    .line 3026
    add-int v5, v2, p1

    aget-byte v0, p0, v5

    .line 3027
    .restart local v0    # "b":B
    if-eqz v0, :cond_27

    .line 3028
    and-int/lit16 v5, v0, 0x80

    if-eqz v5, :cond_16

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3029
    :cond_16
    const/4 v5, 0x1

    if-ne v1, v5, :cond_17

    add-int/lit8 v3, v3, 0x1

    .line 3030
    :cond_17
    and-int/lit8 v5, v0, 0x40

    if-eqz v5, :cond_18

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3031
    :cond_18
    const/4 v5, 0x2

    if-ne v1, v5, :cond_19

    add-int/lit8 v3, v3, 0x1

    .line 3032
    :cond_19
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_1a

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3033
    :cond_1a
    if-nez v1, :cond_1b

    add-int/lit8 v3, v3, 0x1

    .line 3034
    :cond_1b
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_1c

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3035
    :cond_1c
    const/4 v5, 0x1

    if-ne v1, v5, :cond_1d

    add-int/lit8 v3, v3, 0x1

    .line 3036
    :cond_1d
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_1e

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3037
    :cond_1e
    const/4 v5, 0x2

    if-ne v1, v5, :cond_1f

    add-int/lit8 v3, v3, 0x1

    .line 3038
    :cond_1f
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_20

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3039
    :cond_20
    if-nez v1, :cond_21

    add-int/lit8 v3, v3, 0x1

    .line 3040
    :cond_21
    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_22

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3041
    :cond_22
    const/4 v5, 0x1

    if-ne v1, v5, :cond_23

    add-int/lit8 v3, v3, 0x1

    .line 3042
    :cond_23
    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_24

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3043
    :cond_24
    const/4 v5, 0x2

    if-ne v1, v5, :cond_25

    add-int/lit8 v3, v3, 0x1

    .line 3049
    :cond_25
    :goto_5
    add-int/lit8 v1, v1, 0x1

    .line 3050
    const/4 v5, 0x3

    if-ne v1, v5, :cond_26

    const/4 v1, 0x0

    .line 3025
    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    .line 3046
    :cond_27
    if-nez v1, :cond_28

    add-int/lit8 v3, v3, 0x2

    goto :goto_5

    .line 3047
    :cond_28
    add-int/lit8 v3, v3, 0x3

    goto :goto_5

    .line 3053
    .end local v0    # "b":B
    .end local v2    # "j":I
    :cond_29
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_6
    if-ge v2, v4, :cond_0

    .line 3054
    add-int v5, v2, p1

    aget-byte v0, p0, v5

    .line 3055
    .restart local v0    # "b":B
    const/4 v5, -0x1

    if-eq v0, v5, :cond_3b

    .line 3056
    and-int/lit16 v5, v0, 0x80

    if-nez v5, :cond_2a

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3057
    :cond_2a
    const/4 v5, 0x1

    if-ne v1, v5, :cond_2b

    add-int/lit8 v3, v3, 0x1

    .line 3058
    :cond_2b
    and-int/lit8 v5, v0, 0x40

    if-nez v5, :cond_2c

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3059
    :cond_2c
    const/4 v5, 0x2

    if-ne v1, v5, :cond_2d

    add-int/lit8 v3, v3, 0x1

    .line 3060
    :cond_2d
    and-int/lit8 v5, v0, 0x20

    if-nez v5, :cond_2e

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3061
    :cond_2e
    if-nez v1, :cond_2f

    add-int/lit8 v3, v3, 0x1

    .line 3062
    :cond_2f
    and-int/lit8 v5, v0, 0x10

    if-nez v5, :cond_30

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3063
    :cond_30
    const/4 v5, 0x1

    if-ne v1, v5, :cond_31

    add-int/lit8 v3, v3, 0x1

    .line 3064
    :cond_31
    and-int/lit8 v5, v0, 0x8

    if-nez v5, :cond_32

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3065
    :cond_32
    const/4 v5, 0x2

    if-ne v1, v5, :cond_33

    add-int/lit8 v3, v3, 0x1

    .line 3066
    :cond_33
    and-int/lit8 v5, v0, 0x4

    if-nez v5, :cond_34

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3067
    :cond_34
    if-nez v1, :cond_35

    add-int/lit8 v3, v3, 0x1

    .line 3068
    :cond_35
    and-int/lit8 v5, v0, 0x2

    if-nez v5, :cond_36

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3069
    :cond_36
    const/4 v5, 0x1

    if-ne v1, v5, :cond_37

    add-int/lit8 v3, v3, 0x1

    .line 3070
    :cond_37
    and-int/lit8 v5, v0, 0x1

    if-nez v5, :cond_38

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x1c

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3071
    :cond_38
    const/4 v5, 0x2

    if-ne v1, v5, :cond_39

    add-int/lit8 v3, v3, 0x1

    .line 3077
    :cond_39
    :goto_7
    add-int/lit8 v1, v1, 0x1

    .line 3078
    const/4 v5, 0x3

    if-ne v1, v5, :cond_3a

    const/4 v1, 0x0

    .line 3053
    :cond_3a
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6

    .line 3074
    :cond_3b
    if-nez v1, :cond_3c

    add-int/lit8 v3, v3, 0x2

    goto :goto_7

    .line 3075
    :cond_3c
    add-int/lit8 v3, v3, 0x3

    goto :goto_7

    .line 3082
    .end local v0    # "b":B
    .end local v1    # "bitPos":I
    .end local v2    # "j":I
    :cond_3d
    const/4 v5, 0x4

    if-ne p5, v5, :cond_0

    .line 3083
    if-eqz p6, :cond_47

    .line 3084
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_8
    if-ge v2, v4, :cond_0

    .line 3085
    add-int v5, v2, p1

    aget-byte v0, p0, v5

    .line 3086
    .restart local v0    # "b":B
    if-eqz v0, :cond_46

    .line 3087
    and-int/lit16 v5, v0, 0x80

    if-eqz v5, :cond_3e

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3088
    :cond_3e
    and-int/lit8 v5, v0, 0x40

    if-eqz v5, :cond_3f

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3089
    :cond_3f
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_40

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3090
    :cond_40
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_41

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0xf

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3091
    :cond_41
    add-int/lit8 v3, v3, 0x1

    .line 3092
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_42

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3093
    :cond_42
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_43

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3094
    :cond_43
    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_44

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3095
    :cond_44
    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_45

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0xf

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3096
    :cond_45
    add-int/lit8 v3, v3, 0x1

    .line 3084
    :goto_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 3099
    :cond_46
    add-int/lit8 v3, v3, 0x2

    goto :goto_9

    .line 3103
    .end local v0    # "b":B
    .end local v2    # "j":I
    :cond_47
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_a
    if-ge v2, v4, :cond_0

    .line 3104
    add-int v5, v2, p1

    aget-byte v0, p0, v5

    .line 3105
    .restart local v0    # "b":B
    const/4 v5, -0x1

    if-eq v0, v5, :cond_50

    .line 3106
    and-int/lit16 v5, v0, 0x80

    if-nez v5, :cond_48

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3107
    :cond_48
    and-int/lit8 v5, v0, 0x40

    if-nez v5, :cond_49

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3108
    :cond_49
    and-int/lit8 v5, v0, 0x20

    if-nez v5, :cond_4a

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3109
    :cond_4a
    and-int/lit8 v5, v0, 0x10

    if-nez v5, :cond_4b

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0xf

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3110
    :cond_4b
    add-int/lit8 v3, v3, 0x1

    .line 3111
    and-int/lit8 v5, v0, 0x8

    if-nez v5, :cond_4c

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3112
    :cond_4c
    and-int/lit8 v5, v0, 0x4

    if-nez v5, :cond_4d

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3113
    :cond_4d
    and-int/lit8 v5, v0, 0x2

    if-nez v5, :cond_4e

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0x10

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3114
    :cond_4e
    and-int/lit8 v5, v0, 0x1

    if-nez v5, :cond_4f

    aget-byte v5, p3, v3

    add-int/lit8 v5, v5, 0xf

    int-to-byte v5, v5

    aput-byte v5, p3, v3

    .line 3115
    :cond_4f
    add-int/lit8 v3, v3, 0x1

    .line 3103
    :goto_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 3118
    :cond_50
    add-int/lit8 v3, v3, 0x2

    goto :goto_b
.end method

.method public static updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I
    .locals 3
    .param p0, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p1, "count"    # I
    .param p2, "totalCount"    # I
    .param p3, "curProgress"    # I
    .param p4, "startPercent"    # I
    .param p5, "stopPercent"    # I

    .prologue
    .line 3126
    if-eqz p0, :cond_0

    if-lez p5, :cond_0

    .line 3127
    sub-int v1, p5, p4

    mul-int/2addr v1, p1

    div-int v0, v1, p2

    .line 3128
    .local v0, "newProgress":I
    if-eq v0, p3, :cond_0

    .line 3129
    move p3, v0

    .line 3130
    const/16 v1, 0x8

    add-int v2, p4, p3

    invoke-interface {p0, v1, v2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 3133
    .end local v0    # "newProgress":I
    :cond_0
    return p3
.end method


# virtual methods
.method public adjustBitmapSize(I)V
    .locals 1
    .param p1, "newScaleA"    # I

    .prologue
    .line 148
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/render/EncodedImage;->adjustBitmapSize(I)V

    .line 149
    return-void
.end method

.method public clearEncodedImage()V
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->clearBitmap()V

    .line 132
    :cond_0
    return-void
.end method

.method public equals(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)Z
    .locals 1
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "widthA"    # I
    .param p3, "heightA"    # I
    .param p4, "colorMapA"    # Lcom/cerience/reader/pdf/GfxImageColorMap;
    .param p5, "maskColorsA"    # [I
    .param p6, "bImageMaskA"    # Z
    .param p7, "bInvertA"    # Z
    .param p8, "rotationMirrorA"    # I
    .param p9, "maskStrA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p10, "maskWidthA"    # I
    .param p11, "maskHeightA"    # I

    .prologue
    .line 157
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    if-ne v0, p3, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    invoke-static {v0, p5}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->bImageMask:Z

    if-ne v0, p6, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->bInvert:Z

    if-ne v0, p7, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->rotationMirror:I

    if-ne v0, p8, :cond_0

    .line 159
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskWidth:I

    if-ne v0, p10, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskHeight:I

    if-eq v0, p11, :cond_1

    .line 160
    :cond_0
    const/4 v0, 0x0

    .line 162
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .prologue
    .line 124
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0
.end method

.method public getBitmapHeight()I
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getBitmapHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getBitmapWidth()I
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getBitmapWidth()I

    move-result v0

    goto :goto_0
.end method

.method public getCmpImageHeight()I
    .locals 1

    .prologue
    .line 109
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getCmpImageHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getCmpImageWidth()I
    .locals 1

    .prologue
    .line 104
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getCmpImageWidth()I

    move-result v0

    goto :goto_0
.end method

.method public getColorMatrixArray()[F
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    return-object v0
.end method

.method public getEncodedImage()Lcom/cerience/reader/render/EncodedImage;
    .locals 1

    .prologue
    .line 135
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 85
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    return v0
.end method

.method public getMinCmpImageScaleFactor()I
    .locals 1

    .prologue
    .line 114
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    return v0
.end method

.method public getSize()I
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->getSize()I

    move-result v0

    goto :goto_0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 80
    iget v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    return v0
.end method

.method public makeBinaryEncodedImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 56
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 2041
    const/4 v11, 0x0

    .line 2043
    .local v11, "curProgress":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v54, v4, 0x8

    .line 2046
    .local v54, "widthBytes":I
    const/16 v32, 0x0

    .line 2049
    .local v32, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/4 v2, 0x0

    .line 2052
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream;

    if-eqz v4, :cond_d

    .line 2053
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v4, Lcom/cerience/reader/pdf/JBIG2Stream;

    move-object/from16 v0, p1

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/JBIG2Stream;->reset(Lcom/cerience/reader/render/PDFObserver;)V

    .line 2062
    :goto_0
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int/lit16 v4, v4, 0x12c

    div-int v38, v4, p2

    .line 2063
    .local v38, "horDPI":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    mul-int/lit8 v4, v4, 0x64

    div-int v31, v4, p3

    .line 2064
    .local v31, "denom":I
    if-lez v31, :cond_e

    .line 2065
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int/lit8 v4, v4, 0x64

    div-int v4, v4, p2

    mul-int/lit8 v4, v4, 0x64

    div-int v55, v4, v31

    .line 2069
    .local v55, "xyResRatio":I
    :goto_1
    const/16 v39, 0x2

    .line 2070
    .local v39, "horScaleFactor":I
    const/16 v53, 0x2

    .line 2071
    .local v53, "vertScaleFactor":I
    const/16 v4, 0x140

    move/from16 v0, v38

    if-le v0, v4, :cond_f

    .line 2072
    const/16 v39, 0x4

    .line 2073
    const/16 v53, 0x4

    .line 2080
    :cond_0
    :goto_2
    const/4 v4, 0x2

    move/from16 v0, v39

    if-ne v0, v4, :cond_1

    const/16 v4, 0x96

    move/from16 v0, v55

    if-le v0, v4, :cond_1

    .line 2081
    const/16 v53, 0x1

    .line 2084
    :cond_1
    move/from16 v0, v39

    move/from16 v1, p5

    if-le v0, v1, :cond_2

    .line 2085
    move/from16 v39, p5

    .line 2087
    :cond_2
    move/from16 v0, v53

    move/from16 v1, p5

    if-le v0, v1, :cond_3

    .line 2088
    move/from16 v53, p5

    .line 2091
    :cond_3
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v6, v39, -0x1

    add-int/2addr v4, v6

    div-int v5, v4, v39

    .line 2092
    .local v5, "encImgWidth":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v6, v53, -0x1

    add-int/2addr v4, v6

    div-int v17, v4, v53

    .line 2094
    .local v17, "encImgHeight":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    div-int/2addr v4, v5

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    .line 2095
    add-int/lit8 v4, v5, 0x7

    new-array v0, v4, [I

    move-object/from16 v41, v0

    .line 2096
    .local v41, "imageData":[I
    const/16 v6, 0xff

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    and-int/lit8 v4, v4, 0x7

    if-nez v4, :cond_10

    const/4 v4, 0x0

    :goto_3
    shl-int v4, v6, v4

    int-to-byte v0, v4

    move/from16 v33, v0

    .line 2098
    .local v33, "endMask":B
    add-int/lit8 v4, v5, 0x7

    new-array v3, v4, [I

    .line 2100
    .local v3, "bitmapData":[I
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    invoke-static {v5, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2104
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v6, 0x0

    aget-wide v8, v4, v6

    const-wide/16 v13, 0x0

    cmpl-double v4, v8, v13

    if-eqz v4, :cond_11

    const/16 v28, 0x1

    .line 2105
    .local v28, "blackIs1":Z
    :goto_4
    const/16 v27, 0x1

    .line 2106
    .local v27, "blackAndWhiteImage":Z
    const/16 v22, 0x0

    .local v22, "b0":I
    move/from16 v34, v22

    .local v34, "g0":I
    move/from16 v47, v22

    .line 2107
    .local v47, "r0":I
    const/16 v23, 0xff

    .local v23, "b1":I
    move/from16 v35, v23

    .local v35, "g1":I
    move/from16 v48, v23

    .line 2108
    .local v48, "r1":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    instance-of v4, v4, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v4, :cond_6

    .line 2110
    const/4 v4, 0x1

    new-array v0, v4, [B

    move-object/from16 v52, v0

    .line 2111
    .local v52, "temp":[B
    const/4 v4, 0x0

    const/4 v6, 0x0

    aput-byte v6, v52, v4

    .line 2112
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v52

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v51

    .line 2113
    .local v51, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    move-object/from16 v0, v51

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v0, v4, 0xff

    move/from16 v47, v0

    .line 2114
    move-object/from16 v0, v51

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v0, v4, 0xff

    move/from16 v34, v0

    .line 2115
    move-object/from16 v0, v51

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v0, v4, 0xff

    move/from16 v22, v0

    .line 2116
    const/4 v4, 0x0

    const/4 v6, 0x1

    aput-byte v6, v52, v4

    .line 2117
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v52

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v51

    .line 2118
    move-object/from16 v0, v51

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v0, v4, 0xff

    move/from16 v48, v0

    .line 2119
    move-object/from16 v0, v51

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v0, v4, 0xff

    move/from16 v35, v0

    .line 2120
    move-object/from16 v0, v51

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v0, v4, 0xff

    move/from16 v23, v0

    .line 2121
    const/high16 v4, -0x1000000

    shl-int/lit8 v6, v47, 0x10

    add-int/2addr v4, v6

    shl-int/lit8 v6, v34, 0x8

    add-int/2addr v4, v6

    add-int v29, v4, v22

    .line 2122
    .local v29, "c0":I
    const/high16 v4, -0x1000000

    shl-int/lit8 v6, v48, 0x10

    add-int/2addr v4, v6

    shl-int/lit8 v6, v35, 0x8

    add-int/2addr v4, v6

    add-int v30, v4, v23

    .line 2123
    .local v30, "c1":I
    const/high16 v4, -0x1000000

    move/from16 v0, v29

    if-ne v0, v4, :cond_4

    const/4 v4, -0x1

    move/from16 v0, v30

    if-eq v0, v4, :cond_6

    :cond_4
    const/4 v4, -0x1

    move/from16 v0, v29

    if-ne v0, v4, :cond_5

    const/high16 v4, -0x1000000

    move/from16 v0, v30

    if-eq v0, v4, :cond_6

    .line 2124
    :cond_5
    const/16 v27, 0x0

    .line 2127
    .end local v29    # "c0":I
    .end local v30    # "c1":I
    .end local v51    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v52    # "temp":[B
    :cond_6
    if-eqz v27, :cond_8

    move/from16 v0, v48

    move/from16 v1, v47

    if-lt v0, v1, :cond_7

    move/from16 v0, v35

    move/from16 v1, v34

    if-lt v0, v1, :cond_7

    move/from16 v0, v23

    move/from16 v1, v22

    if-ge v0, v1, :cond_8

    .line 2128
    :cond_7
    move/from16 v52, v48

    .local v52, "temp":I
    move/from16 v48, v47

    move/from16 v47, v52

    .line 2129
    move/from16 v52, v35

    move/from16 v35, v34

    move/from16 v34, v52

    .line 2130
    move/from16 v52, v23

    move/from16 v23, v22

    move/from16 v22, v52

    .line 2132
    .end local v52    # "temp":I
    :cond_8
    sub-int v50, v48, v47

    .line 2133
    .local v50, "rDiff":I
    sub-int v37, v35, v34

    .line 2134
    .local v37, "gDiff":I
    sub-int v25, v23, v22

    .line 2136
    .local v25, "bDiff":I
    const/16 v4, 0x100

    new-array v0, v4, [I

    move-object/from16 v46, v0

    .line 2137
    .local v46, "lookup":[I
    const/4 v4, 0x1

    move/from16 v0, v53

    if-ne v0, v4, :cond_9

    const/4 v4, 0x2

    move/from16 v0, v39

    if-eq v0, v4, :cond_15

    .line 2138
    :cond_9
    if-eqz v27, :cond_13

    .line 2139
    const/16 v40, 0x0

    .local v40, "i":I
    :goto_5
    const/16 v4, 0xfc

    move/from16 v0, v40

    if-lt v0, v4, :cond_12

    .line 2145
    const/16 v4, 0xfc

    const/16 v6, 0xfd

    const/16 v8, 0xfe

    const/16 v9, 0xff

    const/high16 v10, -0x1000000

    shl-int/lit8 v13, v47, 0x10

    add-int/2addr v10, v13

    shl-int/lit8 v13, v34, 0x8

    add-int/2addr v10, v13

    add-int v10, v10, v22

    aput v10, v46, v9

    aput v10, v46, v8

    aput v10, v46, v6

    aput v10, v46, v4

    .line 2169
    :cond_a
    :goto_6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream;

    if-eqz v4, :cond_b

    .line 2170
    if-eqz v28, :cond_16

    const/16 v28, 0x0

    .line 2173
    :cond_b
    :goto_7
    move/from16 v0, v54

    new-array v0, v0, [B

    move-object/from16 v44, v0

    .line 2174
    .local v44, "lineBuf":[B
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v45, v0

    .line 2175
    .local v45, "linesToProcess":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    rem-int v4, v4, v53

    if-eqz v4, :cond_c

    .line 2176
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    rem-int v4, v4, v53

    sub-int v4, v53, v4

    add-int v45, v45, v4

    .line 2178
    :cond_c
    const/4 v7, 0x0

    .line 2179
    .local v7, "encImgRow":I
    const/16 v40, 0x0

    :goto_8
    move/from16 v0, v40

    move/from16 v1, v45

    if-lt v0, v1, :cond_17

    .line 2402
    :goto_9
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 2403
    if-eqz v2, :cond_84

    .line 2405
    move/from16 v0, p4

    int-to-float v4, v0

    move/from16 v0, v39

    int-to-float v6, v0

    div-float/2addr v4, v6

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v0, v8

    move/from16 v18, v0

    .line 2406
    .local v18, "minScaleFactor":I
    div-int v4, p5, v39

    const/4 v6, 0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2407
    .local v19, "maxScaleFactor":I
    new-instance v12, Lcom/cerience/reader/render/EncodedImage;

    sget-object v14, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v15, 0x50

    .line 2408
    const/16 v20, 0x1

    move-object v13, v2

    move/from16 v16, v5

    .line 2407
    invoke-direct/range {v12 .. v20}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 2418
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v7    # "encImgRow":I
    .end local v17    # "encImgHeight":I
    .end local v18    # "minScaleFactor":I
    .end local v19    # "maxScaleFactor":I
    .end local v22    # "b0":I
    .end local v23    # "b1":I
    .end local v25    # "bDiff":I
    .end local v27    # "blackAndWhiteImage":Z
    .end local v28    # "blackIs1":Z
    .end local v31    # "denom":I
    .end local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v33    # "endMask":B
    .end local v34    # "g0":I
    .end local v35    # "g1":I
    .end local v37    # "gDiff":I
    .end local v38    # "horDPI":I
    .end local v39    # "horScaleFactor":I
    .end local v40    # "i":I
    .end local v41    # "imageData":[I
    .end local v44    # "lineBuf":[B
    .end local v45    # "linesToProcess":I
    .end local v46    # "lookup":[I
    .end local v47    # "r0":I
    .end local v48    # "r1":I
    .end local v50    # "rDiff":I
    .end local v53    # "vertScaleFactor":I
    .end local v55    # "xyResRatio":I
    .local v12, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_a
    return-object v12

    .line 2056
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_d
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    goto/16 :goto_0

    .line 2411
    :catch_0
    move-exception v4

    move-object/from16 v12, v32

    .end local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_a

    .line 2067
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v31    # "denom":I
    .restart local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v38    # "horDPI":I
    :cond_e
    const/16 v55, 0x64

    .restart local v55    # "xyResRatio":I
    goto/16 :goto_1

    .line 2075
    .restart local v39    # "horScaleFactor":I
    .restart local v53    # "vertScaleFactor":I
    :cond_f
    const/16 v4, 0xd2

    move/from16 v0, v38

    if-le v0, v4, :cond_0

    .line 2076
    const/16 v39, 0x3

    .line 2077
    const/16 v53, 0x3

    goto/16 :goto_2

    .line 2096
    .restart local v5    # "encImgWidth":I
    .restart local v17    # "encImgHeight":I
    .restart local v41    # "imageData":[I
    :cond_10
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    and-int/lit8 v4, v4, 0x7

    rsub-int/lit8 v4, v4, 0x8

    goto/16 :goto_3

    .line 2104
    .restart local v3    # "bitmapData":[I
    .restart local v33    # "endMask":B
    :cond_11
    const/16 v28, 0x0

    goto/16 :goto_4

    .line 2140
    .restart local v22    # "b0":I
    .restart local v23    # "b1":I
    .restart local v25    # "bDiff":I
    .restart local v27    # "blackAndWhiteImage":Z
    .restart local v28    # "blackIs1":Z
    .restart local v34    # "g0":I
    .restart local v35    # "g1":I
    .restart local v37    # "gDiff":I
    .restart local v40    # "i":I
    .restart local v46    # "lookup":[I
    .restart local v47    # "r0":I
    .restart local v48    # "r1":I
    .restart local v50    # "rDiff":I
    :cond_12
    move/from16 v0, v40

    rsub-int v4, v0, 0xff

    mul-int v4, v4, v50

    div-int/lit16 v4, v4, 0xff

    add-int v49, v47, v4

    .line 2141
    .local v49, "r2":I
    move/from16 v0, v40

    rsub-int v4, v0, 0xff

    mul-int v4, v4, v37

    div-int/lit16 v4, v4, 0xff

    add-int v36, v34, v4

    .line 2142
    .local v36, "g2":I
    move/from16 v0, v40

    rsub-int v4, v0, 0xff

    mul-int v4, v4, v25

    div-int/lit16 v4, v4, 0xff

    add-int v24, v22, v4

    .line 2143
    .local v24, "b2":I
    const/high16 v4, -0x1000000

    shl-int/lit8 v6, v49, 0x10

    add-int/2addr v4, v6

    shl-int/lit8 v6, v36, 0x8

    add-int/2addr v4, v6

    add-int v4, v4, v24

    aput v4, v46, v40

    .line 2139
    add-int/lit8 v40, v40, 0x1

    goto/16 :goto_5

    .line 2147
    .end local v24    # "b2":I
    .end local v36    # "g2":I
    .end local v40    # "i":I
    .end local v49    # "r2":I
    :cond_13
    const/16 v40, 0x0

    .restart local v40    # "i":I
    :goto_b
    const/16 v4, 0xfc

    move/from16 v0, v40

    if-lt v0, v4, :cond_14

    .line 2153
    const/16 v4, 0xfc

    const/16 v6, 0xfd

    const/16 v8, 0xfe

    const/16 v9, 0xff

    const/high16 v10, -0x1000000

    shl-int/lit8 v13, v48, 0x10

    add-int/2addr v10, v13

    shl-int/lit8 v13, v35, 0x8

    add-int/2addr v10, v13

    add-int v10, v10, v23

    aput v10, v46, v9

    aput v10, v46, v8

    aput v10, v46, v6

    aput v10, v46, v4

    goto/16 :goto_6

    .line 2413
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v17    # "encImgHeight":I
    .end local v22    # "b0":I
    .end local v23    # "b1":I
    .end local v25    # "bDiff":I
    .end local v27    # "blackAndWhiteImage":Z
    .end local v28    # "blackIs1":Z
    .end local v31    # "denom":I
    .end local v33    # "endMask":B
    .end local v34    # "g0":I
    .end local v35    # "g1":I
    .end local v37    # "gDiff":I
    .end local v38    # "horDPI":I
    .end local v39    # "horScaleFactor":I
    .end local v40    # "i":I
    .end local v41    # "imageData":[I
    .end local v46    # "lookup":[I
    .end local v47    # "r0":I
    .end local v48    # "r1":I
    .end local v50    # "rDiff":I
    .end local v53    # "vertScaleFactor":I
    .end local v55    # "xyResRatio":I
    :catch_1
    move-exception v4

    move-object/from16 v12, v32

    .end local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_a

    .line 2148
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmapData":[I
    .restart local v5    # "encImgWidth":I
    .restart local v17    # "encImgHeight":I
    .restart local v22    # "b0":I
    .restart local v23    # "b1":I
    .restart local v25    # "bDiff":I
    .restart local v27    # "blackAndWhiteImage":Z
    .restart local v28    # "blackIs1":Z
    .restart local v31    # "denom":I
    .restart local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v33    # "endMask":B
    .restart local v34    # "g0":I
    .restart local v35    # "g1":I
    .restart local v37    # "gDiff":I
    .restart local v38    # "horDPI":I
    .restart local v39    # "horScaleFactor":I
    .restart local v40    # "i":I
    .restart local v41    # "imageData":[I
    .restart local v46    # "lookup":[I
    .restart local v47    # "r0":I
    .restart local v48    # "r1":I
    .restart local v50    # "rDiff":I
    .restart local v53    # "vertScaleFactor":I
    .restart local v55    # "xyResRatio":I
    :cond_14
    mul-int v4, v50, v40

    div-int/lit16 v4, v4, 0xff

    add-int v49, v47, v4

    .line 2149
    .restart local v49    # "r2":I
    mul-int v4, v37, v40

    div-int/lit16 v4, v4, 0xff

    add-int v36, v34, v4

    .line 2150
    .restart local v36    # "g2":I
    mul-int v4, v25, v40

    div-int/lit16 v4, v4, 0xff

    add-int v24, v22, v4

    .line 2151
    .restart local v24    # "b2":I
    const/high16 v4, -0x1000000

    shl-int/lit8 v6, v49, 0x10

    add-int/2addr v4, v6

    shl-int/lit8 v6, v36, 0x8

    add-int/2addr v4, v6

    add-int v4, v4, v24

    aput v4, v46, v40

    .line 2147
    add-int/lit8 v40, v40, 0x1

    goto :goto_b

    .line 2158
    .end local v24    # "b2":I
    .end local v36    # "g2":I
    .end local v40    # "i":I
    .end local v49    # "r2":I
    :cond_15
    const/4 v4, 0x0

    const/high16 v6, -0x1000000

    shl-int/lit8 v8, v48, 0x10

    add-int/2addr v6, v8

    shl-int/lit8 v8, v35, 0x8

    add-int/2addr v6, v8

    add-int v6, v6, v23

    aput v6, v46, v4

    .line 2159
    const/16 v40, 0x1

    .restart local v40    # "i":I
    :goto_c
    const/16 v4, 0x80

    move/from16 v0, v40

    if-ge v0, v4, :cond_a

    .line 2160
    rsub-int/lit8 v4, v40, 0x7f

    mul-int/lit8 v4, v4, 0x2

    mul-int v4, v4, v50

    div-int/lit16 v4, v4, 0xff

    add-int v49, v47, v4

    .line 2161
    .restart local v49    # "r2":I
    rsub-int/lit8 v4, v40, 0x7f

    mul-int/lit8 v4, v4, 0x2

    mul-int v4, v4, v37

    div-int/lit16 v4, v4, 0xff

    add-int v36, v34, v4

    .line 2162
    .restart local v36    # "g2":I
    rsub-int/lit8 v4, v40, 0x7f

    mul-int/lit8 v4, v4, 0x2

    mul-int v4, v4, v25

    div-int/lit16 v4, v4, 0xff

    add-int v24, v22, v4

    .line 2163
    .restart local v24    # "b2":I
    const/high16 v4, -0x1000000

    shl-int/lit8 v6, v49, 0x10

    add-int/2addr v4, v6

    shl-int/lit8 v6, v36, 0x8

    add-int/2addr v4, v6

    add-int v4, v4, v24

    aput v4, v46, v40

    .line 2159
    add-int/lit8 v40, v40, 0x1

    goto :goto_c

    .line 2170
    .end local v24    # "b2":I
    .end local v36    # "g2":I
    .end local v49    # "r2":I
    :cond_16
    const/16 v28, 0x1

    goto/16 :goto_7

    .line 2180
    .restart local v7    # "encImgRow":I
    .restart local v44    # "lineBuf":[B
    .restart local v45    # "linesToProcess":I
    :cond_17
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v40

    if-ge v0, v4, :cond_18

    .line 2181
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v6, 0x0

    move-object/from16 v0, v44

    move/from16 v1, v54

    invoke-virtual {v4, v0, v6, v1}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 2183
    if-eqz v33, :cond_18

    .line 2184
    add-int/lit8 v4, v54, -0x1

    aget-byte v4, v44, v4

    and-int v4, v4, v33

    if-nez v4, :cond_1c

    .line 2185
    add-int/lit8 v4, v54, -0x1

    aget-byte v6, v44, v4

    and-int v6, v6, v33

    int-to-byte v6, v6

    aput-byte v6, v44, v4

    .line 2191
    :cond_18
    :goto_d
    const/16 v43, 0x0

    .line 2192
    .local v43, "k":I
    const/4 v4, 0x1

    move/from16 v0, v39

    if-ne v0, v4, :cond_30

    .line 2195
    const/4 v4, -0x1

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    .line 2196
    if-eqz v28, :cond_26

    .line 2197
    const/16 v42, 0x0

    .local v42, "j":I
    :goto_e
    move/from16 v0, v42

    move/from16 v1, v54

    if-lt v0, v1, :cond_1d

    .line 2227
    :cond_19
    if-nez v27, :cond_1a

    .line 2228
    const/16 v43, 0x0

    :goto_f
    move/from16 v0, v43

    if-lt v0, v5, :cond_2f

    .line 2233
    :cond_1a
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x1

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2234
    add-int/lit8 v7, v7, 0x1

    .line 2393
    .end local v42    # "j":I
    :cond_1b
    :goto_10
    rem-int/lit8 v4, v40, 0x8

    if-nez v4, :cond_83

    .line 2394
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v8, p1

    move/from16 v9, v40

    move/from16 v12, p6

    move/from16 v13, p7

    invoke-static/range {v8 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v11

    .line 2395
    if-eqz p1, :cond_83

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_83

    .line 2396
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 2397
    const/4 v2, 0x0

    .line 2398
    goto/16 :goto_9

    .line 2186
    .end local v43    # "k":I
    :cond_1c
    add-int/lit8 v4, v54, -0x1

    aget-byte v4, v44, v4

    and-int v4, v4, v33

    xor-int/lit8 v6, v33, -0x1

    if-ne v4, v6, :cond_18

    .line 2187
    add-int/lit8 v4, v54, -0x1

    aget-byte v6, v44, v4

    xor-int/lit8 v8, v33, -0x1

    or-int/2addr v6, v8

    int-to-byte v6, v6

    aput-byte v6, v44, v4

    goto :goto_d

    .line 2415
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v7    # "encImgRow":I
    .end local v17    # "encImgHeight":I
    .end local v22    # "b0":I
    .end local v23    # "b1":I
    .end local v25    # "bDiff":I
    .end local v27    # "blackAndWhiteImage":Z
    .end local v28    # "blackIs1":Z
    .end local v31    # "denom":I
    .end local v33    # "endMask":B
    .end local v34    # "g0":I
    .end local v35    # "g1":I
    .end local v37    # "gDiff":I
    .end local v38    # "horDPI":I
    .end local v39    # "horScaleFactor":I
    .end local v40    # "i":I
    .end local v41    # "imageData":[I
    .end local v44    # "lineBuf":[B
    .end local v45    # "linesToProcess":I
    .end local v46    # "lookup":[I
    .end local v47    # "r0":I
    .end local v48    # "r1":I
    .end local v50    # "rDiff":I
    .end local v53    # "vertScaleFactor":I
    .end local v55    # "xyResRatio":I
    :catch_2
    move-exception v4

    move-object/from16 v12, v32

    .end local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_a

    .line 2198
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmapData":[I
    .restart local v5    # "encImgWidth":I
    .restart local v7    # "encImgRow":I
    .restart local v17    # "encImgHeight":I
    .restart local v22    # "b0":I
    .restart local v23    # "b1":I
    .restart local v25    # "bDiff":I
    .restart local v27    # "blackAndWhiteImage":Z
    .restart local v28    # "blackIs1":Z
    .restart local v31    # "denom":I
    .restart local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v33    # "endMask":B
    .restart local v34    # "g0":I
    .restart local v35    # "g1":I
    .restart local v37    # "gDiff":I
    .restart local v38    # "horDPI":I
    .restart local v39    # "horScaleFactor":I
    .restart local v40    # "i":I
    .restart local v41    # "imageData":[I
    .restart local v42    # "j":I
    .restart local v43    # "k":I
    .restart local v44    # "lineBuf":[B
    .restart local v45    # "linesToProcess":I
    .restart local v46    # "lookup":[I
    .restart local v47    # "r0":I
    .restart local v48    # "r1":I
    .restart local v50    # "rDiff":I
    .restart local v53    # "vertScaleFactor":I
    .restart local v55    # "xyResRatio":I
    :cond_1d
    aget-byte v21, v44, v42

    .line 2199
    .local v21, "b":B
    if-eqz v21, :cond_25

    .line 2200
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_1e

    const/high16 v4, -0x1000000

    aput v4, v3, v43

    .line 2201
    :cond_1e
    and-int/lit8 v4, v21, 0x40

    if-eqz v4, :cond_1f

    add-int/lit8 v4, v43, 0x1

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2202
    :cond_1f
    and-int/lit8 v4, v21, 0x20

    if-eqz v4, :cond_20

    add-int/lit8 v4, v43, 0x2

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2203
    :cond_20
    and-int/lit8 v4, v21, 0x10

    if-eqz v4, :cond_21

    add-int/lit8 v4, v43, 0x3

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2204
    :cond_21
    and-int/lit8 v4, v21, 0x8

    if-eqz v4, :cond_22

    add-int/lit8 v4, v43, 0x4

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2205
    :cond_22
    and-int/lit8 v4, v21, 0x4

    if-eqz v4, :cond_23

    add-int/lit8 v4, v43, 0x5

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2206
    :cond_23
    and-int/lit8 v4, v21, 0x2

    if-eqz v4, :cond_24

    add-int/lit8 v4, v43, 0x6

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2207
    :cond_24
    and-int/lit8 v4, v21, 0x1

    if-eqz v4, :cond_25

    add-int/lit8 v4, v43, 0x7

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2209
    :cond_25
    add-int/lit8 v43, v43, 0x8

    .line 2197
    add-int/lit8 v42, v42, 0x1

    goto/16 :goto_e

    .line 2212
    .end local v21    # "b":B
    .end local v42    # "j":I
    :cond_26
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_11
    move/from16 v0, v42

    move/from16 v1, v54

    if-ge v0, v1, :cond_19

    .line 2213
    aget-byte v21, v44, v42

    .line 2214
    .restart local v21    # "b":B
    const/4 v4, -0x1

    move/from16 v0, v21

    if-eq v0, v4, :cond_2e

    .line 2215
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-nez v4, :cond_27

    const/high16 v4, -0x1000000

    aput v4, v3, v43

    .line 2216
    :cond_27
    and-int/lit8 v4, v21, 0x40

    if-nez v4, :cond_28

    add-int/lit8 v4, v43, 0x1

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2217
    :cond_28
    and-int/lit8 v4, v21, 0x20

    if-nez v4, :cond_29

    add-int/lit8 v4, v43, 0x2

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2218
    :cond_29
    and-int/lit8 v4, v21, 0x10

    if-nez v4, :cond_2a

    add-int/lit8 v4, v43, 0x3

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2219
    :cond_2a
    and-int/lit8 v4, v21, 0x8

    if-nez v4, :cond_2b

    add-int/lit8 v4, v43, 0x4

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2220
    :cond_2b
    and-int/lit8 v4, v21, 0x4

    if-nez v4, :cond_2c

    add-int/lit8 v4, v43, 0x5

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2221
    :cond_2c
    and-int/lit8 v4, v21, 0x2

    if-nez v4, :cond_2d

    add-int/lit8 v4, v43, 0x6

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2222
    :cond_2d
    and-int/lit8 v4, v21, 0x1

    if-nez v4, :cond_2e

    add-int/lit8 v4, v43, 0x7

    const/high16 v6, -0x1000000

    aput v6, v3, v4

    .line 2224
    :cond_2e
    add-int/lit8 v43, v43, 0x8

    .line 2212
    add-int/lit8 v42, v42, 0x1

    goto :goto_11

    .line 2229
    .end local v21    # "b":B
    :cond_2f
    aget v4, v3, v43

    and-int/lit16 v4, v4, 0xff

    aget v4, v46, v4

    aput v4, v3, v43

    .line 2228
    add-int/lit8 v43, v43, 0x1

    goto/16 :goto_f

    .line 2236
    .end local v42    # "j":I
    :cond_30
    const/4 v4, 0x2

    move/from16 v0, v39

    if-ne v0, v4, :cond_46

    .line 2237
    if-eqz v28, :cond_3c

    .line 2238
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_12
    move/from16 v0, v42

    move/from16 v1, v54

    if-lt v0, v1, :cond_32

    .line 2382
    .end local v42    # "j":I
    :cond_31
    rem-int v4, v40, v53

    add-int/lit8 v6, v53, -0x1

    if-ne v4, v6, :cond_1b

    .line 2384
    const/16 v43, 0x0

    :goto_13
    move/from16 v0, v43

    if-lt v0, v5, :cond_82

    .line 2387
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x1

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2388
    add-int/lit8 v7, v7, 0x1

    .line 2390
    const/4 v4, 0x0

    move-object/from16 v0, v41

    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([II)V

    goto/16 :goto_10

    .line 2239
    .restart local v42    # "j":I
    :cond_32
    aget-byte v21, v44, v42

    .line 2240
    .restart local v21    # "b":B
    if-eqz v21, :cond_3b

    .line 2241
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_33

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2242
    :cond_33
    and-int/lit8 v4, v21, 0x40

    if-eqz v4, :cond_34

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2243
    :cond_34
    add-int/lit8 v43, v43, 0x1

    .line 2244
    and-int/lit8 v4, v21, 0x20

    if-eqz v4, :cond_35

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2245
    :cond_35
    and-int/lit8 v4, v21, 0x10

    if-eqz v4, :cond_36

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2246
    :cond_36
    add-int/lit8 v43, v43, 0x1

    .line 2247
    and-int/lit8 v4, v21, 0x8

    if-eqz v4, :cond_37

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2248
    :cond_37
    and-int/lit8 v4, v21, 0x4

    if-eqz v4, :cond_38

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2249
    :cond_38
    add-int/lit8 v43, v43, 0x1

    .line 2250
    and-int/lit8 v4, v21, 0x2

    if-eqz v4, :cond_39

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2251
    :cond_39
    and-int/lit8 v4, v21, 0x1

    if-eqz v4, :cond_3a

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2252
    :cond_3a
    add-int/lit8 v43, v43, 0x1

    .line 2238
    :goto_14
    add-int/lit8 v42, v42, 0x1

    goto/16 :goto_12

    .line 2255
    :cond_3b
    add-int/lit8 v43, v43, 0x4

    goto :goto_14

    .line 2259
    .end local v21    # "b":B
    .end local v42    # "j":I
    :cond_3c
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_15
    move/from16 v0, v42

    move/from16 v1, v54

    if-ge v0, v1, :cond_31

    .line 2260
    aget-byte v21, v44, v42

    .line 2261
    .restart local v21    # "b":B
    const/4 v4, -0x1

    move/from16 v0, v21

    if-eq v0, v4, :cond_45

    .line 2262
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-nez v4, :cond_3d

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2263
    :cond_3d
    and-int/lit8 v4, v21, 0x40

    if-nez v4, :cond_3e

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2264
    :cond_3e
    add-int/lit8 v43, v43, 0x1

    .line 2265
    and-int/lit8 v4, v21, 0x20

    if-nez v4, :cond_3f

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2266
    :cond_3f
    and-int/lit8 v4, v21, 0x10

    if-nez v4, :cond_40

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2267
    :cond_40
    add-int/lit8 v43, v43, 0x1

    .line 2268
    and-int/lit8 v4, v21, 0x8

    if-nez v4, :cond_41

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2269
    :cond_41
    and-int/lit8 v4, v21, 0x4

    if-nez v4, :cond_42

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2270
    :cond_42
    add-int/lit8 v43, v43, 0x1

    .line 2271
    and-int/lit8 v4, v21, 0x2

    if-nez v4, :cond_43

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x40

    aput v4, v41, v43

    .line 2272
    :cond_43
    and-int/lit8 v4, v21, 0x1

    if-nez v4, :cond_44

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x3f

    aput v4, v41, v43

    .line 2273
    :cond_44
    add-int/lit8 v43, v43, 0x1

    .line 2259
    :goto_16
    add-int/lit8 v42, v42, 0x1

    goto :goto_15

    .line 2276
    :cond_45
    add-int/lit8 v43, v43, 0x4

    goto :goto_16

    .line 2281
    .end local v21    # "b":B
    .end local v42    # "j":I
    :cond_46
    const/4 v4, 0x3

    move/from16 v0, v39

    if-ne v0, v4, :cond_6e

    .line 2282
    const/16 v26, 0x0

    .line 2283
    .local v26, "bitPos":I
    if-eqz v28, :cond_5a

    .line 2284
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_17
    move/from16 v0, v42

    move/from16 v1, v54

    if-ge v0, v1, :cond_31

    .line 2285
    aget-byte v21, v44, v42

    .line 2286
    .restart local v21    # "b":B
    if-eqz v21, :cond_58

    .line 2287
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_47

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2288
    :cond_47
    const/4 v4, 0x1

    move/from16 v0, v26

    if-ne v0, v4, :cond_48

    add-int/lit8 v43, v43, 0x1

    .line 2289
    :cond_48
    and-int/lit8 v4, v21, 0x40

    if-eqz v4, :cond_49

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2290
    :cond_49
    const/4 v4, 0x2

    move/from16 v0, v26

    if-ne v0, v4, :cond_4a

    add-int/lit8 v43, v43, 0x1

    .line 2291
    :cond_4a
    and-int/lit8 v4, v21, 0x20

    if-eqz v4, :cond_4b

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2292
    :cond_4b
    if-nez v26, :cond_4c

    add-int/lit8 v43, v43, 0x1

    .line 2293
    :cond_4c
    and-int/lit8 v4, v21, 0x10

    if-eqz v4, :cond_4d

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2294
    :cond_4d
    const/4 v4, 0x1

    move/from16 v0, v26

    if-ne v0, v4, :cond_4e

    add-int/lit8 v43, v43, 0x1

    .line 2295
    :cond_4e
    and-int/lit8 v4, v21, 0x8

    if-eqz v4, :cond_4f

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2296
    :cond_4f
    const/4 v4, 0x2

    move/from16 v0, v26

    if-ne v0, v4, :cond_50

    add-int/lit8 v43, v43, 0x1

    .line 2297
    :cond_50
    and-int/lit8 v4, v21, 0x4

    if-eqz v4, :cond_51

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2298
    :cond_51
    if-nez v26, :cond_52

    add-int/lit8 v43, v43, 0x1

    .line 2299
    :cond_52
    and-int/lit8 v4, v21, 0x2

    if-eqz v4, :cond_53

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2300
    :cond_53
    const/4 v4, 0x1

    move/from16 v0, v26

    if-ne v0, v4, :cond_54

    add-int/lit8 v43, v43, 0x1

    .line 2301
    :cond_54
    and-int/lit8 v4, v21, 0x1

    if-eqz v4, :cond_55

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2302
    :cond_55
    const/4 v4, 0x2

    move/from16 v0, v26

    if-ne v0, v4, :cond_56

    add-int/lit8 v43, v43, 0x1

    .line 2308
    :cond_56
    :goto_18
    add-int/lit8 v26, v26, 0x1

    .line 2309
    const/4 v4, 0x3

    move/from16 v0, v26

    if-ne v0, v4, :cond_57

    const/16 v26, 0x0

    .line 2284
    :cond_57
    add-int/lit8 v42, v42, 0x1

    goto/16 :goto_17

    .line 2305
    :cond_58
    if-nez v26, :cond_59

    add-int/lit8 v43, v43, 0x2

    goto :goto_18

    .line 2306
    :cond_59
    add-int/lit8 v43, v43, 0x3

    goto :goto_18

    .line 2312
    .end local v21    # "b":B
    .end local v42    # "j":I
    :cond_5a
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_19
    move/from16 v0, v42

    move/from16 v1, v54

    if-ge v0, v1, :cond_31

    .line 2313
    aget-byte v21, v44, v42

    .line 2314
    .restart local v21    # "b":B
    const/4 v4, -0x1

    move/from16 v0, v21

    if-eq v0, v4, :cond_6c

    .line 2315
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-nez v4, :cond_5b

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2316
    :cond_5b
    const/4 v4, 0x1

    move/from16 v0, v26

    if-ne v0, v4, :cond_5c

    add-int/lit8 v43, v43, 0x1

    .line 2317
    :cond_5c
    and-int/lit8 v4, v21, 0x40

    if-nez v4, :cond_5d

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2318
    :cond_5d
    const/4 v4, 0x2

    move/from16 v0, v26

    if-ne v0, v4, :cond_5e

    add-int/lit8 v43, v43, 0x1

    .line 2319
    :cond_5e
    and-int/lit8 v4, v21, 0x20

    if-nez v4, :cond_5f

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2320
    :cond_5f
    if-nez v26, :cond_60

    add-int/lit8 v43, v43, 0x1

    .line 2321
    :cond_60
    and-int/lit8 v4, v21, 0x10

    if-nez v4, :cond_61

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2322
    :cond_61
    const/4 v4, 0x1

    move/from16 v0, v26

    if-ne v0, v4, :cond_62

    add-int/lit8 v43, v43, 0x1

    .line 2323
    :cond_62
    and-int/lit8 v4, v21, 0x8

    if-nez v4, :cond_63

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2324
    :cond_63
    const/4 v4, 0x2

    move/from16 v0, v26

    if-ne v0, v4, :cond_64

    add-int/lit8 v43, v43, 0x1

    .line 2325
    :cond_64
    and-int/lit8 v4, v21, 0x4

    if-nez v4, :cond_65

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2326
    :cond_65
    if-nez v26, :cond_66

    add-int/lit8 v43, v43, 0x1

    .line 2327
    :cond_66
    and-int/lit8 v4, v21, 0x2

    if-nez v4, :cond_67

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2328
    :cond_67
    const/4 v4, 0x1

    move/from16 v0, v26

    if-ne v0, v4, :cond_68

    add-int/lit8 v43, v43, 0x1

    .line 2329
    :cond_68
    and-int/lit8 v4, v21, 0x1

    if-nez v4, :cond_69

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x1c

    aput v4, v41, v43

    .line 2330
    :cond_69
    const/4 v4, 0x2

    move/from16 v0, v26

    if-ne v0, v4, :cond_6a

    add-int/lit8 v43, v43, 0x1

    .line 2336
    :cond_6a
    :goto_1a
    add-int/lit8 v26, v26, 0x1

    .line 2337
    const/4 v4, 0x3

    move/from16 v0, v26

    if-ne v0, v4, :cond_6b

    const/16 v26, 0x0

    .line 2312
    :cond_6b
    add-int/lit8 v42, v42, 0x1

    goto/16 :goto_19

    .line 2333
    :cond_6c
    if-nez v26, :cond_6d

    add-int/lit8 v43, v43, 0x2

    goto :goto_1a

    .line 2334
    :cond_6d
    add-int/lit8 v43, v43, 0x3

    goto :goto_1a

    .line 2341
    .end local v21    # "b":B
    .end local v26    # "bitPos":I
    .end local v42    # "j":I
    :cond_6e
    const/4 v4, 0x4

    move/from16 v0, v39

    if-ne v0, v4, :cond_31

    .line 2342
    if-eqz v28, :cond_78

    .line 2343
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_1b
    move/from16 v0, v42

    move/from16 v1, v54

    if-ge v0, v1, :cond_31

    .line 2344
    aget-byte v21, v44, v42

    .line 2345
    .restart local v21    # "b":B
    if-eqz v21, :cond_77

    .line 2346
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_6f

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2347
    :cond_6f
    and-int/lit8 v4, v21, 0x40

    if-eqz v4, :cond_70

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2348
    :cond_70
    and-int/lit8 v4, v21, 0x20

    if-eqz v4, :cond_71

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2349
    :cond_71
    and-int/lit8 v4, v21, 0x10

    if-eqz v4, :cond_72

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0xf

    aput v4, v41, v43

    .line 2350
    :cond_72
    add-int/lit8 v43, v43, 0x1

    .line 2351
    and-int/lit8 v4, v21, 0x8

    if-eqz v4, :cond_73

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2352
    :cond_73
    and-int/lit8 v4, v21, 0x4

    if-eqz v4, :cond_74

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2353
    :cond_74
    and-int/lit8 v4, v21, 0x2

    if-eqz v4, :cond_75

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2354
    :cond_75
    and-int/lit8 v4, v21, 0x1

    if-eqz v4, :cond_76

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0xf

    aput v4, v41, v43

    .line 2355
    :cond_76
    add-int/lit8 v43, v43, 0x1

    .line 2343
    :goto_1c
    add-int/lit8 v42, v42, 0x1

    goto :goto_1b

    .line 2358
    :cond_77
    add-int/lit8 v43, v43, 0x2

    goto :goto_1c

    .line 2362
    .end local v21    # "b":B
    .end local v42    # "j":I
    :cond_78
    const/16 v42, 0x0

    .restart local v42    # "j":I
    :goto_1d
    move/from16 v0, v42

    move/from16 v1, v54

    if-ge v0, v1, :cond_31

    .line 2363
    aget-byte v21, v44, v42

    .line 2364
    .restart local v21    # "b":B
    const/4 v4, -0x1

    move/from16 v0, v21

    if-eq v0, v4, :cond_81

    .line 2365
    move/from16 v0, v21

    and-int/lit16 v4, v0, 0x80

    if-nez v4, :cond_79

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2366
    :cond_79
    and-int/lit8 v4, v21, 0x40

    if-nez v4, :cond_7a

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2367
    :cond_7a
    and-int/lit8 v4, v21, 0x20

    if-nez v4, :cond_7b

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2368
    :cond_7b
    and-int/lit8 v4, v21, 0x10

    if-nez v4, :cond_7c

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0xf

    aput v4, v41, v43

    .line 2369
    :cond_7c
    add-int/lit8 v43, v43, 0x1

    .line 2370
    and-int/lit8 v4, v21, 0x8

    if-nez v4, :cond_7d

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2371
    :cond_7d
    and-int/lit8 v4, v21, 0x4

    if-nez v4, :cond_7e

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2372
    :cond_7e
    and-int/lit8 v4, v21, 0x2

    if-nez v4, :cond_7f

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0x10

    aput v4, v41, v43

    .line 2373
    :cond_7f
    and-int/lit8 v4, v21, 0x1

    if-nez v4, :cond_80

    aget v4, v41, v43

    add-int/lit8 v4, v4, 0xf

    aput v4, v41, v43

    .line 2374
    :cond_80
    add-int/lit8 v43, v43, 0x1

    .line 2362
    :goto_1e
    add-int/lit8 v42, v42, 0x1

    goto :goto_1d

    .line 2377
    :cond_81
    add-int/lit8 v43, v43, 0x2

    goto :goto_1e

    .line 2385
    .end local v21    # "b":B
    .end local v42    # "j":I
    :cond_82
    aget v4, v41, v43

    aget v4, v46, v4

    aput v4, v3, v43
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2

    .line 2384
    add-int/lit8 v43, v43, 0x1

    goto/16 :goto_13

    .line 2179
    :cond_83
    add-int/lit8 v40, v40, 0x1

    goto/16 :goto_8

    .end local v43    # "k":I
    :cond_84
    move-object/from16 v12, v32

    .end local v32    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_a
.end method

.method public makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 10
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 172
    const/4 v9, 0x0

    .line 174
    .local v9, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :try_start_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->bImageMask:Z

    if-eqz v0, :cond_1

    .line 176
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageMask(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 209
    :cond_0
    :goto_0
    return-object v9

    .line 177
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v0, :cond_2

    .line 179
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedMaskedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 180
    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/CCITTFaxStream;

    if-eqz v0, :cond_3

    .line 182
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromCCITT(Lcom/cerience/reader/render/PDFObserver;IIZIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 183
    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/DCTStream;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->bHasSpecialDecode:Z

    if-nez v0, :cond_4

    .line 186
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromDCT(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 188
    goto :goto_0

    .line 189
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/FlateStream;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v0, Lcom/cerience/reader/pdf/FlateStream;

    iget-object v0, v0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v0, Lcom/cerience/reader/pdf/FlateStream;

    iget-object v0, v0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/StreamPredictor;->getPredictorValue()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_5

    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_5

    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v1

    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v0, Lcom/cerience/reader/pdf/FlateStream;

    iget-object v0, v0, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/StreamPredictor;->getBits()I

    move-result v0

    if-ne v1, v0, :cond_5

    .line 191
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromFlateWithPred(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 192
    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/FastFlateStream;

    if-eqz v0, :cond_6

    .line 194
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromFlate(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 195
    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream;

    if-eqz v0, :cond_7

    .line 197
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromJBIG2(Lcom/cerience/reader/render/PDFObserver;IIZIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 198
    goto/16 :goto_0

    :cond_7
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/JPXStream;

    if-eqz v0, :cond_8

    .line 200
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromJPX(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v9

    .line 201
    goto/16 :goto_0

    .line 202
    :cond_8
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v0, v0, Lcom/cerience/reader/pdf/EOFStream;

    if-nez v0, :cond_0

    .line 204
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v9

    goto/16 :goto_0

    .line 207
    :catch_0
    move-exception v0

    goto/16 :goto_0

    .line 206
    :catch_1
    move-exception v0

    goto/16 :goto_0
.end method

.method public makeEncodedImageFromCCITT(Lcom/cerience/reader/render/PDFObserver;IIZIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 35
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "bMasked"    # Z
    .param p5, "minScaleFactorA"    # I
    .param p6, "maxScaleFactorA"    # I
    .param p7, "startPercent"    # I
    .param p8, "stopPercent"    # I

    .prologue
    .line 395
    const/16 v26, 0x0

    .line 397
    .local v26, "curProgress":I
    const/16 v27, 0x0

    .line 399
    .local v27, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-boolean v8, v0, Lcom/cerience/reader/pdf/EncImageObj;->bInvert:Z

    .line 400
    .local v8, "bInvertImage":Z
    if-nez p4, :cond_0

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    if-eqz v4, :cond_0

    .line 401
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getLookup()[[I

    move-result-object v32

    .line 402
    .local v32, "lookup":[[I
    const/4 v4, 0x0

    aget-object v4, v32, v4

    const/4 v5, 0x0

    aget v4, v4, v5

    if-eqz v4, :cond_2

    const/4 v8, 0x1

    .line 406
    .end local v32    # "lookup":[[I
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v3, Lcom/cerience/reader/pdf/CCITTFaxStream;

    .line 408
    .local v3, "ccittStr":Lcom/cerience/reader/pdf/CCITTFaxStream;
    :try_start_0
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CCITTFaxStream;->reset()V

    .line 409
    new-instance v2, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-direct/range {v2 .. v8}, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;-><init>(Lcom/cerience/reader/pdf/CCITTFaxStream;IIIIZ)V

    .line 410
    .local v2, "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->getGrayWidth()I

    move-result v12

    .line 411
    .local v12, "encImgWidth":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->getGrayHeight()I

    move-result v28

    .line 413
    .local v28, "encImgHeight":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/2addr v4, v12

    add-int/lit8 v4, v4, -0x1

    div-int/2addr v4, v12

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    .line 414
    const/16 v33, 0x0

    .line 415
    .local v33, "maskColor":I
    if-eqz p4, :cond_1

    .line 416
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    shl-int/lit8 v4, v4, 0x10

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    shl-int/lit8 v5, v5, 0x8

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    add-int v33, v4, v5

    .line 419
    :cond_1
    new-array v0, v12, [I

    move-object/from16 v29, v0

    .line 420
    .local v29, "grayBuf":[I
    new-array v10, v12, [I

    .line 422
    .local v10, "pixelBuf":[I
    new-array v0, v12, [I

    move-object/from16 v30, v0

    .line 423
    .local v30, "grayBufCopy":[I
    new-array v0, v12, [I

    move-object/from16 v34, v0

    .line 424
    .local v34, "pixelBufCopy":[I
    if-eqz p4, :cond_3

    .line 425
    move-object/from16 v0, v34

    move/from16 v1, v33

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 429
    :goto_1
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v28

    invoke-static {v12, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 430
    .local v9, "bitmap":Landroid/graphics/Bitmap;
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_2
    move/from16 v0, v28

    if-lt v14, v0, :cond_4

    .line 468
    :goto_3
    if-eqz v9, :cond_c

    .line 470
    move/from16 v0, p5

    int-to-float v4, v0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v0, v4

    move/from16 v21, v0

    .line 471
    .local v21, "minScaleFactor":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    div-int v4, p6, v4

    const/4 v5, 0x1

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v22

    .line 472
    .local v22, "maxScaleFactor":I
    new-instance v15, Lcom/cerience/reader/render/EncodedImage;

    sget-object v17, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v18, 0x50

    .line 473
    const/16 v23, 0x1

    move-object/from16 v16, v9

    move/from16 v19, v12

    move/from16 v20, v28

    .line 472
    invoke-direct/range {v15 .. v23}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 481
    .end local v2    # "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    .end local v9    # "bitmap":Landroid/graphics/Bitmap;
    .end local v10    # "pixelBuf":[I
    .end local v12    # "encImgWidth":I
    .end local v14    # "i":I
    .end local v21    # "minScaleFactor":I
    .end local v22    # "maxScaleFactor":I
    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v28    # "encImgHeight":I
    .end local v29    # "grayBuf":[I
    .end local v30    # "grayBufCopy":[I
    .end local v33    # "maskColor":I
    .end local v34    # "pixelBufCopy":[I
    .local v15, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_4
    return-object v15

    .line 402
    .end local v3    # "ccittStr":Lcom/cerience/reader/pdf/CCITTFaxStream;
    .end local v15    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v32    # "lookup":[[I
    :cond_2
    const/4 v8, 0x0

    goto/16 :goto_0

    .line 427
    .end local v32    # "lookup":[[I
    .restart local v2    # "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    .restart local v3    # "ccittStr":Lcom/cerience/reader/pdf/CCITTFaxStream;
    .restart local v10    # "pixelBuf":[I
    .restart local v12    # "encImgWidth":I
    .restart local v28    # "encImgHeight":I
    .restart local v29    # "grayBuf":[I
    .restart local v30    # "grayBufCopy":[I
    .restart local v33    # "maskColor":I
    .restart local v34    # "pixelBufCopy":[I
    :cond_3
    const/4 v4, -0x1

    move-object/from16 v0, v34

    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([II)V

    goto :goto_1

    .line 476
    .end local v2    # "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    .end local v10    # "pixelBuf":[I
    .end local v12    # "encImgWidth":I
    .end local v28    # "encImgHeight":I
    .end local v29    # "grayBuf":[I
    .end local v30    # "grayBufCopy":[I
    .end local v33    # "maskColor":I
    .end local v34    # "pixelBufCopy":[I
    :catch_0
    move-exception v4

    move-object/from16 v15, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v15    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_4

    .line 432
    .end local v15    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    .restart local v9    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v10    # "pixelBuf":[I
    .restart local v12    # "encImgWidth":I
    .restart local v14    # "i":I
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImgHeight":I
    .restart local v29    # "grayBuf":[I
    .restart local v30    # "grayBufCopy":[I
    .restart local v33    # "maskColor":I
    .restart local v34    # "pixelBufCopy":[I
    :cond_4
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, v30

    move-object/from16 v1, v29

    invoke-static {v0, v4, v1, v5, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 433
    const/4 v4, 0x0

    move-object/from16 v0, v29

    invoke-virtual {v2, v0, v4}, Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;->getNextLine([II)Z

    move-result v25

    .line 434
    .local v25, "bBlankLine":Z
    if-nez v25, :cond_a

    .line 436
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, v34

    invoke-static {v0, v4, v10, v5, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 437
    if-eqz p4, :cond_8

    .line 439
    const/16 v31, 0x0

    .local v31, "j":I
    :goto_5
    move/from16 v0, v31

    if-lt v0, v12, :cond_6

    .line 454
    :cond_5
    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1

    move v15, v12

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 459
    .end local v31    # "j":I
    :goto_6
    rem-int/lit8 v4, v14, 0x8

    if-nez v4, :cond_b

    move-object/from16 v13, p1

    move/from16 v15, v28

    move/from16 v16, v26

    move/from16 v17, p7

    move/from16 v18, p8

    .line 460
    invoke-static/range {v13 .. v18}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v26

    .line 461
    if-eqz p1, :cond_b

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_b

    .line 462
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 463
    const/4 v9, 0x0

    .line 464
    goto/16 :goto_3

    .line 440
    .restart local v31    # "j":I
    :cond_6
    aget v24, v29, v31

    .line 441
    .local v24, "b":I
    if-eqz v24, :cond_7

    .line 442
    aget v4, v10, v31

    const/high16 v5, 0x1000000

    mul-int v5, v5, v24

    or-int/2addr v4, v5

    aput v4, v10, v31

    .line 439
    :cond_7
    add-int/lit8 v31, v31, 0x1

    goto :goto_5

    .line 447
    .end local v24    # "b":I
    .end local v31    # "j":I
    :cond_8
    const/16 v31, 0x0

    .restart local v31    # "j":I
    :goto_7
    move/from16 v0, v31

    if-ge v0, v12, :cond_5

    .line 448
    aget v24, v29, v31

    .line 449
    .restart local v24    # "b":I
    if-eqz v24, :cond_9

    .line 450
    const v4, 0x10101

    mul-int v4, v4, v24

    xor-int/lit8 v4, v4, -0x1

    aput v4, v10, v31

    .line 447
    :cond_9
    add-int/lit8 v31, v31, 0x1

    goto :goto_7

    .line 457
    .end local v24    # "b":I
    .end local v31    # "j":I
    :cond_a
    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x1

    move-object v15, v9

    move-object/from16 v16, v34

    move/from16 v18, v12

    move/from16 v20, v14

    move/from16 v21, v12

    invoke-virtual/range {v15 .. v22}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_6

    .line 478
    .end local v2    # "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    .end local v9    # "bitmap":Landroid/graphics/Bitmap;
    .end local v10    # "pixelBuf":[I
    .end local v12    # "encImgWidth":I
    .end local v14    # "i":I
    .end local v25    # "bBlankLine":Z
    .end local v28    # "encImgHeight":I
    .end local v29    # "grayBuf":[I
    .end local v30    # "grayBufCopy":[I
    .end local v33    # "maskColor":I
    .end local v34    # "pixelBufCopy":[I
    :catch_1
    move-exception v4

    move-object/from16 v15, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v15    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_4

    .line 430
    .end local v15    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "encoder":Lcom/cerience/reader/pdf/EncImageObj$CCITTGrayEncoder;
    .restart local v9    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v10    # "pixelBuf":[I
    .restart local v12    # "encImgWidth":I
    .restart local v14    # "i":I
    .restart local v25    # "bBlankLine":Z
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImgHeight":I
    .restart local v29    # "grayBuf":[I
    .restart local v30    # "grayBufCopy":[I
    .restart local v33    # "maskColor":I
    .restart local v34    # "pixelBufCopy":[I
    :cond_b
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_2

    .end local v25    # "bBlankLine":Z
    :cond_c
    move-object/from16 v15, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v15    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_4
.end method

.method public makeEncodedImageFromCMYKFlate(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 68
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 1158
    const/16 v56, 0x0

    .local v56, "pPngR1":I
    const/16 v54, 0x0

    .local v54, "pPngG1":I
    const/16 v53, 0x0

    .local v53, "pPngB1":I
    const/16 v55, 0x0

    .line 1160
    .local v55, "pPngK1":I
    const/16 v34, 0x0

    .local v34, "maskColors0":I
    const/16 v35, 0x0

    .local v35, "maskColors1":I
    const/16 v36, 0x0

    .local v36, "maskColors2":I
    const/16 v37, 0x0

    .line 1161
    .local v37, "maskColors3":I
    const/16 v38, 0x0

    .local v38, "maskColors4":I
    const/16 v39, 0x0

    .local v39, "maskColors5":I
    const/16 v40, 0x0

    .local v40, "maskColors6":I
    const/16 v41, 0x0

    .line 1162
    .local v41, "maskColors7":I
    const/4 v12, 0x0

    .line 1164
    .local v12, "curProgress":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v23

    .line 1165
    .local v23, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v46

    .line 1166
    .local v46, "numPixComps":I
    const/16 v27, 0x0

    .line 1167
    .local v27, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v28, v0

    check-cast v28, Lcom/cerience/reader/pdf/FastFlateStream;

    .line 1168
    .local v28, "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    const/16 v60, 0x8

    .line 1169
    .local v60, "pngBitsPerComponent":I
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/FastFlateStream;->columns:I

    move/from16 v63, v0

    .line 1170
    .local v63, "pngColumns":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v5, v5, v46

    mul-int v5, v5, v23

    add-int/lit8 v5, v5, 0x7

    div-int/lit8 v66, v5, 0x8

    .line 1173
    .local v66, "widthBytes":I
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 1174
    .local v6, "encImgWidth":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v18, v0

    .line 1178
    .local v18, "encImgHeight":I
    :try_start_0
    move-object/from16 v0, v28

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/16 v7, 0xa

    if-lt v5, v7, :cond_0

    .line 1179
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/pdf/FastFlateStream;->bitsPerComponent:I

    move/from16 v60, v0

    .line 1181
    :cond_0
    mul-int v5, v63, v60

    add-int/lit8 v5, v5, 0x1

    div-int/lit8 v24, v5, 0x2

    .line 1182
    .local v24, "bytesBetweenPred":I
    add-int/lit8 v5, v63, 0x1

    div-int/lit8 v5, v5, 0x2

    add-int/lit8 v64, v5, 0x1

    .line 1183
    .local v64, "pngWidthToRead":I
    move/from16 v61, v64

    .line 1184
    .local v61, "pngByteCounter":I
    const/16 v45, 0x0

    .line 1185
    .local v45, "nextLinePredOffset":I
    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/pdf/FastFlateStream;->reset()V

    .line 1186
    const/4 v3, 0x0

    .line 1192
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->max(II)I

    move-result v65

    .line 1194
    .local v65, "scaleFactor":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v7, v65, -0x1

    add-int/2addr v5, v7

    div-int v6, v5, v65

    .line 1195
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v7, v65, -0x1

    add-int/2addr v5, v7

    div-int v18, v5, v65

    .line 1197
    new-array v4, v6, [I

    .line 1198
    .local v4, "bitmapData":[I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_1

    .line 1200
    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1215
    :goto_0
    add-int/lit8 v5, v66, 0x10

    new-array v0, v5, [B

    move-object/from16 v33, v0

    .line 1216
    .local v33, "lineBuf":[B
    const/4 v8, 0x0

    .line 1218
    .local v8, "encImgRow":I
    add-int/lit8 v5, v65, -0x1

    mul-int v25, v46, v5

    .line 1219
    .local v25, "bytesToSkip":I
    const/16 v29, 0x0

    .local v29, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v29

    if-lt v0, v5, :cond_2

    .line 1516
    :goto_2
    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/pdf/FastFlateStream;->close()V

    .line 1517
    if-eqz v3, :cond_36

    .line 1518
    move/from16 v0, p4

    int-to-float v5, v0

    move/from16 v0, v65

    int-to-float v7, v0

    div-float/2addr v5, v7

    float-to-double v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v0, v9

    move/from16 v19, v0

    .line 1519
    .local v19, "minScaleFactor":I
    div-int v5, p5, v65

    const/4 v7, 0x1

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 1520
    .local v20, "maxScaleFactor":I
    new-instance v13, Lcom/cerience/reader/render/EncodedImage;

    sget-object v15, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v16, 0x50

    .line 1521
    const/16 v21, 0x1

    move-object v14, v3

    move/from16 v17, v6

    .line 1520
    invoke-direct/range {v13 .. v21}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 1530
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "bitmapData":[I
    .end local v8    # "encImgRow":I
    .end local v19    # "minScaleFactor":I
    .end local v20    # "maxScaleFactor":I
    .end local v24    # "bytesBetweenPred":I
    .end local v25    # "bytesToSkip":I
    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v29    # "i":I
    .end local v33    # "lineBuf":[B
    .end local v45    # "nextLinePredOffset":I
    .end local v61    # "pngByteCounter":I
    .end local v64    # "pngWidthToRead":I
    .end local v65    # "scaleFactor":I
    .local v13, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_3
    return-object v13

    .line 1204
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v4    # "bitmapData":[I
    .restart local v24    # "bytesBetweenPred":I
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v45    # "nextLinePredOffset":I
    .restart local v61    # "pngByteCounter":I
    .restart local v64    # "pngWidthToRead":I
    .restart local v65    # "scaleFactor":I
    :cond_1
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1205
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x0

    aget v34, v5, v7

    .line 1206
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x1

    aget v35, v5, v7

    .line 1207
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x2

    aget v36, v5, v7

    .line 1208
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x3

    aget v37, v5, v7

    .line 1209
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x4

    aget v38, v5, v7

    .line 1210
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x5

    aget v39, v5, v7

    .line 1211
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x6

    aget v40, v5, v7

    .line 1212
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x7

    aget v41, v5, v7

    goto :goto_0

    .line 1220
    .restart local v8    # "encImgRow":I
    .restart local v25    # "bytesToSkip":I
    .restart local v29    # "i":I
    .restart local v33    # "lineBuf":[B
    :cond_2
    const/16 v31, 0x0

    .line 1222
    .local v31, "k":I
    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 1224
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_29

    .line 1225
    move-object/from16 v0, v28

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ge v5, v7, :cond_9

    .line 1226
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v66

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1227
    rem-int v5, v29, v65

    if-nez v5, :cond_3

    .line 1228
    const/16 v42, 0x0

    .line 1229
    .local v42, "n":I
    const/16 v30, 0x0

    .local v30, "j":I
    move/from16 v43, v42

    .end local v42    # "n":I
    .local v43, "n":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .local v32, "k":I
    :goto_4
    move/from16 v0, v30

    if-lt v0, v6, :cond_5

    move/from16 v31, v32

    .line 1501
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v43    # "n":I
    .restart local v31    # "k":I
    :cond_3
    :goto_5
    rem-int v5, v29, v65

    if-nez v5, :cond_4

    .line 1503
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1504
    add-int/lit8 v8, v8, 0x1

    .line 1507
    :cond_4
    rem-int/lit8 v5, v29, 0x8

    if-nez v5, :cond_35

    .line 1508
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v9, p1

    move/from16 v10, v29

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-static/range {v9 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v12

    .line 1509
    if-eqz p1, :cond_35

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v5

    if-eqz v5, :cond_35

    .line 1510
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1511
    const/4 v3, 0x0

    .line 1512
    goto/16 :goto_2

    .line 1230
    .end local v31    # "k":I
    .restart local v30    # "j":I
    .restart local v32    # "k":I
    .restart local v43    # "n":I
    :cond_5
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    and-int/lit16 v0, v5, 0xff

    move/from16 v57, v0

    .line 1231
    .local v57, "pR":I
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    and-int/lit16 v0, v5, 0xff

    move/from16 v49, v0

    .line 1232
    .local v49, "pG":I
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    and-int/lit16 v0, v5, 0xff

    move/from16 v47, v0

    .line 1233
    .local v47, "pB":I
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    and-int/lit16 v0, v5, 0xff

    move/from16 v51, v0

    .line 1234
    .local v51, "pK":I
    const/high16 v26, -0x1000000

    .line 1235
    .local v26, "data":I
    move/from16 v0, v57

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    .local v59, "pX":I
    if-lez v59, :cond_6

    .line 1236
    shl-int/lit8 v5, v59, 0x10

    add-int v26, v26, v5

    .line 1237
    :cond_6
    move/from16 v0, v49

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_7

    .line 1238
    shl-int/lit8 v5, v59, 0x8

    add-int v26, v26, v5

    .line 1239
    :cond_7
    move/from16 v0, v47

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_8

    .line 1240
    add-int v26, v26, v59

    .line 1241
    :cond_8
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "k":I
    .restart local v31    # "k":I
    aput v26, v4, v32

    .line 1242
    add-int v42, v43, v25

    .line 1229
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int/lit8 v30, v30, 0x1

    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    goto/16 :goto_4

    .line 1245
    .end local v26    # "data":I
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v43    # "n":I
    .end local v47    # "pB":I
    .end local v49    # "pG":I
    .end local v51    # "pK":I
    .end local v57    # "pR":I
    .end local v59    # "pX":I
    .restart local v31    # "k":I
    :cond_9
    move-object/from16 v0, v28

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_e

    .line 1247
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v66

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1248
    rem-int v5, v29, v65

    if-nez v5, :cond_3

    .line 1249
    const/16 v42, 0x0

    .line 1250
    .restart local v42    # "n":I
    const/16 v58, 0x0

    .line 1251
    .local v58, "pR1":I
    const/16 v50, 0x0

    .line 1252
    .local v50, "pG1":I
    const/16 v48, 0x0

    .line 1253
    .local v48, "pB1":I
    const/16 v52, 0x0

    .line 1254
    .local v52, "pK1":I
    const/16 v44, 0x0

    .line 1255
    .local v44, "nextByte":I
    const/16 v30, 0x0

    .restart local v30    # "j":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    :goto_6
    move/from16 v0, v30

    if-lt v0, v6, :cond_3c

    move/from16 v31, v32

    .line 1277
    .end local v32    # "k":I
    .restart local v31    # "k":I
    goto/16 :goto_5

    .line 1257
    .end local v31    # "k":I
    .end local v42    # "n":I
    .restart local v32    # "k":I
    .restart local v43    # "n":I
    :cond_a
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v58, v58, v5

    .line 1258
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v50, v50, v5

    .line 1259
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v48, v48, v5

    .line 1260
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v52, v52, v5

    .line 1256
    :goto_7
    move/from16 v0, v43

    move/from16 v1, v44

    if-le v0, v1, :cond_a

    .line 1262
    move/from16 v0, v58

    and-int/lit16 v0, v0, 0xff

    move/from16 v57, v0

    .line 1263
    .restart local v57    # "pR":I
    move/from16 v0, v50

    and-int/lit16 v0, v0, 0xff

    move/from16 v49, v0

    .line 1264
    .restart local v49    # "pG":I
    move/from16 v0, v48

    and-int/lit16 v0, v0, 0xff

    move/from16 v47, v0

    .line 1265
    .restart local v47    # "pB":I
    move/from16 v0, v52

    and-int/lit16 v0, v0, 0xff

    move/from16 v51, v0

    .line 1266
    .restart local v51    # "pK":I
    const/high16 v26, -0x1000000

    .line 1267
    .restart local v26    # "data":I
    move/from16 v0, v57

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    .restart local v59    # "pX":I
    if-lez v59, :cond_b

    .line 1268
    shl-int/lit8 v5, v59, 0x10

    add-int v26, v26, v5

    .line 1269
    :cond_b
    move/from16 v0, v49

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_c

    .line 1270
    shl-int/lit8 v5, v59, 0x8

    add-int v26, v26, v5

    .line 1271
    :cond_c
    move/from16 v0, v47

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_d

    .line 1272
    add-int v26, v26, v59

    .line 1273
    :cond_d
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "k":I
    .restart local v31    # "k":I
    aput v26, v4, v32

    .line 1274
    add-int v44, v43, v25

    .line 1255
    add-int/lit8 v30, v30, 0x1

    move/from16 v42, v43

    .end local v43    # "n":I
    .restart local v42    # "n":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    goto :goto_6

    .line 1279
    .end local v26    # "data":I
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v42    # "n":I
    .end local v44    # "nextByte":I
    .end local v47    # "pB":I
    .end local v48    # "pB1":I
    .end local v49    # "pG":I
    .end local v50    # "pG1":I
    .end local v51    # "pK":I
    .end local v52    # "pK1":I
    .end local v57    # "pR":I
    .end local v58    # "pR1":I
    .end local v59    # "pX":I
    .restart local v31    # "k":I
    :cond_e
    add-int/lit8 v67, v66, 0x1

    .line 1281
    .local v67, "widthToRead":I
    const/4 v5, 0x4

    move/from16 v0, v60

    if-ne v0, v5, :cond_11

    .line 1282
    add-int/lit8 v67, v66, 0x2

    .line 1287
    :cond_f
    :goto_8
    const/4 v5, 0x1

    move/from16 v0, v60

    if-ne v0, v5, :cond_10

    rem-int/lit8 v5, v63, 0x2

    const/4 v7, 0x1

    if-eq v5, v7, :cond_1f

    .line 1289
    :cond_10
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v67

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1290
    rem-int v5, v29, v65

    if-nez v5, :cond_3

    .line 1291
    const/16 v42, 0x0

    .line 1292
    .restart local v42    # "n":I
    add-int/lit8 v42, v42, 0x1

    .line 1293
    add-int/lit8 v45, v24, 0x1

    .line 1294
    const/16 v58, 0x0

    .line 1295
    .restart local v58    # "pR1":I
    const/16 v50, 0x0

    .line 1296
    .restart local v50    # "pG1":I
    const/16 v48, 0x0

    .line 1297
    .restart local v48    # "pB1":I
    const/16 v52, 0x0

    .line 1298
    .restart local v52    # "pK1":I
    move/from16 v44, v42

    .line 1299
    .restart local v44    # "nextByte":I
    const/16 v30, 0x0

    .restart local v30    # "j":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    :goto_9
    move/from16 v0, v30

    if-lt v0, v6, :cond_12

    move/from16 v31, v32

    .line 1377
    .end local v32    # "k":I
    .restart local v31    # "k":I
    goto/16 :goto_5

    .line 1283
    .end local v30    # "j":I
    .end local v42    # "n":I
    .end local v44    # "nextByte":I
    .end local v48    # "pB1":I
    .end local v50    # "pG1":I
    .end local v52    # "pK1":I
    .end local v58    # "pR1":I
    :cond_11
    const/4 v5, 0x1

    move/from16 v0, v60

    if-ne v0, v5, :cond_f

    .line 1285
    mul-int/lit8 v5, v63, 0x4

    add-int/lit8 v5, v5, 0x7

    div-int/lit8 v5, v5, 0x8

    add-int/lit8 v5, v5, 0x1

    mul-int/lit8 v67, v5, 0x8

    goto :goto_8

    .line 1300
    .end local v31    # "k":I
    .restart local v30    # "j":I
    .restart local v32    # "k":I
    .restart local v42    # "n":I
    .restart local v44    # "nextByte":I
    .restart local v48    # "pB1":I
    .restart local v50    # "pG1":I
    .restart local v52    # "pK1":I
    .restart local v58    # "pR1":I
    :cond_12
    const/16 v5, 0x8

    move/from16 v0, v60

    if-ne v0, v5, :cond_18

    move/from16 v43, v42

    .line 1301
    .end local v42    # "n":I
    .restart local v43    # "n":I
    :goto_a
    move/from16 v0, v43

    move/from16 v1, v44

    if-le v0, v1, :cond_17

    move/from16 v42, v43

    .line 1362
    .end local v43    # "n":I
    .restart local v42    # "n":I
    :cond_13
    :goto_b
    move/from16 v0, v58

    and-int/lit16 v0, v0, 0xff

    move/from16 v57, v0

    .line 1363
    .restart local v57    # "pR":I
    move/from16 v0, v50

    and-int/lit16 v0, v0, 0xff

    move/from16 v49, v0

    .line 1364
    .restart local v49    # "pG":I
    move/from16 v0, v48

    and-int/lit16 v0, v0, 0xff

    move/from16 v47, v0

    .line 1365
    .restart local v47    # "pB":I
    move/from16 v0, v52

    and-int/lit16 v0, v0, 0xff

    move/from16 v51, v0

    .line 1366
    .restart local v51    # "pK":I
    const/high16 v26, -0x1000000

    .line 1367
    .restart local v26    # "data":I
    move/from16 v0, v57

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    .restart local v59    # "pX":I
    if-lez v59, :cond_14

    .line 1368
    shl-int/lit8 v5, v59, 0x10

    add-int v26, v26, v5

    .line 1369
    :cond_14
    move/from16 v0, v49

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_15

    .line 1370
    shl-int/lit8 v5, v59, 0x8

    add-int v26, v26, v5

    .line 1371
    :cond_15
    move/from16 v0, v47

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_16

    .line 1372
    add-int v26, v26, v59

    .line 1373
    :cond_16
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "k":I
    .restart local v31    # "k":I
    aput v26, v4, v32

    .line 1374
    add-int v44, v42, v25

    .line 1299
    add-int/lit8 v30, v30, 0x1

    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    goto :goto_9

    .line 1302
    .end local v26    # "data":I
    .end local v42    # "n":I
    .end local v47    # "pB":I
    .end local v49    # "pG":I
    .end local v51    # "pK":I
    .end local v57    # "pR":I
    .end local v59    # "pX":I
    .restart local v43    # "n":I
    :cond_17
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v58, v58, v5

    .line 1303
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v50, v50, v5

    .line 1304
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v48, v48, v5

    .line 1305
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v52, v52, v5

    goto :goto_a

    .line 1308
    .end local v43    # "n":I
    .restart local v42    # "n":I
    :cond_18
    const/4 v5, 0x4

    move/from16 v0, v60

    if-ne v0, v5, :cond_3b

    .line 1310
    :goto_c
    move/from16 v0, v42

    move/from16 v1, v44

    if-gt v0, v1, :cond_13

    .line 1311
    move/from16 v0, v42

    move/from16 v1, v45

    if-ne v0, v1, :cond_3a

    .line 1312
    add-int/lit8 v42, v42, 0x1

    .line 1313
    add-int v45, v42, v24

    .line 1314
    const/16 v52, 0x0

    move/from16 v48, v52

    move/from16 v50, v52

    move/from16 v58, v52

    move/from16 v43, v42

    .line 1316
    .end local v42    # "n":I
    .restart local v43    # "n":I
    :goto_d
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v58, v48, v5

    .line 1317
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v50, v52, v5

    .line 1318
    move/from16 v0, v43

    move/from16 v1, v45

    if-ne v0, v1, :cond_19

    .line 1319
    add-int/lit8 v42, v43, 0x1

    .line 1320
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int v45, v42, v24

    .line 1321
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v48, v33, v42

    .line 1322
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v52, v33, v43

    .line 1323
    goto :goto_c

    .line 1324
    .end local v42    # "n":I
    .restart local v43    # "n":I
    :cond_19
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v48, v58, v5

    .line 1325
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v52, v50, v5

    move/from16 v42, v43

    .end local v43    # "n":I
    .restart local v42    # "n":I
    goto :goto_c

    .line 1331
    .end local v42    # "n":I
    .restart local v43    # "n":I
    :cond_1a
    move/from16 v0, v43

    move/from16 v1, v45

    if-ne v0, v1, :cond_1b

    .line 1332
    add-int/lit8 v42, v43, 0x1

    .line 1333
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int v45, v42, v24

    .line 1334
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v58, v33, v42

    .line 1338
    :goto_e
    move/from16 v0, v43

    move/from16 v1, v45

    if-ne v0, v1, :cond_1c

    .line 1339
    add-int/lit8 v42, v43, 0x1

    .line 1340
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int v45, v42, v24

    .line 1341
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v50, v33, v42

    .line 1345
    :goto_f
    move/from16 v0, v43

    move/from16 v1, v45

    if-ne v0, v1, :cond_1d

    .line 1346
    add-int/lit8 v42, v43, 0x1

    .line 1347
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int v45, v42, v24

    .line 1348
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v48, v33, v42

    .line 1352
    :goto_10
    move/from16 v0, v43

    move/from16 v1, v45

    if-ne v0, v1, :cond_1e

    .line 1353
    add-int/lit8 v42, v43, 0x1

    .line 1354
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int v45, v42, v24

    .line 1355
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v52, v33, v42

    .line 1330
    :goto_11
    move/from16 v0, v43

    move/from16 v1, v44

    if-le v0, v1, :cond_1a

    move/from16 v42, v43

    .end local v43    # "n":I
    .restart local v42    # "n":I
    goto/16 :goto_b

    .line 1336
    .end local v42    # "n":I
    .restart local v43    # "n":I
    :cond_1b
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v58, v52, v5

    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto :goto_e

    .line 1343
    :cond_1c
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v50, v58, v5

    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto :goto_f

    .line 1350
    :cond_1d
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v48, v50, v5

    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto :goto_10

    .line 1357
    :cond_1e
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v52, v48, v5

    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto :goto_11

    .line 1381
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v43    # "n":I
    .end local v44    # "nextByte":I
    .end local v48    # "pB1":I
    .end local v50    # "pG1":I
    .end local v52    # "pK1":I
    .end local v58    # "pR1":I
    .restart local v31    # "k":I
    :cond_1f
    rem-int v5, v29, v65

    if-nez v5, :cond_20

    const/16 v22, 0x1

    .line 1382
    .local v22, "bConvertLine":Z
    :goto_12
    move/from16 v44, v61

    .line 1383
    .restart local v44    # "nextByte":I
    const/16 v30, 0x0

    .restart local v30    # "j":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    :goto_13
    move/from16 v0, v30

    if-lt v0, v6, :cond_39

    move/from16 v31, v32

    .line 1438
    .end local v32    # "k":I
    .restart local v31    # "k":I
    goto/16 :goto_5

    .line 1381
    .end local v22    # "bConvertLine":Z
    .end local v30    # "j":I
    .end local v44    # "nextByte":I
    :cond_20
    const/16 v22, 0x0

    goto :goto_12

    .line 1386
    .end local v31    # "k":I
    .end local v61    # "pngByteCounter":I
    .restart local v22    # "bConvertLine":Z
    .restart local v30    # "j":I
    .restart local v32    # "k":I
    .restart local v44    # "nextByte":I
    .local v62, "pngByteCounter":I
    :cond_21
    move/from16 v0, v62

    move/from16 v1, v64

    if-ne v0, v1, :cond_25

    .line 1387
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v64

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1388
    add-int/lit8 v5, v64, -0x1

    sub-int v44, v44, v5

    .line 1389
    const/16 v61, 0x1

    .line 1390
    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    add-int/lit8 v62, v61, 0x1

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    aget-byte v56, v33, v61

    .line 1394
    :goto_14
    move/from16 v0, v62

    move/from16 v1, v64

    if-ne v0, v1, :cond_26

    .line 1395
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v64

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1396
    add-int/lit8 v5, v64, -0x1

    sub-int v44, v44, v5

    .line 1397
    const/16 v61, 0x1

    .line 1398
    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    add-int/lit8 v62, v61, 0x1

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    aget-byte v54, v33, v61

    .line 1402
    :goto_15
    move/from16 v0, v62

    move/from16 v1, v64

    if-ne v0, v1, :cond_27

    .line 1403
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v64

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1404
    add-int/lit8 v5, v64, -0x1

    sub-int v44, v44, v5

    .line 1405
    const/16 v61, 0x1

    .line 1406
    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    add-int/lit8 v62, v61, 0x1

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    aget-byte v53, v33, v61

    .line 1410
    :goto_16
    move/from16 v0, v62

    move/from16 v1, v64

    if-ne v0, v1, :cond_28

    .line 1411
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v64

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1412
    add-int/lit8 v5, v64, -0x1

    sub-int v44, v44, v5

    .line 1413
    const/16 v61, 0x1

    .line 1414
    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    add-int/lit8 v62, v61, 0x1

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    aget-byte v55, v33, v61

    .line 1385
    :goto_17
    move/from16 v0, v62

    move/from16 v1, v44

    if-le v0, v1, :cond_21

    .line 1420
    if-eqz v22, :cond_38

    .line 1421
    move/from16 v0, v56

    and-int/lit16 v0, v0, 0xff

    move/from16 v57, v0

    .line 1422
    .restart local v57    # "pR":I
    move/from16 v0, v54

    and-int/lit16 v0, v0, 0xff

    move/from16 v49, v0

    .line 1423
    .restart local v49    # "pG":I
    move/from16 v0, v53

    and-int/lit16 v0, v0, 0xff

    move/from16 v47, v0

    .line 1424
    .restart local v47    # "pB":I
    move/from16 v0, v55

    and-int/lit16 v0, v0, 0xff

    move/from16 v51, v0

    .line 1425
    .restart local v51    # "pK":I
    const/high16 v26, -0x1000000

    .line 1426
    .restart local v26    # "data":I
    move/from16 v0, v57

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    .restart local v59    # "pX":I
    if-lez v59, :cond_22

    .line 1427
    shl-int/lit8 v5, v59, 0x10

    add-int v26, v26, v5

    .line 1428
    :cond_22
    move/from16 v0, v49

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_23

    .line 1429
    shl-int/lit8 v5, v59, 0x8

    add-int v26, v26, v5

    .line 1430
    :cond_23
    move/from16 v0, v47

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_24

    .line 1431
    add-int v26, v26, v59

    .line 1432
    :cond_24
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "k":I
    .restart local v31    # "k":I
    aput v26, v4, v32

    .line 1434
    .end local v26    # "data":I
    .end local v47    # "pB":I
    .end local v49    # "pG":I
    .end local v51    # "pK":I
    .end local v57    # "pR":I
    .end local v59    # "pX":I
    :goto_18
    add-int v44, v62, v25

    .line 1383
    add-int/lit8 v30, v30, 0x1

    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    move/from16 v61, v62

    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    goto/16 :goto_13

    .line 1392
    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    :cond_25
    add-int/lit8 v61, v62, 0x1

    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    aget-byte v5, v33, v62

    add-int v56, v55, v5

    move/from16 v62, v61

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    goto/16 :goto_14

    .line 1400
    :cond_26
    add-int/lit8 v61, v62, 0x1

    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    aget-byte v5, v33, v62

    add-int v54, v56, v5

    move/from16 v62, v61

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    goto/16 :goto_15

    .line 1408
    :cond_27
    add-int/lit8 v61, v62, 0x1

    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    aget-byte v5, v33, v62

    add-int v53, v54, v5

    move/from16 v62, v61

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    goto/16 :goto_16

    .line 1416
    :cond_28
    add-int/lit8 v61, v62, 0x1

    .end local v62    # "pngByteCounter":I
    .restart local v61    # "pngByteCounter":I
    aget-byte v5, v33, v62

    add-int v55, v53, v5

    move/from16 v62, v61

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    goto :goto_17

    .line 1439
    .end local v22    # "bConvertLine":Z
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v44    # "nextByte":I
    .end local v62    # "pngByteCounter":I
    .end local v67    # "widthToRead":I
    .restart local v31    # "k":I
    .restart local v61    # "pngByteCounter":I
    :cond_29
    move-object/from16 v0, v28

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ge v5, v7, :cond_2f

    .line 1440
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v66

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1441
    rem-int v5, v29, v65

    if-nez v5, :cond_3

    .line 1442
    const/16 v42, 0x0

    .line 1443
    .restart local v42    # "n":I
    const/16 v30, 0x0

    .restart local v30    # "j":I
    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    :goto_19
    move/from16 v0, v30

    if-lt v0, v6, :cond_2a

    move/from16 v31, v32

    .line 1462
    .end local v32    # "k":I
    .restart local v31    # "k":I
    goto/16 :goto_5

    .line 1444
    .end local v31    # "k":I
    .restart local v32    # "k":I
    :cond_2a
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    and-int/lit16 v0, v5, 0xff

    move/from16 v57, v0

    .line 1445
    .restart local v57    # "pR":I
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    and-int/lit16 v0, v5, 0xff

    move/from16 v49, v0

    .line 1446
    .restart local v49    # "pG":I
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    and-int/lit16 v0, v5, 0xff

    move/from16 v47, v0

    .line 1447
    .restart local v47    # "pB":I
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    and-int/lit16 v0, v5, 0xff

    move/from16 v51, v0

    .line 1448
    .restart local v51    # "pK":I
    const/high16 v26, -0x1000000

    .line 1449
    .restart local v26    # "data":I
    move/from16 v0, v57

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    .restart local v59    # "pX":I
    if-lez v59, :cond_2b

    .line 1450
    shl-int/lit8 v5, v59, 0x10

    add-int v26, v26, v5

    .line 1451
    :cond_2b
    move/from16 v0, v49

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_2c

    .line 1452
    shl-int/lit8 v5, v59, 0x8

    add-int v26, v26, v5

    .line 1453
    :cond_2c
    move/from16 v0, v47

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_2d

    .line 1454
    add-int v26, v26, v59

    .line 1455
    :cond_2d
    move/from16 v0, v57

    move/from16 v1, v34

    if-lt v0, v1, :cond_2e

    move/from16 v0, v57

    move/from16 v1, v35

    if-gt v0, v1, :cond_2e

    move/from16 v0, v49

    move/from16 v1, v36

    if-lt v0, v1, :cond_2e

    move/from16 v0, v49

    move/from16 v1, v37

    if-gt v0, v1, :cond_2e

    move/from16 v0, v47

    move/from16 v1, v38

    if-lt v0, v1, :cond_2e

    move/from16 v0, v47

    move/from16 v1, v39

    if-gt v0, v1, :cond_2e

    move/from16 v0, v51

    move/from16 v1, v40

    if-lt v0, v1, :cond_2e

    move/from16 v0, v51

    move/from16 v1, v41

    if-gt v0, v1, :cond_2e

    .line 1456
    const v5, 0xffffff

    and-int v26, v26, v5

    .line 1458
    :cond_2e
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "k":I
    .restart local v31    # "k":I
    aput v26, v4, v32

    .line 1459
    add-int v42, v43, v25

    .line 1443
    .end local v43    # "n":I
    .restart local v42    # "n":I
    add-int/lit8 v30, v30, 0x1

    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    goto/16 :goto_19

    .line 1462
    .end local v26    # "data":I
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v43    # "n":I
    .end local v47    # "pB":I
    .end local v49    # "pG":I
    .end local v51    # "pK":I
    .end local v57    # "pR":I
    .end local v59    # "pX":I
    .restart local v31    # "k":I
    :cond_2f
    move-object/from16 v0, v28

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_3

    .line 1464
    const/4 v5, 0x0

    move-object/from16 v0, v28

    move-object/from16 v1, v33

    move/from16 v2, v66

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1465
    rem-int v5, v29, v65

    if-nez v5, :cond_3

    .line 1466
    const/16 v42, 0x0

    .line 1467
    .restart local v42    # "n":I
    const/16 v58, 0x0

    .line 1468
    .restart local v58    # "pR1":I
    const/16 v50, 0x0

    .line 1469
    .restart local v50    # "pG1":I
    const/16 v48, 0x0

    .line 1470
    .restart local v48    # "pB1":I
    const/16 v52, 0x0

    .line 1471
    .restart local v52    # "pK1":I
    const/16 v44, 0x0

    .line 1472
    .restart local v44    # "nextByte":I
    const/16 v30, 0x0

    .restart local v30    # "j":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    :goto_1a
    move/from16 v0, v30

    if-lt v0, v6, :cond_37

    move/from16 v31, v32

    .end local v32    # "k":I
    .restart local v31    # "k":I
    goto/16 :goto_5

    .line 1474
    .end local v31    # "k":I
    .end local v42    # "n":I
    .restart local v32    # "k":I
    .restart local v43    # "n":I
    :cond_30
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v58, v58, v5

    .line 1475
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v50, v50, v5

    .line 1476
    add-int/lit8 v42, v43, 0x1

    .end local v43    # "n":I
    .restart local v42    # "n":I
    aget-byte v5, v33, v43

    add-int v48, v48, v5

    .line 1477
    add-int/lit8 v43, v42, 0x1

    .end local v42    # "n":I
    .restart local v43    # "n":I
    aget-byte v5, v33, v42

    add-int v52, v52, v5

    .line 1473
    :goto_1b
    move/from16 v0, v43

    move/from16 v1, v44

    if-le v0, v1, :cond_30

    .line 1479
    move/from16 v0, v58

    and-int/lit16 v0, v0, 0xff

    move/from16 v57, v0

    .line 1480
    .restart local v57    # "pR":I
    move/from16 v0, v50

    and-int/lit16 v0, v0, 0xff

    move/from16 v49, v0

    .line 1481
    .restart local v49    # "pG":I
    move/from16 v0, v48

    and-int/lit16 v0, v0, 0xff

    move/from16 v47, v0

    .line 1482
    .restart local v47    # "pB":I
    move/from16 v0, v52

    and-int/lit16 v0, v0, 0xff

    move/from16 v51, v0

    .line 1483
    .restart local v51    # "pK":I
    const/high16 v26, -0x1000000

    .line 1484
    .restart local v26    # "data":I
    move/from16 v0, v57

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    .restart local v59    # "pX":I
    if-lez v59, :cond_31

    .line 1485
    shl-int/lit8 v5, v59, 0x10

    add-int v26, v26, v5

    .line 1486
    :cond_31
    move/from16 v0, v49

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_32

    .line 1487
    shl-int/lit8 v5, v59, 0x8

    add-int v26, v26, v5

    .line 1488
    :cond_32
    move/from16 v0, v47

    rsub-int v5, v0, 0xff

    sub-int v59, v5, v51

    if-lez v59, :cond_33

    .line 1489
    add-int v26, v26, v59

    .line 1490
    :cond_33
    move/from16 v0, v57

    move/from16 v1, v34

    if-lt v0, v1, :cond_34

    move/from16 v0, v57

    move/from16 v1, v35

    if-gt v0, v1, :cond_34

    move/from16 v0, v49

    move/from16 v1, v36

    if-lt v0, v1, :cond_34

    move/from16 v0, v49

    move/from16 v1, v37

    if-gt v0, v1, :cond_34

    move/from16 v0, v47

    move/from16 v1, v38

    if-lt v0, v1, :cond_34

    move/from16 v0, v47

    move/from16 v1, v39

    if-gt v0, v1, :cond_34

    move/from16 v0, v51

    move/from16 v1, v40

    if-lt v0, v1, :cond_34

    move/from16 v0, v51

    move/from16 v1, v41

    if-gt v0, v1, :cond_34

    .line 1491
    const v5, 0xffffff

    and-int v26, v26, v5

    .line 1493
    :cond_34
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "k":I
    .restart local v31    # "k":I
    aput v26, v4, v32
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 1494
    add-int v44, v43, v25

    .line 1472
    add-int/lit8 v30, v30, 0x1

    move/from16 v42, v43

    .end local v43    # "n":I
    .restart local v42    # "n":I
    move/from16 v32, v31

    .end local v31    # "k":I
    .restart local v32    # "k":I
    goto/16 :goto_1a

    .line 1219
    .end local v26    # "data":I
    .end local v30    # "j":I
    .end local v32    # "k":I
    .end local v42    # "n":I
    .end local v44    # "nextByte":I
    .end local v47    # "pB":I
    .end local v48    # "pB1":I
    .end local v49    # "pG":I
    .end local v50    # "pG1":I
    .end local v51    # "pK":I
    .end local v52    # "pK1":I
    .end local v57    # "pR":I
    .end local v58    # "pR1":I
    .end local v59    # "pX":I
    .restart local v31    # "k":I
    :cond_35
    add-int/lit8 v29, v29, 0x1

    goto/16 :goto_1

    .line 1523
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "bitmapData":[I
    .end local v8    # "encImgRow":I
    .end local v24    # "bytesBetweenPred":I
    .end local v25    # "bytesToSkip":I
    .end local v29    # "i":I
    .end local v31    # "k":I
    .end local v33    # "lineBuf":[B
    .end local v45    # "nextLinePredOffset":I
    .end local v61    # "pngByteCounter":I
    .end local v64    # "pngWidthToRead":I
    .end local v65    # "scaleFactor":I
    :catch_0
    move-exception v5

    move-object/from16 v13, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 1525
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_1
    move-exception v5

    move-object/from16 v13, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 1527
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v5

    move-object/from16 v13, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v4    # "bitmapData":[I
    .restart local v8    # "encImgRow":I
    .restart local v24    # "bytesBetweenPred":I
    .restart local v25    # "bytesToSkip":I
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "i":I
    .restart local v33    # "lineBuf":[B
    .restart local v45    # "nextLinePredOffset":I
    .restart local v61    # "pngByteCounter":I
    .restart local v64    # "pngWidthToRead":I
    .restart local v65    # "scaleFactor":I
    :cond_36
    move-object/from16 v13, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v30    # "j":I
    .restart local v32    # "k":I
    .restart local v42    # "n":I
    .restart local v44    # "nextByte":I
    .restart local v48    # "pB1":I
    .restart local v50    # "pG1":I
    .restart local v52    # "pK1":I
    .restart local v58    # "pR1":I
    :cond_37
    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto/16 :goto_1b

    .end local v43    # "n":I
    .end local v48    # "pB1":I
    .end local v50    # "pG1":I
    .end local v52    # "pK1":I
    .end local v58    # "pR1":I
    .end local v61    # "pngByteCounter":I
    .restart local v22    # "bConvertLine":Z
    .restart local v62    # "pngByteCounter":I
    .restart local v67    # "widthToRead":I
    :cond_38
    move/from16 v31, v32

    .end local v32    # "k":I
    .restart local v31    # "k":I
    goto/16 :goto_18

    .end local v31    # "k":I
    .end local v62    # "pngByteCounter":I
    .restart local v32    # "k":I
    .restart local v61    # "pngByteCounter":I
    :cond_39
    move/from16 v62, v61

    .end local v61    # "pngByteCounter":I
    .restart local v62    # "pngByteCounter":I
    goto/16 :goto_17

    .end local v22    # "bConvertLine":Z
    .end local v62    # "pngByteCounter":I
    .restart local v42    # "n":I
    .restart local v48    # "pB1":I
    .restart local v50    # "pG1":I
    .restart local v52    # "pK1":I
    .restart local v58    # "pR1":I
    .restart local v61    # "pngByteCounter":I
    :cond_3a
    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto/16 :goto_d

    .end local v43    # "n":I
    .restart local v42    # "n":I
    :cond_3b
    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto/16 :goto_11

    .end local v43    # "n":I
    .end local v67    # "widthToRead":I
    .restart local v42    # "n":I
    :cond_3c
    move/from16 v43, v42

    .end local v42    # "n":I
    .restart local v43    # "n":I
    goto/16 :goto_7
.end method

.method public makeEncodedImageFromCMYKFlate1Bit(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 46
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 1538
    const/4 v5, 0x4

    new-array v0, v5, [I

    move-object/from16 v23, v0

    .line 1539
    .local v23, "buf":[I
    const/16 v33, 0x0

    .line 1541
    .local v33, "index":I
    const/16 v38, 0x0

    .local v38, "pC":I
    const/16 v40, 0x0

    .local v40, "pM":I
    const/16 v42, 0x0

    .local v42, "pY":I
    const/16 v39, 0x0

    .line 1542
    .local v39, "pK":I
    const/4 v12, 0x0

    .line 1543
    .local v12, "curProgress":I
    const/16 v29, 0x0

    .line 1544
    .local v29, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v30, v0

    check-cast v30, Lcom/cerience/reader/pdf/FastFlateStream;

    .line 1545
    .local v30, "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    move-object/from16 v0, v30

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->columns:I

    mul-int/lit8 v5, v5, 0x8

    add-int/lit8 v5, v5, 0x1

    div-int/lit8 v44, v5, 0x2

    .line 1546
    .local v44, "widthBytes":I
    add-int/lit8 v26, v44, 0x1

    .line 1547
    .local v26, "bytesBetweenPred":I
    move/from16 v24, v26

    .line 1548
    .local v24, "byteCounter":I
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->max(II)I

    move-result v43

    .line 1549
    .local v43, "scaleFactor":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v7, v43, -0x1

    add-int/2addr v5, v7

    div-int v6, v5, v43

    .line 1550
    .local v6, "encImgWidth":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v7, v43, -0x1

    add-int/2addr v5, v7

    div-int v18, v5, v43

    .line 1554
    .local v18, "encImgHeight":I
    const/4 v8, 0x0

    .line 1555
    .local v8, "encImgRow":I
    :try_start_0
    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/FastFlateStream;->reset()V

    .line 1556
    new-array v4, v6, [I

    .line 1557
    .local v4, "bitmapData":[I
    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1558
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    add-int/lit8 v5, v44, 0x10

    new-array v0, v5, [B

    move-object/from16 v37, v0

    .line 1559
    .local v37, "lineBuf":[B
    const/16 v32, 0x0

    .local v32, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v32

    if-lt v0, v5, :cond_0

    .line 1640
    :goto_1
    invoke-virtual/range {v30 .. v30}, Lcom/cerience/reader/pdf/FastFlateStream;->close()V

    .line 1641
    if-eqz v3, :cond_19

    .line 1642
    move/from16 v0, p4

    int-to-float v5, v0

    move/from16 v0, v43

    int-to-float v7, v0

    div-float/2addr v5, v7

    float-to-double v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v0, v9

    move/from16 v19, v0

    .line 1643
    .local v19, "minScaleFactor":I
    div-int v5, p5, v43

    const/4 v7, 0x1

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 1644
    .local v20, "maxScaleFactor":I
    new-instance v13, Lcom/cerience/reader/render/EncodedImage;

    sget-object v15, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v16, 0x50

    .line 1645
    const/16 v21, 0x1

    move-object v14, v3

    move/from16 v17, v6

    .line 1644
    invoke-direct/range {v13 .. v21}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 1654
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "bitmapData":[I
    .end local v19    # "minScaleFactor":I
    .end local v20    # "maxScaleFactor":I
    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v32    # "i":I
    .end local v37    # "lineBuf":[B
    .local v13, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_2
    return-object v13

    .line 1560
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v4    # "bitmapData":[I
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v32    # "i":I
    .restart local v37    # "lineBuf":[B
    :cond_0
    const/16 v27, 0x0

    .line 1561
    .local v27, "column":I
    const/16 v35, 0x0

    .line 1562
    .local v35, "k":I
    rem-int v5, v32, v43

    if-nez v5, :cond_3

    const/16 v22, 0x1

    .line 1563
    .local v22, "bConvertLine":Z
    :goto_3
    if-eqz v22, :cond_1

    .line 1564
    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 1565
    :cond_1
    const/16 v34, 0x0

    .local v34, "j":I
    move/from16 v36, v35

    .end local v35    # "k":I
    .local v36, "k":I
    :goto_4
    move/from16 v0, v34

    if-lt v0, v6, :cond_4

    move/from16 v25, v24

    .line 1615
    .end local v24    # "byteCounter":I
    .local v25, "byteCounter":I
    :goto_5
    :try_start_1
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move/from16 v0, v27

    if-lt v0, v5, :cond_16

    .line 1624
    if-eqz v22, :cond_2

    .line 1626
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1627
    add-int/lit8 v8, v8, 0x1

    .line 1631
    :cond_2
    rem-int/lit8 v5, v32, 0x8

    if-nez v5, :cond_18

    .line 1632
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v9, p1

    move/from16 v10, v32

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-static/range {v9 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v12

    .line 1633
    if-eqz p1, :cond_18

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v5

    if-eqz v5, :cond_18

    .line 1634
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3

    .line 1635
    const/4 v3, 0x0

    move/from16 v24, v25

    .line 1636
    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto :goto_1

    .line 1562
    .end local v22    # "bConvertLine":Z
    .end local v34    # "j":I
    .end local v36    # "k":I
    .restart local v35    # "k":I
    :cond_3
    const/16 v22, 0x0

    goto :goto_3

    .line 1566
    .end local v35    # "k":I
    .restart local v22    # "bConvertLine":Z
    .restart local v34    # "j":I
    .restart local v36    # "k":I
    :cond_4
    :try_start_2
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v5, v5, v34

    div-int v45, v5, v6

    .line 1567
    .local v45, "x":I
    const/16 v31, 0x0

    .line 1569
    .local v31, "found":Z
    :cond_5
    move/from16 v0, v24

    move/from16 v1, v26

    if-ne v0, v1, :cond_1d

    .line 1570
    const/4 v5, 0x0

    move-object/from16 v0, v30

    move-object/from16 v1, v37

    move/from16 v2, v26

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1571
    const/16 v24, 0x1

    .line 1572
    const/4 v5, 0x0

    const/4 v7, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x3

    const/4 v11, 0x0

    aput v11, v23, v10

    aput v11, v23, v9

    aput v11, v23, v7

    aput v11, v23, v5
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1573
    const/16 v33, 0x0

    move/from16 v25, v24

    .line 1575
    .end local v24    # "byteCounter":I
    .restart local v25    # "byteCounter":I
    :goto_6
    :try_start_3
    rem-int/lit8 v5, v27, 0x2

    if-nez v5, :cond_10

    .line 1576
    aget v5, v23, v33
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    add-int/lit8 v24, v25, 0x1

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    :try_start_4
    aget-byte v7, v37, v25

    add-int/2addr v5, v7

    aput v5, v23, v33

    .line 1577
    move/from16 v0, v45

    move/from16 v1, v27

    if-ne v0, v1, :cond_7

    .line 1578
    if-eqz v22, :cond_6

    .line 1579
    aget v28, v23, v33

    .line 1580
    .local v28, "data":I
    move/from16 v0, v28

    and-int/lit16 v5, v0, 0x80

    if-nez v5, :cond_c

    const/16 v38, 0x0

    .line 1581
    :goto_7
    and-int/lit8 v5, v28, 0x40

    if-nez v5, :cond_d

    const/16 v40, 0x0

    .line 1582
    :goto_8
    and-int/lit8 v5, v28, 0x20

    if-nez v5, :cond_e

    const/16 v42, 0x0

    .line 1583
    :goto_9
    and-int/lit8 v5, v28, 0x10

    if-nez v5, :cond_f

    const/16 v39, 0x0

    .line 1585
    .end local v28    # "data":I
    :cond_6
    :goto_a
    const/16 v31, 0x1

    .line 1587
    :cond_7
    add-int/lit8 v33, v33, 0x1

    const/4 v5, 0x4

    move/from16 v0, v33

    if-ne v0, v5, :cond_8

    .line 1588
    const/16 v33, 0x0

    .line 1599
    :cond_8
    :goto_b
    add-int/lit8 v27, v27, 0x1

    .line 1600
    if-eqz v31, :cond_5

    .line 1602
    if-eqz v22, :cond_1b

    .line 1603
    const/high16 v28, -0x1000000

    .line 1604
    .restart local v28    # "data":I
    move/from16 v0, v38

    rsub-int v5, v0, 0xff

    sub-int v41, v5, v39

    .local v41, "pX":I
    if-lez v41, :cond_9

    .line 1605
    shl-int/lit8 v5, v41, 0x10

    add-int v28, v28, v5

    .line 1606
    :cond_9
    move/from16 v0, v40

    rsub-int v5, v0, 0xff

    sub-int v41, v5, v39

    if-lez v41, :cond_a

    .line 1607
    shl-int/lit8 v5, v41, 0x8

    add-int v28, v28, v5

    .line 1608
    :cond_a
    move/from16 v0, v42

    rsub-int v5, v0, 0xff

    sub-int v41, v5, v39

    if-lez v41, :cond_b

    .line 1609
    add-int v28, v28, v41

    .line 1610
    :cond_b
    add-int/lit8 v35, v36, 0x1

    .end local v36    # "k":I
    .restart local v35    # "k":I
    aput v28, v4, v36
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 1565
    .end local v28    # "data":I
    .end local v41    # "pX":I
    :goto_c
    add-int/lit8 v34, v34, 0x1

    move/from16 v36, v35

    .end local v35    # "k":I
    .restart local v36    # "k":I
    goto/16 :goto_4

    .line 1580
    .restart local v28    # "data":I
    :cond_c
    const/16 v38, 0xff

    goto :goto_7

    .line 1581
    :cond_d
    const/16 v40, 0xff

    goto :goto_8

    .line 1582
    :cond_e
    const/16 v42, 0xff

    goto :goto_9

    .line 1583
    :cond_f
    const/16 v39, 0xff

    goto :goto_a

    .line 1589
    .end local v24    # "byteCounter":I
    .end local v28    # "data":I
    .restart local v25    # "byteCounter":I
    :cond_10
    move/from16 v0, v45

    move/from16 v1, v27

    if-ne v0, v1, :cond_1c

    .line 1590
    if-eqz v22, :cond_11

    .line 1591
    :try_start_5
    aget v28, v23, v33

    .line 1592
    .restart local v28    # "data":I
    and-int/lit8 v5, v28, 0x8

    if-nez v5, :cond_12

    const/16 v38, 0x0

    .line 1593
    :goto_d
    and-int/lit8 v5, v28, 0x4

    if-nez v5, :cond_13

    const/16 v40, 0x0

    .line 1594
    :goto_e
    and-int/lit8 v5, v28, 0x2

    if-nez v5, :cond_14

    const/16 v42, 0x0

    .line 1595
    :goto_f
    and-int/lit8 v5, v28, 0x1

    if-nez v5, :cond_15

    const/16 v39, 0x0

    .line 1597
    .end local v28    # "data":I
    :cond_11
    :goto_10
    const/16 v31, 0x1

    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto :goto_b

    .line 1592
    .end local v24    # "byteCounter":I
    .restart local v25    # "byteCounter":I
    .restart local v28    # "data":I
    :cond_12
    const/16 v38, 0xff

    goto :goto_d

    .line 1593
    :cond_13
    const/16 v40, 0xff

    goto :goto_e

    .line 1594
    :cond_14
    const/16 v42, 0xff

    goto :goto_f

    .line 1595
    :cond_15
    const/16 v39, 0xff

    goto :goto_10

    .line 1616
    .end local v28    # "data":I
    .end local v31    # "found":Z
    .end local v45    # "x":I
    :cond_16
    rem-int/lit8 v5, v27, 0x2

    if-nez v5, :cond_1a

    .line 1617
    aget v5, v23, v33
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    add-int/lit8 v24, v25, 0x1

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    :try_start_6
    aget-byte v7, v37, v25

    add-int/2addr v5, v7

    aput v5, v23, v33
    :try_end_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    .line 1618
    add-int/lit8 v33, v33, 0x1

    const/4 v5, 0x4

    move/from16 v0, v33

    if-ne v0, v5, :cond_17

    .line 1619
    const/16 v33, 0x0

    .line 1621
    :cond_17
    :goto_11
    add-int/lit8 v27, v27, 0x1

    move/from16 v25, v24

    .end local v24    # "byteCounter":I
    .restart local v25    # "byteCounter":I
    goto/16 :goto_5

    .line 1559
    :cond_18
    add-int/lit8 v32, v32, 0x1

    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto/16 :goto_0

    .line 1647
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "bitmapData":[I
    .end local v22    # "bConvertLine":Z
    .end local v27    # "column":I
    .end local v32    # "i":I
    .end local v34    # "j":I
    .end local v36    # "k":I
    .end local v37    # "lineBuf":[B
    :catch_0
    move-exception v5

    :goto_12
    move-object/from16 v13, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_2

    .line 1649
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_1
    move-exception v5

    :goto_13
    move-object/from16 v13, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_2

    .line 1651
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v5

    :goto_14
    move-object/from16 v13, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_2

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v24    # "byteCounter":I
    .restart local v3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v4    # "bitmapData":[I
    .restart local v22    # "bConvertLine":Z
    .restart local v25    # "byteCounter":I
    .restart local v27    # "column":I
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v32    # "i":I
    .restart local v34    # "j":I
    .restart local v36    # "k":I
    .restart local v37    # "lineBuf":[B
    :catch_3
    move-exception v5

    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto :goto_14

    .line 1649
    .end local v24    # "byteCounter":I
    .restart local v25    # "byteCounter":I
    :catch_4
    move-exception v5

    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto :goto_13

    .line 1647
    .end local v24    # "byteCounter":I
    .restart local v25    # "byteCounter":I
    :catch_5
    move-exception v5

    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto :goto_12

    .end local v22    # "bConvertLine":Z
    .end local v27    # "column":I
    .end local v34    # "j":I
    .end local v36    # "k":I
    :cond_19
    move-object/from16 v13, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_2

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v24    # "byteCounter":I
    .restart local v22    # "bConvertLine":Z
    .restart local v25    # "byteCounter":I
    .restart local v27    # "column":I
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v34    # "j":I
    .restart local v36    # "k":I
    :cond_1a
    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto :goto_11

    .restart local v31    # "found":Z
    .restart local v45    # "x":I
    :cond_1b
    move/from16 v35, v36

    .end local v36    # "k":I
    .restart local v35    # "k":I
    goto/16 :goto_c

    .end local v24    # "byteCounter":I
    .end local v35    # "k":I
    .restart local v25    # "byteCounter":I
    .restart local v36    # "k":I
    :cond_1c
    move/from16 v24, v25

    .end local v25    # "byteCounter":I
    .restart local v24    # "byteCounter":I
    goto/16 :goto_b

    :cond_1d
    move/from16 v25, v24

    .end local v24    # "byteCounter":I
    .restart local v25    # "byteCounter":I
    goto/16 :goto_6
.end method

.method public makeEncodedImageFromDCT(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 62
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 491
    const/4 v6, 0x0

    .line 493
    .local v6, "curProgress":I
    move/from16 v7, p6

    .line 494
    .local v7, "readStartPercent":I
    move/from16 v8, p7

    .line 495
    .local v8, "readStopPercent":I
    move/from16 v17, p6

    .line 496
    .local v17, "convertStartPercent":I
    move/from16 v18, p7

    .line 498
    .local v18, "convertStopPercent":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v52

    .line 501
    .local v52, "numPixComps":I
    const/16 v44, 0x0

    .line 502
    .local v44, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/16 v28, 0x0

    .line 503
    .local v28, "encImgData":[B
    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 504
    .local v12, "encImgWidth":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v24, v0

    .line 505
    .local v24, "encImgHeight":I
    const/16 v37, 0x0

    .line 506
    .local v37, "bCancelled":Z
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v11, 0x0

    aget-wide v15, v3, v11

    const-wide/16 v20, 0x0

    cmpg-double v3, v15, v20

    if-gez v3, :cond_7

    const/16 v38, 0x1

    .line 508
    .local v38, "bInverted":Z
    :goto_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v42

    .line 509
    .local v42, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    const/4 v3, 0x1

    move/from16 v0, v52

    if-ne v0, v3, :cond_2

    .line 510
    if-nez v38, :cond_0

    move-object/from16 v0, v42

    instance-of v3, v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;

    if-nez v3, :cond_0

    move-object/from16 v0, v42

    instance-of v3, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    if-eqz v3, :cond_2

    .line 512
    :cond_0
    const/16 v3, 0x14

    new-array v3, v3, [F

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    .line 513
    const/16 v39, 0x0

    .line 514
    .local v39, "bInvertedGray":Z
    move-object/from16 v0, v42

    instance-of v3, v0, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;

    if-eqz v3, :cond_8

    .line 515
    if-nez v38, :cond_1

    move-object/from16 v3, v42

    check-cast v3, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v11, "Black"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 516
    const/16 v39, 0x1

    .line 525
    :cond_1
    :goto_1
    if-eqz v39, :cond_a

    .line 527
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/4 v11, 0x0

    const/high16 v13, -0x40800000    # -1.0f

    aput v13, v3, v11

    .line 528
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/4 v11, 0x4

    const/high16 v13, 0x437f0000    # 255.0f

    aput v13, v3, v11

    .line 529
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/4 v11, 0x6

    const/high16 v13, -0x40800000    # -1.0f

    aput v13, v3, v11

    .line 530
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0x9

    const/high16 v13, 0x437f0000    # 255.0f

    aput v13, v3, v11

    .line 531
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0xc

    const/high16 v13, -0x40800000    # -1.0f

    aput v13, v3, v11

    .line 532
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0xe

    const/high16 v13, 0x437f0000    # 255.0f

    aput v13, v3, v11

    .line 533
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0x12

    const/high16 v13, 0x3f800000    # 1.0f

    aput v13, v3, v11

    .line 556
    :goto_2
    const/16 v38, 0x0

    .line 560
    .end local v39    # "bInvertedGray":Z
    :cond_2
    const/16 v33, 0x1

    .line 564
    .local v33, "bCompressed":Z
    const/16 v28, 0x0

    .line 566
    :try_start_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v54

    .line 567
    .local v54, "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 v0, v54

    instance-of v3, v0, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v3, :cond_b

    .line 569
    move-object/from16 v0, v54

    check-cast v0, Lcom/cerience/reader/pdf/FileStream;

    move-object/from16 v45, v0

    .line 570
    .local v45, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    invoke-virtual/range {v45 .. v45}, Lcom/cerience/reader/pdf/FileStream;->reset()V

    .line 571
    invoke-virtual/range {v45 .. v45}, Lcom/cerience/reader/pdf/FileStream;->readFully()[B

    move-result-object v28

    .line 572
    invoke-virtual/range {v45 .. v45}, Lcom/cerience/reader/pdf/FileStream;->close()V

    .line 605
    .end local v45    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    .end local v54    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    :cond_3
    :goto_3
    if-nez v37, :cond_1e

    .line 607
    new-instance v43, Lcom/cerience/reader/pdf/DCTStream;

    new-instance v3, Lcom/cerience/reader/pdf/MemStream;

    const/4 v11, 0x0

    move-object/from16 v0, v28

    array-length v13, v0

    const/4 v15, 0x0

    move-object/from16 v0, v28

    invoke-direct {v3, v0, v11, v13, v15}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    const/4 v11, -0x1

    move-object/from16 v0, v43

    invoke-direct {v0, v3, v11}, Lcom/cerience/reader/pdf/DCTStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;I)V

    .line 608
    .local v43, "dctStr":Lcom/cerience/reader/pdf/DCTStream;
    move/from16 v60, p5

    .line 610
    .local v60, "scaleFactor":I
    const/4 v3, 0x3

    move/from16 v0, v52

    if-gt v0, v3, :cond_4

    const/4 v3, 0x3

    move/from16 v0, v52

    if-ne v0, v3, :cond_1d

    move-object/from16 v0, v42

    instance-of v3, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;

    if-eqz v3, :cond_1d

    .line 611
    :cond_4
    const/4 v3, 0x4

    move/from16 v0, v52

    if-ne v0, v3, :cond_14

    .line 613
    const/16 v3, 0x8

    move/from16 v0, p5

    if-lt v0, v3, :cond_10

    .line 614
    const/16 v60, 0x8

    .line 620
    :cond_5
    :goto_4
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    div-int v12, v3, v60

    .line 621
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    div-int v24, v3, v60

    .line 624
    add-int/lit8 v3, v12, 0x1

    new-array v10, v3, [I

    .line 626
    .local v10, "bitmapData":[I
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v24

    invoke-static {v12, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 627
    .local v9, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->reset()V

    .line 628
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_5
    move/from16 v0, v24

    if-lt v14, v0, :cond_12

    .line 641
    :goto_6
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->close()V

    .line 642
    if-eqz v9, :cond_6

    .line 643
    move/from16 v0, p4

    int-to-float v3, v0

    move/from16 v0, v60

    int-to-float v11, v0

    div-float/2addr v3, v11

    float-to-double v15, v3

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v15

    double-to-int v0, v15

    move/from16 v25, v0

    .line 644
    .local v25, "minScaleFactor":I
    const/16 v26, 0x1

    .line 645
    .local v26, "maxScaleFactor":I
    new-instance v19, Lcom/cerience/reader/render/EncodedImage;

    sget-object v21, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v22, 0x50

    .line 646
    const/16 v27, 0x1

    move-object/from16 v20, v9

    move/from16 v23, v12

    .line 645
    invoke-direct/range {v19 .. v27}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .end local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .local v19, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v44, v19

    .line 723
    .end local v9    # "bitmap":Landroid/graphics/Bitmap;
    .end local v10    # "bitmapData":[I
    .end local v14    # "i":I
    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v25    # "minScaleFactor":I
    .end local v26    # "maxScaleFactor":I
    .restart local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_6
    :goto_7
    if-nez v44, :cond_1e

    if-eqz v28, :cond_1e

    .line 724
    new-instance v19, Lcom/cerience/reader/render/EncodedImage;

    move-object/from16 v27, v19

    move/from16 v29, v12

    move/from16 v30, v24

    move/from16 v31, p4

    move/from16 v32, p5

    invoke-direct/range {v27 .. v33}, Lcom/cerience/reader/render/EncodedImage;-><init>([BIIIIZ)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 731
    .end local v43    # "dctStr":Lcom/cerience/reader/pdf/DCTStream;
    .end local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v60    # "scaleFactor":I
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_8
    return-object v19

    .line 506
    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v33    # "bCompressed":Z
    .end local v38    # "bInverted":Z
    .end local v42    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_7
    const/16 v38, 0x0

    goto/16 :goto_0

    .line 518
    .restart local v38    # "bInverted":Z
    .restart local v39    # "bInvertedGray":Z
    .restart local v42    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_8
    move-object/from16 v0, v42

    instance-of v3, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    if-eqz v3, :cond_9

    .line 519
    if-nez v38, :cond_1

    move-object/from16 v3, v42

    check-cast v3, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->getColorantName(I)Ljava/lang/String;

    move-result-object v3

    const-string v11, "Black"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 520
    const/16 v39, 0x1

    .line 522
    goto/16 :goto_1

    :cond_9
    if-eqz v38, :cond_1

    .line 523
    const/16 v39, 0x1

    goto/16 :goto_1

    .line 536
    :cond_a
    const/4 v3, 0x1

    new-array v0, v3, [B

    move-object/from16 v61, v0

    .line 537
    .local v61, "temp":[B
    const/4 v3, 0x0

    const/4 v11, 0x0

    aput-byte v11, v61, v3

    .line 538
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v61

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v59

    .line 539
    .local v59, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    move/from16 v57, v0

    .line 540
    .local v57, "r0":I
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    move/from16 v48, v0

    .line 541
    .local v48, "g0":I
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    move/from16 v35, v0

    .line 542
    .local v35, "b0":I
    const/4 v3, 0x0

    const/4 v11, -0x1

    aput-byte v11, v61, v3

    .line 543
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v61

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v59

    .line 544
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    move/from16 v58, v0

    .line 545
    .local v58, "r1":I
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    move/from16 v49, v0

    .line 546
    .local v49, "g1":I
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    move/from16 v36, v0

    .line 548
    .local v36, "b1":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/4 v11, 0x0

    sub-int v13, v58, v57

    int-to-float v13, v13

    const/high16 v15, 0x437f0000    # 255.0f

    div-float/2addr v13, v15

    aput v13, v3, v11

    .line 549
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/4 v11, 0x4

    move/from16 v0, v57

    int-to-float v13, v0

    aput v13, v3, v11

    .line 550
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/4 v11, 0x6

    sub-int v13, v49, v48

    int-to-float v13, v13

    const/high16 v15, 0x437f0000    # 255.0f

    div-float/2addr v13, v15

    aput v13, v3, v11

    .line 551
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0x9

    move/from16 v0, v48

    int-to-float v13, v0

    aput v13, v3, v11

    .line 552
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0xc

    sub-int v13, v36, v35

    int-to-float v13, v13

    const/high16 v15, 0x437f0000    # 255.0f

    div-float/2addr v13, v15

    aput v13, v3, v11

    .line 553
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0xe

    move/from16 v0, v35

    int-to-float v13, v0

    aput v13, v3, v11

    .line 554
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMatrixArray:[F

    const/16 v11, 0x12

    const/high16 v13, 0x3f800000    # 1.0f

    aput v13, v3, v11

    goto/16 :goto_2

    .line 573
    .end local v35    # "b0":I
    .end local v36    # "b1":I
    .end local v39    # "bInvertedGray":Z
    .end local v48    # "g0":I
    .end local v49    # "g1":I
    .end local v57    # "r0":I
    .end local v58    # "r1":I
    .end local v59    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v61    # "temp":[B
    .restart local v33    # "bCompressed":Z
    .restart local v54    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    :cond_b
    :try_start_1
    move-object/from16 v0, v54

    instance-of v3, v0, Lcom/cerience/reader/pdf/FilterStream;

    if-eqz v3, :cond_f

    .line 575
    add-int v3, p6, p7

    div-int/lit8 v8, v3, 0x2

    .line 576
    move/from16 v17, v8

    .line 577
    move-object/from16 v0, v54

    check-cast v0, Lcom/cerience/reader/pdf/FilterStream;

    move-object/from16 v46, v0

    .line 578
    .local v46, "filterStr":Lcom/cerience/reader/pdf/FilterStream;
    invoke-virtual/range {v46 .. v46}, Lcom/cerience/reader/pdf/FilterStream;->reset()V

    .line 579
    new-instance v53, Ljava/io/ByteArrayOutputStream;

    const/16 v3, 0x400

    move-object/from16 v0, v53

    invoke-direct {v0, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 581
    .local v53, "os":Ljava/io/ByteArrayOutputStream;
    const/4 v4, 0x0

    .line 582
    .local v4, "byteCount":I
    const/16 v55, 0x0

    .line 583
    .local v55, "progressCount":I
    invoke-virtual/range {v46 .. v46}, Lcom/cerience/reader/pdf/FilterStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I

    move-result v5

    .line 584
    .local v5, "totalByteCount":I
    :cond_c
    :goto_9
    invoke-virtual/range {v46 .. v46}, Lcom/cerience/reader/pdf/FilterStream;->getChar()I

    move-result v40

    .local v40, "ch":I
    const/4 v3, -0x1

    move/from16 v0, v40

    if-ne v0, v3, :cond_d

    .line 598
    :goto_a
    invoke-virtual/range {v46 .. v46}, Lcom/cerience/reader/pdf/FilterStream;->close()V

    .line 599
    if-nez v37, :cond_3

    .line 600
    invoke-virtual/range {v53 .. v53}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v28

    .line 602
    goto/16 :goto_3

    .line 585
    :cond_d
    move/from16 v0, v40

    int-to-byte v3, v0

    move-object/from16 v0, v53

    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 586
    add-int/lit8 v4, v4, 0x1

    .line 587
    add-int/lit8 v55, v55, 0x1

    .line 588
    const/16 v3, 0xbb8

    move/from16 v0, v55

    if-le v0, v3, :cond_c

    move-object/from16 v3, p1

    .line 589
    invoke-static/range {v3 .. v8}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v6

    .line 590
    if-eqz p1, :cond_e

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 591
    const/16 v28, 0x0

    .line 592
    const/16 v37, 0x1

    .line 593
    goto :goto_a

    .line 595
    :cond_e
    const/16 v55, 0x0

    goto :goto_9

    .line 602
    .end local v4    # "byteCount":I
    .end local v5    # "totalByteCount":I
    .end local v40    # "ch":I
    .end local v46    # "filterStr":Lcom/cerience/reader/pdf/FilterStream;
    .end local v53    # "os":Ljava/io/ByteArrayOutputStream;
    .end local v55    # "progressCount":I
    :cond_f
    move-object/from16 v0, v54

    instance-of v3, v0, Lcom/cerience/reader/pdf/MemStream;

    if-eqz v3, :cond_3

    .line 603
    check-cast v54, Lcom/cerience/reader/pdf/MemStream;

    .end local v54    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual/range {v54 .. v54}, Lcom/cerience/reader/pdf/MemStream;->readFully()[B

    move-result-object v28

    goto/16 :goto_3

    .line 615
    .restart local v43    # "dctStr":Lcom/cerience/reader/pdf/DCTStream;
    .restart local v60    # "scaleFactor":I
    :cond_10
    const/4 v3, 0x4

    move/from16 v0, p5

    if-lt v0, v3, :cond_11

    .line 616
    const/16 v60, 0x4

    .line 617
    goto/16 :goto_4

    :cond_11
    const/4 v3, 0x2

    move/from16 v0, p5

    if-lt v0, v3, :cond_5

    .line 618
    const/16 v60, 0x2

    goto/16 :goto_4

    .line 629
    .restart local v9    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v10    # "bitmapData":[I
    .restart local v14    # "i":I
    :cond_12
    move-object/from16 v0, v43

    move/from16 v1, v38

    move/from16 v2, v60

    invoke-virtual {v0, v10, v1, v2}, Lcom/cerience/reader/pdf/DCTStream;->readLine([IZI)V

    .line 630
    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1

    move v15, v12

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 631
    rem-int/lit8 v3, v14, 0x8

    if-nez v3, :cond_13

    move-object/from16 v13, p1

    move/from16 v15, v24

    move/from16 v16, v6

    .line 632
    invoke-static/range {v13 .. v18}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v6

    .line 633
    if-eqz p1, :cond_13

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-eqz v3, :cond_13

    .line 634
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 635
    const/4 v9, 0x0

    .line 636
    const/16 v28, 0x0

    .line 637
    goto/16 :goto_6

    .line 628
    :cond_13
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_5

    .line 651
    .end local v9    # "bitmap":Landroid/graphics/Bitmap;
    .end local v10    # "bitmapData":[I
    .end local v14    # "i":I
    :cond_14
    const/16 v60, 0x1

    .line 652
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    div-int v12, v3, v60

    .line 653
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    div-int v24, v3, v60

    .line 654
    add-int/lit8 v3, v12, 0x1

    new-array v10, v3, [I

    .line 656
    .restart local v10    # "bitmapData":[I
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v24

    invoke-static {v12, v0, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 657
    .restart local v9    # "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->reset()V

    .line 659
    const/4 v3, 0x3

    move/from16 v0, v52

    if-ne v0, v3, :cond_1c

    .line 660
    move-object/from16 v0, v42

    instance-of v3, v0, Lcom/cerience/reader/pdf/GfxLabColorSpace;

    if-eqz v3, :cond_19

    .line 662
    new-instance v41, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct/range {v41 .. v41}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 663
    .local v41, "color":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getLookup()[[I

    move-result-object v51

    .line 664
    .local v51, "lookup":[[I
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_b
    move/from16 v0, v24

    if-lt v14, v0, :cond_16

    .line 710
    .end local v14    # "i":I
    .end local v41    # "color":Lcom/cerience/reader/pdf/GfxColor;
    .end local v51    # "lookup":[[I
    :cond_15
    :goto_c
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->close()V

    .line 711
    if-eqz v9, :cond_6

    .line 712
    const/16 v25, 0x1

    .line 713
    .restart local v25    # "minScaleFactor":I
    const/16 v26, 0x1

    .line 714
    .restart local v26    # "maxScaleFactor":I
    new-instance v19, Lcom/cerience/reader/render/EncodedImage;

    sget-object v21, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v22, 0x50

    .line 715
    const/16 v27, 0x1

    move-object/from16 v20, v9

    move/from16 v23, v12

    .line 714
    invoke-direct/range {v19 .. v27}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .end local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v44, v19

    .line 718
    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_7

    .line 665
    .end local v25    # "minScaleFactor":I
    .end local v26    # "maxScaleFactor":I
    .restart local v14    # "i":I
    .restart local v41    # "color":Lcom/cerience/reader/pdf/GfxColor;
    .restart local v51    # "lookup":[[I
    :cond_16
    const/16 v50, 0x0

    .local v50, "j":I
    :goto_d
    move/from16 v0, v50

    if-lt v0, v12, :cond_17

    .line 675
    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1

    move v15, v12

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 676
    rem-int/lit8 v3, v14, 0x8

    if-nez v3, :cond_18

    .line 677
    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v13, p1

    move/from16 v16, v6

    invoke-static/range {v13 .. v18}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v6

    .line 678
    if-eqz p1, :cond_18

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-eqz v3, :cond_18

    .line 679
    const/4 v9, 0x0

    .line 680
    const/16 v28, 0x0

    .line 681
    goto :goto_c

    .line 666
    :cond_17
    move-object/from16 v0, v41

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v11, 0x0

    const/4 v13, 0x0

    aget-object v13, v51, v13

    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->getChar()I

    move-result v15

    aget v13, v13, v15

    aput v13, v3, v11

    .line 667
    move-object/from16 v0, v41

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v11, 0x1

    const/4 v13, 0x1

    aget-object v13, v51, v13

    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->getChar()I

    move-result v15

    aget v13, v13, v15

    aput v13, v3, v11

    .line 668
    move-object/from16 v0, v41

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v11, 0x2

    const/4 v13, 0x2

    aget-object v13, v51, v13

    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->getChar()I

    move-result v15

    aget v13, v13, v15

    aput v13, v3, v11

    .line 669
    move-object/from16 v0, v42

    move-object/from16 v1, v41

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v59

    .line 670
    .restart local v59    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-byte v0, v3

    move/from16 v56, v0

    .line 671
    .local v56, "r":I
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-byte v0, v3

    move/from16 v47, v0

    .line 672
    .local v47, "g":I
    move-object/from16 v0, v59

    iget v3, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    int-to-byte v0, v3

    move/from16 v34, v0

    .line 673
    .local v34, "b":I
    const/high16 v3, -0x1000000

    shl-int/lit8 v11, v56, 0x10

    add-int/2addr v3, v11

    shl-int/lit8 v11, v47, 0x8

    add-int/2addr v3, v11

    add-int v3, v3, v34

    aput v3, v10, v50

    .line 665
    add-int/lit8 v50, v50, 0x1

    goto/16 :goto_d

    .line 664
    .end local v34    # "b":I
    .end local v47    # "g":I
    .end local v56    # "r":I
    .end local v59    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_18
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_b

    .line 688
    .end local v14    # "i":I
    .end local v41    # "color":Lcom/cerience/reader/pdf/GfxColor;
    .end local v50    # "j":I
    .end local v51    # "lookup":[[I
    :cond_19
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_e
    move/from16 v0, v24

    if-ge v14, v0, :cond_15

    .line 689
    const/16 v50, 0x0

    .restart local v50    # "j":I
    :goto_f
    move/from16 v0, v50

    if-lt v0, v12, :cond_1a

    .line 695
    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x1

    move v15, v12

    invoke-virtual/range {v9 .. v16}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 696
    rem-int/lit8 v3, v14, 0x8

    if-nez v3, :cond_1b

    .line 697
    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v13, p1

    move/from16 v16, v6

    invoke-static/range {v13 .. v18}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v6

    .line 698
    if-eqz p1, :cond_1b

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v3

    if-eqz v3, :cond_1b

    .line 699
    const/4 v9, 0x0

    .line 700
    const/16 v28, 0x0

    .line 701
    goto/16 :goto_c

    .line 690
    :cond_1a
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->getChar()I

    move-result v3

    int-to-byte v0, v3

    move/from16 v56, v0

    .line 691
    .restart local v56    # "r":I
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->getChar()I

    move-result v3

    int-to-byte v0, v3

    move/from16 v47, v0

    .line 692
    .restart local v47    # "g":I
    invoke-virtual/range {v43 .. v43}, Lcom/cerience/reader/pdf/DCTStream;->getChar()I

    move-result v3

    int-to-byte v0, v3

    move/from16 v34, v0

    .line 693
    .restart local v34    # "b":I
    const/high16 v3, -0x1000000

    shl-int/lit8 v11, v56, 0x10

    add-int/2addr v3, v11

    shl-int/lit8 v11, v47, 0x8

    add-int/2addr v3, v11

    add-int v3, v3, v34

    aput v3, v10, v50

    .line 689
    add-int/lit8 v50, v50, 0x1

    goto :goto_f

    .line 688
    .end local v34    # "b":I
    .end local v47    # "g":I
    .end local v56    # "r":I
    :cond_1b
    add-int/lit8 v14, v14, 0x1

    goto :goto_e

    .line 708
    .end local v14    # "i":I
    .end local v50    # "j":I
    :cond_1c
    const/16 v28, 0x0

    goto/16 :goto_c

    .line 720
    .end local v9    # "bitmap":Landroid/graphics/Bitmap;
    .end local v10    # "bitmapData":[I
    :cond_1d
    if-eqz p1, :cond_6

    if-lez v18, :cond_6

    .line 721
    const/16 v3, 0x8

    move-object/from16 v0, p1

    move/from16 v1, v18

    invoke-interface {v0, v3, v1}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_7

    .line 728
    .end local v43    # "dctStr":Lcom/cerience/reader/pdf/DCTStream;
    .end local v60    # "scaleFactor":I
    :catch_0
    move-exception v3

    move-object/from16 v19, v44

    .end local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_8

    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_1e
    move-object/from16 v19, v44

    .end local v44    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_8
.end method

.method public makeEncodedImageFromFlate(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 61
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 820
    const/16 v40, 0x0

    .local v40, "maskColors0":I
    const/16 v41, 0x0

    .local v41, "maskColors1":I
    const/16 v42, 0x0

    .local v42, "maskColors2":I
    const/16 v43, 0x0

    .local v43, "maskColors3":I
    const/16 v44, 0x0

    .local v44, "maskColors4":I
    const/16 v45, 0x0

    .line 821
    .local v45, "maskColors5":I
    const/4 v12, 0x0

    .line 823
    .local v12, "curProgress":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v23

    .line 824
    .local v23, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v50

    .line 825
    .local v50, "numPixComps":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v26

    .line 826
    .local v26, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    const/16 v28, 0x0

    .line 827
    .local v28, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/4 v5, 0x1

    move/from16 v0, v23

    if-ne v0, v5, :cond_0

    const/4 v5, 0x1

    move/from16 v0, v50

    if-ne v0, v5, :cond_0

    .line 829
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeBinaryEncodedImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .line 1149
    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .local v13, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_0
    return-object v13

    .line 830
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_0
    const/4 v5, 0x4

    move/from16 v0, v50

    if-ne v0, v5, :cond_2

    .line 832
    const/4 v5, 0x1

    move/from16 v0, v23

    if-ne v0, v5, :cond_1

    .line 833
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromCMYKFlate1Bit(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_0

    .line 834
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_1
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromCMYKFlate(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .line 835
    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_0

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_2
    const/4 v5, 0x1

    move/from16 v0, v50

    if-eq v0, v5, :cond_3

    const/4 v5, 0x3

    move/from16 v0, v50

    if-eq v0, v5, :cond_3

    .line 837
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .line 838
    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_0

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_3
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_6

    const/16 v5, 0x8

    move/from16 v0, v23

    if-ne v0, v5, :cond_6

    const/4 v5, 0x3

    move/from16 v0, v50

    if-ne v0, v5, :cond_4

    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v5

    const/4 v7, 0x2

    if-eq v5, v7, :cond_5

    :cond_4
    const/4 v5, 0x1

    move/from16 v0, v50

    if-ne v0, v5, :cond_6

    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v5

    if-nez v5, :cond_6

    .line 840
    :cond_5
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makePNGImageFromFlate(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .line 841
    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_0

    .line 842
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_6
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v5, v5, v50

    mul-int v5, v5, v23

    add-int/lit8 v5, v5, 0x7

    div-int/lit8 v60, v5, 0x8

    .line 845
    .local v60, "widthBytes":I
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 846
    .local v6, "encImgWidth":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v18, v0

    .line 850
    .local v18, "encImgHeight":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v29, v0

    check-cast v29, Lcom/cerience/reader/pdf/FastFlateStream;

    .line 851
    .local v29, "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    invoke-virtual/range {v29 .. v29}, Lcom/cerience/reader/pdf/FastFlateStream;->reset()V

    .line 852
    const/4 v3, 0x0

    .line 853
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->max(II)I

    move-result v57

    .line 854
    .local v57, "scaleFactor":I
    const/4 v5, 0x1

    move/from16 v0, v50

    if-ne v0, v5, :cond_1e

    .line 856
    const/4 v5, 0x1

    shl-int v37, v5, v23

    .line 857
    .local v37, "lookupSize":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v5

    instance-of v5, v5, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v5, :cond_7

    .line 858
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v5, v5, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v7, 0x0

    aget-wide v9, v5, v7

    double-to-int v5, v9

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/lit8 v37, v5, 0x1

    .line 860
    :cond_7
    move/from16 v0, v37

    new-array v0, v0, [I

    move-object/from16 v36, v0

    .line 862
    .local v36, "lookup":[I
    const/4 v5, 0x1

    new-array v0, v5, [B

    move-object/from16 v58, v0

    .line 863
    .local v58, "temp":[B
    const/16 v31, 0x0

    .local v31, "i":I
    :goto_1
    move/from16 v0, v31

    move/from16 v1, v37

    if-lt v0, v1, :cond_a

    .line 877
    const/16 v5, 0x8

    move/from16 v0, v23

    if-eq v0, v5, :cond_8

    const/4 v5, 0x4

    move/from16 v0, v23

    if-eq v0, v5, :cond_8

    const/4 v5, 0x2

    move/from16 v0, v23

    if-ne v0, v5, :cond_9

    .line 883
    :cond_8
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v7, v57, -0x1

    add-int/2addr v5, v7

    div-int v6, v5, v57

    .line 884
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v7, v57, -0x1

    add-int/2addr v5, v7

    div-int v18, v5, v57

    .line 886
    new-array v4, v6, [I

    .line 888
    .local v4, "bitmapData":[I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_e

    .line 889
    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 895
    :goto_2
    const/4 v8, 0x0

    .line 897
    .local v8, "encImgRow":I
    add-int/lit8 v5, v60, 0x20

    new-array v0, v5, [B

    move-object/from16 v35, v0

    .line 899
    .local v35, "lineBuf":[B
    add-int/lit8 v55, v57, -0x1

    .line 900
    .local v55, "pixelsToSkip":I
    const/16 v31, 0x0

    :goto_3
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v31

    if-lt v0, v5, :cond_f

    .line 1134
    .end local v4    # "bitmapData":[I
    .end local v8    # "encImgRow":I
    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v31    # "i":I
    .end local v35    # "lineBuf":[B
    .end local v36    # "lookup":[I
    .end local v37    # "lookupSize":I
    .end local v55    # "pixelsToSkip":I
    .end local v58    # "temp":[B
    :cond_9
    :goto_4
    invoke-virtual/range {v29 .. v29}, Lcom/cerience/reader/pdf/FastFlateStream;->close()V

    .line 1135
    if-eqz v3, :cond_2f

    .line 1136
    move/from16 v0, p4

    int-to-float v5, v0

    move/from16 v0, v57

    int-to-float v7, v0

    div-float/2addr v5, v7

    float-to-double v9, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v0, v9

    move/from16 v19, v0

    .line 1137
    .local v19, "minScaleFactor":I
    div-int v5, p5, v57

    const/4 v7, 0x1

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v20

    .line 1138
    .local v20, "maxScaleFactor":I
    new-instance v13, Lcom/cerience/reader/render/EncodedImage;

    sget-object v15, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v16, 0x50

    .line 1139
    const/16 v21, 0x1

    move-object v14, v3

    move/from16 v17, v6

    .line 1138
    invoke-direct/range {v13 .. v21}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 864
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v19    # "minScaleFactor":I
    .end local v20    # "maxScaleFactor":I
    .restart local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v31    # "i":I
    .restart local v36    # "lookup":[I
    .restart local v37    # "lookupSize":I
    .restart local v58    # "temp":[B
    :cond_a
    const/4 v5, 0x0

    move/from16 v0, v31

    int-to-byte v7, v0

    aput-byte v7, v58, v5

    .line 865
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v58

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v56

    .line 866
    .local v56, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    move-object/from16 v0, v56

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v38, v5, 0x10

    .line 867
    .local v38, "lookupValue":I
    move-object/from16 v0, v56

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    add-int v38, v38, v5

    .line 868
    move-object/from16 v0, v56

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    add-int v38, v38, v5

    .line 869
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_c

    .line 870
    const/high16 v5, -0x1000000

    add-int v5, v5, v38

    aput v5, v36, v31

    .line 863
    :cond_b
    :goto_5
    add-int/lit8 v31, v31, 0x1

    goto/16 :goto_1

    .line 872
    :cond_c
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x0

    aget v5, v5, v7

    move/from16 v0, v31

    if-lt v0, v5, :cond_d

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x1

    aget v5, v5, v7

    move/from16 v0, v31

    if-le v0, v5, :cond_b

    .line 873
    :cond_d
    const/high16 v5, -0x1000000

    add-int v5, v5, v38

    aput v5, v36, v31

    goto :goto_5

    .line 1141
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v29    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v31    # "i":I
    .end local v36    # "lookup":[I
    .end local v37    # "lookupSize":I
    .end local v38    # "lookupValue":I
    .end local v56    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v57    # "scaleFactor":I
    .end local v58    # "temp":[B
    :catch_0
    move-exception v5

    move-object/from16 v13, v28

    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 892
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v4    # "bitmapData":[I
    .restart local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .restart local v31    # "i":I
    .restart local v36    # "lookup":[I
    .restart local v37    # "lookupSize":I
    .restart local v57    # "scaleFactor":I
    .restart local v58    # "temp":[B
    :cond_e
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    goto/16 :goto_2

    .line 901
    .restart local v8    # "encImgRow":I
    .restart local v35    # "lineBuf":[B
    .restart local v55    # "pixelsToSkip":I
    :cond_f
    const/4 v5, 0x0

    move-object/from16 v0, v29

    move-object/from16 v1, v35

    move/from16 v2, v60

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 902
    rem-int v5, v31, v57

    if-nez v5, :cond_11

    .line 903
    const/16 v33, 0x0

    .line 904
    .local v33, "k":I
    const/16 v46, 0x0

    .line 905
    .local v46, "n":I
    const/16 v5, 0x8

    move/from16 v0, v23

    if-ne v0, v5, :cond_15

    .line 906
    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-eq v5, v7, :cond_13

    .line 907
    const/16 v32, 0x0

    .local v32, "j":I
    move/from16 v47, v46

    .end local v46    # "n":I
    .local v47, "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .local v34, "k":I
    :goto_6
    move/from16 v0, v32

    if-lt v0, v6, :cond_12

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    move/from16 v33, v34

    .line 981
    .end local v32    # "j":I
    .end local v34    # "k":I
    .restart local v33    # "k":I
    :cond_10
    :goto_7
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 982
    add-int/lit8 v8, v8, 0x1

    .line 984
    .end local v33    # "k":I
    .end local v46    # "n":I
    :cond_11
    rem-int/lit8 v5, v31, 0x8

    if-nez v5, :cond_1d

    .line 985
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v9, p1

    move/from16 v10, v31

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-static/range {v9 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v12

    .line 986
    if-eqz p1, :cond_1d

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v5

    if-eqz v5, :cond_1d

    .line 987
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 988
    const/4 v3, 0x0

    .line 989
    goto/16 :goto_4

    .line 908
    .restart local v32    # "j":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :cond_12
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    and-int/lit16 v5, v5, 0xff

    aget v5, v36, v5

    aput v5, v4, v34

    .line 909
    add-int v46, v46, v55

    .line 907
    add-int/lit8 v32, v32, 0x1

    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_6

    .line 913
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v47    # "n":I
    .restart local v33    # "k":I
    .restart local v46    # "n":I
    :cond_13
    add-int/lit8 v47, v46, 0x1

    .end local v46    # "n":I
    .restart local v47    # "n":I
    aget-byte v59, v35, v46

    .line 914
    .local v59, "value":I
    add-int/lit8 v34, v33, 0x1

    .end local v33    # "k":I
    .restart local v34    # "k":I
    move/from16 v0, v59

    and-int/lit16 v5, v0, 0xff

    aget v5, v36, v5

    aput v5, v4, v33

    .line 915
    add-int/lit8 v49, v55, 0x1

    .line 916
    .local v49, "nextPix":I
    const/16 v32, 0x1

    .restart local v32    # "j":I
    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    :goto_8
    move/from16 v0, v32

    if-lt v0, v6, :cond_34

    move/from16 v33, v34

    .line 924
    .end local v34    # "k":I
    .restart local v33    # "k":I
    goto :goto_7

    .line 918
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :cond_14
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    add-int v59, v59, v5

    move/from16 v47, v46

    .line 917
    .end local v46    # "n":I
    .restart local v47    # "n":I
    :goto_9
    move/from16 v0, v47

    move/from16 v1, v49

    if-le v0, v1, :cond_14

    .line 920
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    move/from16 v0, v59

    and-int/lit16 v5, v0, 0xff

    aget v5, v36, v5

    aput v5, v4, v34

    .line 921
    add-int v49, v47, v55

    .line 916
    add-int/lit8 v32, v32, 0x1

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_8

    .line 924
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v49    # "nextPix":I
    .end local v59    # "value":I
    .restart local v33    # "k":I
    :cond_15
    const/4 v5, 0x4

    move/from16 v0, v23

    if-ne v0, v5, :cond_1a

    .line 925
    const/16 v24, 0x0

    .line 926
    .local v24, "buf":I
    const/16 v30, 0x1

    .line 927
    .local v30, "highByte":Z
    const/16 v32, 0x0

    .restart local v32    # "j":I
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    :goto_a
    move/from16 v0, v32

    if-lt v0, v6, :cond_16

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    move/from16 v33, v34

    .line 946
    .end local v34    # "k":I
    .restart local v33    # "k":I
    goto/16 :goto_7

    .line 928
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :cond_16
    if-eqz v30, :cond_17

    .line 930
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v24, v35, v47

    .line 83
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    ushr-int/lit8 v5, v24, 0x4

    and-int/lit8 v5, v5, 0xf

    aget v5, v36, v5

    aput v5, v4, v34

    .line 932
    const/16 v30, 0x0

    .line 937
    :goto_b
    move/from16 v39, v55

    .local v39, "m":I
    move/from16 v47, v46

    .line 938
    .end local v46    # "n":I
    .restart local v47    # "n":I
    :goto_c
    if-gtz v39, :cond_18

    .line 927
    add-int/lit8 v32, v32, 0x1

    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_a

    .line 934
    .end local v39    # "m":I
    :cond_17
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    and-int/lit8 v5, v24, 0xf

    aget v5, v36, v5

    aput v5, v4, v34

    .line 935
    const/16 v30, 0x1

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    goto :goto_b

    .line 939
    .end local v46    # "n":I
    .restart local v39    # "m":I
    .restart local v47    # "n":I
    :cond_18
    if-eqz v30, :cond_33

    .line 940
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v24, v35, v47

    .line 942
    :goto_d
    if-eqz v30, :cond_19

    const/16 v30, 0x0

    .line 943
    :goto_e
    add-int/lit8 v39, v39, -0x1

    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    goto :goto_c

    .line 942
    .end local v47    # "n":I
    .restart local v46    # "n":I
    :cond_19
    const/16 v30, 0x1

    goto :goto_e

    .line 946
    .end local v24    # "buf":I
    .end local v30    # "highByte":Z
    .end local v32    # "j":I
    .end local v39    # "m":I
    :cond_1a
    const/4 v5, 0x2

    move/from16 v0, v23

    if-ne v0, v5, :cond_10

    .line 947
    const/16 v24, 0x0

    .line 948
    .restart local v24    # "buf":I
    const/16 v54, 0x0

    .line 949
    .local v54, "pixNum":I
    const/16 v32, 0x0

    .restart local v32    # "j":I
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    :goto_f
    move/from16 v0, v32

    if-lt v0, v6, :cond_1b

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    move/from16 v33, v34

    .end local v34    # "k":I
    .restart local v33    # "k":I
    goto/16 :goto_7

    .line 950
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :cond_1b
    packed-switch v54, :pswitch_data_0

    .line 966
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    and-int/lit8 v5, v24, 0x3

    aget v5, v36, v5

    aput v5, v4, v34

    .line 967
    const/16 v54, 0x0

    move/from16 v46, v47

    .line 970
    .end local v47    # "n":I
    .restart local v46    # "n":I
    :goto_10
    move/from16 v39, v55

    .restart local v39    # "m":I
    move/from16 v47, v46

    .line 971
    .end local v46    # "n":I
    .restart local v47    # "n":I
    :goto_11
    if-gtz v39, :cond_1c

    .line 949
    add-int/lit8 v32, v32, 0x1

    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_f

    .line 953
    .end local v39    # "m":I
    :pswitch_0
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v24, v35, v47

    .line 954
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    ushr-int/lit8 v5, v24, 0x6

    and-int/lit8 v5, v5, 0x3

    aget v5, v36, v5

    aput v5, v4, v34

    .line 955
    add-int/lit8 v54, v54, 0x1

    .line 956
    goto :goto_10

    .line 958
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :pswitch_1
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    ushr-int/lit8 v5, v24, 0x4

    and-int/lit8 v5, v5, 0x3

    aget v5, v36, v5

    aput v5, v4, v34

    .line 959
    add-int/lit8 v54, v54, 0x1

    move/from16 v46, v47

    .line 960
    .end local v47    # "n":I
    .restart local v46    # "n":I
    goto :goto_10

    .line 962
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :pswitch_2
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    ushr-int/lit8 v5, v24, 0x2

    and-int/lit8 v5, v5, 0x3

    aget v5, v36, v5

    aput v5, v4, v34

    .line 963
    add-int/lit8 v54, v54, 0x1

    move/from16 v46, v47

    .line 964
    .end local v47    # "n":I
    .restart local v46    # "n":I
    goto :goto_10

    .line 972
    .end local v46    # "n":I
    .restart local v39    # "m":I
    .restart local v47    # "n":I
    :cond_1c
    if-nez v54, :cond_32

    .line 973
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v24, v35, v47

    .line 975
    :goto_12
    add-int/lit8 v5, v54, 0x1

    and-int/lit8 v54, v5, 0x3

    .line 976
    add-int/lit8 v39, v39, -0x1

    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    goto :goto_11

    .line 900
    .end local v24    # "buf":I
    .end local v32    # "j":I
    .end local v33    # "k":I
    .end local v39    # "m":I
    .end local v47    # "n":I
    .end local v54    # "pixNum":I
    :cond_1d
    add-int/lit8 v31, v31, 0x1

    goto/16 :goto_3

    .line 994
    .end local v4    # "bitmapData":[I
    .end local v8    # "encImgRow":I
    .end local v31    # "i":I
    .end local v35    # "lineBuf":[B
    .end local v36    # "lookup":[I
    .end local v37    # "lookupSize":I
    .end local v55    # "pixelsToSkip":I
    .end local v58    # "temp":[B
    :cond_1e
    const/4 v5, 0x3

    move/from16 v0, v50

    if-ne v0, v5, :cond_9

    const/16 v5, 0x8

    move/from16 v0, v23

    if-ne v0, v5, :cond_9

    .line 1000
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v7, v57, -0x1

    add-int/2addr v5, v7

    div-int v6, v5, v57

    .line 1001
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v7, v57, -0x1

    add-int/2addr v5, v7

    div-int v18, v5, v57

    .line 1003
    new-array v4, v6, [I

    .line 1004
    .restart local v4    # "bitmapData":[I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_22

    .line 1006
    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1018
    :goto_13
    const/16 v22, 0x0

    .line 1019
    .local v22, "bInvert":Z
    move-object/from16 v0, v26

    instance-of v5, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    if-eqz v5, :cond_1f

    .line 1020
    check-cast v26, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->getAlt()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v5

    instance-of v5, v5, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    if-eqz v5, :cond_1f

    .line 1021
    const/16 v22, 0x1

    .line 1025
    :cond_1f
    move/from16 v0, v60

    new-array v0, v0, [B

    move-object/from16 v35, v0

    .line 1026
    .restart local v35    # "lineBuf":[B
    const/4 v8, 0x0

    .line 1028
    .restart local v8    # "encImgRow":I
    add-int/lit8 v5, v57, -0x1

    mul-int v25, v50, v5

    .line 1029
    .local v25, "bytesToSkip":I
    const/16 v31, 0x0

    .restart local v31    # "i":I
    :goto_14
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v31

    if-ge v0, v5, :cond_9

    .line 1030
    const/16 v33, 0x0

    .line 1032
    .restart local v33    # "k":I
    const/4 v5, 0x0

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    .line 1034
    const/4 v5, 0x0

    move-object/from16 v0, v29

    move-object/from16 v1, v35

    move/from16 v2, v60

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 1035
    rem-int v5, v31, v57

    if-nez v5, :cond_20

    .line 1036
    const/16 v46, 0x0

    .line 1038
    .restart local v46    # "n":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v5, :cond_28

    .line 1039
    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ge v5, v7, :cond_25

    .line 1040
    const/16 v32, 0x0

    .restart local v32    # "j":I
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    :goto_15
    move/from16 v0, v32

    if-lt v0, v6, :cond_23

    move/from16 v33, v34

    .line 1118
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v47    # "n":I
    .restart local v33    # "k":I
    :cond_20
    :goto_16
    rem-int v5, v31, v57

    if-nez v5, :cond_21

    .line 1120
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1121
    add-int/lit8 v8, v8, 0x1

    .line 1124
    :cond_21
    rem-int/lit8 v5, v31, 0x8

    if-nez v5, :cond_2e

    .line 1125
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v9, p1

    move/from16 v10, v31

    move/from16 v13, p6

    move/from16 v14, p7

    invoke-static/range {v9 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v12

    .line 1126
    if-eqz p1, :cond_2e

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v5

    if-eqz v5, :cond_2e

    .line 1127
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1128
    const/4 v3, 0x0

    .line 1129
    goto/16 :goto_4

    .line 1010
    .end local v8    # "encImgRow":I
    .end local v22    # "bInvert":Z
    .end local v25    # "bytesToSkip":I
    .end local v31    # "i":I
    .end local v33    # "k":I
    .end local v35    # "lineBuf":[B
    .restart local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_22
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v18

    invoke-static {v6, v0, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1011
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x0

    aget v40, v5, v7

    .line 1012
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x1

    aget v41, v5, v7

    .line 1013
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x2

    aget v42, v5, v7

    .line 1014
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x3

    aget v43, v5, v7

    .line 1015
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x4

    aget v44, v5, v7

    .line 1016
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v7, 0x5

    aget v45, v5, v7

    goto/16 :goto_13

    .line 1041
    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v8    # "encImgRow":I
    .restart local v22    # "bInvert":Z
    .restart local v25    # "bytesToSkip":I
    .restart local v31    # "i":I
    .restart local v32    # "j":I
    .restart local v34    # "k":I
    .restart local v35    # "lineBuf":[B
    .restart local v47    # "n":I
    :cond_23
    const/high16 v27, -0x1000000

    .line 1042
    .local v27, "data":I
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    shl-int/lit8 v5, v5, 0x10

    const/high16 v7, 0xff0000

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1043
    add-int/lit8 v47, v46, 0x1

    .end local v46    # "n":I
    .restart local v47    # "n":I
    aget-byte v5, v35, v46

    shl-int/lit8 v5, v5, 0x8

    const v7, 0xff00

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1044
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    and-int/lit16 v5, v5, 0xff

    or-int v27, v27, v5

    .line 1045
    if-eqz v22, :cond_24

    .line 1046
    const v5, 0xffffff

    xor-int v27, v27, v5

    .line 1048
    :cond_24
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    aput v27, v4, v34

    .line 1049
    add-int v46, v46, v25

    .line 1040
    add-int/lit8 v32, v32, 0x1

    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto/16 :goto_15

    .line 1051
    .end local v27    # "data":I
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v47    # "n":I
    .restart local v33    # "k":I
    .restart local v46    # "n":I
    :cond_25
    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_20

    .line 1054
    const/16 v53, 0x0

    .line 1055
    .local v53, "pR":I
    const/16 v52, 0x0

    .line 1056
    .local v52, "pG":I
    const/16 v51, 0x0

    .line 1057
    .local v51, "pB":I
    const/16 v48, 0x0

    .line 1058
    .local v48, "nextByte":I
    const/16 v32, 0x0

    .restart local v32    # "j":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    :goto_17
    move/from16 v0, v32

    if-lt v0, v6, :cond_31

    move/from16 v33, v34

    .line 1075
    .end local v34    # "k":I
    .restart local v33    # "k":I
    goto/16 :goto_16

    .line 1060
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :cond_26
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    add-int v53, v53, v5

    .line 1061
    add-int/lit8 v47, v46, 0x1

    .end local v46    # "n":I
    .restart local v47    # "n":I
    aget-byte v5, v35, v46

    add-int v52, v52, v5

    .line 1062
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    add-int v51, v51, v5

    move/from16 v47, v46

    .line 1059
    .end local v46    # "n":I
    .restart local v47    # "n":I
    :goto_18
    move/from16 v0, v47

    move/from16 v1, v48

    if-le v0, v1, :cond_26

    .line 1064
    const/high16 v27, -0x1000000

    .line 1065
    .restart local v27    # "data":I
    shl-int/lit8 v5, v53, 0x10

    const/high16 v7, 0xff0000

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1066
    shl-int/lit8 v5, v52, 0x8

    const v7, 0xff00

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1067
    move/from16 v0, v51

    and-int/lit16 v5, v0, 0xff

    or-int v27, v27, v5

    .line 1068
    if-eqz v22, :cond_27

    .line 1069
    const v5, 0xffffff

    xor-int v27, v27, v5

    .line 1071
    :cond_27
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    aput v27, v4, v34

    .line 1072
    add-int v48, v47, v25

    .line 1058
    add-int/lit8 v32, v32, 0x1

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_17

    .line 1077
    .end local v27    # "data":I
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v48    # "nextByte":I
    .end local v51    # "pB":I
    .end local v52    # "pG":I
    .end local v53    # "pR":I
    .restart local v33    # "k":I
    :cond_28
    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ge v5, v7, :cond_2b

    .line 1078
    const/16 v32, 0x0

    .restart local v32    # "j":I
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    :goto_19
    move/from16 v0, v32

    if-lt v0, v6, :cond_29

    move/from16 v33, v34

    .line 1092
    .end local v34    # "k":I
    .restart local v33    # "k":I
    goto/16 :goto_16

    .line 1079
    .end local v33    # "k":I
    .restart local v34    # "k":I
    :cond_29
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    and-int/lit16 v0, v5, 0xff

    move/from16 v53, v0

    .line 1080
    .restart local v53    # "pR":I
    add-int/lit8 v47, v46, 0x1

    .end local v46    # "n":I
    .restart local v47    # "n":I
    aget-byte v5, v35, v46

    and-int/lit16 v0, v5, 0xff

    move/from16 v52, v0

    .line 1081
    .restart local v52    # "pG":I
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    and-int/lit16 v0, v5, 0xff

    move/from16 v51, v0

    .line 1082
    .restart local v51    # "pB":I
    const/high16 v27, -0x1000000

    .line 1083
    .restart local v27    # "data":I
    shl-int/lit8 v5, v53, 0x10

    const/high16 v7, 0xff0000

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1084
    shl-int/lit8 v5, v52, 0x8

    const v7, 0xff00

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1085
    move/from16 v0, v51

    and-int/lit16 v5, v0, 0xff

    or-int v27, v27, v5

    .line 1086
    move/from16 v0, v53

    move/from16 v1, v40

    if-lt v0, v1, :cond_2a

    move/from16 v0, v53

    move/from16 v1, v41

    if-gt v0, v1, :cond_2a

    move/from16 v0, v52

    move/from16 v1, v42

    if-lt v0, v1, :cond_2a

    move/from16 v0, v52

    move/from16 v1, v43

    if-gt v0, v1, :cond_2a

    move/from16 v0, v51

    move/from16 v1, v44

    if-lt v0, v1, :cond_2a

    move/from16 v0, v51

    move/from16 v1, v45

    if-gt v0, v1, :cond_2a

    .line 1087
    const v5, 0xffffff

    and-int v27, v27, v5

    .line 1089
    :cond_2a
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    aput v27, v4, v34

    .line 1090
    add-int v46, v46, v25

    .line 1078
    add-int/lit8 v32, v32, 0x1

    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_19

    .line 1092
    .end local v27    # "data":I
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v47    # "n":I
    .end local v51    # "pB":I
    .end local v52    # "pG":I
    .end local v53    # "pR":I
    .restart local v33    # "k":I
    .restart local v46    # "n":I
    :cond_2b
    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_20

    .line 1095
    const/16 v53, 0x0

    .line 1096
    .restart local v53    # "pR":I
    const/16 v52, 0x0

    .line 1097
    .restart local v52    # "pG":I
    const/16 v51, 0x0

    .line 1098
    .restart local v51    # "pB":I
    const/16 v48, 0x0

    .line 1099
    .restart local v48    # "nextByte":I
    const/16 v32, 0x0

    .restart local v32    # "j":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    :goto_1a
    move/from16 v0, v32

    if-lt v0, v6, :cond_30

    move/from16 v33, v34

    .end local v34    # "k":I
    .restart local v33    # "k":I
    goto/16 :goto_16

    .line 1101
    .end local v33    # "k":I
    .end local v46    # "n":I
    .restart local v34    # "k":I
    .restart local v47    # "n":I
    :cond_2c
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    add-int v53, v53, v5

    .line 1102
    add-int/lit8 v47, v46, 0x1

    .end local v46    # "n":I
    .restart local v47    # "n":I
    aget-byte v5, v35, v46

    add-int v52, v52, v5

    .line 1103
    add-int/lit8 v46, v47, 0x1

    .end local v47    # "n":I
    .restart local v46    # "n":I
    aget-byte v5, v35, v47

    add-int v51, v51, v5

    move/from16 v47, v46

    .line 1100
    .end local v46    # "n":I
    .restart local v47    # "n":I
    :goto_1b
    move/from16 v0, v47

    move/from16 v1, v48

    if-le v0, v1, :cond_2c

    .line 1105
    const/high16 v27, -0x1000000

    .line 1106
    .restart local v27    # "data":I
    shl-int/lit8 v5, v53, 0x10

    const/high16 v7, 0xff0000

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1107
    shl-int/lit8 v5, v52, 0x8

    const v7, 0xff00

    and-int/2addr v5, v7

    or-int v27, v27, v5

    .line 1108
    move/from16 v0, v51

    and-int/lit16 v5, v0, 0xff

    or-int v27, v27, v5

    .line 1109
    move/from16 v0, v53

    move/from16 v1, v40

    if-lt v0, v1, :cond_2d

    move/from16 v0, v53

    move/from16 v1, v41

    if-gt v0, v1, :cond_2d

    move/from16 v0, v52

    move/from16 v1, v42

    if-lt v0, v1, :cond_2d

    move/from16 v0, v52

    move/from16 v1, v43

    if-gt v0, v1, :cond_2d

    move/from16 v0, v51

    move/from16 v1, v44

    if-lt v0, v1, :cond_2d

    move/from16 v0, v51

    move/from16 v1, v45

    if-gt v0, v1, :cond_2d

    .line 1110
    const v5, 0xffffff

    and-int v27, v27, v5

    .line 1112
    :cond_2d
    add-int/lit8 v33, v34, 0x1

    .end local v34    # "k":I
    .restart local v33    # "k":I
    aput v27, v4, v34
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 1113
    add-int v48, v47, v25

    .line 1099
    add-int/lit8 v32, v32, 0x1

    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    move/from16 v34, v33

    .end local v33    # "k":I
    .restart local v34    # "k":I
    goto :goto_1a

    .line 1029
    .end local v27    # "data":I
    .end local v32    # "j":I
    .end local v34    # "k":I
    .end local v46    # "n":I
    .end local v48    # "nextByte":I
    .end local v51    # "pB":I
    .end local v52    # "pG":I
    .end local v53    # "pR":I
    .restart local v33    # "k":I
    :cond_2e
    add-int/lit8 v31, v31, 0x1

    goto/16 :goto_14

    .line 1143
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "bitmapData":[I
    .end local v8    # "encImgRow":I
    .end local v22    # "bInvert":Z
    .end local v25    # "bytesToSkip":I
    .end local v29    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v31    # "i":I
    .end local v33    # "k":I
    .end local v35    # "lineBuf":[B
    .end local v57    # "scaleFactor":I
    :catch_1
    move-exception v5

    move-object/from16 v13, v28

    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 1145
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v5

    move-object/from16 v13, v28

    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .restart local v57    # "scaleFactor":I
    :cond_2f
    move-object/from16 v13, v28

    .end local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v4    # "bitmapData":[I
    .restart local v8    # "encImgRow":I
    .restart local v22    # "bInvert":Z
    .restart local v25    # "bytesToSkip":I
    .restart local v28    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v31    # "i":I
    .restart local v32    # "j":I
    .restart local v34    # "k":I
    .restart local v35    # "lineBuf":[B
    .restart local v46    # "n":I
    .restart local v48    # "nextByte":I
    .restart local v51    # "pB":I
    .restart local v52    # "pG":I
    .restart local v53    # "pR":I
    :cond_30
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    goto :goto_1b

    .end local v47    # "n":I
    .restart local v46    # "n":I
    :cond_31
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    goto/16 :goto_18

    .end local v22    # "bInvert":Z
    .end local v25    # "bytesToSkip":I
    .end local v34    # "k":I
    .end local v48    # "nextByte":I
    .end local v51    # "pB":I
    .end local v52    # "pG":I
    .end local v53    # "pR":I
    .restart local v24    # "buf":I
    .restart local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v33    # "k":I
    .restart local v36    # "lookup":[I
    .restart local v37    # "lookupSize":I
    .restart local v39    # "m":I
    .restart local v54    # "pixNum":I
    .restart local v55    # "pixelsToSkip":I
    .restart local v58    # "temp":[B
    :cond_32
    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    goto/16 :goto_12

    .end local v46    # "n":I
    .end local v54    # "pixNum":I
    .restart local v30    # "highByte":Z
    .restart local v47    # "n":I
    :cond_33
    move/from16 v46, v47

    .end local v47    # "n":I
    .restart local v46    # "n":I
    goto/16 :goto_d

    .end local v24    # "buf":I
    .end local v30    # "highByte":Z
    .end local v33    # "k":I
    .end local v39    # "m":I
    .restart local v34    # "k":I
    .restart local v49    # "nextPix":I
    .restart local v59    # "value":I
    :cond_34
    move/from16 v47, v46

    .end local v46    # "n":I
    .restart local v47    # "n":I
    goto/16 :goto_9

    .line 950
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public makeEncodedImageFromFlateWithPred(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 30
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 740
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v16

    .line 741
    .local v16, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v24

    .line 744
    .local v24, "numPixComps":I
    const/16 v18, 0x0

    .line 745
    .local v18, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/16 v19, 0x0

    .line 749
    .local v19, "encImgData":[B
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v26

    .line 751
    .local v26, "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    const/4 v4, 0x0

    .line 753
    .local v4, "zlibData":[B
    :try_start_0
    move-object/from16 v0, v26

    instance-of v5, v0, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v5, :cond_3

    .line 755
    move-object/from16 v0, v26

    check-cast v0, Lcom/cerience/reader/pdf/FileStream;

    move-object/from16 v20, v0

    .line 756
    .local v20, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/FileStream;->reset()V

    .line 757
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/FileStream;->readFully()[B

    move-result-object v4

    .line 758
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/FileStream;->close()V

    .line 774
    .end local v20    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    .end local v26    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    :goto_0
    const/4 v7, 0x0

    .line 775
    .local v7, "palette":[B
    const/4 v5, 0x1

    move/from16 v0, v24

    if-ne v0, v5, :cond_2

    .line 777
    const/16 v25, 0x100

    .line 778
    .local v25, "paletteSize":I
    const/4 v5, 0x4

    move/from16 v0, v16

    if-ne v0, v5, :cond_6

    .line 779
    const/16 v25, 0x10

    .line 782
    :cond_0
    :goto_1
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v5

    instance-of v5, v5, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v5, :cond_1

    .line 783
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v5, v5, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v6, 0x0

    aget-wide v5, v5, v6

    double-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/lit8 v25, v5, 0x1

    .line 785
    :cond_1
    mul-int/lit8 v5, v25, 0x3

    new-array v7, v5, [B

    .line 787
    const/16 v22, 0x0

    .line 788
    .local v22, "k":I
    const/4 v5, 0x1

    new-array v0, v5, [B

    move-object/from16 v28, v0

    .line 789
    .local v28, "temp":[B
    const/16 v21, 0x0

    .local v21, "i":I
    move/from16 v23, v22

    .end local v22    # "k":I
    .local v23, "k":I
    :goto_2
    move/from16 v0, v21

    move/from16 v1, v25

    if-lt v0, v1, :cond_7

    .line 797
    .end local v21    # "i":I
    .end local v23    # "k":I
    .end local v25    # "paletteSize":I
    .end local v28    # "temp":[B
    :cond_2
    new-instance v2, Lcom/cerience/reader/render/PNGWriter;

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v16

    move/from16 v1, v24

    invoke-direct {v2, v5, v6, v0, v1}, Lcom/cerience/reader/render/PNGWriter;-><init>(IIII)V

    .line 798
    .local v2, "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    new-instance v17, Ljava/io/ByteArrayOutputStream;

    array-length v5, v4

    add-int/lit16 v5, v5, 0x400

    move-object/from16 v0, v17

    invoke-direct {v0, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 799
    .local v17, "bos":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Ljava/io/DataOutputStream;

    move-object/from16 v0, v17

    invoke-direct {v3, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 800
    .local v3, "dos":Ljava/io/DataOutputStream;
    array-length v5, v4

    const/4 v6, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/render/PNGWriter;->writePNG(Ljava/io/DataOutputStream;[BIZ[B[BZZ)V

    .line 801
    invoke-virtual/range {v17 .. v17}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v9

    .line 802
    .end local v19    # "encImgData":[B
    .local v9, "encImgData":[B
    if-eqz v9, :cond_8

    .line 803
    :try_start_1
    new-instance v8, Lcom/cerience/reader/render/EncodedImage;

    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    const/4 v14, 0x1

    move/from16 v12, p4

    move/from16 v13, p5

    invoke-direct/range {v8 .. v14}, Lcom/cerience/reader/render/EncodedImage;-><init>([BIIIIZ)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_2

    .line 811
    .end local v2    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .end local v3    # "dos":Ljava/io/DataOutputStream;
    .end local v7    # "palette":[B
    .end local v17    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .local v8, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_3
    return-object v8

    .line 760
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v9    # "encImgData":[B
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImgData":[B
    .restart local v26    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    :cond_3
    :try_start_2
    move-object/from16 v0, v26

    instance-of v5, v0, Lcom/cerience/reader/pdf/MemStream;

    if-eqz v5, :cond_4

    .line 762
    check-cast v26, Lcom/cerience/reader/pdf/MemStream;

    .end local v26    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/MemStream;->readFully()[B

    move-result-object v4

    .line 763
    goto/16 :goto_0

    .line 764
    .restart local v26    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    :cond_4
    new-instance v29, Ljava/io/ByteArrayOutputStream;

    invoke-direct/range {v29 .. v29}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 765
    .local v29, "tos":Ljava/io/ByteArrayOutputStream;
    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 767
    :goto_4
    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v15

    .local v15, "b":I
    const/4 v5, -0x1

    if-ne v15, v5, :cond_5

    .line 770
    invoke-virtual/range {v26 .. v26}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 771
    invoke-virtual/range {v29 .. v29}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    goto/16 :goto_0

    .line 768
    :cond_5
    int-to-byte v5, v15

    move-object/from16 v0, v29

    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_4

    .line 806
    .end local v15    # "b":I
    .end local v26    # "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    .end local v29    # "tos":Ljava/io/ByteArrayOutputStream;
    :catch_0
    move-exception v5

    move-object/from16 v9, v19

    .end local v19    # "encImgData":[B
    .restart local v9    # "encImgData":[B
    :goto_5
    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_3

    .line 780
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v9    # "encImgData":[B
    .restart local v7    # "palette":[B
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImgData":[B
    .restart local v25    # "paletteSize":I
    :cond_6
    const/4 v5, 0x1

    move/from16 v0, v16

    if-ne v0, v5, :cond_0

    .line 781
    const/16 v25, 0x2

    goto/16 :goto_1

    .line 790
    .restart local v21    # "i":I
    .restart local v23    # "k":I
    .restart local v28    # "temp":[B
    :cond_7
    const/4 v5, 0x0

    move/from16 v0, v21

    int-to-byte v6, v0

    aput-byte v6, v28, v5

    .line 791
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v28

    invoke-virtual {v5, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v27

    .line 792
    .local v27, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    add-int/lit8 v22, v23, 0x1

    .end local v23    # "k":I
    .restart local v22    # "k":I
    move-object/from16 v0, v27

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v7, v23

    .line 793
    add-int/lit8 v23, v22, 0x1

    .end local v22    # "k":I
    .restart local v23    # "k":I
    move-object/from16 v0, v27

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v7, v22

    .line 794
    add-int/lit8 v22, v23, 0x1

    .end local v23    # "k":I
    .restart local v22    # "k":I
    move-object/from16 v0, v27

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v7, v23
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1

    .line 789
    add-int/lit8 v21, v21, 0x1

    move/from16 v23, v22

    .end local v22    # "k":I
    .restart local v23    # "k":I
    goto/16 :goto_2

    .line 808
    .end local v7    # "palette":[B
    .end local v21    # "i":I
    .end local v23    # "k":I
    .end local v25    # "paletteSize":I
    .end local v27    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v28    # "temp":[B
    :catch_1
    move-exception v5

    move-object/from16 v9, v19

    .end local v19    # "encImgData":[B
    .restart local v9    # "encImgData":[B
    :goto_6
    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .restart local v3    # "dos":Ljava/io/DataOutputStream;
    .restart local v7    # "palette":[B
    .restart local v17    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v5

    goto :goto_6

    .line 806
    :catch_3
    move-exception v5

    goto :goto_5

    :cond_8
    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3
.end method

.method public makeEncodedImageFromJBIG2(Lcom/cerience/reader/render/PDFObserver;IIZIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 34
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "bMasked"    # Z
    .param p5, "minScaleFactorA"    # I
    .param p6, "maxScaleFactorA"    # I
    .param p7, "startPercent"    # I
    .param p8, "stopPercent"    # I

    .prologue
    .line 1663
    const/16 v26, 0x0

    .line 1664
    .local v26, "curProgress":I
    const/4 v11, 0x0

    .line 1665
    .local v11, "encImgWidth":I
    const/16 v19, 0x0

    .line 1668
    .local v19, "encImgHeight":I
    const/16 v27, 0x0

    .line 1669
    .local v27, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/4 v3, 0x0

    .line 1672
    .local v3, "encImgData":[B
    const/4 v3, 0x0

    .line 1673
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v2, Lcom/cerience/reader/pdf/JBIG2Stream;

    .line 1676
    .local v2, "jbig2Stream":Lcom/cerience/reader/pdf/JBIG2Stream;
    :try_start_0
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int/lit16 v4, v4, 0x12c

    div-int v29, v4, p2

    .line 1677
    .local v29, "horDPI":I
    const/4 v7, 0x2

    .line 1678
    .local v7, "scaleFactor":I
    const/16 v4, 0x140

    move/from16 v0, v29

    if-le v0, v4, :cond_5

    .line 1679
    const/4 v7, 0x4

    .line 1686
    :cond_0
    :goto_0
    const/16 v24, 0x0

    .line 1687
    .local v24, "bDone":Z
    :goto_1
    if-eqz v24, :cond_6

    .line 1697
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/2addr v4, v11

    add-int/lit8 v4, v4, -0x1

    div-int/2addr v4, v11

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    .line 1698
    const/16 v31, 0x0

    .line 1699
    .local v31, "maskColor":I
    if-eqz p4, :cond_1

    .line 1700
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    shl-int/lit8 v4, v4, 0x10

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x1

    aget v5, v5, v6

    shl-int/lit8 v5, v5, 0x8

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    add-int v31, v4, v5

    .line 1702
    :cond_1
    const/16 v25, 0x0

    .line 1703
    .local v25, "blackIs1":Z
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    if-eqz v4, :cond_3

    .line 1704
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    instance-of v4, v4, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-nez v4, :cond_2

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    instance-of v4, v4, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    if-eqz v4, :cond_3

    .line 1706
    :cond_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getLookup()[[I

    move-result-object v4

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget v4, v4, v5

    if-eqz v4, :cond_3

    .line 1707
    if-eqz v25, :cond_8

    const/16 v25, 0x0

    .line 1711
    :cond_3
    :goto_2
    if-eqz v25, :cond_9

    const/16 v25, 0x0

    .line 1713
    :goto_3
    new-array v0, v11, [B

    move-object/from16 v28, v0

    .line 1714
    .local v28, "grayBuf":[B
    new-array v0, v11, [I

    move-object/from16 v32, v0

    .line 1716
    .local v32, "pixelBuf":[I
    new-array v0, v11, [I

    move-object/from16 v33, v0

    .line 1717
    .local v33, "pixelBufCopy":[I
    if-eqz p4, :cond_a

    .line 1718
    move-object/from16 v0, v33

    move/from16 v1, v31

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 1728
    :goto_4
    mul-int v4, v11, v19

    add-int/lit8 v4, v4, 0x8

    new-array v3, v4, [B

    .line 1729
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v8, p1

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/JBIG2Stream;->readImage([BIIIILcom/cerience/reader/render/PDFObserver;II)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_4

    .line 1730
    const/4 v3, 0x0

    .line 1733
    :cond_4
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v19

    invoke-static {v11, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 1734
    .local v8, "bitmap":Landroid/graphics/Bitmap;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_5
    move/from16 v0, v19

    if-lt v13, v0, :cond_c

    .line 1775
    :goto_6
    if-eqz v8, :cond_15

    .line 1777
    move/from16 v0, p5

    int-to-float v4, v0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v0, v4

    move/from16 v20, v0

    .line 1778
    .local v20, "minScaleFactor":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    div-int v4, p6, v4

    const/4 v5, 0x1

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v21

    .line 1779
    .local v21, "maxScaleFactor":I
    new-instance v14, Lcom/cerience/reader/render/EncodedImage;

    sget-object v16, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v17, 0x50

    .line 1780
    const/16 v22, 0x1

    move-object v15, v8

    move/from16 v18, v11

    .line 1779
    invoke-direct/range {v14 .. v22}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 1786
    .end local v7    # "scaleFactor":I
    .end local v8    # "bitmap":Landroid/graphics/Bitmap;
    .end local v13    # "i":I
    .end local v20    # "minScaleFactor":I
    .end local v21    # "maxScaleFactor":I
    .end local v24    # "bDone":Z
    .end local v25    # "blackIs1":Z
    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v28    # "grayBuf":[B
    .end local v29    # "horDPI":I
    .end local v31    # "maskColor":I
    .end local v32    # "pixelBuf":[I
    .end local v33    # "pixelBufCopy":[I
    .local v14, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_7
    return-object v14

    .line 1681
    .end local v14    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v7    # "scaleFactor":I
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "horDPI":I
    :cond_5
    const/16 v4, 0xd2

    move/from16 v0, v29

    if-le v0, v4, :cond_0

    .line 1682
    const/4 v7, 0x3

    goto/16 :goto_0

    .line 1688
    .restart local v24    # "bDone":Z
    :cond_6
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v5, v7, -0x1

    add-int/2addr v4, v5

    div-int v11, v4, v7

    .line 1689
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v5, v7, -0x1

    add-int/2addr v4, v5

    div-int v19, v4, v7

    .line 1690
    const/4 v4, 0x4

    if-ge v7, v4, :cond_7

    mul-int v4, v11, v19

    const v5, 0x2625a0

    if-le v4, v5, :cond_7

    .line 1691
    add-int/lit8 v7, v7, 0x1

    .line 1692
    goto/16 :goto_1

    .line 1693
    :cond_7
    const/16 v24, 0x1

    goto/16 :goto_1

    .line 1707
    .restart local v25    # "blackIs1":Z
    .restart local v31    # "maskColor":I
    :cond_8
    const/16 v25, 0x1

    goto/16 :goto_2

    .line 1711
    :cond_9
    const/16 v25, 0x1

    goto/16 :goto_3

    .line 1720
    .restart local v28    # "grayBuf":[B
    .restart local v32    # "pixelBuf":[I
    .restart local v33    # "pixelBufCopy":[I
    :cond_a
    if-eqz v25, :cond_b

    .line 1721
    const/4 v4, -0x1

    move-object/from16 v0, v33

    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([II)V

    goto/16 :goto_4

    .line 1783
    .end local v7    # "scaleFactor":I
    .end local v24    # "bDone":Z
    .end local v25    # "blackIs1":Z
    .end local v28    # "grayBuf":[B
    .end local v29    # "horDPI":I
    .end local v31    # "maskColor":I
    .end local v32    # "pixelBuf":[I
    .end local v33    # "pixelBufCopy":[I
    :catch_0
    move-exception v4

    move-object/from16 v14, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v14    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_7

    .line 1723
    .end local v14    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v7    # "scaleFactor":I
    .restart local v24    # "bDone":Z
    .restart local v25    # "blackIs1":Z
    .restart local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v28    # "grayBuf":[B
    .restart local v29    # "horDPI":I
    .restart local v31    # "maskColor":I
    .restart local v32    # "pixelBuf":[I
    .restart local v33    # "pixelBufCopy":[I
    :cond_b
    const/high16 v4, -0x1000000

    move-object/from16 v0, v33

    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([II)V

    goto/16 :goto_4

    .line 1735
    .restart local v8    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v13    # "i":I
    :cond_c
    mul-int v4, v13, v11

    const/4 v5, 0x0

    move-object/from16 v0, v28

    invoke-static {v3, v4, v0, v5, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1737
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, v33

    move-object/from16 v1, v32

    invoke-static {v0, v4, v1, v5, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1738
    if-eqz p4, :cond_10

    .line 1740
    const/16 v30, 0x0

    .local v30, "j":I
    :goto_8
    move/from16 v0, v30

    if-lt v0, v11, :cond_e

    .line 1765
    :cond_d
    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x1

    move-object/from16 v9, v32

    move v14, v11

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1766
    rem-int/lit8 v4, v13, 0x8

    if-nez v4, :cond_14

    move-object/from16 v12, p1

    move/from16 v14, v19

    move/from16 v15, v26

    move/from16 v16, p7

    move/from16 v17, p8

    .line 1767
    invoke-static/range {v12 .. v17}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v26

    .line 1768
    if-eqz p1, :cond_14

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_14

    .line 1769
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 1770
    const/4 v8, 0x0

    .line 1771
    goto/16 :goto_6

    .line 1741
    :cond_e
    aget-byte v23, v28, v30

    .line 1742
    .local v23, "b":I
    if-eqz v23, :cond_f

    .line 1743
    aget v4, v32, v30

    const/high16 v5, 0x1000000

    mul-int v5, v5, v23

    or-int/2addr v4, v5

    aput v4, v32, v30

    .line 1740
    :cond_f
    add-int/lit8 v30, v30, 0x1

    goto :goto_8

    .line 1747
    .end local v23    # "b":I
    .end local v30    # "j":I
    :cond_10
    if-eqz v25, :cond_12

    .line 1749
    const/16 v30, 0x0

    .restart local v30    # "j":I
    :goto_9
    move/from16 v0, v30

    if-ge v0, v11, :cond_d

    .line 1750
    aget-byte v23, v28, v30

    .line 1751
    .restart local v23    # "b":I
    if-eqz v23, :cond_11

    .line 1752
    move/from16 v0, v23

    and-int/lit16 v4, v0, 0xff

    const v5, 0x10101

    mul-int/2addr v4, v5

    xor-int/lit8 v4, v4, -0x1

    aput v4, v32, v30

    .line 1749
    :cond_11
    add-int/lit8 v30, v30, 0x1

    goto :goto_9

    .line 1757
    .end local v23    # "b":I
    .end local v30    # "j":I
    :cond_12
    const/16 v30, 0x0

    .restart local v30    # "j":I
    :goto_a
    move/from16 v0, v30

    if-ge v0, v11, :cond_d

    .line 1758
    aget-byte v23, v28, v30

    .line 1759
    .restart local v23    # "b":I
    if-eqz v23, :cond_13

    .line 1760
    move/from16 v0, v23

    and-int/lit16 v4, v0, 0xff

    const v5, 0x10101

    mul-int/2addr v4, v5

    const/high16 v5, -0x1000000

    or-int/2addr v4, v5

    aput v4, v32, v30
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1757
    :cond_13
    add-int/lit8 v30, v30, 0x1

    goto :goto_a

    .line 1734
    .end local v23    # "b":I
    :cond_14
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_5

    .end local v30    # "j":I
    :cond_15
    move-object/from16 v14, v27

    .end local v27    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v14    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_7
.end method

.method public makeEncodedImageFromJPX(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 34
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 1798
    const/16 v22, 0x0

    .line 1799
    .local v22, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/16 v27, 0x0

    .line 1800
    .local v27, "lookup":[I
    const/16 v21, 0x0

    .line 1801
    .local v21, "curProgress":I
    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 1802
    .local v7, "encImgWidth":I
    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    .line 1804
    .local v15, "encImgHeight":I
    move/from16 v32, p5

    .line 1805
    .local v32, "scaleFactor":I
    const/16 v6, 0x8

    move/from16 v0, v32

    if-lt v0, v6, :cond_6

    .line 1806
    const/16 v32, 0x8

    .line 1814
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v24, v0

    check-cast v24, Lcom/cerience/reader/pdf/JPXStream;

    .line 1816
    .local v24, "jpxStr":Lcom/cerience/reader/pdf/JPXStream;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v20

    .line 1817
    .local v20, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v30

    .line 1818
    .local v30, "numPixComps":I
    const/16 v19, 0x0

    .line 1819
    .local v19, "bIndexed":Z
    const/4 v6, 0x1

    move/from16 v0, v30

    if-ne v0, v6, :cond_2

    .line 1821
    const/4 v6, 0x1

    shl-int v28, v6, v20

    .line 1822
    .local v28, "lookupSize":I
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    instance-of v6, v6, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v6, :cond_1

    .line 1823
    const/16 v19, 0x1

    .line 1824
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v8, 0x0

    aget-wide v11, v6, v8

    double-to-int v6, v11

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    add-int/lit8 v28, v6, 0x1

    .line 1826
    :cond_1
    move/from16 v0, v28

    new-array v0, v0, [I

    move-object/from16 v27, v0

    .line 1828
    const/4 v6, 0x1

    new-array v0, v6, [B

    move-object/from16 v33, v0

    .line 1829
    .local v33, "temp":[B
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    move/from16 v0, v28

    if-lt v9, v0, :cond_8

    .line 1839
    .end local v9    # "i":I
    .end local v28    # "lookupSize":I
    .end local v33    # "temp":[B
    :cond_2
    if-eqz v19, :cond_3

    const/16 v32, 0x1

    .line 1840
    :cond_3
    move-object/from16 v0, v24

    move/from16 v1, v32

    move/from16 v2, v19

    move-object/from16 v3, p1

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/JPXStream;->reset(IZLcom/cerience/reader/render/PDFObserver;)I

    move-result v32

    .line 1841
    if-eqz v19, :cond_4

    move/from16 v32, p4

    .line 1842
    :cond_4
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/JPXStream;->getMinScaleFactor()I

    move-result v6

    move-object/from16 v0, p0

    iput v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->minCmpImageScaleFactor:I

    .line 1843
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v8, v32, -0x1

    add-int/2addr v6, v8

    div-int v7, v6, v32

    .line 1844
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v8, v32, -0x1

    add-int/2addr v6, v8

    div-int v15, v6, v32

    .line 1845
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    new-array v5, v6, [I

    .line 1846
    .local v5, "bitmapData":[I
    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v15, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1848
    .local v4, "bitmap":Landroid/graphics/Bitmap;
    const/16 v26, 0x0

    .line 1849
    .local v26, "lineNumber":I
    const/4 v9, 0x0

    .restart local v9    # "i":I
    :goto_2
    if-lt v9, v15, :cond_9

    .line 1894
    :goto_3
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/JPXStream;->close()V

    .line 1895
    const/16 v24, 0x0

    .line 1896
    if-eqz v4, :cond_15

    .line 1897
    move/from16 v0, p4

    int-to-float v6, v0

    move/from16 v0, v32

    int-to-float v8, v0

    div-float/2addr v6, v8

    float-to-double v11, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-int v0, v11

    move/from16 v16, v0

    .line 1898
    .local v16, "minScaleFactor":I
    const/16 v17, 0x1

    .line 1899
    .local v17, "maxScaleFactor":I
    new-instance v10, Lcom/cerience/reader/render/EncodedImage;

    sget-object v12, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v13, 0x50

    .line 1900
    const/16 v18, 0x1

    move-object v11, v4

    move v14, v7

    .line 1899
    invoke-direct/range {v10 .. v18}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1909
    .end local v16    # "minScaleFactor":I
    .end local v17    # "maxScaleFactor":I
    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .local v10, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_4
    if-eqz v24, :cond_5

    .line 1910
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/JPXStream;->close()V

    .line 1913
    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "bitmapData":[I
    .end local v9    # "i":I
    .end local v19    # "bIndexed":Z
    .end local v20    # "bitDepth":I
    .end local v26    # "lineNumber":I
    .end local v30    # "numPixComps":I
    :cond_5
    :goto_5
    return-object v10

    .line 1807
    .end local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v24    # "jpxStr":Lcom/cerience/reader/pdf/JPXStream;
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_6
    const/4 v6, 0x4

    move/from16 v0, v32

    if-lt v0, v6, :cond_7

    .line 1808
    const/16 v32, 0x4

    .line 1809
    goto/16 :goto_0

    :cond_7
    const/4 v6, 0x2

    move/from16 v0, v32

    if-lt v0, v6, :cond_0

    .line 1810
    const/16 v32, 0x2

    goto/16 :goto_0

    .line 1830
    .restart local v9    # "i":I
    .restart local v19    # "bIndexed":Z
    .restart local v20    # "bitDepth":I
    .restart local v24    # "jpxStr":Lcom/cerience/reader/pdf/JPXStream;
    .restart local v28    # "lookupSize":I
    .restart local v30    # "numPixComps":I
    .restart local v33    # "temp":[B
    :cond_8
    const/4 v6, 0x0

    int-to-byte v8, v9

    :try_start_1
    aput-byte v8, v33, v6

    .line 1831
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v33

    invoke-virtual {v6, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v31

    .line 1832
    .local v31, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    move-object/from16 v0, v31

    iget v6, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v29, v6, 0x10

    .line 1833
    .local v29, "lookupValue":I
    move-object/from16 v0, v31

    iget v6, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int v29, v29, v6

    .line 1834
    move-object/from16 v0, v31

    iget v6, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    add-int v29, v29, v6

    .line 1835
    aput v29, v27, v9

    .line 1829
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 1850
    .end local v28    # "lookupSize":I
    .end local v29    # "lookupValue":I
    .end local v31    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v33    # "temp":[B
    .restart local v4    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v5    # "bitmapData":[I
    .restart local v26    # "lineNumber":I
    :cond_9
    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v5, v1}, Lcom/cerience/reader/pdf/JPXStream;->readLine([ILcom/cerience/reader/render/PDFObserver;)Z

    move-result v6

    if-nez v6, :cond_a

    .line 1851
    add-int/lit8 v26, v26, 0x1

    .line 1852
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1853
    const/4 v4, 0x0

    .line 1854
    goto/16 :goto_3

    .line 1856
    :cond_a
    move-object/from16 v0, v24

    iget v6, v0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    const/4 v8, 0x3

    if-lt v6, v8, :cond_c

    .line 1858
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x1

    move v10, v7

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1885
    :cond_b
    :goto_6
    rem-int/lit8 v6, v9, 0x8

    if-nez v6, :cond_12

    move-object/from16 v8, p1

    move v10, v15

    move/from16 v11, v21

    move/from16 v12, p6

    move/from16 v13, p7

    .line 1886
    invoke-static/range {v8 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v21

    .line 1887
    if-eqz p1, :cond_12

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v6

    if-eqz v6, :cond_12

    .line 1888
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1889
    const/4 v4, 0x0

    .line 1890
    goto/16 :goto_3

    .line 1859
    :cond_c
    move-object/from16 v0, v24

    iget v6, v0, Lcom/cerience/reader/pdf/JPXStream;->nComps:I

    const/4 v8, 0x1

    if-ne v6, v8, :cond_b

    .line 1861
    if-eqz v19, :cond_d

    const/4 v6, 0x1

    move/from16 v0, v32

    if-ne v0, v6, :cond_f

    .line 1862
    :cond_d
    const/16 v23, 0x0

    .local v23, "j":I
    :goto_7
    move/from16 v0, v23

    if-lt v0, v7, :cond_e

    .line 1865
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x1

    move v10, v7

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    .line 1904
    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "bitmapData":[I
    .end local v9    # "i":I
    .end local v19    # "bIndexed":Z
    .end local v20    # "bitDepth":I
    .end local v23    # "j":I
    .end local v26    # "lineNumber":I
    .end local v30    # "numPixComps":I
    :catch_0
    move-exception v6

    .line 1909
    if-eqz v24, :cond_14

    .line 1910
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/JPXStream;->close()V

    move-object/from16 v10, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_5

    .line 1863
    .end local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v4    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v5    # "bitmapData":[I
    .restart local v9    # "i":I
    .restart local v19    # "bIndexed":Z
    .restart local v20    # "bitDepth":I
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v23    # "j":I
    .restart local v26    # "lineNumber":I
    .restart local v30    # "numPixComps":I
    :cond_e
    :try_start_2
    aget v6, v5, v23

    and-int/lit16 v6, v6, 0xff

    aget v6, v27, v6

    const/high16 v8, -0x1000000

    add-int/2addr v6, v8

    aput v6, v5, v23

    .line 1862
    add-int/lit8 v23, v23, 0x1

    goto :goto_7

    .line 1868
    .end local v23    # "j":I
    :cond_f
    const/16 v25, 0x0

    .line 1869
    .local v25, "k":I
    const/16 v23, 0x0

    .restart local v23    # "j":I
    :goto_8
    move/from16 v0, v23

    if-lt v0, v7, :cond_10

    .line 1873
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x1

    move v10, v7

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1875
    const/16 v23, 0x0

    :goto_9
    add-int/lit8 v6, v32, -0x1

    move/from16 v0, v23

    if-ge v0, v6, :cond_b

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v26

    if-ge v0, v6, :cond_b

    .line 1876
    move-object/from16 v0, v24

    move-object/from16 v1, p1

    invoke-virtual {v0, v5, v1}, Lcom/cerience/reader/pdf/JPXStream;->readLine([ILcom/cerience/reader/render/PDFObserver;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 1877
    add-int/lit8 v26, v26, 0x1

    .line 1878
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 1879
    const/4 v4, 0x0

    .line 1880
    goto/16 :goto_6

    .line 1870
    :cond_10
    aget v6, v5, v25

    and-int/lit16 v6, v6, 0xff

    aget v6, v27, v6

    const/high16 v8, -0x1000000

    add-int/2addr v6, v8

    aput v6, v5, v23
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Error; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1871
    add-int v25, v25, v32

    .line 1869
    add-int/lit8 v23, v23, 0x1

    goto :goto_8

    .line 1875
    :cond_11
    add-int/lit8 v23, v23, 0x1

    goto :goto_9

    .line 1849
    .end local v23    # "j":I
    .end local v25    # "k":I
    :cond_12
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 1906
    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "bitmapData":[I
    .end local v9    # "i":I
    .end local v19    # "bIndexed":Z
    .end local v20    # "bitDepth":I
    .end local v26    # "lineNumber":I
    .end local v30    # "numPixComps":I
    :catch_1
    move-exception v6

    .line 1909
    if-eqz v24, :cond_14

    .line 1910
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/JPXStream;->close()V

    move-object/from16 v10, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_5

    .line 1908
    .end local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catchall_0
    move-exception v6

    .line 1909
    if-eqz v24, :cond_13

    .line 1910
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/JPXStream;->close()V

    .line 1912
    :cond_13
    throw v6

    :cond_14
    move-object/from16 v10, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_5

    .end local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v4    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v5    # "bitmapData":[I
    .restart local v9    # "i":I
    .restart local v19    # "bIndexed":Z
    .restart local v20    # "bitDepth":I
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v26    # "lineNumber":I
    .restart local v30    # "numPixComps":I
    :cond_15
    move-object/from16 v10, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v10    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_4
.end method

.method public makeEncodedImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 32
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 1922
    const/4 v12, 0x0

    .line 1924
    .local v12, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v19

    .line 1925
    .local v19, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v27

    .line 1926
    .local v27, "numPixComps":I
    const/4 v2, 0x1

    move/from16 v0, v19

    if-ne v0, v2, :cond_1

    const/4 v2, 0x1

    move/from16 v0, v27

    if-ne v0, v2, :cond_1

    .line 1928
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeBinaryEncodedImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v12

    :cond_0
    :goto_0
    move-object v2, v12

    .line 2029
    :goto_1
    return-object v2

    .line 1929
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v2, v2, Lcom/cerience/reader/pdf/FlateStream;

    if-eqz v2, :cond_2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v2, Lcom/cerience/reader/pdf/FlateStream;

    iget-object v2, v2, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v2, :cond_2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v2, Lcom/cerience/reader/pdf/FlateStream;

    iget-object v2, v2, Lcom/cerience/reader/pdf/FlateStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/StreamPredictor;->getPredictorValue()I

    move-result v2

    const/4 v4, 0x1

    if-gt v2, v4, :cond_5

    .line 1930
    :cond_2
    const/4 v2, 0x1

    move/from16 v0, v27

    if-ne v0, v2, :cond_3

    .line 1932
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeOneCompImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v12

    .line 1933
    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    move/from16 v0, v27

    if-ne v0, v2, :cond_4

    .line 1935
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeThreeCompImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v12

    .line 1936
    goto :goto_0

    :cond_4
    const/4 v2, 0x4

    move/from16 v0, v27

    if-ne v0, v2, :cond_0

    .line 1938
    invoke-virtual/range {p0 .. p7}, Lcom/cerience/reader/pdf/EncImageObj;->makeFourCompImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v12

    .line 1940
    goto :goto_0

    .line 1942
    :cond_5
    const/4 v5, 0x0

    .line 1943
    .local v5, "curProgress":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v2, v2, v27

    mul-int v2, v2, v19

    add-int/lit8 v2, v2, 0x7

    div-int/lit8 v31, v2, 0x8

    .line 1944
    .local v31, "widthBytes":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    mul-int v23, v31, v2

    .line 1948
    .local v23, "imgSize":I
    const/high16 v2, 0x600000

    move/from16 v0, v23

    if-le v0, v2, :cond_6

    .line 1949
    const/4 v2, 0x0

    goto :goto_1

    .line 1952
    :cond_6
    const/16 v22, 0x0

    .line 1954
    .local v22, "encImgData":[B
    const/4 v8, 0x0

    .line 1956
    .local v8, "pngInBuf":[B
    :try_start_0
    move/from16 v0, v23

    new-array v8, v0, [B

    .line 1957
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 1958
    const/16 v25, 0x0

    .line 1959
    .local v25, "k":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    if-lt v3, v2, :cond_a

    .line 1971
    :goto_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->close()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1980
    .end local v3    # "i":I
    .end local v25    # "k":I
    :goto_4
    if-eqz v8, :cond_0

    .line 1984
    :try_start_1
    new-instance v6, Lcom/cerience/reader/render/PNGWriter;

    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v19

    move/from16 v1, v27

    invoke-direct {v6, v2, v4, v0, v1}, Lcom/cerience/reader/render/PNGWriter;-><init>(IIII)V

    .line 1985
    .local v6, "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    new-instance v20, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x400

    move-object/from16 v0, v20

    invoke-direct {v0, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1988
    .local v20, "bos":Ljava/io/ByteArrayOutputStream;
    const/4 v11, 0x0

    .line 1989
    .local v11, "palette":[B
    const/4 v2, 0x1

    move/from16 v0, v27

    if-ne v0, v2, :cond_9

    .line 1991
    const/16 v28, 0x100

    .line 1992
    .local v28, "paletteSize":I
    const/4 v2, 0x4

    move/from16 v0, v19

    if-ne v0, v2, :cond_d

    .line 1993
    const/16 v28, 0x10

    .line 1996
    :cond_7
    :goto_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    instance-of v2, v2, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v2, :cond_8

    .line 1997
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v2, v2, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v4, 0x0

    aget-wide v9, v2, v4

    double-to-int v2, v9

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/lit8 v28, v2, 0x1

    .line 1999
    :cond_8
    mul-int/lit8 v2, v28, 0x3

    new-array v11, v2, [B

    .line 2001
    const/16 v25, 0x0

    .line 2002
    .restart local v25    # "k":I
    const/4 v2, 0x1

    new-array v0, v2, [B

    move-object/from16 v30, v0

    .line 2003
    .local v30, "temp":[B
    const/4 v3, 0x0

    .restart local v3    # "i":I
    move/from16 v26, v25

    .end local v25    # "k":I
    .local v26, "k":I
    :goto_6
    move/from16 v0, v28

    if-lt v3, v0, :cond_e

    .line 2011
    .end local v3    # "i":I
    .end local v26    # "k":I
    .end local v28    # "paletteSize":I
    .end local v30    # "temp":[B
    :cond_9
    new-instance v7, Ljava/io/DataOutputStream;

    move-object/from16 v0, v20

    invoke-direct {v7, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 2012
    .local v7, "dos":Ljava/io/DataOutputStream;
    array-length v9, v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual/range {v6 .. v14}, Lcom/cerience/reader/render/PNGWriter;->writePNG(Ljava/io/DataOutputStream;[BIZ[B[BZZ)V

    .line 2013
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    invoke-virtual/range {v20 .. v20}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_4

    move-result-object v13

    .line 2015
    .end local v22    # "encImgData":[B
    .local v13, "encImgData":[B
    :try_start_2
    new-instance v12, Lcom/cerience/reader/render/EncodedImage;

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    const/16 v18, 0x0

    move/from16 v16, p4

    move/from16 v17, p5

    invoke-direct/range {v12 .. v18}, Lcom/cerience/reader/render/EncodedImage;-><init>([BIIIIZ)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_5

    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 1960
    .end local v6    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .end local v7    # "dos":Ljava/io/DataOutputStream;
    .end local v11    # "palette":[B
    .end local v13    # "encImgData":[B
    .end local v20    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "i":I
    .restart local v22    # "encImgData":[B
    .restart local v25    # "k":I
    :cond_a
    const/16 v24, 0x0

    .local v24, "j":I
    move/from16 v26, v25

    .end local v25    # "k":I
    .restart local v26    # "k":I
    :goto_7
    move/from16 v0, v24

    move/from16 v1, v31

    if-lt v0, v1, :cond_b

    .line 1963
    :try_start_3
    rem-int/lit8 v2, v3, 0x8

    if-nez v2, :cond_c

    .line 1964
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v2, p1

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-static/range {v2 .. v7}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v5

    .line 1965
    if-eqz p1, :cond_c

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1966
    const/4 v8, 0x0

    move/from16 v25, v26

    .line 1967
    .end local v26    # "k":I
    .restart local v25    # "k":I
    goto/16 :goto_3

    .line 1961
    .end local v25    # "k":I
    .restart local v26    # "k":I
    :cond_b
    add-int/lit8 v25, v26, 0x1

    .end local v26    # "k":I
    .restart local v25    # "k":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v8, v26
    :try_end_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_1

    .line 1960
    add-int/lit8 v24, v24, 0x1

    move/from16 v26, v25

    .end local v25    # "k":I
    .restart local v26    # "k":I
    goto :goto_7

    .line 1959
    :cond_c
    add-int/lit8 v3, v3, 0x1

    move/from16 v25, v26

    .end local v26    # "k":I
    .restart local v25    # "k":I
    goto/16 :goto_2

    .line 1973
    .end local v3    # "i":I
    .end local v24    # "j":I
    .end local v25    # "k":I
    :catch_0
    move-exception v21

    .line 1974
    .local v21, "e":Ljava/lang/OutOfMemoryError;
    const/4 v8, 0x0

    goto/16 :goto_4

    .line 1976
    .end local v21    # "e":Ljava/lang/OutOfMemoryError;
    :catch_1
    move-exception v21

    .line 1977
    .local v21, "e":Ljava/lang/IllegalArgumentException;
    const/4 v8, 0x0

    goto/16 :goto_4

    .line 1994
    .end local v21    # "e":Ljava/lang/IllegalArgumentException;
    .restart local v6    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .restart local v11    # "palette":[B
    .restart local v20    # "bos":Ljava/io/ByteArrayOutputStream;
    .restart local v28    # "paletteSize":I
    :cond_d
    const/4 v2, 0x1

    move/from16 v0, v19

    if-ne v0, v2, :cond_7

    .line 1995
    const/16 v28, 0x2

    goto/16 :goto_5

    .line 2004
    .restart local v3    # "i":I
    .restart local v26    # "k":I
    .restart local v30    # "temp":[B
    :cond_e
    const/4 v2, 0x0

    int-to-byte v4, v3

    :try_start_4
    aput-byte v4, v30, v2

    .line 2005
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v30

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v29

    .line 2006
    .local v29, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    add-int/lit8 v25, v26, 0x1

    .end local v26    # "k":I
    .restart local v25    # "k":I
    move-object/from16 v0, v29

    iget v2, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v11, v26

    .line 2007
    add-int/lit8 v26, v25, 0x1

    .end local v25    # "k":I
    .restart local v26    # "k":I
    move-object/from16 v0, v29

    iget v2, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v11, v25

    .line 2008
    add-int/lit8 v25, v26, 0x1

    .end local v26    # "k":I
    .restart local v25    # "k":I
    move-object/from16 v0, v29

    iget v2, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v11, v26
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_4

    .line 2003
    add-int/lit8 v3, v3, 0x1

    move/from16 v26, v25

    .end local v25    # "k":I
    .restart local v26    # "k":I
    goto/16 :goto_6

    .line 2017
    .end local v3    # "i":I
    .end local v6    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .end local v11    # "palette":[B
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v20    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v26    # "k":I
    .end local v28    # "paletteSize":I
    .end local v29    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v30    # "temp":[B
    :catch_2
    move-exception v21

    move-object/from16 v13, v22

    .line 2018
    .end local v22    # "encImgData":[B
    .restart local v13    # "encImgData":[B
    .restart local v21    # "e":Ljava/lang/IllegalArgumentException;
    :goto_8
    const/4 v12, 0x0

    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 2020
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v13    # "encImgData":[B
    .end local v21    # "e":Ljava/lang/IllegalArgumentException;
    .restart local v22    # "encImgData":[B
    :catch_3
    move-exception v21

    move-object/from16 v13, v22

    .line 2021
    .end local v22    # "encImgData":[B
    .restart local v13    # "encImgData":[B
    .local v21, "e":Ljava/io/IOException;
    :goto_9
    const/4 v12, 0x0

    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 2023
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v13    # "encImgData":[B
    .end local v21    # "e":Ljava/io/IOException;
    .restart local v22    # "encImgData":[B
    :catch_4
    move-exception v21

    move-object/from16 v13, v22

    .line 2024
    .end local v22    # "encImgData":[B
    .restart local v13    # "encImgData":[B
    .local v21, "e":Ljava/lang/OutOfMemoryError;
    :goto_a
    const/4 v12, 0x0

    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 2023
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v21    # "e":Ljava/lang/OutOfMemoryError;
    .restart local v6    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .restart local v7    # "dos":Ljava/io/DataOutputStream;
    .restart local v11    # "palette":[B
    .restart local v20    # "bos":Ljava/io/ByteArrayOutputStream;
    :catch_5
    move-exception v21

    goto :goto_a

    .line 2020
    :catch_6
    move-exception v21

    goto :goto_9

    .line 2017
    :catch_7
    move-exception v21

    goto :goto_8
.end method

.method public makeEncodedImageMask(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 27
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 217
    const/16 v19, 0x0

    .line 219
    .local v19, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v6, v6, Lcom/cerience/reader/pdf/CCITTFaxStream;

    if-eqz v6, :cond_0

    .line 220
    const/4 v6, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromCCITT(Lcom/cerience/reader/render/PDFObserver;IIZIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v11

    .line 303
    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .local v11, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_0
    return-object v11

    .line 221
    .end local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_0
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v6, v6, Lcom/cerience/reader/pdf/JBIG2Stream;

    if-eqz v6, :cond_1

    .line 222
    const/4 v6, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImageFromJBIG2(Lcom/cerience/reader/render/PDFObserver;IIZIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v11

    .line 223
    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto :goto_0

    .end local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_1
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v6, v6, Lcom/cerience/reader/pdf/EOFStream;

    if-nez v6, :cond_a

    .line 225
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v6, v6, 0x7

    div-int/lit8 v26, v6, 0x8

    .line 226
    .local v26, "widthBytes":I
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    mul-int v5, v26, v6

    .line 227
    .local v5, "imgSize":I
    move-object/from16 v0, p0

    iget-boolean v10, v0, Lcom/cerience/reader/pdf/EncImageObj;->bInvert:Z

    .line 230
    .local v10, "bInvertBits":Z
    const/4 v12, 0x0

    .line 231
    .local v12, "encImgData":[B
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 232
    .local v13, "encImgWidth":I
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    .line 237
    .local v14, "encImgHeight":I
    const/4 v4, 0x0

    .line 238
    .local v4, "pngInBuf":[B
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v6, v6, Lcom/cerience/reader/pdf/FlateStream;

    if-eqz v6, :cond_4

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v21, v0

    check-cast v21, Lcom/cerience/reader/pdf/FlateStream;

    .line 241
    .local v21, "flatStream":Lcom/cerience/reader/pdf/FlateStream;
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/FlateStream;->reset()V

    .line 242
    new-array v4, v5, [B

    .line 243
    const/4 v6, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v0, v4, v6, v5}, Lcom/cerience/reader/pdf/FlateStream;->read([BII)I

    .line 244
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/FlateStream;->close()V

    .line 279
    .end local v21    # "flatStream":Lcom/cerience/reader/pdf/FlateStream;
    :cond_2
    :goto_1
    if-eqz v4, :cond_3

    .line 282
    new-instance v2, Lcom/cerience/reader/render/PNGWriter;

    const/4 v6, 0x1

    const/4 v8, 0x1

    invoke-direct {v2, v13, v14, v6, v8}, Lcom/cerience/reader/render/PNGWriter;-><init>(IIII)V

    .line 283
    .local v2, "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    new-instance v18, Ljava/io/ByteArrayOutputStream;

    const/16 v6, 0x400

    move-object/from16 v0, v18

    invoke-direct {v0, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 284
    .local v18, "bos":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Ljava/io/DataOutputStream;

    move-object/from16 v0, v18

    invoke-direct {v3, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 285
    .local v3, "dos":Ljava/io/DataOutputStream;
    const/4 v6, 0x3

    new-array v7, v6, [B

    .line 286
    .local v7, "color":[B
    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v9, 0x0

    aget v8, v8, v9

    int-to-byte v8, v8

    aput-byte v8, v7, v6

    .line 287
    const/4 v6, 0x1

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v9, 0x1

    aget v8, v8, v9

    int-to-byte v8, v8

    aput-byte v8, v7, v6

    .line 288
    const/4 v6, 0x2

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v9, 0x2

    aget v8, v8, v9

    int-to-byte v8, v8

    aput-byte v8, v7, v6

    .line 289
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/render/PNGWriter;->writePNG(Ljava/io/DataOutputStream;[BIZ[B[BZZ)V

    .line 290
    invoke-virtual/range {v18 .. v18}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v12

    .line 294
    .end local v2    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .end local v3    # "dos":Ljava/io/DataOutputStream;
    .end local v7    # "color":[B
    .end local v18    # "bos":Ljava/io/ByteArrayOutputStream;
    :cond_3
    if-eqz v12, :cond_a

    .line 295
    new-instance v11, Lcom/cerience/reader/render/EncodedImage;

    const/16 v17, 0x0

    move/from16 v15, p4

    move/from16 v16, p5

    invoke-direct/range {v11 .. v17}, Lcom/cerience/reader/render/EncodedImage;-><init>([BIIIIZ)V

    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 246
    .end local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_4
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v6, v6, Lcom/cerience/reader/pdf/JBIG2Stream;

    if-eqz v6, :cond_6

    .line 248
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v6, Lcom/cerience/reader/pdf/JBIG2Stream;

    move-object/from16 v0, p1

    invoke-virtual {v6, v0}, Lcom/cerience/reader/pdf/JBIG2Stream;->reset(Lcom/cerience/reader/render/PDFObserver;)V

    .line 249
    new-array v4, v5, [B

    .line 250
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v8, 0x0

    invoke-virtual {v6, v4, v8, v5}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 251
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 252
    if-eqz v10, :cond_5

    const/4 v10, 0x0

    .line 254
    :goto_2
    goto :goto_1

    .line 252
    :cond_5
    const/4 v10, 0x1

    goto :goto_2

    .line 255
    :cond_6
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v6, v6, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v6, :cond_7

    .line 258
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v20, v0

    check-cast v20, Lcom/cerience/reader/pdf/FileStream;

    .line 259
    .local v20, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/FileStream;->reset()V

    .line 260
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/FileStream;->readFully()[B

    move-result-object v4

    .line 261
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/FileStream;->close()V

    .line 262
    array-length v6, v4

    if-ge v6, v5, :cond_2

    .line 263
    const/4 v4, 0x0

    .line 265
    goto/16 :goto_1

    .line 269
    .end local v20    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    :cond_7
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 270
    new-array v4, v5, [B

    .line 271
    const/16 v24, 0x0

    .line 272
    .local v24, "k":I
    const/16 v22, 0x0

    .local v22, "i":I
    :goto_3
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v22

    if-lt v0, v6, :cond_8

    .line 277
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto/16 :goto_1

    .line 299
    .end local v4    # "pngInBuf":[B
    .end local v5    # "imgSize":I
    .end local v10    # "bInvertBits":Z
    .end local v12    # "encImgData":[B
    .end local v13    # "encImgWidth":I
    .end local v14    # "encImgHeight":I
    .end local v22    # "i":I
    .end local v24    # "k":I
    .end local v26    # "widthBytes":I
    :catch_0
    move-exception v6

    move-object/from16 v11, v19

    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 273
    .end local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v4    # "pngInBuf":[B
    .restart local v5    # "imgSize":I
    .restart local v10    # "bInvertBits":Z
    .restart local v12    # "encImgData":[B
    .restart local v13    # "encImgWidth":I
    .restart local v14    # "encImgHeight":I
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v22    # "i":I
    .restart local v24    # "k":I
    .restart local v26    # "widthBytes":I
    :cond_8
    const/16 v23, 0x0

    .local v23, "j":I
    move/from16 v25, v24

    .end local v24    # "k":I
    .local v25, "k":I
    :goto_4
    move/from16 v0, v23

    move/from16 v1, v26

    if-lt v0, v1, :cond_9

    .line 272
    add-int/lit8 v22, v22, 0x1

    move/from16 v24, v25

    .end local v25    # "k":I
    .restart local v24    # "k":I
    goto :goto_3

    .line 274
    .end local v24    # "k":I
    .restart local v25    # "k":I
    :cond_9
    add-int/lit8 v24, v25, 0x1

    .end local v25    # "k":I
    .restart local v24    # "k":I
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v4, v25
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2

    .line 273
    add-int/lit8 v23, v23, 0x1

    move/from16 v25, v24

    .end local v24    # "k":I
    .restart local v25    # "k":I
    goto :goto_4

    .line 300
    .end local v4    # "pngInBuf":[B
    .end local v5    # "imgSize":I
    .end local v10    # "bInvertBits":Z
    .end local v12    # "encImgData":[B
    .end local v13    # "encImgWidth":I
    .end local v14    # "encImgHeight":I
    .end local v22    # "i":I
    .end local v23    # "j":I
    .end local v25    # "k":I
    .end local v26    # "widthBytes":I
    :catch_1
    move-exception v6

    move-object/from16 v11, v19

    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .line 301
    .end local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v6

    move-object/from16 v11, v19

    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0

    .end local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_a
    move-object/from16 v11, v19

    .end local v19    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v11    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_0
.end method

.method public makeEncodedMaskedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 26
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 313
    const/4 v8, 0x0

    .line 316
    .local v8, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v25, v0

    .line 317
    .local v25, "saveMaskStr":Lcom/cerience/reader/pdf/PDFStream;
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 318
    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v8, p6

    move/from16 v9, p6

    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-result-object v18

    .line 319
    .local v18, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, v25

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 322
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/render/EncodedImage;->getBitmapWidth()I

    move-result v4

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    if-ne v4, v5, :cond_14

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskWidth:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    if-ne v4, v5, :cond_14

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskHeight:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    if-ne v4, v5, :cond_14

    .line 324
    :try_start_0
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 326
    .local v2, "bitmap1":Landroid/graphics/Bitmap;
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v17

    .line 328
    .local v17, "bitmap":Landroid/graphics/Bitmap;
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskWidth:I

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v24, v4, 0x8

    .line 329
    .local v24, "maskWidthBytes":I
    move/from16 v0, v24

    new-array v0, v0, [B

    move-object/from16 v21, v0

    .line 330
    .local v21, "maskBuf":[B
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 332
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v4, v4, 0x7

    new-array v3, v4, [I

    .line 333
    .local v3, "bitmapLine":[I
    const/4 v7, 0x0

    .local v7, "y":I
    :goto_0
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    if-lt v7, v4, :cond_0

    .line 374
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 376
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/render/EncodedImage;->clearBitmap()V

    .line 377
    const/16 v18, 0x0

    .line 378
    new-instance v8, Lcom/cerience/reader/render/EncodedImage;

    sget-object v10, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v11, 0x64

    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    const/16 v16, 0x1

    move-object/from16 v9, v17

    move/from16 v14, p4

    move/from16 v15, p5

    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 387
    .end local v2    # "bitmap1":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapLine":[I
    .end local v7    # "y":I
    .end local v17    # "bitmap":Landroid/graphics/Bitmap;
    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v21    # "maskBuf":[B
    .end local v24    # "maskWidthBytes":I
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_1
    return-object v8

    .line 335
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap1":Landroid/graphics/Bitmap;
    .restart local v3    # "bitmapLine":[I
    .restart local v7    # "y":I
    .restart local v17    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v21    # "maskBuf":[B
    .restart local v24    # "maskWidthBytes":I
    :cond_0
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    const/4 v6, 0x0

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    const/4 v9, 0x1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 336
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskStr:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v5, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v24

    invoke-virtual {v4, v0, v5, v1}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 338
    const/16 v22, 0x0

    .line 339
    .local v22, "maskOffset":I
    const/16 v20, 0x0

    .line 340
    .local v20, "mask":B
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->bInvert:Z

    if-nez v4, :cond_a

    .line 341
    const/16 v19, 0x0

    .local v19, "i":I
    move/from16 v23, v22

    .end local v22    # "maskOffset":I
    .local v23, "maskOffset":I
    :goto_2
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move/from16 v0, v19

    if-lt v0, v4, :cond_1

    move/from16 v22, v23

    .line 372
    .end local v23    # "maskOffset":I
    .restart local v22    # "maskOffset":I
    :goto_3
    const/4 v10, 0x0

    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    const/4 v12, 0x0

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    const/4 v15, 0x1

    move-object/from16 v8, v17

    move-object v9, v3

    move v13, v7

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 333
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 342
    .end local v22    # "maskOffset":I
    .restart local v23    # "maskOffset":I
    :cond_1
    add-int/lit8 v22, v23, 0x1

    .end local v23    # "maskOffset":I
    .restart local v22    # "maskOffset":I
    aget-byte v20, v21, v23

    .line 343
    if-eqz v20, :cond_9

    .line 345
    move/from16 v0, v20

    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_2

    aget v4, v3, v19

    const v5, 0xffffff

    and-int/2addr v4, v5

    aput v4, v3, v19

    .line 346
    :cond_2
    and-int/lit8 v4, v20, 0x40

    if-eqz v4, :cond_3

    add-int/lit8 v4, v19, 0x1

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 347
    :cond_3
    and-int/lit8 v4, v20, 0x20

    if-eqz v4, :cond_4

    add-int/lit8 v4, v19, 0x2

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 348
    :cond_4
    and-int/lit8 v4, v20, 0x10

    if-eqz v4, :cond_5

    add-int/lit8 v4, v19, 0x3

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 349
    :cond_5
    and-int/lit8 v4, v20, 0x8

    if-eqz v4, :cond_6

    add-int/lit8 v4, v19, 0x4

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 350
    :cond_6
    and-int/lit8 v4, v20, 0x4

    if-eqz v4, :cond_7

    add-int/lit8 v4, v19, 0x5

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 351
    :cond_7
    and-int/lit8 v4, v20, 0x2

    if-eqz v4, :cond_8

    add-int/lit8 v4, v19, 0x6

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 352
    :cond_8
    and-int/lit8 v4, v20, 0x1

    if-eqz v4, :cond_9

    add-int/lit8 v4, v19, 0x7

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 341
    :cond_9
    add-int/lit8 v19, v19, 0x8

    move/from16 v23, v22

    .end local v22    # "maskOffset":I
    .restart local v23    # "maskOffset":I
    goto/16 :goto_2

    .line 356
    .end local v19    # "i":I
    .end local v23    # "maskOffset":I
    .restart local v22    # "maskOffset":I
    :cond_a
    const/16 v19, 0x0

    .restart local v19    # "i":I
    move/from16 v23, v22

    .end local v22    # "maskOffset":I
    .restart local v23    # "maskOffset":I
    :goto_4
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move/from16 v0, v19

    if-lt v0, v4, :cond_b

    move/from16 v22, v23

    .end local v23    # "maskOffset":I
    .restart local v22    # "maskOffset":I
    goto/16 :goto_3

    .line 357
    .end local v22    # "maskOffset":I
    .restart local v23    # "maskOffset":I
    :cond_b
    add-int/lit8 v22, v23, 0x1

    .end local v23    # "maskOffset":I
    .restart local v22    # "maskOffset":I
    aget-byte v20, v21, v23

    .line 358
    const/16 v4, 0xff

    move/from16 v0, v20

    if-eq v0, v4, :cond_13

    .line 360
    move/from16 v0, v20

    and-int/lit16 v4, v0, 0x80

    if-nez v4, :cond_c

    aget v4, v3, v19

    const v5, 0xffffff

    and-int/2addr v4, v5

    aput v4, v3, v19

    .line 361
    :cond_c
    and-int/lit8 v4, v20, 0x40

    if-nez v4, :cond_d

    add-int/lit8 v4, v19, 0x1

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 362
    :cond_d
    and-int/lit8 v4, v20, 0x20

    if-nez v4, :cond_e

    add-int/lit8 v4, v19, 0x2

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 363
    :cond_e
    and-int/lit8 v4, v20, 0x10

    if-nez v4, :cond_f

    add-int/lit8 v4, v19, 0x3

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 364
    :cond_f
    and-int/lit8 v4, v20, 0x8

    if-nez v4, :cond_10

    add-int/lit8 v4, v19, 0x4

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 365
    :cond_10
    and-int/lit8 v4, v20, 0x4

    if-nez v4, :cond_11

    add-int/lit8 v4, v19, 0x5

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 366
    :cond_11
    and-int/lit8 v4, v20, 0x2

    if-nez v4, :cond_12

    add-int/lit8 v4, v19, 0x6

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4

    .line 367
    :cond_12
    and-int/lit8 v4, v20, 0x1

    if-nez v4, :cond_13

    add-int/lit8 v4, v19, 0x7

    aget v5, v3, v4

    const v6, 0xffffff

    and-int/2addr v5, v6

    aput v5, v3, v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    .line 356
    :cond_13
    add-int/lit8 v19, v19, 0x8

    move/from16 v23, v22

    .end local v22    # "maskOffset":I
    .restart local v23    # "maskOffset":I
    goto/16 :goto_4

    .line 383
    .end local v2    # "bitmap1":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapLine":[I
    .end local v7    # "y":I
    .end local v17    # "bitmap":Landroid/graphics/Bitmap;
    .end local v19    # "i":I
    .end local v20    # "mask":B
    .end local v21    # "maskBuf":[B
    .end local v23    # "maskOffset":I
    .end local v24    # "maskWidthBytes":I
    :catch_0
    move-exception v4

    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_1

    .line 382
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_1
    move-exception v4

    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_1

    .line 381
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v4

    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_1

    .line 380
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_3
    move-exception v4

    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_1

    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_14
    move-object/from16 v8, v18

    .end local v18    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_1
.end method

.method public makeFourCompImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 48
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 2746
    const/16 v30, 0x0

    .local v30, "maskColors0":I
    const/16 v31, 0x0

    .local v31, "maskColors1":I
    const/16 v32, 0x0

    .local v32, "maskColors2":I
    const/16 v33, 0x0

    .local v33, "maskColors3":I
    const/16 v34, 0x0

    .local v34, "maskColors4":I
    const/16 v35, 0x0

    .local v35, "maskColors5":I
    const/16 v36, 0x0

    .local v36, "maskColors6":I
    const/16 v37, 0x0

    .line 2747
    .local v37, "maskColors7":I
    const/4 v11, 0x0

    .line 2749
    .local v11, "curProgress":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v21

    .line 2750
    .local v21, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v40

    .line 2751
    .local v40, "numPixComps":I
    const/16 v24, 0x0

    .line 2754
    .local v24, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :try_start_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 2755
    const/4 v2, 0x0

    .line 2757
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->max(II)I

    move-result v46

    .line 2759
    .local v46, "scaleFactor":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v6, v46, -0x1

    add-int/2addr v4, v6

    div-int v5, v4, v46

    .line 2760
    .local v5, "encImgWidth":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v6, v46, -0x1

    add-int/2addr v4, v6

    div-int v17, v4, v46

    .line 2761
    .local v17, "encImgHeight":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v4, v4, v40

    mul-int v4, v4, v21

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v47, v4, 0x8

    .line 2763
    .local v47, "widthBytes":I
    new-array v3, v5, [I

    .line 2764
    .local v3, "bitmapData":[I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v4, :cond_0

    .line 2765
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    invoke-static {v5, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2779
    :goto_0
    add-int/lit8 v4, v47, 0x10

    new-array v0, v4, [B

    move-object/from16 v29, v0

    .line 2780
    .local v29, "lineBuf":[B
    const/4 v7, 0x0

    .line 2782
    .local v7, "encImgRow":I
    add-int/lit8 v4, v46, -0x1

    mul-int v22, v40, v4

    .line 2783
    .local v22, "bytesToSkip":I
    const/16 v25, 0x0

    .local v25, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v25

    if-lt v0, v4, :cond_1

    .line 2847
    :goto_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 2848
    if-eqz v2, :cond_f

    .line 2849
    move/from16 v0, p4

    int-to-float v4, v0

    move/from16 v0, v46

    int-to-float v6, v0

    div-float/2addr v4, v6

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v0, v8

    move/from16 v18, v0

    .line 2850
    .local v18, "minScaleFactor":I
    div-int v4, p5, v46

    const/4 v6, 0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2851
    .local v19, "maxScaleFactor":I
    new-instance v12, Lcom/cerience/reader/render/EncodedImage;

    sget-object v14, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v15, 0x50

    .line 2852
    const/16 v20, 0x1

    move-object v13, v2

    move/from16 v16, v5

    .line 2851
    invoke-direct/range {v12 .. v20}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 2861
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v7    # "encImgRow":I
    .end local v17    # "encImgHeight":I
    .end local v18    # "minScaleFactor":I
    .end local v19    # "maxScaleFactor":I
    .end local v22    # "bytesToSkip":I
    .end local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v25    # "i":I
    .end local v29    # "lineBuf":[B
    .end local v46    # "scaleFactor":I
    .end local v47    # "widthBytes":I
    .local v12, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_3
    return-object v12

    .line 2768
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v3    # "bitmapData":[I
    .restart local v5    # "encImgWidth":I
    .restart local v17    # "encImgHeight":I
    .restart local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v46    # "scaleFactor":I
    .restart local v47    # "widthBytes":I
    :cond_0
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    invoke-static {v5, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2769
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x0

    aget v30, v4, v6

    .line 2770
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x1

    aget v31, v4, v6

    .line 2771
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x2

    aget v32, v4, v6

    .line 2772
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x3

    aget v33, v4, v6

    .line 2773
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x4

    aget v34, v4, v6

    .line 2774
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x5

    aget v35, v4, v6

    .line 2775
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x6

    aget v36, v4, v6

    .line 2776
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x7

    aget v37, v4, v6

    goto/16 :goto_0

    .line 2784
    .restart local v7    # "encImgRow":I
    .restart local v22    # "bytesToSkip":I
    .restart local v25    # "i":I
    .restart local v29    # "lineBuf":[B
    :cond_1
    const/16 v27, 0x0

    .line 2786
    .local v27, "k":I
    const/4 v4, 0x0

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    .line 2788
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v4, :cond_8

    .line 2789
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v6, 0x0

    move-object/from16 v0, v29

    move/from16 v1, v47

    invoke-virtual {v4, v0, v6, v1}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 2790
    rem-int v4, v25, v46

    if-nez v4, :cond_2

    .line 2791
    const/16 v38, 0x0

    .line 2792
    .local v38, "n":I
    const/16 v26, 0x0

    .local v26, "j":I
    move/from16 v39, v38

    .end local v38    # "n":I
    .local v39, "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .local v28, "k":I
    :goto_4
    move/from16 v0, v26

    if-lt v0, v5, :cond_4

    move/from16 v27, v28

    .line 2832
    .end local v26    # "j":I
    .end local v28    # "k":I
    .end local v39    # "n":I
    .restart local v27    # "k":I
    :cond_2
    :goto_5
    rem-int v4, v25, v46

    if-nez v4, :cond_3

    .line 2834
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x1

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2835
    add-int/lit8 v7, v7, 0x1

    .line 2838
    :cond_3
    rem-int/lit8 v4, v25, 0x8

    if-nez v4, :cond_e

    .line 2839
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v8, p1

    move/from16 v9, v25

    move/from16 v12, p6

    move/from16 v13, p7

    invoke-static/range {v8 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v11

    .line 2840
    if-eqz p1, :cond_e

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_e

    .line 2841
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 2842
    const/4 v2, 0x0

    .line 2843
    goto/16 :goto_2

    .line 2793
    .end local v27    # "k":I
    .restart local v26    # "j":I
    .restart local v28    # "k":I
    .restart local v39    # "n":I
    :cond_4
    add-int/lit8 v38, v39, 0x1

    .end local v39    # "n":I
    .restart local v38    # "n":I
    aget-byte v4, v29, v39

    and-int/lit16 v0, v4, 0xff

    move/from16 v44, v0

    .line 2794
    .local v44, "pR":I
    add-int/lit8 v39, v38, 0x1

    .end local v38    # "n":I
    .restart local v39    # "n":I
    aget-byte v4, v29, v38

    and-int/lit16 v0, v4, 0xff

    move/from16 v42, v0

    .line 2795
    .local v42, "pG":I
    add-int/lit8 v38, v39, 0x1

    .end local v39    # "n":I
    .restart local v38    # "n":I
    aget-byte v4, v29, v39

    and-int/lit16 v0, v4, 0xff

    move/from16 v41, v0

    .line 2796
    .local v41, "pB":I
    add-int/lit8 v39, v38, 0x1

    .end local v38    # "n":I
    .restart local v39    # "n":I
    aget-byte v4, v29, v38

    and-int/lit16 v0, v4, 0xff

    move/from16 v43, v0

    .line 2797
    .local v43, "pK":I
    const/high16 v23, -0x1000000

    .line 2798
    .local v23, "data":I
    move/from16 v0, v44

    rsub-int v4, v0, 0xff

    sub-int v45, v4, v43

    .local v45, "pX":I
    if-lez v45, :cond_5

    .line 2799
    shl-int/lit8 v4, v45, 0x10

    add-int v23, v23, v4

    .line 2800
    :cond_5
    move/from16 v0, v42

    rsub-int v4, v0, 0xff

    sub-int v45, v4, v43

    if-lez v45, :cond_6

    .line 2801
    shl-int/lit8 v4, v45, 0x8

    add-int v23, v23, v4

    .line 2802
    :cond_6
    move/from16 v0, v41

    rsub-int v4, v0, 0xff

    sub-int v45, v4, v43

    if-lez v45, :cond_7

    .line 2803
    add-int v23, v23, v45

    .line 2804
    :cond_7
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    aput v23, v3, v28

    .line 2805
    add-int v38, v39, v22

    .line 2792
    .end local v39    # "n":I
    .restart local v38    # "n":I
    add-int/lit8 v26, v26, 0x1

    move/from16 v39, v38

    .end local v38    # "n":I
    .restart local v39    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    goto/16 :goto_4

    .line 2809
    .end local v23    # "data":I
    .end local v26    # "j":I
    .end local v28    # "k":I
    .end local v39    # "n":I
    .end local v41    # "pB":I
    .end local v42    # "pG":I
    .end local v43    # "pK":I
    .end local v44    # "pR":I
    .end local v45    # "pX":I
    .restart local v27    # "k":I
    :cond_8
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v6, 0x0

    move-object/from16 v0, v29

    move/from16 v1, v47

    invoke-virtual {v4, v0, v6, v1}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 2810
    rem-int v4, v25, v46

    if-nez v4, :cond_2

    .line 2811
    const/16 v38, 0x0

    .line 2812
    .restart local v38    # "n":I
    const/16 v26, 0x0

    .restart local v26    # "j":I
    move/from16 v39, v38

    .end local v38    # "n":I
    .restart local v39    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    :goto_6
    move/from16 v0, v26

    if-lt v0, v5, :cond_9

    move/from16 v27, v28

    .end local v28    # "k":I
    .restart local v27    # "k":I
    goto/16 :goto_5

    .line 2813
    .end local v27    # "k":I
    .restart local v28    # "k":I
    :cond_9
    add-int/lit8 v38, v39, 0x1

    .end local v39    # "n":I
    .restart local v38    # "n":I
    aget-byte v4, v29, v39

    and-int/lit16 v0, v4, 0xff

    move/from16 v44, v0

    .line 2814
    .restart local v44    # "pR":I
    add-int/lit8 v39, v38, 0x1

    .end local v38    # "n":I
    .restart local v39    # "n":I
    aget-byte v4, v29, v38

    and-int/lit16 v0, v4, 0xff

    move/from16 v42, v0

    .line 2815
    .restart local v42    # "pG":I
    add-int/lit8 v38, v39, 0x1

    .end local v39    # "n":I
    .restart local v38    # "n":I
    aget-byte v4, v29, v39

    and-int/lit16 v0, v4, 0xff

    move/from16 v41, v0

    .line 2816
    .restart local v41    # "pB":I
    add-int/lit8 v39, v38, 0x1

    .end local v38    # "n":I
    .restart local v39    # "n":I
    aget-byte v4, v29, v38

    and-int/lit16 v0, v4, 0xff

    move/from16 v43, v0

    .line 2817
    .restart local v43    # "pK":I
    const/high16 v23, -0x1000000

    .line 2818
    .restart local v23    # "data":I
    move/from16 v0, v44

    rsub-int v4, v0, 0xff

    sub-int v45, v4, v43

    .restart local v45    # "pX":I
    if-lez v45, :cond_a

    .line 2819
    shl-int/lit8 v4, v45, 0x10

    add-int v23, v23, v4

    .line 2820
    :cond_a
    move/from16 v0, v42

    rsub-int v4, v0, 0xff

    sub-int v45, v4, v43

    if-lez v45, :cond_b

    .line 2821
    shl-int/lit8 v4, v45, 0x8

    add-int v23, v23, v4

    .line 2822
    :cond_b
    move/from16 v0, v41

    rsub-int v4, v0, 0xff

    sub-int v45, v4, v43

    if-lez v45, :cond_c

    .line 2823
    add-int v23, v23, v45

    .line 2824
    :cond_c
    move/from16 v0, v44

    move/from16 v1, v30

    if-lt v0, v1, :cond_d

    move/from16 v0, v44

    move/from16 v1, v31

    if-gt v0, v1, :cond_d

    move/from16 v0, v42

    move/from16 v1, v32

    if-lt v0, v1, :cond_d

    move/from16 v0, v42

    move/from16 v1, v33

    if-gt v0, v1, :cond_d

    move/from16 v0, v41

    move/from16 v1, v34

    if-lt v0, v1, :cond_d

    move/from16 v0, v41

    move/from16 v1, v35

    if-gt v0, v1, :cond_d

    move/from16 v0, v43

    move/from16 v1, v36

    if-lt v0, v1, :cond_d

    move/from16 v0, v43

    move/from16 v1, v37

    if-gt v0, v1, :cond_d

    .line 2825
    const v4, 0xffffff

    and-int v23, v23, v4

    .line 2827
    :cond_d
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    aput v23, v3, v28
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 2828
    add-int v38, v39, v22

    .line 2812
    .end local v39    # "n":I
    .restart local v38    # "n":I
    add-int/lit8 v26, v26, 0x1

    move/from16 v39, v38

    .end local v38    # "n":I
    .restart local v39    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    goto/16 :goto_6

    .line 2783
    .end local v23    # "data":I
    .end local v26    # "j":I
    .end local v28    # "k":I
    .end local v39    # "n":I
    .end local v41    # "pB":I
    .end local v42    # "pG":I
    .end local v43    # "pK":I
    .end local v44    # "pR":I
    .end local v45    # "pX":I
    .restart local v27    # "k":I
    :cond_e
    add-int/lit8 v25, v25, 0x1

    goto/16 :goto_1

    .line 2854
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v7    # "encImgRow":I
    .end local v17    # "encImgHeight":I
    .end local v22    # "bytesToSkip":I
    .end local v25    # "i":I
    .end local v27    # "k":I
    .end local v29    # "lineBuf":[B
    .end local v46    # "scaleFactor":I
    .end local v47    # "widthBytes":I
    :catch_0
    move-exception v4

    move-object/from16 v12, v24

    .end local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2856
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_1
    move-exception v4

    move-object/from16 v12, v24

    .end local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2858
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v4

    move-object/from16 v12, v24

    .end local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v3    # "bitmapData":[I
    .restart local v5    # "encImgWidth":I
    .restart local v7    # "encImgRow":I
    .restart local v17    # "encImgHeight":I
    .restart local v22    # "bytesToSkip":I
    .restart local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v25    # "i":I
    .restart local v29    # "lineBuf":[B
    .restart local v46    # "scaleFactor":I
    .restart local v47    # "widthBytes":I
    :cond_f
    move-object/from16 v12, v24

    .end local v24    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3
.end method

.method public makeGrayImageFromCCITT(Lcom/cerience/reader/pdf/CCITTFaxStream;IIII[BIZLcom/cerience/reader/render/PDFObserver;II)Z
    .locals 17
    .param p1, "ccittStr"    # Lcom/cerience/reader/pdf/CCITTFaxStream;
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "horScaleFactor"    # I
    .param p5, "vertScaleFactor"    # I
    .param p6, "outputBuffer"    # [B
    .param p7, "offset"    # I
    .param p8, "bInvert"    # Z
    .param p9, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p10, "startPercent"    # I
    .param p11, "stopPercent"    # I

    .prologue
    .line 3156
    const/4 v7, 0x0

    .line 3157
    .local v7, "bCancelled":Z
    const/4 v14, 0x0

    .line 3158
    .local v14, "numberRuns":I
    const/4 v4, 0x0

    .line 3159
    .local v4, "curProgress":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/CCITTFaxStream;->reset()V

    .line 3160
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/CCITTFaxStream;->getBlackIs1()Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v16, 0x0

    .line 3161
    .local v16, "startRun":I
    :goto_0
    if-eqz p8, :cond_0

    .line 3162
    if-nez v16, :cond_3

    const/16 v16, 0x1

    .line 3164
    :cond_0
    :goto_1
    add-int/lit8 v1, p2, 0x2

    new-array v8, v1, [S

    .line 3165
    .local v8, "buf":[S
    add-int/lit8 v1, p4, -0x1

    add-int v1, v1, p2

    div-int v9, v1, p4

    .line 3166
    .local v9, "encImgWidth":I
    move/from16 v13, p3

    .line 3167
    .local v13, "linesToProcess":I
    rem-int v1, p3, p5

    if-eqz v1, :cond_1

    .line 3168
    rem-int v1, p3, p5

    sub-int v1, p5, v1

    add-int/2addr v13, v1

    .line 3170
    :cond_1
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_2
    if-lt v2, v13, :cond_4

    .line 3216
    :goto_3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 3217
    return v7

    .line 3160
    .end local v2    # "i":I
    .end local v8    # "buf":[S
    .end local v9    # "encImgWidth":I
    .end local v13    # "linesToProcess":I
    .end local v16    # "startRun":I
    :cond_2
    const/16 v16, 0x1

    goto :goto_0

    .line 3162
    .restart local v16    # "startRun":I
    :cond_3
    const/16 v16, 0x0

    goto :goto_1

    .line 3171
    .restart local v2    # "i":I
    .restart local v8    # "buf":[S
    .restart local v9    # "encImgWidth":I
    .restart local v13    # "linesToProcess":I
    :cond_4
    move/from16 v0, p3

    if-ge v2, v0, :cond_5

    .line 3172
    move-object/from16 v0, p1

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/CCITTFaxStream;->readRunLine([S)I

    move-result v14

    .line 3174
    :cond_5
    move/from16 v11, v16

    .line 3175
    .local v11, "j":I
    const/4 v1, 0x2

    move/from16 v0, p4

    if-ne v0, v1, :cond_a

    .line 3176
    :goto_4
    add-int/lit8 v1, v14, -0x1

    if-lt v11, v1, :cond_8

    .line 3205
    :cond_6
    rem-int v1, v2, p5

    add-int/lit8 v3, p5, -0x1

    if-ne v1, v3, :cond_7

    .line 3206
    add-int p7, p7, v9

    .line 3208
    :cond_7
    rem-int/lit8 v1, v2, 0x8

    if-nez v1, :cond_e

    move-object/from16 v1, p9

    move/from16 v3, p3

    move/from16 v5, p10

    move/from16 v6, p11

    .line 3209
    invoke-static/range {v1 .. v6}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v4

    .line 3210
    if-eqz p9, :cond_e

    invoke-interface/range {p9 .. p9}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 3211
    const/4 v7, 0x1

    .line 3212
    goto :goto_3

    .line 3177
    :cond_8
    aget-short v15, v8, v11

    .line 3178
    .local v15, "start":I
    add-int/lit8 v1, v11, 0x1

    aget-short v10, v8, v1

    .line 3179
    .local v10, "end":I
    move v12, v15

    .local v12, "k":I
    :goto_5
    if-lt v12, v10, :cond_9

    .line 3182
    add-int/lit8 v11, v11, 0x2

    goto :goto_4

    .line 3180
    :cond_9
    div-int/lit8 v1, v12, 0x2

    add-int v1, v1, p7

    aget-byte v3, p6, v1

    add-int/lit8 v3, v3, 0x3f

    int-to-byte v3, v3

    aput-byte v3, p6, v1

    .line 3179
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 3185
    .end local v10    # "end":I
    .end local v12    # "k":I
    .end local v15    # "start":I
    :cond_a
    const/4 v1, 0x3

    move/from16 v0, p4

    if-ne v0, v1, :cond_c

    .line 3186
    :goto_6
    add-int/lit8 v1, v14, -0x1

    if-ge v11, v1, :cond_6

    .line 3187
    aget-short v15, v8, v11

    .line 3188
    .restart local v15    # "start":I
    add-int/lit8 v1, v11, 0x1

    aget-short v10, v8, v1

    .line 3189
    .restart local v10    # "end":I
    move v12, v15

    .restart local v12    # "k":I
    :goto_7
    if-lt v12, v10, :cond_b

    .line 3192
    add-int/lit8 v11, v11, 0x2

    goto :goto_6

    .line 3190
    :cond_b
    div-int/lit8 v1, v12, 0x3

    add-int v1, v1, p7

    aget-byte v3, p6, v1

    add-int/lit8 v3, v3, 0x1c

    int-to-byte v3, v3

    aput-byte v3, p6, v1

    .line 3189
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    .line 3195
    .end local v10    # "end":I
    .end local v12    # "k":I
    .end local v15    # "start":I
    :cond_c
    const/4 v1, 0x4

    move/from16 v0, p4

    if-ne v0, v1, :cond_6

    .line 3196
    :goto_8
    add-int/lit8 v1, v14, -0x1

    if-ge v11, v1, :cond_6

    .line 3197
    aget-short v15, v8, v11

    .line 3198
    .restart local v15    # "start":I
    add-int/lit8 v1, v11, 0x1

    aget-short v10, v8, v1

    .line 3199
    .restart local v10    # "end":I
    move v12, v15

    .restart local v12    # "k":I
    :goto_9
    if-lt v12, v10, :cond_d

    .line 3202
    add-int/lit8 v11, v11, 0x2

    goto :goto_8

    .line 3200
    :cond_d
    div-int/lit8 v1, v12, 0x4

    add-int v1, v1, p7

    aget-byte v3, p6, v1

    add-int/lit8 v3, v3, 0xf

    int-to-byte v3, v3

    aput-byte v3, p6, v1

    .line 3199
    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    .line 3170
    .end local v10    # "end":I
    .end local v12    # "k":I
    .end local v15    # "start":I
    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2
.end method

.method public makeOneCompImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 43
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 2425
    const/4 v11, 0x0

    .line 2427
    .local v11, "curProgress":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v21

    .line 2428
    .local v21, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v36

    .line 2429
    .local v36, "numPixComps":I
    const/16 v23, 0x0

    .line 2431
    .local v23, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v4, v4, v36

    mul-int v4, v4, v21

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v42, v4, 0x8

    .line 2433
    .local v42, "widthBytes":I
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    .line 2434
    .local v5, "encImgWidth":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v17, v0

    .line 2438
    .local v17, "encImgHeight":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 2439
    const/4 v2, 0x0

    .line 2440
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->max(II)I

    move-result v40

    .line 2442
    .local v40, "scaleFactor":I
    const/4 v4, 0x1

    shl-int v31, v4, v21

    .line 2444
    .local v31, "lookupSize":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    instance-of v4, v4, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v4, :cond_0

    .line 2445
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v6, 0x0

    aget-wide v8, v4, v6

    double-to-int v4, v8

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    add-int/lit8 v31, v4, 0x1

    .line 2447
    :cond_0
    move/from16 v0, v31

    new-array v0, v0, [I

    move-object/from16 v30, v0

    .line 2449
    .local v30, "lookup":[I
    const/16 v4, 0x8

    move/from16 v0, v21

    if-gt v0, v4, :cond_5

    .line 2450
    const/4 v4, 0x1

    new-array v0, v4, [B

    move-object/from16 v41, v0

    .line 2451
    .local v41, "temp":[B
    const/16 v25, 0x0

    .local v25, "i":I
    :goto_0
    move/from16 v0, v25

    move/from16 v1, v31

    if-lt v0, v1, :cond_4

    .line 2466
    .end local v25    # "i":I
    .end local v41    # "temp":[B
    :cond_1
    const/16 v4, 0x8

    move/from16 v0, v21

    if-eq v0, v4, :cond_2

    const/16 v4, 0x10

    move/from16 v0, v21

    if-eq v0, v4, :cond_2

    const/4 v4, 0x4

    move/from16 v0, v21

    if-eq v0, v4, :cond_2

    const/4 v4, 0x2

    move/from16 v0, v21

    if-ne v0, v4, :cond_3

    .line 2472
    :cond_2
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v6, v40, -0x1

    add-int/2addr v4, v6

    div-int v5, v4, v40

    .line 2473
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v6, v40, -0x1

    add-int/2addr v4, v6

    div-int v17, v4, v40

    .line 2475
    new-array v3, v5, [I

    .line 2477
    .local v3, "bitmapData":[I
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    invoke-static {v5, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2479
    const/4 v7, 0x0

    .line 2481
    .local v7, "encImgRow":I
    add-int/lit8 v4, v42, 0x1

    new-array v0, v4, [B

    move-object/from16 v29, v0

    .line 2483
    .local v29, "lineBuf":[B
    add-int/lit8 v38, v40, -0x1

    .line 2484
    .local v38, "pixelsToSkip":I
    const/16 v25, 0x0

    .restart local v25    # "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v25

    if-lt v0, v4, :cond_6

    .line 2570
    .end local v3    # "bitmapData":[I
    .end local v7    # "encImgRow":I
    .end local v25    # "i":I
    .end local v29    # "lineBuf":[B
    .end local v38    # "pixelsToSkip":I
    :cond_3
    :goto_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 2571
    if-eqz v2, :cond_15

    .line 2572
    move/from16 v0, p4

    int-to-float v4, v0

    move/from16 v0, v40

    int-to-float v6, v0

    div-float/2addr v4, v6

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v0, v8

    move/from16 v18, v0

    .line 2573
    .local v18, "minScaleFactor":I
    div-int v4, p5, v40

    const/4 v6, 0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2574
    .local v19, "maxScaleFactor":I
    new-instance v12, Lcom/cerience/reader/render/EncodedImage;

    sget-object v14, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v15, 0x50

    .line 2575
    const/16 v20, 0x1

    move-object v13, v2

    move/from16 v16, v5

    .line 2574
    invoke-direct/range {v12 .. v20}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 2585
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v18    # "minScaleFactor":I
    .end local v19    # "maxScaleFactor":I
    .end local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v30    # "lookup":[I
    .end local v31    # "lookupSize":I
    .end local v40    # "scaleFactor":I
    .local v12, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_3
    return-object v12

    .line 2452
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v25    # "i":I
    .restart local v30    # "lookup":[I
    .restart local v31    # "lookupSize":I
    .restart local v40    # "scaleFactor":I
    .restart local v41    # "temp":[B
    :cond_4
    const/4 v4, 0x0

    move/from16 v0, v25

    int-to-byte v6, v0

    aput-byte v6, v41, v4

    .line 2453
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v41

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v39

    .line 2454
    .local v39, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    move-object/from16 v0, v39

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v32, v4, 0x10

    .line 2455
    .local v32, "lookupValue":I
    move-object/from16 v0, v39

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    add-int v32, v32, v4

    .line 2456
    move-object/from16 v0, v39

    iget v4, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v4}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    add-int v32, v32, v4

    .line 2457
    aput v32, v30, v25

    .line 2451
    add-int/lit8 v25, v25, 0x1

    goto/16 :goto_0

    .line 2459
    .end local v25    # "i":I
    .end local v32    # "lookupValue":I
    .end local v39    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v41    # "temp":[B
    :cond_5
    const/16 v4, 0x10

    move/from16 v0, v21

    if-ne v0, v4, :cond_1

    .line 2461
    const/16 v25, 0x0

    .restart local v25    # "i":I
    :goto_4
    move/from16 v0, v25

    move/from16 v1, v31

    if-ge v0, v1, :cond_1

    .line 2462
    shr-int/lit8 v41, v25, 0x8

    .line 2463
    .local v41, "temp":I
    shl-int/lit8 v4, v41, 0x10

    shl-int/lit8 v6, v41, 0x8

    add-int/2addr v4, v6

    add-int v4, v4, v41

    aput v4, v30, v25

    .line 2461
    add-int/lit8 v25, v25, 0x1

    goto :goto_4

    .line 2485
    .end local v41    # "temp":I
    .restart local v3    # "bitmapData":[I
    .restart local v7    # "encImgRow":I
    .restart local v29    # "lineBuf":[B
    .restart local v38    # "pixelsToSkip":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v6, 0x0

    move-object/from16 v0, v29

    move/from16 v1, v42

    invoke-virtual {v4, v0, v6, v1}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 2486
    rem-int v4, v25, v40

    if-nez v4, :cond_8

    .line 2487
    const/16 v27, 0x0

    .line 2488
    .local v27, "k":I
    const/16 v34, 0x0

    .line 2489
    .local v34, "n":I
    const/16 v4, 0x8

    move/from16 v0, v21

    if-ne v0, v4, :cond_a

    .line 2490
    const/16 v26, 0x0

    .local v26, "j":I
    move/from16 v35, v34

    .end local v34    # "n":I
    .local v35, "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .local v28, "k":I
    :goto_5
    move/from16 v0, v26

    if-lt v0, v5, :cond_9

    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    move/from16 v27, v28

    .line 2557
    .end local v26    # "j":I
    .end local v28    # "k":I
    .restart local v27    # "k":I
    :cond_7
    :goto_6
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x1

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2558
    add-int/lit8 v7, v7, 0x1

    .line 2560
    .end local v27    # "k":I
    .end local v34    # "n":I
    :cond_8
    rem-int/lit8 v4, v25, 0x8

    if-nez v4, :cond_14

    .line 2561
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v8, p1

    move/from16 v9, v25

    move/from16 v12, p6

    move/from16 v13, p7

    invoke-static/range {v8 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v11

    .line 2562
    if-eqz p1, :cond_14

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_14

    .line 2563
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 2564
    const/4 v2, 0x0

    .line 2565
    goto/16 :goto_2

    .line 2491
    .restart local v26    # "j":I
    .restart local v28    # "k":I
    .restart local v35    # "n":I
    :cond_9
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "n":I
    .restart local v34    # "n":I
    aget-byte v4, v29, v35

    and-int/lit16 v4, v4, 0xff

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2492
    add-int v34, v34, v38

    .line 2490
    add-int/lit8 v26, v26, 0x1

    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    goto :goto_5

    .line 2494
    .end local v26    # "j":I
    .end local v28    # "k":I
    .end local v35    # "n":I
    .restart local v27    # "k":I
    .restart local v34    # "n":I
    :cond_a
    const/16 v4, 0x10

    move/from16 v0, v21

    if-ne v0, v4, :cond_c

    .line 2495
    const/16 v26, 0x0

    .restart local v26    # "j":I
    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    :goto_7
    move/from16 v0, v26

    if-lt v0, v5, :cond_b

    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    move/from16 v27, v28

    .line 2500
    .end local v28    # "k":I
    .restart local v27    # "k":I
    goto :goto_6

    .line 2496
    .end local v27    # "k":I
    .end local v34    # "n":I
    .restart local v28    # "k":I
    .restart local v35    # "n":I
    :cond_b
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "n":I
    .restart local v34    # "n":I
    aget-byte v4, v29, v35

    shl-int/lit8 v4, v4, 0x8

    const v6, 0xff00

    and-int/2addr v4, v6

    add-int/lit8 v35, v34, 0x1

    .end local v34    # "n":I
    .restart local v35    # "n":I
    aget-byte v6, v29, v34

    and-int/lit16 v6, v6, 0xff

    add-int v41, v4, v6

    .line 2497
    .restart local v41    # "temp":I
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    aget v4, v30, v41

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2498
    mul-int/lit8 v4, v38, 0x2

    add-int v34, v35, v4

    .line 2495
    .end local v35    # "n":I
    .restart local v34    # "n":I
    add-int/lit8 v26, v26, 0x1

    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    goto :goto_7

    .line 2500
    .end local v26    # "j":I
    .end local v28    # "k":I
    .end local v35    # "n":I
    .end local v41    # "temp":I
    .restart local v27    # "k":I
    .restart local v34    # "n":I
    :cond_c
    const/4 v4, 0x4

    move/from16 v0, v21

    if-ne v0, v4, :cond_11

    .line 2501
    const/16 v22, 0x0

    .line 2502
    .local v22, "buf":I
    const/16 v24, 0x1

    .line 2503
    .local v24, "highByte":Z
    const/16 v26, 0x0

    .restart local v26    # "j":I
    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    :goto_8
    move/from16 v0, v26

    if-lt v0, v5, :cond_d

    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    move/from16 v27, v28

    .line 2522
    .end local v28    # "k":I
    .restart local v27    # "k":I
    goto/16 :goto_6

    .line 2504
    .end local v27    # "k":I
    .end local v34    # "n":I
    .restart local v28    # "k":I
    .restart local v35    # "n":I
    :cond_d
    if-eqz v24, :cond_e

    .line 2506
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "n":I
    .restart local v34    # "n":I
    aget-byte v22, v29, v35

    .line 2507
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    ushr-int/lit8 v4, v22, 0x4

    and-int/lit8 v4, v4, 0xf

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2508
    const/16 v24, 0x0

    .line 2513
    :goto_9
    move/from16 v33, v38

    .local v33, "m":I
    move/from16 v35, v34

    .line 2514
    .end local v34    # "n":I
    .restart local v35    # "n":I
    :goto_a
    if-gtz v33, :cond_f

    .line 2503
    add-int/lit8 v26, v26, 0x1

    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    goto :goto_8

    .line 2510
    .end local v33    # "m":I
    :cond_e
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    and-int/lit8 v4, v22, 0xf

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2511
    const/16 v24, 0x1

    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    goto :goto_9

    .line 2515
    .end local v34    # "n":I
    .restart local v33    # "m":I
    .restart local v35    # "n":I
    :cond_f
    if-eqz v24, :cond_17

    .line 2516
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "n":I
    .restart local v34    # "n":I
    aget-byte v22, v29, v35

    .line 2518
    :goto_b
    if-eqz v24, :cond_10

    const/16 v24, 0x0

    .line 2519
    :goto_c
    add-int/lit8 v33, v33, -0x1

    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    goto :goto_a

    .line 2518
    .end local v35    # "n":I
    .restart local v34    # "n":I
    :cond_10
    const/16 v24, 0x1

    goto :goto_c

    .line 2522
    .end local v22    # "buf":I
    .end local v24    # "highByte":Z
    .end local v26    # "j":I
    .end local v33    # "m":I
    :cond_11
    const/4 v4, 0x2

    move/from16 v0, v21

    if-ne v0, v4, :cond_7

    .line 2523
    const/16 v22, 0x0

    .line 2524
    .restart local v22    # "buf":I
    const/16 v37, 0x0

    .line 2525
    .local v37, "pixNum":I
    const/16 v26, 0x0

    .restart local v26    # "j":I
    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    :goto_d
    move/from16 v0, v26

    if-lt v0, v5, :cond_12

    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    move/from16 v27, v28

    .end local v28    # "k":I
    .restart local v27    # "k":I
    goto/16 :goto_6

    .line 2526
    .end local v27    # "k":I
    .end local v34    # "n":I
    .restart local v28    # "k":I
    .restart local v35    # "n":I
    :cond_12
    packed-switch v37, :pswitch_data_0

    .line 2542
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    and-int/lit8 v4, v22, 0x3

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2543
    const/16 v37, 0x0

    move/from16 v34, v35

    .line 2546
    .end local v35    # "n":I
    .restart local v34    # "n":I
    :goto_e
    move/from16 v33, v38

    .restart local v33    # "m":I
    move/from16 v35, v34

    .line 2547
    .end local v34    # "n":I
    .restart local v35    # "n":I
    :goto_f
    if-gtz v33, :cond_13

    .line 2525
    add-int/lit8 v26, v26, 0x1

    move/from16 v28, v27

    .end local v27    # "k":I
    .restart local v28    # "k":I
    goto :goto_d

    .line 2529
    .end local v33    # "m":I
    :pswitch_0
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "n":I
    .restart local v34    # "n":I
    aget-byte v22, v29, v35

    .line 2530
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    ushr-int/lit8 v4, v22, 0x6

    and-int/lit8 v4, v4, 0x3

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2531
    add-int/lit8 v37, v37, 0x1

    .line 2532
    goto :goto_e

    .line 2534
    .end local v27    # "k":I
    .end local v34    # "n":I
    .restart local v28    # "k":I
    .restart local v35    # "n":I
    :pswitch_1
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    ushr-int/lit8 v4, v22, 0x4

    and-int/lit8 v4, v4, 0x3

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2535
    add-int/lit8 v37, v37, 0x1

    move/from16 v34, v35

    .line 2536
    .end local v35    # "n":I
    .restart local v34    # "n":I
    goto :goto_e

    .line 2538
    .end local v27    # "k":I
    .end local v34    # "n":I
    .restart local v28    # "k":I
    .restart local v35    # "n":I
    :pswitch_2
    add-int/lit8 v27, v28, 0x1

    .end local v28    # "k":I
    .restart local v27    # "k":I
    ushr-int/lit8 v4, v22, 0x2

    and-int/lit8 v4, v4, 0x3

    aget v4, v30, v4

    const/high16 v6, -0x1000000

    add-int/2addr v4, v6

    aput v4, v3, v28

    .line 2539
    add-int/lit8 v37, v37, 0x1

    move/from16 v34, v35

    .line 2540
    .end local v35    # "n":I
    .restart local v34    # "n":I
    goto :goto_e

    .line 2548
    .end local v34    # "n":I
    .restart local v33    # "m":I
    .restart local v35    # "n":I
    :cond_13
    if-nez v37, :cond_16

    .line 2549
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "n":I
    .restart local v34    # "n":I
    aget-byte v22, v29, v35
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 2551
    :goto_10
    add-int/lit8 v4, v37, 0x1

    and-int/lit8 v37, v4, 0x3

    .line 2552
    add-int/lit8 v33, v33, -0x1

    move/from16 v35, v34

    .end local v34    # "n":I
    .restart local v35    # "n":I
    goto :goto_f

    .line 2484
    .end local v22    # "buf":I
    .end local v26    # "j":I
    .end local v27    # "k":I
    .end local v33    # "m":I
    .end local v35    # "n":I
    .end local v37    # "pixNum":I
    :cond_14
    add-int/lit8 v25, v25, 0x1

    goto/16 :goto_1

    .line 2577
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapData":[I
    .end local v7    # "encImgRow":I
    .end local v25    # "i":I
    .end local v29    # "lineBuf":[B
    .end local v30    # "lookup":[I
    .end local v31    # "lookupSize":I
    .end local v38    # "pixelsToSkip":I
    .end local v40    # "scaleFactor":I
    :catch_0
    move-exception v4

    move-object/from16 v12, v23

    .end local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2579
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_1
    move-exception v4

    move-object/from16 v12, v23

    .end local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2581
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v4

    move-object/from16 v12, v23

    .end local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v30    # "lookup":[I
    .restart local v31    # "lookupSize":I
    .restart local v40    # "scaleFactor":I
    :cond_15
    move-object/from16 v12, v23

    .end local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v3    # "bitmapData":[I
    .restart local v7    # "encImgRow":I
    .restart local v22    # "buf":I
    .restart local v23    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v25    # "i":I
    .restart local v26    # "j":I
    .restart local v27    # "k":I
    .restart local v29    # "lineBuf":[B
    .restart local v33    # "m":I
    .restart local v35    # "n":I
    .restart local v37    # "pixNum":I
    .restart local v38    # "pixelsToSkip":I
    :cond_16
    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    goto :goto_10

    .end local v34    # "n":I
    .end local v37    # "pixNum":I
    .restart local v24    # "highByte":Z
    .restart local v35    # "n":I
    :cond_17
    move/from16 v34, v35

    .end local v35    # "n":I
    .restart local v34    # "n":I
    goto/16 :goto_b

    .line 2526
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public makePNGImageFromFlate(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 41
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 2870
    const/16 v22, 0x0

    .line 2871
    .local v22, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/16 v36, 0x0

    .line 2872
    .local v36, "rLow":F
    const/16 v24, 0x0

    .line 2873
    .local v24, "gLow":F
    const/16 v16, 0x0

    .line 2874
    .local v16, "bLow":F
    const/high16 v37, 0x3f800000    # 1.0f

    .line 2875
    .local v37, "rRange":F
    const/high16 v25, 0x3f800000    # 1.0f

    .line 2876
    .local v25, "gRange":F
    const/high16 v17, 0x3f800000    # 1.0f

    .line 2880
    .local v17, "bRange":F
    :try_start_0
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v33

    .line 2881
    .local v33, "numPixComps":I
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->bHasSpecialDecode:Z

    if-eqz v6, :cond_0

    .line 2882
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v7, 0x0

    aget-wide v6, v6, v7

    double-to-float v0, v6

    move/from16 v36, v0

    .line 2883
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v7, 0x1

    aget-wide v6, v6, v7

    double-to-float v0, v6

    move/from16 v24, v0

    .line 2884
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v7, 0x2

    aget-wide v6, v6, v7

    double-to-float v0, v6

    move/from16 v16, v0

    .line 2885
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v7, 0x0

    aget-wide v6, v6, v7

    double-to-float v0, v6

    move/from16 v37, v0

    .line 2886
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v7, 0x1

    aget-wide v6, v6, v7

    double-to-float v0, v6

    move/from16 v25, v0

    .line 2887
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v7, 0x2

    aget-wide v6, v6, v7

    double-to-float v0, v6

    move/from16 v17, v0

    .line 2889
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v23, v0

    check-cast v23, Lcom/cerience/reader/pdf/FastFlateStream;

    .line 2890
    .local v23, "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/pdf/FastFlateStream;->reset()V

    .line 2892
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v40, v6, v33

    .line 2893
    .local v40, "widthBytes":I
    add-int/lit8 v6, v40, 0x2

    new-array v0, v6, [B

    move-object/from16 v30, v0

    .line 2894
    .local v30, "lineBuf":[B
    new-instance v20, Ljava/io/ByteArrayOutputStream;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I

    move-result v6

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    move-object/from16 v0, v20

    invoke-direct {v0, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 2895
    .local v20, "deflaterbos":Ljava/io/ByteArrayOutputStream;
    new-instance v21, Ljava/util/zip/DeflaterOutputStream;

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-direct {v0, v1}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 2896
    .local v21, "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    const/16 v26, 0x0

    .local v26, "i":I
    :goto_0
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v26

    if-lt v0, v6, :cond_4

    .line 2920
    invoke-virtual/range {v21 .. v21}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    .line 2921
    invoke-virtual/range {v21 .. v21}, Ljava/util/zip/DeflaterOutputStream;->close()V

    .line 2922
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/pdf/FastFlateStream;->close()V

    .line 2925
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v18

    .line 2926
    .local v18, "bitDepth":I
    const/4 v8, 0x0

    .line 2928
    .local v8, "palette":[B
    const/16 v35, 0x100

    .line 2929
    .local v35, "paletteSize":I
    const/4 v6, 0x4

    move/from16 v0, v18

    if-ne v0, v6, :cond_d

    .line 2930
    const/16 v35, 0x10

    .line 2933
    :cond_1
    :goto_1
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    instance-of v6, v6, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    if-eqz v6, :cond_2

    .line 2934
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v6, v6, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v7, 0x0

    aget-wide v6, v6, v7

    double-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    add-int/lit8 v35, v6, 0x1

    .line 2936
    :cond_2
    const/4 v6, 0x1

    move/from16 v0, v33

    if-ne v0, v6, :cond_3

    .line 2937
    mul-int/lit8 v6, v35, 0x3

    new-array v8, v6, [B

    .line 2939
    const/16 v28, 0x0

    .line 2940
    .local v28, "k":I
    move/from16 v0, v33

    new-array v0, v0, [B

    move-object/from16 v39, v0

    .line 2941
    .local v39, "temp":[B
    const/16 v26, 0x0

    move/from16 v29, v28

    .end local v28    # "k":I
    .local v29, "k":I
    :goto_2
    move/from16 v0, v26

    move/from16 v1, v35

    if-lt v0, v1, :cond_e

    .line 2953
    .end local v29    # "k":I
    .end local v39    # "temp":[B
    :cond_3
    invoke-virtual/range {v20 .. v20}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .line 2954
    .local v5, "zlibData":[B
    new-instance v3, Lcom/cerience/reader/render/PNGWriter;

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    const/16 v11, 0x8

    move/from16 v0, v33

    invoke-direct {v3, v6, v7, v11, v0}, Lcom/cerience/reader/render/PNGWriter;-><init>(IIII)V

    .line 2955
    .local v3, "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    new-instance v19, Ljava/io/ByteArrayOutputStream;

    array-length v6, v5

    add-int/lit16 v6, v6, 0x400

    move-object/from16 v0, v19

    invoke-direct {v0, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 2956
    .local v19, "bos":Ljava/io/ByteArrayOutputStream;
    new-instance v4, Ljava/io/DataOutputStream;

    move-object/from16 v0, v19

    invoke-direct {v4, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 2957
    .local v4, "dos":Ljava/io/DataOutputStream;
    array-length v6, v5

    const/4 v7, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Lcom/cerience/reader/render/PNGWriter;->writePNG(Ljava/io/DataOutputStream;[BIZ[B[BZZ)V

    .line 2958
    invoke-virtual/range {v19 .. v19}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    .line 2959
    .local v10, "encImgData":[B
    if-eqz v10, :cond_10

    .line 2960
    new-instance v9, Lcom/cerience/reader/render/EncodedImage;

    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move-object/from16 v0, p0

    iget v12, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    const/4 v15, 0x1

    move/from16 v13, p4

    move/from16 v14, p5

    invoke-direct/range {v9 .. v15}, Lcom/cerience/reader/render/EncodedImage;-><init>([BIIIIZ)V

    .line 2968
    .end local v3    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .end local v4    # "dos":Ljava/io/DataOutputStream;
    .end local v5    # "zlibData":[B
    .end local v8    # "palette":[B
    .end local v10    # "encImgData":[B
    .end local v18    # "bitDepth":I
    .end local v19    # "bos":Ljava/io/ByteArrayOutputStream;
    .end local v20    # "deflaterbos":Ljava/io/ByteArrayOutputStream;
    .end local v21    # "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v23    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v26    # "i":I
    .end local v30    # "lineBuf":[B
    .end local v33    # "numPixComps":I
    .end local v35    # "paletteSize":I
    .end local v40    # "widthBytes":I
    .local v9, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_3
    return-object v9

    .line 2898
    .end local v9    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v20    # "deflaterbos":Ljava/io/ByteArrayOutputStream;
    .restart local v21    # "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v23    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .restart local v26    # "i":I
    .restart local v30    # "lineBuf":[B
    .restart local v33    # "numPixComps":I
    .restart local v40    # "widthBytes":I
    :cond_4
    const/4 v6, 0x1

    move-object/from16 v0, v23

    move-object/from16 v1, v30

    move/from16 v2, v40

    invoke-virtual {v0, v1, v6, v2}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    .line 2899
    move-object/from16 v0, p0

    iget-boolean v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->bHasSpecialDecode:Z

    if-eqz v6, :cond_5

    .line 2901
    const/16 v31, 0x1

    .line 2902
    .local v31, "n":I
    const/16 v27, 0x0

    .local v27, "j":I
    move/from16 v32, v31

    .end local v31    # "n":I
    .local v32, "n":I
    :goto_4
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    move/from16 v0, v27

    if-lt v0, v6, :cond_6

    .line 2918
    .end local v27    # "j":I
    .end local v32    # "n":I
    :cond_5
    const/4 v6, 0x0

    add-int/lit8 v7, v40, 0x1

    move-object/from16 v0, v21

    move-object/from16 v1, v30

    invoke-virtual {v0, v1, v6, v7}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    .line 2896
    add-int/lit8 v26, v26, 0x1

    goto/16 :goto_0

    .line 2904
    .restart local v27    # "j":I
    .restart local v32    # "n":I
    :cond_6
    aget-byte v6, v30, v32

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    mul-float v6, v6, v37

    add-float v34, v6, v36

    .line 2905
    .local v34, "out":F
    const/high16 v6, 0x437f0000    # 255.0f

    cmpl-float v6, v34, v6

    if-lez v6, :cond_7

    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    const/4 v6, -0x1

    aput-byte v6, v30, v32

    move/from16 v32, v31

    .line 2908
    .end local v31    # "n":I
    .restart local v32    # "n":I
    :goto_5
    aget-byte v6, v30, v32

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    mul-float v6, v6, v25

    add-float v34, v6, v24

    .line 2909
    const/high16 v6, 0x437f0000    # 255.0f

    cmpl-float v6, v34, v6

    if-lez v6, :cond_9

    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    const/4 v6, -0x1

    aput-byte v6, v30, v32

    move/from16 v32, v31

    .line 2912
    .end local v31    # "n":I
    .restart local v32    # "n":I
    :goto_6
    aget-byte v6, v30, v32

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    mul-float v6, v6, v17

    add-float v34, v6, v16

    .line 2913
    const/high16 v6, 0x437f0000    # 255.0f

    cmpl-float v6, v34, v6

    if-lez v6, :cond_b

    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    const/4 v6, -0x1

    aput-byte v6, v30, v32

    .line 2902
    :goto_7
    add-int/lit8 v27, v27, 0x1

    move/from16 v32, v31

    .end local v31    # "n":I
    .restart local v32    # "n":I
    goto :goto_4

    .line 2906
    :cond_7
    const/4 v6, 0x0

    cmpg-float v6, v34, v6

    if-gez v6, :cond_8

    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    const/4 v6, 0x0

    aput-byte v6, v30, v32

    move/from16 v32, v31

    .end local v31    # "n":I
    .restart local v32    # "n":I
    goto :goto_5

    .line 2907
    :cond_8
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    move/from16 v0, v34

    float-to-int v6, v0

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v30, v32

    move/from16 v32, v31

    .end local v31    # "n":I
    .restart local v32    # "n":I
    goto :goto_5

    .line 2910
    :cond_9
    const/4 v6, 0x0

    cmpg-float v6, v34, v6

    if-gez v6, :cond_a

    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    const/4 v6, 0x0

    aput-byte v6, v30, v32

    move/from16 v32, v31

    .end local v31    # "n":I
    .restart local v32    # "n":I
    goto :goto_6

    .line 2911
    :cond_a
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    move/from16 v0, v34

    float-to-int v6, v0

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v30, v32

    move/from16 v32, v31

    .end local v31    # "n":I
    .restart local v32    # "n":I
    goto :goto_6

    .line 2914
    :cond_b
    const/4 v6, 0x0

    cmpg-float v6, v34, v6

    if-gez v6, :cond_c

    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    const/4 v6, 0x0

    aput-byte v6, v30, v32

    goto :goto_7

    .line 2963
    .end local v20    # "deflaterbos":Ljava/io/ByteArrayOutputStream;
    .end local v21    # "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    .end local v23    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v26    # "i":I
    .end local v27    # "j":I
    .end local v30    # "lineBuf":[B
    .end local v31    # "n":I
    .end local v33    # "numPixComps":I
    .end local v34    # "out":F
    .end local v40    # "widthBytes":I
    :catch_0
    move-exception v6

    move-object/from16 v9, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v9    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2915
    .end local v9    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v20    # "deflaterbos":Ljava/io/ByteArrayOutputStream;
    .restart local v21    # "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v23    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .restart local v26    # "i":I
    .restart local v27    # "j":I
    .restart local v30    # "lineBuf":[B
    .restart local v32    # "n":I
    .restart local v33    # "numPixComps":I
    .restart local v34    # "out":F
    .restart local v40    # "widthBytes":I
    :cond_c
    add-int/lit8 v31, v32, 0x1

    .end local v32    # "n":I
    .restart local v31    # "n":I
    move/from16 v0, v34

    float-to-int v6, v0

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v30, v32

    goto :goto_7

    .line 2965
    .end local v20    # "deflaterbos":Ljava/io/ByteArrayOutputStream;
    .end local v21    # "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    .end local v23    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v26    # "i":I
    .end local v27    # "j":I
    .end local v30    # "lineBuf":[B
    .end local v31    # "n":I
    .end local v33    # "numPixComps":I
    .end local v34    # "out":F
    .end local v40    # "widthBytes":I
    :catch_1
    move-exception v6

    move-object/from16 v9, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v9    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2931
    .end local v9    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v8    # "palette":[B
    .restart local v18    # "bitDepth":I
    .restart local v20    # "deflaterbos":Ljava/io/ByteArrayOutputStream;
    .restart local v21    # "deflaterdos":Ljava/util/zip/DeflaterOutputStream;
    .restart local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v23    # "flateStream":Lcom/cerience/reader/pdf/FastFlateStream;
    .restart local v26    # "i":I
    .restart local v30    # "lineBuf":[B
    .restart local v33    # "numPixComps":I
    .restart local v35    # "paletteSize":I
    .restart local v40    # "widthBytes":I
    :cond_d
    const/4 v6, 0x1

    move/from16 v0, v18

    if-ne v0, v6, :cond_1

    .line 2932
    const/16 v35, 0x2

    goto/16 :goto_1

    .line 2942
    .restart local v29    # "k":I
    .restart local v39    # "temp":[B
    :cond_e
    const/16 v27, 0x0

    .restart local v27    # "j":I
    :goto_8
    move/from16 v0, v27

    move/from16 v1, v33

    if-lt v0, v1, :cond_f

    .line 2945
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v39

    invoke-virtual {v6, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v38

    .line 2946
    .local v38, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    add-int/lit8 v28, v29, 0x1

    .end local v29    # "k":I
    .restart local v28    # "k":I
    move-object/from16 v0, v38

    iget v6, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v8, v29

    .line 2947
    add-int/lit8 v29, v28, 0x1

    .end local v28    # "k":I
    .restart local v29    # "k":I
    move-object/from16 v0, v38

    iget v6, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v8, v28

    .line 2948
    add-int/lit8 v28, v29, 0x1

    .end local v29    # "k":I
    .restart local v28    # "k":I
    move-object/from16 v0, v38

    iget v6, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v6}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v8, v29

    .line 2941
    add-int/lit8 v26, v26, 0x1

    move/from16 v29, v28

    .end local v28    # "k":I
    .restart local v29    # "k":I
    goto/16 :goto_2

    .line 2943
    .end local v38    # "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_f
    move/from16 v0, v26

    int-to-byte v6, v0

    aput-byte v6, v39, v27
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1

    .line 2942
    add-int/lit8 v27, v27, 0x1

    goto :goto_8

    .end local v27    # "j":I
    .end local v29    # "k":I
    .end local v39    # "temp":[B
    .restart local v3    # "pngWriter":Lcom/cerience/reader/render/PNGWriter;
    .restart local v4    # "dos":Ljava/io/DataOutputStream;
    .restart local v5    # "zlibData":[B
    .restart local v10    # "encImgData":[B
    .restart local v19    # "bos":Ljava/io/ByteArrayOutputStream;
    :cond_10
    move-object/from16 v9, v22

    .end local v22    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v9    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3
.end method

.method public makeThreeCompImageFromStream(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;
    .locals 54
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "userWidth"    # I
    .param p3, "userHeight"    # I
    .param p4, "minScaleFactorA"    # I
    .param p5, "maxScaleFactorA"    # I
    .param p6, "startPercent"    # I
    .param p7, "stopPercent"    # I

    .prologue
    .line 2593
    const/16 v37, 0x0

    .local v37, "maskColors0":I
    const/16 v38, 0x0

    .local v38, "maskColors1":I
    const/16 v39, 0x0

    .local v39, "maskColors2":I
    const/16 v40, 0x0

    .local v40, "maskColors3":I
    const/16 v41, 0x0

    .local v41, "maskColors4":I
    const/16 v42, 0x0

    .line 2594
    .local v42, "maskColors5":I
    const/4 v11, 0x0

    .line 2596
    .local v11, "curProgress":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v25

    .line 2597
    .local v25, "bitDepth":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v45

    .line 2598
    .local v45, "numPixComps":I
    const/16 v29, 0x0

    .line 2599
    .local v29, "encImg":Lcom/cerience/reader/render/EncodedImage;
    const/16 v50, 0x0

    .line 2600
    .local v50, "rLow":F
    const/16 v30, 0x0

    .line 2601
    .local v30, "gLow":F
    const/16 v23, 0x0

    .line 2602
    .local v23, "bLow":F
    const/high16 v51, 0x3f800000    # 1.0f

    .line 2603
    .local v51, "rRange":F
    const/high16 v31, 0x3f800000    # 1.0f

    .line 2604
    .local v31, "gRange":F
    const/high16 v24, 0x3f800000    # 1.0f

    .line 2605
    .local v24, "bRange":F
    const/16 v21, 0x0

    .line 2608
    .local v21, "bDecode":Z
    move-object/from16 v0, p0

    iget-boolean v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->bHasSpecialDecode:Z

    if-eqz v4, :cond_0

    .line 2609
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v6, 0x0

    aget-wide v8, v4, v6

    double-to-float v0, v8

    move/from16 v50, v0

    .line 2610
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v6, 0x1

    aget-wide v8, v4, v6

    double-to-float v0, v8

    move/from16 v30, v0

    .line 2611
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v6, 0x2

    aget-wide v8, v4, v6

    double-to-float v0, v8

    move/from16 v23, v0

    .line 2612
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v6, 0x0

    aget-wide v8, v4, v6

    double-to-float v0, v8

    move/from16 v51, v0

    .line 2613
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v6, 0x1

    aget-wide v8, v4, v6

    double-to-float v0, v8

    move/from16 v31, v0

    .line 2614
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v6, 0x2

    aget-wide v8, v4, v6

    double-to-float v0, v8

    move/from16 v24, v0

    .line 2615
    const/16 v21, 0x1

    .line 2618
    :cond_0
    :try_start_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 2619
    const/4 v2, 0x0

    .line 2620
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->max(II)I

    move-result v52

    .line 2621
    .local v52, "scaleFactor":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    mul-int v4, v4, v45

    mul-int v4, v4, v25

    add-int/lit8 v4, v4, 0x7

    div-int/lit8 v53, v4, 0x8

    .line 2623
    .local v53, "widthBytes":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->width:I

    add-int/lit8 v6, v52, -0x1

    add-int/2addr v4, v6

    div-int v5, v4, v52

    .line 2624
    .local v5, "encImgWidth":I
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    add-int/lit8 v6, v52, -0x1

    add-int/2addr v4, v6

    div-int v17, v4, v52

    .line 2626
    .local v17, "encImgHeight":I
    new-array v3, v5, [I

    .line 2627
    .local v3, "bitmapData":[I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v4, :cond_2

    .line 2628
    sget-object v4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    invoke-static {v5, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2639
    :goto_0
    const/16 v22, 0x0

    .line 2640
    .local v22, "bInvert":Z
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->colorMap:Lcom/cerience/reader/pdf/GfxImageColorMap;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v27

    .line 2641
    .local v27, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    move-object/from16 v0, v27

    instance-of v4, v0, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    if-eqz v4, :cond_1

    .line 2642
    check-cast v27, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;

    .end local v27    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/GfxDeviceNColorSpace;->getAlt()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    instance-of v4, v4, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    if-eqz v4, :cond_1

    .line 2643
    const/16 v22, 0x1

    .line 2647
    :cond_1
    move/from16 v0, v53

    new-array v0, v0, [B

    move-object/from16 v36, v0

    .line 2648
    .local v36, "lineBuf":[B
    const/4 v7, 0x0

    .line 2650
    .local v7, "encImgRow":I
    add-int/lit8 v4, v52, -0x1

    mul-int v26, v45, v4

    .line 2651
    .local v26, "bytesToSkip":I
    const/16 v32, 0x0

    .local v32, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move/from16 v0, v32

    if-lt v0, v4, :cond_3

    .line 2724
    :goto_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 2725
    if-eqz v2, :cond_14

    .line 2726
    move/from16 v0, p4

    int-to-float v4, v0

    move/from16 v0, v52

    int-to-float v6, v0

    div-float/2addr v4, v6

    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v0, v8

    move/from16 v18, v0

    .line 2727
    .local v18, "minScaleFactor":I
    div-int v4, p5, v52

    const/4 v6, 0x1

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v19

    .line 2728
    .local v19, "maxScaleFactor":I
    new-instance v12, Lcom/cerience/reader/render/EncodedImage;

    sget-object v14, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v15, 0x50

    .line 2729
    const/16 v20, 0x1

    move-object v13, v2

    move/from16 v16, v5

    .line 2728
    invoke-direct/range {v12 .. v20}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 2738
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v7    # "encImgRow":I
    .end local v17    # "encImgHeight":I
    .end local v18    # "minScaleFactor":I
    .end local v19    # "maxScaleFactor":I
    .end local v22    # "bInvert":Z
    .end local v26    # "bytesToSkip":I
    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v32    # "i":I
    .end local v36    # "lineBuf":[B
    .end local v52    # "scaleFactor":I
    .end local v53    # "widthBytes":I
    .local v12, "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_3
    return-object v12

    .line 2631
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v3    # "bitmapData":[I
    .restart local v5    # "encImgWidth":I
    .restart local v17    # "encImgHeight":I
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v52    # "scaleFactor":I
    .restart local v53    # "widthBytes":I
    :cond_2
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v17

    invoke-static {v5, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 2632
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x0

    aget v37, v4, v6

    .line 2633
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x1

    aget v38, v4, v6

    .line 2634
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x2

    aget v39, v4, v6

    .line 2635
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x3

    aget v40, v4, v6

    .line 2636
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x4

    aget v41, v4, v6

    .line 2637
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    const/4 v6, 0x5

    aget v42, v4, v6

    goto/16 :goto_0

    .line 2652
    .restart local v7    # "encImgRow":I
    .restart local v22    # "bInvert":Z
    .restart local v26    # "bytesToSkip":I
    .restart local v32    # "i":I
    .restart local v36    # "lineBuf":[B
    :cond_3
    const/16 v34, 0x0

    .line 2654
    .local v34, "k":I
    const/4 v4, 0x0

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([II)V

    .line 2656
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v6, 0x0

    move-object/from16 v0, v36

    move/from16 v1, v53

    invoke-virtual {v4, v0, v6, v1}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    .line 2657
    rem-int v4, v32, v52

    if-nez v4, :cond_4

    .line 2658
    const/16 v43, 0x0

    .line 2660
    .local v43, "n":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    if-nez v4, :cond_10

    .line 2661
    if-eqz v21, :cond_d

    .line 2663
    const/16 v33, 0x0

    .local v33, "j":I
    move/from16 v44, v43

    .end local v43    # "n":I
    .local v44, "n":I
    move/from16 v35, v34

    .end local v34    # "k":I
    .local v35, "k":I
    :goto_4
    move/from16 v0, v33

    if-lt v0, v5, :cond_6

    move/from16 v34, v35

    .line 2709
    .end local v33    # "j":I
    .end local v35    # "k":I
    .end local v44    # "n":I
    .restart local v34    # "k":I
    :cond_4
    :goto_5
    rem-int v4, v32, v52

    if-nez v4, :cond_5

    .line 2711
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x1

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 2712
    add-int/lit8 v7, v7, 0x1

    .line 2715
    :cond_5
    rem-int/lit8 v4, v32, 0x8

    if-nez v4, :cond_13

    .line 2716
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/pdf/EncImageObj;->height:I

    move-object/from16 v8, p1

    move/from16 v9, v32

    move/from16 v12, p6

    move/from16 v13, p7

    invoke-static/range {v8 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;->updateProgress(Lcom/cerience/reader/render/PDFObserver;IIIII)I

    move-result v11

    .line 2717
    if-eqz p1, :cond_13

    invoke-interface/range {p1 .. p1}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v4

    if-eqz v4, :cond_13

    .line 2718
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 2719
    const/4 v2, 0x0

    .line 2720
    goto/16 :goto_2

    .line 2664
    .end local v34    # "k":I
    .restart local v33    # "j":I
    .restart local v35    # "k":I
    .restart local v44    # "n":I
    :cond_6
    const/high16 v28, -0x1000000

    .line 2666
    .local v28, "data":I
    add-int/lit8 v43, v44, 0x1

    .end local v44    # "n":I
    .restart local v43    # "n":I
    aget-byte v4, v36, v44

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float v4, v4, v51

    add-float v46, v4, v50

    .line 2667
    .local v46, "out":F
    const/high16 v4, 0x437f0000    # 255.0f

    cmpl-float v4, v46, v4

    if-lez v4, :cond_a

    const/high16 v4, 0xff0000

    or-int v28, v28, v4

    .line 2669
    :cond_7
    :goto_6
    add-int/lit8 v44, v43, 0x1

    .end local v43    # "n":I
    .restart local v44    # "n":I
    aget-byte v4, v36, v43

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float v4, v4, v31

    add-float v46, v4, v30

    .line 2670
    const/high16 v4, 0x437f0000    # 255.0f

    cmpl-float v4, v46, v4

    if-lez v4, :cond_b

    const v4, 0xff00

    or-int v28, v28, v4

    .line 2672
    :cond_8
    :goto_7
    add-int/lit8 v43, v44, 0x1

    .end local v44    # "n":I
    .restart local v43    # "n":I
    aget-byte v4, v36, v44

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float v4, v4, v24

    add-float v46, v4, v23

    .line 2673
    const/high16 v4, 0x437f0000    # 255.0f

    cmpl-float v4, v46, v4

    if-lez v4, :cond_c

    move/from16 v0, v28

    or-int/lit16 v0, v0, 0xff

    move/from16 v28, v0

    .line 2675
    :cond_9
    :goto_8
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "k":I
    .restart local v34    # "k":I
    aput v28, v3, v35

    .line 2676
    add-int v43, v43, v26

    .line 2663
    add-int/lit8 v33, v33, 0x1

    move/from16 v44, v43

    .end local v43    # "n":I
    .restart local v44    # "n":I
    move/from16 v35, v34

    .end local v34    # "k":I
    .restart local v35    # "k":I
    goto/16 :goto_4

    .line 2668
    .end local v44    # "n":I
    .restart local v43    # "n":I
    :cond_a
    const/4 v4, 0x0

    cmpl-float v4, v46, v4

    if-lez v4, :cond_7

    move/from16 v0, v46

    float-to-int v4, v0

    int-to-byte v4, v4

    shl-int/lit8 v4, v4, 0x10

    const/high16 v6, 0xff0000

    and-int/2addr v4, v6

    or-int v28, v28, v4

    goto :goto_6

    .line 2671
    .end local v43    # "n":I
    .restart local v44    # "n":I
    :cond_b
    const/4 v4, 0x0

    cmpl-float v4, v46, v4

    if-lez v4, :cond_8

    move/from16 v0, v46

    float-to-int v4, v0

    int-to-byte v4, v4

    shl-int/lit8 v4, v4, 0x8

    const v6, 0xff00

    and-int/2addr v4, v6

    or-int v28, v28, v4

    goto :goto_7

    .line 2674
    .end local v44    # "n":I
    .restart local v43    # "n":I
    :cond_c
    const/4 v4, 0x0

    cmpl-float v4, v46, v4

    if-lez v4, :cond_9

    move/from16 v0, v46

    float-to-int v4, v0

    int-to-byte v4, v4

    and-int/lit16 v4, v4, 0xff

    or-int v28, v28, v4

    goto :goto_8

    .line 2679
    .end local v28    # "data":I
    .end local v33    # "j":I
    .end local v35    # "k":I
    .end local v46    # "out":F
    .restart local v34    # "k":I
    :cond_d
    const/16 v33, 0x0

    .restart local v33    # "j":I
    move/from16 v44, v43

    .end local v43    # "n":I
    .restart local v44    # "n":I
    move/from16 v35, v34

    .end local v34    # "k":I
    .restart local v35    # "k":I
    :goto_9
    move/from16 v0, v33

    if-lt v0, v5, :cond_e

    move/from16 v34, v35

    .line 2691
    .end local v35    # "k":I
    .restart local v34    # "k":I
    goto/16 :goto_5

    .line 2680
    .end local v34    # "k":I
    .restart local v35    # "k":I
    :cond_e
    const/high16 v28, -0x1000000

    .line 2681
    .restart local v28    # "data":I
    add-int/lit8 v43, v44, 0x1

    .end local v44    # "n":I
    .restart local v43    # "n":I
    aget-byte v4, v36, v44

    shl-int/lit8 v4, v4, 0x10

    const/high16 v6, 0xff0000

    and-int/2addr v4, v6

    or-int v28, v28, v4

    .line 2682
    add-int/lit8 v44, v43, 0x1

    .end local v43    # "n":I
    .restart local v44    # "n":I
    aget-byte v4, v36, v43

    shl-int/lit8 v4, v4, 0x8

    const v6, 0xff00

    and-int/2addr v4, v6

    or-int v28, v28, v4

    .line 2683
    add-int/lit8 v43, v44, 0x1

    .end local v44    # "n":I
    .restart local v43    # "n":I
    aget-byte v4, v36, v44

    and-int/lit16 v4, v4, 0xff

    or-int v28, v28, v4

    .line 2684
    if-eqz v22, :cond_f

    .line 2685
    const v4, 0xffffff

    xor-int v28, v28, v4

    .line 2687
    :cond_f
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "k":I
    .restart local v34    # "k":I
    aput v28, v3, v35

    .line 2688
    add-int v43, v43, v26

    .line 2679
    add-int/lit8 v33, v33, 0x1

    move/from16 v44, v43

    .end local v43    # "n":I
    .restart local v44    # "n":I
    move/from16 v35, v34

    .end local v34    # "k":I
    .restart local v35    # "k":I
    goto :goto_9

    .line 2693
    .end local v28    # "data":I
    .end local v33    # "j":I
    .end local v35    # "k":I
    .end local v44    # "n":I
    .restart local v34    # "k":I
    .restart local v43    # "n":I
    :cond_10
    const/16 v33, 0x0

    .restart local v33    # "j":I
    move/from16 v44, v43

    .end local v43    # "n":I
    .restart local v44    # "n":I
    move/from16 v35, v34

    .end local v34    # "k":I
    .restart local v35    # "k":I
    :goto_a
    move/from16 v0, v33

    if-lt v0, v5, :cond_11

    move/from16 v34, v35

    .end local v35    # "k":I
    .restart local v34    # "k":I
    goto/16 :goto_5

    .line 2694
    .end local v34    # "k":I
    .restart local v35    # "k":I
    :cond_11
    add-int/lit8 v43, v44, 0x1

    .end local v44    # "n":I
    .restart local v43    # "n":I
    aget-byte v4, v36, v44

    and-int/lit16 v0, v4, 0xff

    move/from16 v49, v0

    .line 2695
    .local v49, "pR":I
    add-int/lit8 v44, v43, 0x1

    .end local v43    # "n":I
    .restart local v44    # "n":I
    aget-byte v4, v36, v43

    and-int/lit16 v0, v4, 0xff

    move/from16 v48, v0

    .line 2696
    .local v48, "pG":I
    add-int/lit8 v43, v44, 0x1

    .end local v44    # "n":I
    .restart local v43    # "n":I
    aget-byte v4, v36, v44

    and-int/lit16 v0, v4, 0xff

    move/from16 v47, v0

    .line 2697
    .local v47, "pB":I
    const/high16 v28, -0x1000000

    .line 2698
    .restart local v28    # "data":I
    shl-int/lit8 v4, v49, 0x10

    const/high16 v6, 0xff0000

    and-int/2addr v4, v6

    or-int v28, v28, v4

    .line 2699
    shl-int/lit8 v4, v48, 0x8

    const v6, 0xff00

    and-int/2addr v4, v6

    or-int v28, v28, v4

    .line 2700
    move/from16 v0, v47

    and-int/lit16 v4, v0, 0xff

    or-int v28, v28, v4

    .line 2701
    move/from16 v0, v49

    move/from16 v1, v37

    if-lt v0, v1, :cond_12

    move/from16 v0, v49

    move/from16 v1, v38

    if-gt v0, v1, :cond_12

    move/from16 v0, v48

    move/from16 v1, v39

    if-lt v0, v1, :cond_12

    move/from16 v0, v48

    move/from16 v1, v40

    if-gt v0, v1, :cond_12

    move/from16 v0, v47

    move/from16 v1, v41

    if-lt v0, v1, :cond_12

    move/from16 v0, v47

    move/from16 v1, v42

    if-gt v0, v1, :cond_12

    .line 2702
    const v4, 0xffffff

    and-int v28, v28, v4

    .line 2704
    :cond_12
    add-int/lit8 v34, v35, 0x1

    .end local v35    # "k":I
    .restart local v34    # "k":I
    aput v28, v3, v35
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 2705
    add-int v43, v43, v26

    .line 2693
    add-int/lit8 v33, v33, 0x1

    move/from16 v44, v43

    .end local v43    # "n":I
    .restart local v44    # "n":I
    move/from16 v35, v34

    .end local v34    # "k":I
    .restart local v35    # "k":I
    goto :goto_a

    .line 2651
    .end local v28    # "data":I
    .end local v33    # "j":I
    .end local v35    # "k":I
    .end local v44    # "n":I
    .end local v47    # "pB":I
    .end local v48    # "pG":I
    .end local v49    # "pR":I
    .restart local v34    # "k":I
    :cond_13
    add-int/lit8 v32, v32, 0x1

    goto/16 :goto_1

    .line 2731
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v3    # "bitmapData":[I
    .end local v5    # "encImgWidth":I
    .end local v7    # "encImgRow":I
    .end local v17    # "encImgHeight":I
    .end local v22    # "bInvert":Z
    .end local v26    # "bytesToSkip":I
    .end local v32    # "i":I
    .end local v34    # "k":I
    .end local v36    # "lineBuf":[B
    .end local v52    # "scaleFactor":I
    .end local v53    # "widthBytes":I
    :catch_0
    move-exception v4

    move-object/from16 v12, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2733
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_1
    move-exception v4

    move-object/from16 v12, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .line 2735
    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :catch_2
    move-exception v4

    move-object/from16 v12, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3

    .end local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v3    # "bitmapData":[I
    .restart local v5    # "encImgWidth":I
    .restart local v7    # "encImgRow":I
    .restart local v17    # "encImgHeight":I
    .restart local v22    # "bInvert":Z
    .restart local v26    # "bytesToSkip":I
    .restart local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v32    # "i":I
    .restart local v36    # "lineBuf":[B
    .restart local v52    # "scaleFactor":I
    .restart local v53    # "widthBytes":I
    :cond_14
    move-object/from16 v12, v29

    .end local v29    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v12    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    goto/16 :goto_3
.end method

.method public setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V
    .locals 1
    .param p1, "encImgA"    # Lcom/cerience/reader/render/EncodedImage;

    .prologue
    .line 140
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    invoke-virtual {v0}, Lcom/cerience/reader/render/EncodedImage;->clearBitmap()V

    .line 143
    :cond_0
    iput-object p1, p0, Lcom/cerience/reader/pdf/EncImageObj;->encImg:Lcom/cerience/reader/render/EncodedImage;

    .line 144
    return-void
.end method
