.class Lcom/cerience/reader/pdf/GfxFontDict;
.super Ljava/lang/Object;
.source "GfxFontDict.java"


# instance fields
.field private tags:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/pdf/GfxFont;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/OutputDev;II)V
    .locals 32
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "fontDictRef"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "fontDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p4, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p5, "startPercent"    # I
    .param p6, "stopPercent"    # I

    .prologue
    .line 29
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v27, Ljava/util/Hashtable;

    const/16 v28, 0x14

    invoke-direct/range {v27 .. v28}, Ljava/util/Hashtable;-><init>(I)V

    move-object/from16 v0, v27

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/GfxFontDict;->tags:Ljava/util/Hashtable;

    .line 38
    const/4 v15, 0x0

    .line 39
    .local v15, "i":I
    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/PDFDict;->size()I

    move-result v21

    .line 40
    .local v21, "numFonts":I
    move/from16 v10, p5

    .line 41
    .local v10, "curProgress":I
    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/PDFDict;->keys()Ljava/util/Enumeration;

    move-result-object v16

    .local v16, "keys":Ljava/util/Enumeration;
    :cond_0
    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v27

    if-nez v27, :cond_2

    .line 260
    :cond_1
    return-void

    .line 42
    :cond_2
    invoke-interface/range {v16 .. v16}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Ljava/lang/String;

    .line 43
    .local v25, "tag":Ljava/lang/String;
    const/4 v13, 0x0

    .line 44
    .local v13, "font":Lcom/cerience/reader/pdf/GfxFont;
    const/16 v23, 0x0

    .line 45
    .local v23, "obj2":Ljava/lang/Object;
    move-object/from16 v0, p3

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v22

    .line 46
    .local v22, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v22

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v27, v0

    if-eqz v27, :cond_9

    move-object/from16 v24, v22

    .line 47
    check-cast v24, Lcom/cerience/reader/pdf/PDFRef;

    .line 48
    .local v24, "r":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v13

    .end local v13    # "font":Lcom/cerience/reader/pdf/GfxFont;
    check-cast v13, Lcom/cerience/reader/pdf/GfxFont;

    .restart local v13    # "font":Lcom/cerience/reader/pdf/GfxFont;
    if-nez v13, :cond_3

    .line 49
    move-object/from16 v0, p1

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v23

    .line 65
    .end local v23    # "obj2":Ljava/lang/Object;
    :cond_3
    :goto_1
    if-nez v13, :cond_7

    .line 66
    move-object/from16 v0, v23

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v27, v0

    if-eqz v27, :cond_25

    .line 67
    check-cast v23, Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v0, p1

    move-object/from16 v1, v25

    move-object/from16 v2, v24

    move-object/from16 v3, v23

    invoke-static {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxFont;->makeFont(Lcom/cerience/reader/pdf/XRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v13

    if-eqz v13, :cond_7

    .line 68
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    .line 69
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    if-eqz v27, :cond_1d

    .line 72
    const/16 v27, 0x1

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    .line 73
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->type:I

    move/from16 v27, v0

    const/16 v28, 0x6

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_d

    .line 74
    const/4 v12, 0x0

    .line 75
    .local v12, "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    if-eqz v27, :cond_4

    .line 76
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v12

    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    check-cast v12, Lcom/cerience/reader/fofi/FoFiBase;

    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    if-nez v12, :cond_4

    .line 77
    new-instance v12, Lcom/cerience/reader/fofi/FoFiTrueType;

    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    invoke-direct {v12, v0}, Lcom/cerience/reader/fofi/FoFiTrueType;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 78
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    invoke-virtual {v12}, Lcom/cerience/reader/fofi/FoFiBase;->init()Z

    move-result v27

    if-nez v27, :cond_4

    .line 79
    const/4 v12, 0x0

    .line 84
    :cond_4
    if-nez v12, :cond_b

    .line 85
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    .line 183
    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    :goto_2
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v27, v0

    if-eqz v27, :cond_5

    .line 184
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v28, v0

    move-object/from16 v0, p1

    move/from16 v1, v27

    move-object/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/XRef;->objCachePut(ILjava/lang/Object;)V

    .line 224
    :cond_5
    :goto_3
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->type:I

    move/from16 v27, v0

    const/16 v28, 0x5

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_6

    .line 225
    const/16 v27, 0x3

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    .line 226
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    move-object/from16 v27, v0

    const/16 v28, 0x3

    aget v27, v27, v28

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    move-object/from16 v28, v0

    const/16 v29, 0x1

    aget v28, v28, v29

    sub-float v27, v27, v28

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 227
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    move/from16 v27, v0

    const/16 v28, 0x0

    cmpg-float v27, v27, v28

    if-gtz v27, :cond_6

    .line 228
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    move-object/from16 v27, v0

    const/16 v28, 0x3

    aget v27, v27, v28

    const/16 v28, 0x0

    cmpl-float v27, v27, v28

    if-lez v27, :cond_24

    .line 229
    const/high16 v27, 0x3f800000    # 1.0f

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    move-object/from16 v28, v0

    const/16 v29, 0x3

    aget v28, v28, v29

    div-float v27, v27, v28

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 236
    :cond_6
    :goto_4
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-virtual {v0, v1, v13}, Lcom/cerience/reader/pdf/XRef;->objCachePut(ILjava/lang/Object;)V

    .line 243
    :cond_7
    :goto_5
    if-eqz v13, :cond_8

    .line 244
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxFontDict;->tags:Ljava/util/Hashtable;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    move-object/from16 v1, v25

    invoke-virtual {v0, v1, v13}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    :cond_8
    add-int/lit8 v15, v15, 0x1

    .line 247
    if-eqz p4, :cond_0

    .line 249
    invoke-virtual/range {p4 .. p4}, Lcom/cerience/reader/pdf/OutputDev;->cancelled()Z

    move-result v27

    if-nez v27, :cond_1

    .line 253
    sub-int v27, p6, p5

    mul-int v27, v27, v15

    div-int v27, v27, v21

    add-int v19, p5, v27

    .line 254
    .local v19, "newProgress":I
    move/from16 v0, v19

    if-eq v0, v10, :cond_0

    .line 255
    const/16 v27, 0x6

    move-object/from16 v0, p4

    move/from16 v1, v27

    move/from16 v2, v19

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->updateProgress(II)V

    .line 256
    move/from16 v10, v19

    goto/16 :goto_0

    .line 55
    .end local v19    # "newProgress":I
    .end local v24    # "r":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v23    # "obj2":Ljava/lang/Object;
    :cond_9
    if-eqz p2, :cond_a

    .line 56
    const v27, 0x186a0

    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v28

    add-int v14, v27, v28

    .line 60
    .local v14, "gen":I
    :goto_6
    new-instance v24, Lcom/cerience/reader/pdf/PDFRef;

    const v27, 0x186a0

    add-int v27, v27, v15

    move-object/from16 v0, v24

    move/from16 v1, v27

    invoke-direct {v0, v1, v14}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    .line 61
    .restart local v24    # "r":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v13

    .end local v13    # "font":Lcom/cerience/reader/pdf/GfxFont;
    check-cast v13, Lcom/cerience/reader/pdf/GfxFont;

    .restart local v13    # "font":Lcom/cerience/reader/pdf/GfxFont;
    if-nez v13, :cond_3

    .line 62
    move-object/from16 v23, v22

    goto/16 :goto_1

    .line 58
    .end local v14    # "gen":I
    .end local v24    # "r":Lcom/cerience/reader/pdf/PDFRef;
    :cond_a
    const v14, 0xf423f

    .restart local v14    # "gen":I
    goto :goto_6

    .line 88
    .end local v14    # "gen":I
    .end local v23    # "obj2":Ljava/lang/Object;
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    .restart local v24    # "r":Lcom/cerience/reader/pdf/PDFRef;
    :cond_b
    iget v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->creationDate:I

    move/from16 v27, v0

    const v28, -0x5897a700

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_c

    .line 89
    const/16 v27, 0x1

    move/from16 v0, v27

    iput-boolean v0, v13, Lcom/cerience/reader/pdf/GfxFont;->bHintedFont:Z

    .line 91
    :cond_c
    iput-object v12, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 92
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 93
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPathLoaded:[Z

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    move-object/from16 v27, v13

    .line 94
    check-cast v27, Lcom/cerience/reader/pdf/Gfx8BitFont;

    move-object/from16 v28, v12

    check-cast v28, Lcom/cerience/reader/fofi/FoFiTrueType;

    invoke-virtual/range {v27 .. v28}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getCodeToGIDMap(Lcom/cerience/reader/fofi/FoFiTrueType;)[I

    move-result-object v27

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 95
    iget v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphBoxHeight:F

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto/16 :goto_2

    .line 97
    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    :cond_d
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->type:I

    move/from16 v27, v0

    const/16 v28, 0x3

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_f

    .line 98
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    if-eqz v27, :cond_e

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v27, v0

    if-eqz v27, :cond_e

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiBase;->glyphNameTable:[Ljava/lang/String;

    move-object/from16 v27, v0

    if-eqz v27, :cond_e

    .line 99
    iget-object v12, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 101
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 102
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPathLoaded:[Z

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    move-object/from16 v27, v13

    .line 103
    check-cast v27, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getEncoding()[Ljava/lang/String;

    move-result-object v11

    .line 104
    .local v11, "encoding":[Ljava/lang/String;
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphNameTable:[Ljava/lang/String;

    move-object/from16 v27, v0

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v28, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move-object/from16 v2, v28

    invoke-direct {v0, v11, v1, v2}, Lcom/cerience/reader/pdf/GfxFontDict;->mapEncodingNames([Ljava/lang/String;[Ljava/lang/String;[I)V

    goto/16 :goto_2

    .line 106
    .end local v11    # "encoding":[Ljava/lang/String;
    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    :cond_e
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    goto/16 :goto_2

    .line 109
    :cond_f
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->type:I

    move/from16 v27, v0

    const/16 v28, 0x2

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_11

    .line 110
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    if-eqz v27, :cond_10

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v27, v0

    if-eqz v27, :cond_10

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiBase;->glyphNameTable:[Ljava/lang/String;

    move-object/from16 v27, v0

    if-eqz v27, :cond_10

    .line 111
    iget-object v12, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 113
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 114
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPathLoaded:[Z

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    move-object/from16 v27, v13

    .line 115
    check-cast v27, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getEncoding()[Ljava/lang/String;

    move-result-object v11

    .line 116
    .restart local v11    # "encoding":[Ljava/lang/String;
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphNameTable:[Ljava/lang/String;

    move-object/from16 v27, v0

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v28, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v27

    move-object/from16 v2, v28

    invoke-direct {v0, v11, v1, v2}, Lcom/cerience/reader/pdf/GfxFontDict;->mapEncodingNames([Ljava/lang/String;[Ljava/lang/String;[I)V

    .line 117
    iget v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphBoxHeight:F

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto/16 :goto_2

    .line 119
    .end local v11    # "encoding":[Ljava/lang/String;
    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    :cond_10
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    goto/16 :goto_2

    .line 122
    :cond_11
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->type:I

    move/from16 v27, v0

    const/16 v28, 0xb

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_19

    .line 123
    const/4 v12, 0x0

    .line 124
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    if-eqz v27, :cond_12

    .line 125
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v12

    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    check-cast v12, Lcom/cerience/reader/fofi/FoFiBase;

    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    if-nez v12, :cond_12

    .line 126
    new-instance v12, Lcom/cerience/reader/fofi/FoFiTrueType;

    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    invoke-direct {v12, v0}, Lcom/cerience/reader/fofi/FoFiTrueType;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 127
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    invoke-virtual {v12}, Lcom/cerience/reader/fofi/FoFiBase;->init()Z

    move-result v27

    if-nez v27, :cond_12

    .line 128
    const/4 v12, 0x0

    .line 133
    :cond_12
    if-eqz v12, :cond_13

    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    if-nez v27, :cond_14

    .line 134
    :cond_13
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    goto/16 :goto_2

    .line 137
    :cond_14
    iget v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->creationDate:I

    move/from16 v27, v0

    const v28, -0x5897a700

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_15

    .line 138
    const/16 v27, 0x1

    move/from16 v0, v27

    iput-boolean v0, v13, Lcom/cerience/reader/pdf/GfxFont;->bHintedFont:Z

    .line 140
    :cond_15
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 141
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPathLoaded:[Z

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    .line 142
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    array-length v0, v0

    move/from16 v18, v0

    .local v18, "nGlyphs":I
    move-object/from16 v27, v13

    .line 143
    check-cast v27, Lcom/cerience/reader/pdf/GfxCIDFont;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/GfxCIDFont;->getCIDToGID()[I

    move-result-object v4

    .local v4, "CIDToGID":[I
    move-object/from16 v27, v13

    .line 144
    check-cast v27, Lcom/cerience/reader/pdf/GfxCIDFont;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/GfxCIDFont;->getCIDToGIDLen()I

    move-result v5

    .line 145
    .local v5, "CIDToGIDLen":I
    const/16 v27, 0x100

    move/from16 v0, v18

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v28

    invoke-static/range {v27 .. v28}, Ljava/lang/Math;->max(II)I

    move-result v27

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 146
    if-lez v5, :cond_18

    .line 147
    const/16 v17, 0x0

    .local v17, "n":I
    :goto_7
    move/from16 v0, v17

    if-lt v0, v5, :cond_17

    .line 155
    :cond_16
    iput-object v12, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 156
    iget v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphBoxHeight:F

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto/16 :goto_2

    .line 148
    :cond_17
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    aget v28, v4, v17

    aput v28, v27, v17

    .line 147
    add-int/lit8 v17, v17, 0x1

    goto :goto_7

    .line 151
    .end local v17    # "n":I
    :cond_18
    const/16 v17, 0x0

    .restart local v17    # "n":I
    :goto_8
    move/from16 v0, v17

    move/from16 v1, v18

    if-ge v0, v1, :cond_16

    .line 152
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    aput v17, v27, v17

    .line 151
    add-int/lit8 v17, v17, 0x1

    goto :goto_8

    .line 158
    .end local v4    # "CIDToGID":[I
    .end local v5    # "CIDToGIDLen":I
    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    .end local v17    # "n":I
    .end local v18    # "nGlyphs":I
    :cond_19
    iget v0, v13, Lcom/cerience/reader/pdf/GfxFont;->type:I

    move/from16 v27, v0

    const/16 v28, 0x9

    move/from16 v0, v27

    move/from16 v1, v28

    if-ne v0, v1, :cond_1c

    .line 159
    const/4 v12, 0x0

    .line 160
    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    if-eqz v27, :cond_1a

    .line 161
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v27

    move-object/from16 v0, p1

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v12

    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    check-cast v12, Lcom/cerience/reader/fofi/FoFiBase;

    .restart local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    if-nez v12, :cond_1a

    .line 162
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v27, v0

    invoke-static/range {v27 .. v27}, Lcom/cerience/reader/fofi/FoFiBase;->readEmbFontFile(Lcom/cerience/reader/pdf/PDFStream;)[B

    move-result-object v8

    .line 163
    .local v8, "buf":[B
    if-eqz v8, :cond_1a

    .line 164
    array-length v0, v8

    move/from16 v27, v0

    move/from16 v0, v27

    invoke-static {v8, v0}, Lcom/cerience/reader/fofi/FoFiType1C;->make([BI)Lcom/cerience/reader/fofi/FoFiType1C;

    move-result-object v12

    .line 168
    .end local v8    # "buf":[B
    :cond_1a
    if-eqz v12, :cond_1b

    .line 169
    iput-object v12, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 170
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 171
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphPathLoaded:[Z

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    .line 172
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->charToGlyphTable:[I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    array-length v0, v0

    move/from16 v27, v0

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 173
    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->charToGlyphTable:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v29, v0

    const/16 v30, 0x0

    iget-object v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->charToGlyphTable:[I

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    array-length v0, v0

    move/from16 v31, v0

    invoke-static/range {v27 .. v31}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 174
    iget v0, v12, Lcom/cerience/reader/fofi/FoFiBase;->glyphBoxHeight:F

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto/16 :goto_2

    .line 176
    :cond_1b
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    goto/16 :goto_2

    .line 180
    .end local v12    # "ff":Lcom/cerience/reader/fofi/FoFiBase;
    :cond_1c
    const/16 v27, 0x4

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    goto/16 :goto_2

    .line 186
    :cond_1d
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    move-object/from16 v27, v0

    if-eqz v27, :cond_5

    move-object/from16 v27, v13

    .line 188
    check-cast v27, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getEncoding()[Ljava/lang/String;

    move-result-object v11

    .line 189
    .restart local v11    # "encoding":[Ljava/lang/String;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 190
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 191
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPathLoaded:[Z

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    .line 192
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphBoxHeight:F

    move/from16 v27, v0

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 194
    const/16 v27, 0x100

    move/from16 v0, v27

    new-array v0, v0, [I

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 195
    const/4 v9, 0x0

    .line 196
    .local v9, "charName":Ljava/lang/String;
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    move-object/from16 v26, v0

    check-cast v26, Lcom/cerience/reader/fofi/FoFiTrueType;

    .local v26, "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    move-object/from16 v27, v13

    .line 197
    check-cast v27, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual/range {v27 .. v27}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getHasDifferences()Z

    move-result v6

    .line 198
    .local v6, "bHasDifferences":Z
    const/4 v7, 0x1

    .line 199
    .local v7, "bUseBaseFont":Z
    const/16 v20, 0x0

    .local v20, "num":I
    :goto_9
    const/16 v27, 0x100

    move/from16 v0, v20

    move/from16 v1, v27

    if-lt v0, v1, :cond_1e

    .line 216
    if-eqz v7, :cond_23

    .line 217
    const/16 v27, 0x2

    move/from16 v0, v27

    invoke-virtual {v13, v0}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    goto/16 :goto_3

    .line 200
    :cond_1e
    aget-object v9, v11, v20

    if-eqz v9, :cond_1f

    .line 201
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    move-object/from16 v0, v26

    invoke-virtual {v0, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v28

    aput v28, v27, v20

    .line 202
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    aget v27, v27, v20

    if-nez v27, :cond_1f

    .line 204
    const-string v27, "mu"

    move-object/from16 v0, v27

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_20

    .line 205
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    const-string v28, "mu1"

    move-object/from16 v0, v26

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v28

    aput v28, v27, v20

    .line 199
    :cond_1f
    :goto_a
    add-int/lit8 v20, v20, 0x1

    goto :goto_9

    .line 206
    :cond_20
    const-string v27, "Omega"

    move-object/from16 v0, v27

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_21

    .line 207
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    const-string v28, "Ohm"

    move-object/from16 v0, v26

    move-object/from16 v1, v28

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v28

    aput v28, v27, v20

    goto :goto_a

    .line 208
    :cond_21
    const-string v27, ".notdef"

    move-object/from16 v0, v27

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_22

    .line 209
    iget-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    move-object/from16 v27, v0

    const/16 v28, 0x0

    aput v28, v27, v20

    goto :goto_a

    .line 210
    :cond_22
    if-eqz v6, :cond_1f

    .line 211
    const/4 v7, 0x0

    goto :goto_a

    .line 219
    :cond_23
    const/16 v27, 0x4

    move/from16 v0, v27

    invoke-virtual {v13, v0}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 220
    const/16 v27, 0x0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 221
    const/16 v27, 0x0

    move-object/from16 v0, v27

    iput-object v0, v13, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    goto/16 :goto_3

    .line 231
    .end local v6    # "bHasDifferences":Z
    .end local v7    # "bUseBaseFont":Z
    .end local v9    # "charName":Ljava/lang/String;
    .end local v11    # "encoding":[Ljava/lang/String;
    .end local v20    # "num":I
    .end local v26    # "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    :cond_24
    const/high16 v27, 0x3f800000    # 1.0f

    move/from16 v0, v27

    iput v0, v13, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto/16 :goto_4

    .line 239
    :cond_25
    const/16 v27, -0x1

    const-string v28, "font resource is not a dictionary"

    invoke-static/range {v27 .. v28}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_5
.end method

.method private mapEncodingNames([Ljava/lang/String;[Ljava/lang/String;[I)V
    .locals 10
    .param p1, "encoding"    # [Ljava/lang/String;
    .param p2, "glyphNameTable"    # [Ljava/lang/String;
    .param p3, "charToGlyphTable"    # [I

    .prologue
    .line 268
    array-length v6, p2

    .line 269
    .local v6, "nGlyphs":I
    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    .line 270
    .local v2, "glyphNameHash":Ljava/util/Hashtable;, "Ljava/util/Hashtable<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_0
    if-lt v3, v6, :cond_1

    .line 276
    const/4 v7, 0x0

    .line 277
    .local v7, "notdef":I
    const-string v9, ".notdef"

    invoke-virtual {v2, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    .line 278
    .local v8, "notdefInt":Ljava/lang/Integer;
    if-eqz v8, :cond_0

    .line 279
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 281
    :cond_0
    const/4 v4, 0x0

    .local v4, "k":I
    :goto_1
    const/16 v9, 0x100

    if-lt v4, v9, :cond_3

    .line 292
    return-void

    .line 271
    .end local v4    # "k":I
    .end local v7    # "notdef":I
    .end local v8    # "notdefInt":Ljava/lang/Integer;
    :cond_1
    aget-object v1, p2, v3

    .line 272
    .local v1, "glyphName":Ljava/lang/String;
    if-eqz v1, :cond_2

    .line 273
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 282
    .end local v1    # "glyphName":Ljava/lang/String;
    .restart local v4    # "k":I
    .restart local v7    # "notdef":I
    .restart local v8    # "notdefInt":Ljava/lang/Integer;
    :cond_3
    aget-object v0, p1, v4

    .line 283
    .local v0, "encodingName":Ljava/lang/String;
    if-eqz v0, :cond_4

    .line 284
    invoke-virtual {v2, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 285
    .local v5, "n":Ljava/lang/Integer;
    if-eqz v5, :cond_5

    .line 286
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aput v9, p3, v4

    .line 281
    .end local v5    # "n":Ljava/lang/Integer;
    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 288
    .restart local v5    # "n":Ljava/lang/Integer;
    :cond_5
    aput v7, p3, v4

    goto :goto_2
.end method


# virtual methods
.method lookup(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;
    .locals 1
    .param p1, "tag"    # Ljava/lang/String;

    .prologue
    .line 263
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFontDict;->tags:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxFont;

    return-object v0
.end method
