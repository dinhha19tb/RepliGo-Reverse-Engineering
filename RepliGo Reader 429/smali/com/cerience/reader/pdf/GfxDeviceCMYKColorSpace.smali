.class Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;
.super Lcom/cerience/reader/pdf/GfxColorSpace;
.source "GfxDeviceCMYKColorSpace.java"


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
    .line 134
    new-instance v0, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    .line 136
    .local v0, "newObj":Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;
    return-object v0
.end method

.method getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 6
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 107
    new-instance v0, Lcom/cerience/reader/pdf/GfxCMYK;

    iget-object v1, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v1

    .line 108
    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v2

    .line 109
    iget-object v3, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    invoke-virtual {p0, v3}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v3

    .line 110
    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    invoke-virtual {p0, v4}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v4

    .line 107
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/GfxCMYK;-><init>(IIII)V

    return-object v0
.end method

.method getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 4

    .prologue
    .line 124
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 126
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v2, 0x3

    const/high16 v3, 0x10000

    aput v3, v1, v2

    .line 127
    return-object v0
.end method

.method getGray(Lcom/cerience/reader/pdf/GfxColor;)I
    .locals 6
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 32
    iget-object v0, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    rsub-int/lit8 v0, v0, 0x1

    int-to-double v0, v0

    .line 33
    const-wide v2, 0x3fd3333333333333L    # 0.3

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    .line 34
    const-wide v2, 0x3fe2e147ae147ae1L    # 0.59

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    .line 35
    const-wide v2, 0x3fbc28f5c28f5c29L    # 0.11

    iget-object v4, p1, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    int-to-double v4, v4

    mul-double/2addr v2, v4

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int v0, v0

    .line 32
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v0

    return v0
.end method

.method getMode()I
    .locals 1

    .prologue
    .line 25
    const/4 v0, 0x4

    return v0
.end method

.method getNComps()I
    .locals 1

    .prologue
    .line 117
    const/4 v0, 0x4

    return v0
.end method

.method getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 30
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 44
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v26, v0

    const/16 v27, 0x0

    aget v26, v26, v27

    invoke-static/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v4

    .line 45
    .local v4, "c":D
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v26, v0

    const/16 v27, 0x1

    aget v26, v26, v27

    invoke-static/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v14

    .line 46
    .local v14, "m":D
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v26, v0

    const/16 v27, 0x2

    aget v26, v26, v27

    invoke-static/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v22

    .line 47
    .local v22, "y":D
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v26, v0

    const/16 v27, 0x3

    aget v26, v26, v27

    invoke-static/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxColor;->colToDbl(I)D

    move-result-wide v10

    .line 48
    .local v10, "k":D
    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    sub-double v6, v26, v4

    .line 49
    .local v6, "c1":D
    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    sub-double v16, v26, v14

    .line 50
    .local v16, "m1":D
    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    sub-double v24, v26, v22

    .line 51
    .local v24, "y1":D
    const-wide/high16 v26, 0x3ff0000000000000L    # 1.0

    sub-double v12, v26, v10

    .line 54
    .local v12, "k1":D
    mul-double v26, v6, v16

    mul-double v26, v26, v24

    mul-double v20, v26, v12

    .line 55
    .local v20, "x":D
    move-wide/from16 v2, v20

    .local v2, "b":D
    move-wide/from16 v8, v20

    .local v8, "g":D
    move-wide/from16 v18, v20

    .line 56
    .local v18, "r":D
    mul-double v26, v6, v16

    mul-double v26, v26, v24

    mul-double v20, v26, v10

    .line 57
    const-wide v26, 0x3fc1930be0ded289L    # 0.1373

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 58
    const-wide v26, 0x3fbf212d77318fc5L    # 0.1216

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 59
    const-wide v26, 0x3fc010624dd2f1aaL    # 0.1255

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 60
    mul-double v26, v6, v16

    mul-double v26, v26, v22

    mul-double v20, v26, v12

    .line 61
    add-double v18, v18, v20

    .line 62
    const-wide v26, 0x3fee5e353f7ced91L    # 0.949

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 63
    mul-double v26, v6, v16

    mul-double v26, v26, v22

    mul-double v20, v26, v10

    .line 64
    const-wide v26, 0x3fbc1bda5119ce07L    # 0.1098

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 65
    const-wide v26, 0x3fba1cac083126e9L    # 0.102

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 66
    mul-double v26, v6, v14

    mul-double v26, v26, v24

    mul-double v20, v26, v12

    .line 67
    const-wide v26, 0x3fed9db22d0e5604L    # 0.9255

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 68
    const-wide v26, 0x3fe1916872b020c5L    # 0.549

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 69
    mul-double v26, v6, v14

    mul-double v26, v26, v24

    mul-double v20, v26, v10

    .line 70
    const-wide v26, 0x3fc212d77318fc50L    # 0.1412

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 71
    mul-double v26, v6, v14

    mul-double v26, v26, v22

    mul-double v20, v26, v12

    .line 72
    const-wide v26, 0x3fedbda5119ce076L    # 0.9294

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 73
    const-wide v26, 0x3fbc1bda5119ce07L    # 0.1098

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 74
    const-wide v26, 0x3fc212d77318fc50L    # 0.1412

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 75
    mul-double v26, v6, v14

    mul-double v26, v26, v22

    mul-double v20, v26, v10

    .line 76
    const-wide v26, 0x3fc10ff972474539L    # 0.1333

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 77
    mul-double v26, v4, v16

    mul-double v26, v26, v24

    mul-double v20, v26, v12

    .line 78
    const-wide v26, 0x3fe5b573eab367a1L    # 0.6784

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 79
    const-wide v26, 0x3fedfe5c91d14e3cL    # 0.9373

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 80
    mul-double v26, v4, v16

    mul-double v26, v26, v24

    mul-double v20, v26, v10

    .line 81
    const-wide v26, 0x3fae1b089a027525L    # 0.0588

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 82
    const-wide v26, 0x3fc212d77318fc50L    # 0.1412

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 83
    mul-double v26, v4, v16

    mul-double v26, v26, v22

    mul-double v20, v26, v12

    .line 84
    const-wide v26, 0x3fe4d4fdf3b645a2L    # 0.651

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 85
    const-wide v26, 0x3fd413a92a305532L    # 0.3137

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 86
    mul-double v26, v4, v16

    mul-double v26, v26, v22

    mul-double v20, v26, v10

    .line 87
    const-wide v26, 0x3fb3126e978d4fdfL    # 0.0745

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 88
    mul-double v26, v4, v14

    mul-double v26, v26, v24

    mul-double v20, v26, v12

    .line 89
    const-wide v26, 0x3fc71758e219652cL    # 0.1804

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 90
    const-wide v26, 0x3fc89a027525460bL    # 0.1922

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 91
    const-wide v26, 0x3fe251eb851eb852L    # 0.5725

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 92
    mul-double v26, v4, v14

    mul-double v26, v26, v24

    mul-double v20, v26, v10

    .line 93
    const-wide v26, 0x3f7ff2e48e8a71deL    # 0.0078

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 94
    mul-double v26, v4, v14

    mul-double v26, v26, v22

    mul-double v20, v26, v12

    .line 95
    const-wide v26, 0x3fcb1c432ca57a78L    # 0.2118

    mul-double v26, v26, v20

    add-double v18, v18, v26

    .line 96
    const-wide v26, 0x3fcb1f8a0902de01L    # 0.2119

    mul-double v26, v26, v20

    add-double v8, v8, v26

    .line 97
    const-wide v26, 0x3fcc9ba5e353f7cfL    # 0.2235

    mul-double v26, v26, v20

    add-double v2, v2, v26

    .line 98
    new-instance v26, Lcom/cerience/reader/pdf/GfxRGB;

    invoke-static/range {v18 .. v19}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v27

    move-object/from16 v0, p0

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v27

    .line 99
    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v28

    move-object/from16 v0, p0

    move/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v28

    .line 100
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v29

    move-object/from16 v0, p0

    move/from16 v1, v29

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;->clip01(I)I

    move-result v29

    .line 98
    invoke-direct/range {v26 .. v29}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    return-object v26
.end method
