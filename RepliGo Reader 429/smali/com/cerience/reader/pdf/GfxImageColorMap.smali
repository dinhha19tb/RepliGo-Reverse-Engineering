.class Lcom/cerience/reader/pdf/GfxImageColorMap;
.super Ljava/lang/Object;
.source "GfxImageColorMap.java"


# instance fields
.field private bits:I

.field private colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

.field decodeLow:[D

.field decodeRange:[D

.field lookup:[[I

.field private nComps:I

.field private nComps2:I


# direct methods
.method constructor <init>(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)V
    .locals 21
    .param p1, "bitsA"    # I
    .param p2, "decode"    # Ljava/lang/Object;
    .param p3, "colorSpaceA"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 52
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 65
    move/from16 v0, p1

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/GfxImageColorMap;->bits:I

    .line 66
    const/4 v14, 0x1

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->bits:I

    shl-int/2addr v14, v15

    add-int/lit8 v8, v14, -0x1

    .line 67
    .local v8, "maxPixel":I
    move-object/from16 v0, p3

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 70
    if-nez p2, :cond_2

    .line 71
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v14

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    .line 72
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14, v8}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeLow(I)[D

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    .line 73
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14, v8}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeRange(I)[D

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    .line 102
    :cond_0
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 103
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    .line 104
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v14

    const/4 v15, 0x7

    if-ne v14, v15, :cond_b

    .line 108
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    check-cast v4, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;

    .line 109
    .local v4, "indexedCS":Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->getBase()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 110
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->getIndexHigh()I

    move-result v3

    .line 111
    .local v3, "indexHigh":I
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v14

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    .line 112
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    add-int/lit8 v15, v8, 0x1

    filled-new-array {v14, v15}, [I

    move-result-object v14

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v15, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [[I

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    .line 113
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxIndexedColorSpace;->getLookup()[B

    move-result-object v7

    .line 114
    .local v7, "lookup2":[B
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14, v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeLow(I)[D

    move-result-object v12

    .line 115
    .local v12, "x":[D
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14, v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultDecodeRange(I)[D

    move-result-object v13

    .line 116
    .local v13, "y":[D
    const/4 v6, 0x0

    .local v6, "k":I
    :goto_0
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    if-lt v6, v14, :cond_7

    .line 153
    .end local v3    # "indexHigh":I
    .end local v4    # "indexedCS":Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
    .end local v7    # "lookup2":[B
    .end local v12    # "x":[D
    .end local v13    # "y":[D
    :cond_1
    return-void

    .line 74
    .end local v6    # "k":I
    :cond_2
    move-object/from16 v0, p2

    instance-of v14, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v14, :cond_6

    move-object/from16 v14, p2

    .line 75
    check-cast v14, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v14

    div-int/lit8 v14, v14, 0x2

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    .line 76
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v15}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v15

    if-eq v14, v15, :cond_3

    .line 77
    new-instance v14, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v15, "Bad image parameters"

    invoke-direct {v14, v15}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v14

    .line 79
    :cond_3
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    new-array v14, v14, [D

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    .line 80
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    new-array v14, v14, [D

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    .line 81
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    if-ge v2, v14, :cond_0

    move-object/from16 v14, p2

    .line 82
    check-cast v14, Lcom/cerience/reader/pdf/PDFArray;

    mul-int/lit8 v15, v2, 0x2

    invoke-virtual {v14, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    .local v9, "obj":Ljava/lang/Object;
    instance-of v14, v9, Ljava/lang/Number;

    if-nez v14, :cond_4

    .line 83
    new-instance v14, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v15, "Bad image parameters"

    invoke-direct {v14, v15}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v14

    .line 85
    :cond_4
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    check-cast v9, Ljava/lang/Number;

    .end local v9    # "obj":Ljava/lang/Object;
    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v15

    aput-wide v15, v14, v2

    move-object/from16 v14, p2

    .line 86
    check-cast v14, Lcom/cerience/reader/pdf/PDFArray;

    mul-int/lit8 v15, v2, 0x2

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v14, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    .restart local v9    # "obj":Ljava/lang/Object;
    instance-of v14, v9, Ljava/lang/Number;

    if-nez v14, :cond_5

    .line 87
    new-instance v14, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v15, "Bad image parameters"

    invoke-direct {v14, v15}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v14

    .line 89
    :cond_5
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    check-cast v9, Ljava/lang/Number;

    .end local v9    # "obj":Ljava/lang/Object;
    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    move-object/from16 v17, v0

    aget-wide v17, v17, v2

    sub-double v15, v15, v17

    aput-wide v15, v14, v2

    .line 81
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 92
    .end local v2    # "i":I
    :cond_6
    new-instance v14, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v15, "Bad image parameters"

    invoke-direct {v14, v15}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v14

    .line 117
    .restart local v3    # "indexHigh":I
    .restart local v4    # "indexedCS":Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
    .restart local v6    # "k":I
    .restart local v7    # "lookup2":[B
    .restart local v12    # "x":[D
    .restart local v13    # "y":[D
    :cond_7
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_2
    if-le v2, v8, :cond_8

    .line 116
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 118
    :cond_8
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v15, 0x0

    aget-wide v14, v14, v15

    int-to-double v0, v2

    move-wide/from16 v16, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    move-object/from16 v18, v0

    const/16 v19, 0x0

    aget-wide v18, v18, v19

    mul-double v16, v16, v18

    int-to-double v0, v8

    move-wide/from16 v18, v0

    div-double v16, v16, v18

    add-double v14, v14, v16

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    add-double v14, v14, v16

    double-to-int v5, v14

    .line 119
    .local v5, "j":I
    if-gez v5, :cond_a

    .line 120
    const/4 v5, 0x0

    .line 124
    :cond_9
    :goto_3
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v14, v14, v6

    .line 125
    aget-wide v15, v12, v6

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    move/from16 v17, v0

    mul-int v17, v17, v5

    add-int v17, v17, v6

    aget-byte v17, v7, v17

    move/from16 v0, v17

    and-int/lit16 v0, v0, 0xff

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-double v0, v0

    move-wide/from16 v17, v0

    const-wide v19, 0x406fe00000000000L    # 255.0

    div-double v17, v17, v19

    aget-wide v19, v13, v6

    mul-double v17, v17, v19

    add-double v15, v15, v17

    invoke-static/range {v15 .. v16}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v15

    .line 124
    aput v15, v14, v2

    .line 117
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 121
    :cond_a
    if-le v5, v3, :cond_9

    .line 122
    move v5, v3

    goto :goto_3

    .line 129
    .end local v2    # "i":I
    .end local v3    # "indexHigh":I
    .end local v4    # "indexedCS":Lcom/cerience/reader/pdf/GfxIndexedColorSpace;
    .end local v5    # "j":I
    .end local v6    # "k":I
    .end local v7    # "lookup2":[B
    .end local v12    # "x":[D
    .end local v13    # "y":[D
    :cond_b
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v14

    const/16 v15, 0x8

    if-ne v14, v15, :cond_d

    .line 130
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    check-cast v10, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;

    .line 131
    .local v10, "sepCS":Lcom/cerience/reader/pdf/GfxSeparationColorSpace;
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->getAlt()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 132
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v14}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v14

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    .line 133
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    add-int/lit8 v15, v8, 0x1

    filled-new-array {v14, v15}, [I

    move-result-object v14

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v15, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [[I

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    .line 134
    invoke-virtual {v10}, Lcom/cerience/reader/pdf/GfxSeparationColorSpace;->getFunc()Lcom/cerience/reader/pdf/Function;

    move-result-object v11

    .line 135
    .local v11, "sepFunc":Lcom/cerience/reader/pdf/Function;
    const/4 v14, 0x1

    new-array v12, v14, [D

    .line 136
    .restart local v12    # "x":[D
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    new-array v13, v14, [D

    .line 137
    .restart local v13    # "y":[D
    const/4 v6, 0x0

    .restart local v6    # "k":I
    :goto_4
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    if-ge v6, v14, :cond_1

    .line 138
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_5
    if-le v2, v8, :cond_c

    .line 137
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 139
    :cond_c
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/16 v16, 0x0

    aget-wide v15, v15, v16

    int-to-double v0, v2

    move-wide/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    move-object/from16 v19, v0

    const/16 v20, 0x0

    aget-wide v19, v19, v20

    mul-double v17, v17, v19

    int-to-double v0, v8

    move-wide/from16 v19, v0

    div-double v17, v17, v19

    add-double v15, v15, v17

    aput-wide v15, v12, v14

    .line 140
    invoke-virtual {v11, v12, v13}, Lcom/cerience/reader/pdf/Function;->transform([D[D)V

    .line 141
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v14, v14, v6

    aget-wide v15, v13, v6

    invoke-static/range {v15 .. v16}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v15

    aput v15, v14, v2

    .line 138
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 145
    .end local v2    # "i":I
    .end local v6    # "k":I
    .end local v10    # "sepCS":Lcom/cerience/reader/pdf/GfxSeparationColorSpace;
    .end local v11    # "sepFunc":Lcom/cerience/reader/pdf/Function;
    .end local v12    # "x":[D
    .end local v13    # "y":[D
    :cond_d
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    add-int/lit8 v15, v8, 0x1

    filled-new-array {v14, v15}, [I

    move-result-object v14

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v15, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [[I

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    .line 146
    const/4 v6, 0x0

    .restart local v6    # "k":I
    :goto_6
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    if-ge v6, v14, :cond_1

    .line 147
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_7
    if-le v2, v8, :cond_e

    .line 146
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 148
    :cond_e
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v14, v14, v6

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    aget-wide v15, v15, v6

    .line 149
    int-to-double v0, v2

    move-wide/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    move-object/from16 v19, v0

    aget-wide v19, v19, v6

    mul-double v17, v17, v19

    int-to-double v0, v8

    move-wide/from16 v19, v0

    div-double v17, v17, v19

    add-double v15, v15, v17

    .line 148
    invoke-static/range {v15 .. v16}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v15

    aput v15, v14, v2

    .line 147
    add-int/lit8 v2, v2, 0x1

    goto :goto_7
.end method

.method public static makeHashCode(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)I
    .locals 8
    .param p0, "maskBits"    # I
    .param p1, "decode"    # Ljava/lang/Object;
    .param p2, "colorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;

    .prologue
    const/16 v7, 0x9

    const/4 v6, 0x0

    .line 157
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    .line 158
    .local v2, "crcEngine":Ljava/util/zip/CRC32;
    new-array v0, v7, [B

    .line 159
    .local v0, "buf":[B
    int-to-byte v4, p0

    aput-byte v4, v0, v6

    .line 160
    if-eqz p1, :cond_0

    .line 161
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v3

    .line 162
    .local v3, "hash":I
    const/4 v4, 0x1

    shr-int/lit8 v5, v3, 0x18

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 163
    const/4 v4, 0x2

    shr-int/lit8 v5, v3, 0x10

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 164
    const/4 v4, 0x3

    shr-int/lit8 v5, v3, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 165
    const/4 v4, 0x4

    int-to-byte v5, v3

    aput-byte v5, v0, v4

    .line 167
    .end local v3    # "hash":I
    :cond_0
    if-eqz p2, :cond_1

    .line 168
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    .line 169
    .restart local v3    # "hash":I
    const/4 v4, 0x5

    shr-int/lit8 v5, v3, 0x18

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 170
    const/4 v4, 0x6

    shr-int/lit8 v5, v3, 0x10

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 171
    const/4 v4, 0x7

    shr-int/lit8 v5, v3, 0x8

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    .line 172
    const/16 v4, 0x8

    int-to-byte v5, v3

    aput-byte v5, v0, v4

    .line 174
    .end local v3    # "hash":I
    :cond_1
    invoke-virtual {v2, v0, v6, v7}, Ljava/util/zip/CRC32;->update([BII)V

    .line 175
    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    long-to-int v1, v4

    .line 176
    .local v1, "crc":I
    return v1
.end method


# virtual methods
.method getBits()I
    .locals 1

    .prologue
    .line 197
    iget v0, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->bits:I

    return v0
.end method

.method getCMYK([B)Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 5
    .param p1, "x"    # [B

    .prologue
    .line 254
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 255
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    if-eqz v2, :cond_1

    .line 256
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    if-lt v1, v2, :cond_0

    .line 259
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v2

    .line 264
    :goto_1
    return-object v2

    .line 257
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v3, v3, v1

    const/4 v4, 0x0

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    aput v3, v2, v1

    .line 256
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 261
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    iget v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    if-lt v1, v2, :cond_2

    .line 264
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v2

    goto :goto_1

    .line 262
    :cond_2
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v3, v3, v1

    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    aput v3, v2, v1

    .line 261
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method getColor([B)Lcom/cerience/reader/pdf/GfxColor;
    .locals 10
    .param p1, "x"    # [B

    .prologue
    .line 272
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 273
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v3, 0x1

    iget v4, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->bits:I

    shl-int/2addr v3, v4

    add-int/lit8 v2, v3, -0x1

    .line 274
    .local v2, "maxPixel":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    if-lt v1, v3, :cond_0

    .line 279
    return-object v0

    .line 275
    :cond_0
    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    .line 276
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    aget-wide v4, v4, v1

    .line 277
    aget-byte v6, p1, v1

    and-int/lit16 v6, v6, 0xff

    int-to-double v6, v6

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    aget-wide v8, v8, v1

    mul-double/2addr v6, v8

    int-to-double v8, v2

    div-double/2addr v6, v8

    .line 276
    add-double/2addr v4, v6

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    .line 275
    aput v4, v3, v1

    .line 274
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 183
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getDecodeHigh(I)D
    .locals 4
    .param p1, "i"    # I

    .prologue
    .line 211
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    aget-wide v0, v0, p1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    aget-wide v2, v2, p1

    add-double/2addr v0, v2

    return-wide v0
.end method

.method getDecodeLow(I)D
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 204
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    aget-wide v0, v0, p1

    return-wide v0
.end method

.method getGray([B)I
    .locals 5
    .param p1, "x"    # [B

    .prologue
    .line 218
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 219
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    if-eqz v2, :cond_1

    .line 220
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    if-lt v1, v2, :cond_0

    .line 223
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v2

    .line 228
    :goto_1
    return v2

    .line 221
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v3, v3, v1

    const/4 v4, 0x0

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    aput v3, v2, v1

    .line 220
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 225
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    iget v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    if-lt v1, v2, :cond_2

    .line 228
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v2

    goto :goto_1

    .line 226
    :cond_2
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v3, v3, v1

    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    aput v3, v2, v1

    .line 225
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method getLookup()[[I
    .locals 1

    .prologue
    .line 283
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    return-object v0
.end method

.method getNumPixelComps()I
    .locals 1

    .prologue
    .line 190
    iget v0, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    return v0
.end method

.method getRGB([B)Lcom/cerience/reader/pdf/GfxRGB;
    .locals 5
    .param p1, "x"    # [B

    .prologue
    .line 236
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 237
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    if-eqz v2, :cond_1

    .line 238
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps2:I

    if-lt v1, v2, :cond_0

    .line 241
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace2:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    .line 246
    :goto_1
    return-object v2

    .line 239
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v3, v3, v1

    const/4 v4, 0x0

    aget-byte v4, p1, v4

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    aput v3, v2, v1

    .line 238
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 243
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    iget v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->nComps:I

    if-lt v1, v2, :cond_2

    .line 246
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->colorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    goto :goto_1

    .line 244
    :cond_2
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    aget-object v3, v3, v1

    aget-byte v4, p1, v1

    and-int/lit16 v4, v4, 0xff

    aget v3, v3, v4

    aput v3, v2, v1

    .line 243
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method
