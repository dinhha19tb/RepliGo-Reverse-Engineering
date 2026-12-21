.class public Lcom/cerience/reader/render/TextObj;
.super Lcom/cerience/reader/render/RenderObj;
.source "TextObj.java"


# static fields
.field private static final CJK_MIN:C = '\u3040'

.field private static final TO_INITIALARRAYSIZE:I = 0x10


# instance fields
.field public arrayCapacity:I

.field public direction:C

.field public fontObj:Lcom/cerience/reader/render/FontObj;

.field public glyphArraySize:I

.field public glyphBuf:[C

.field public text:[C

.field public textArraySize:I

.field public wMode:C

.field public xyUserPts:[I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/XYRect;IZZIFIIIIIICLcom/cerience/reader/pdf/GfxFont;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 15
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "colorA"    # I
    .param p3, "bFilledA"    # Z
    .param p4, "bStrokedA"    # Z
    .param p5, "strokeColorA"    # I
    .param p6, "strokeWidthA"    # F
    .param p7, "fontSizeA"    # I
    .param p8, "AA"    # I
    .param p9, "BA"    # I
    .param p10, "CA"    # I
    .param p11, "DA"    # I
    .param p12, "rotationA"    # I
    .param p13, "directionA"    # C
    .param p14, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p15, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 50
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/cerience/reader/render/RenderObj;-><init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 39
    const/16 v1, 0x10

    new-array v1, v1, [C

    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    .line 40
    const/16 v1, 0x10

    new-array v1, v1, [C

    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    .line 41
    const/16 v1, 0x20

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 42
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    .line 43
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    .line 44
    const/16 v1, 0x10

    iput v1, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    .line 51
    move/from16 v0, p13

    iput-char v0, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    .line 52
    invoke-virtual/range {p14 .. p14}, Lcom/cerience/reader/pdf/GfxFont;->getWMode()I

    move-result v1

    int-to-char v1, v1

    iput-char v1, p0, Lcom/cerience/reader/render/TextObj;->wMode:C

    move/from16 v1, p7

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p8

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v10, p11

    move/from16 v11, p12

    move-object/from16 v12, p14

    .line 54
    invoke-static/range {v1 .. v12}, Lcom/cerience/reader/render/FontObj;->makeHashCode(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;)I

    move-result v14

    .line 55
    .local v14, "hashCode":I
    move-object/from16 v0, p15

    invoke-virtual {v0, v14}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCacheGet(I)Lcom/cerience/reader/render/FontObj;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 56
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    if-nez v1, :cond_0

    .line 57
    new-instance v1, Lcom/cerience/reader/render/FontObj;

    move/from16 v2, p7

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-object/from16 v13, p14

    invoke-direct/range {v1 .. v14}, Lcom/cerience/reader/render/FontObj;-><init>(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;I)V

    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 58
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v0, p15

    invoke-virtual {v0, v14, v1}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCachePut(ILcom/cerience/reader/render/FontObj;)V

    .line 60
    :cond_0
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V
    .locals 8
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "fontObjA"    # Lcom/cerience/reader/render/FontObj;

    .prologue
    const/4 v7, 0x0

    const/4 v3, 0x0

    const/16 v6, 0x10

    .line 63
    iget v2, p2, Lcom/cerience/reader/render/FontObj;->color:I

    move-object v0, p0

    move-object v1, p1

    move-object v4, v3

    move-object v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/render/RenderObj;-><init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 39
    new-array v0, v6, [C

    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    .line 40
    new-array v0, v6, [C

    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    .line 41
    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 42
    iput v7, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    .line 43
    iput v7, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    .line 44
    iput v6, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    .line 65
    iput-object p2, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 66
    return-void
.end method

.method private renderEmbeddedFont(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[IZZIIF)V
    .locals 27
    .param p1, "p"    # Landroid/graphics/Paint;
    .param p2, "c"    # Landroid/graphics/Canvas;
    .param p3, "renderComps"    # Lcom/cerience/reader/render/RenderComps;
    .param p4, "transform"    # [I
    .param p5, "bStroke"    # Z
    .param p6, "bFill"    # Z
    .param p7, "devFillColor"    # I
    .param p8, "devStrokeColor"    # I
    .param p9, "adjStrokeWidth"    # F

    .prologue
    .line 282
    const/4 v9, 0x0

    .line 283
    .local v9, "fontPixHeight":I
    const/16 v24, 0x3

    aget v24, p4, v24

    if-eqz v24, :cond_1

    .line 284
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move/from16 v24, v0

    const/16 v25, 0x3

    aget v25, p4, v25

    mul-int v24, v24, v25

    move/from16 v0, v24

    add-int/lit16 v0, v0, 0x1388

    move/from16 v24, v0

    move/from16 v0, v24

    div-int/lit16 v9, v0, 0x2710

    .line 288
    :goto_0
    const/16 v24, 0x1

    move/from16 v0, v24

    if-ge v9, v0, :cond_0

    .line 289
    if-gez v9, :cond_2

    neg-int v9, v9

    .line 292
    :cond_0
    :goto_1
    move-object/from16 v0, p3

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 293
    .local v7, "clipRectX":I
    move-object/from16 v0, p3

    iget-object v0, v0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v24, v0

    add-int v8, v7, v24

    .line 294
    .local v8, "clipRectXEnd":I
    mul-int/lit8 v5, v9, 0x3

    .line 296
    .local v5, "charClipWidth":I
    const/16 v16, 0x0

    .line 297
    .local v16, "j":I
    const/16 v18, 0x0

    .line 298
    .local v18, "matrix":Landroid/graphics/Matrix;
    const/16 v20, 0x0

    .line 299
    .local v20, "scaledPath":Landroid/graphics/Path;
    const/high16 v24, -0x1000000

    or-int v24, v24, p7

    move-object/from16 v0, p1

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 300
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/TextObj;->hasTransparency()Z

    move-result v3

    .line 301
    .local v3, "bHasTransparency":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v12, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    .line 302
    .local v12, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    iget-object v14, v12, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 303
    .local v14, "glyphPaths":[Landroid/graphics/Path;
    iget-object v6, v12, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 304
    .local v6, "charToGlyphTable":[I
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    move/from16 v24, v0

    move/from16 v0, v24

    if-lt v15, v0, :cond_3

    .line 372
    :goto_3
    return-void

    .line 286
    .end local v3    # "bHasTransparency":Z
    .end local v5    # "charClipWidth":I
    .end local v6    # "charToGlyphTable":[I
    .end local v7    # "clipRectX":I
    .end local v8    # "clipRectXEnd":I
    .end local v12    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v14    # "glyphPaths":[Landroid/graphics/Path;
    .end local v15    # "i":I
    .end local v16    # "j":I
    .end local v18    # "matrix":Landroid/graphics/Matrix;
    .end local v20    # "scaledPath":Landroid/graphics/Path;
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move/from16 v24, v0

    const/16 v25, 0x1

    aget v25, p4, v25

    mul-int v24, v24, v25

    move/from16 v0, v24

    add-int/lit16 v0, v0, 0x1388

    move/from16 v24, v0

    move/from16 v0, v24

    div-int/lit16 v9, v0, 0x2710

    goto :goto_0

    .line 290
    :cond_2
    const/4 v9, 0x1

    goto :goto_1

    .line 305
    .restart local v3    # "bHasTransparency":Z
    .restart local v5    # "charClipWidth":I
    .restart local v6    # "charToGlyphTable":[I
    .restart local v7    # "clipRectX":I
    .restart local v8    # "clipRectXEnd":I
    .restart local v12    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v14    # "glyphPaths":[Landroid/graphics/Path;
    .restart local v15    # "i":I
    .restart local v16    # "j":I
    .restart local v18    # "matrix":Landroid/graphics/Matrix;
    .restart local v20    # "scaledPath":Landroid/graphics/Path;
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    move-object/from16 v24, v0

    aget-char v4, v24, v15

    .line 306
    .local v4, "ch":C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v24, v0

    add-int/lit8 v17, v16, 0x1

    .end local v16    # "j":I
    .local v17, "j":I
    aget v24, v24, v16

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move/from16 v25, v0

    mul-int v24, v24, v25

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    move/from16 v25, v0

    div-int v24, v24, v25

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    move/from16 v25, v0

    add-int v22, v24, v25

    .line 307
    .local v22, "x":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v24, v0

    add-int/lit8 v16, v17, 0x1

    .end local v17    # "j":I
    .restart local v16    # "j":I
    aget v24, v24, v17

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move/from16 v25, v0

    mul-int v24, v24, v25

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    move/from16 v25, v0

    div-int v24, v24, v25

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    move/from16 v25, v0

    add-int v23, v24, v25

    .line 308
    .local v23, "y":I
    add-int v24, v22, v5

    move/from16 v0, v24

    if-le v0, v7, :cond_a

    sub-int v24, v22, v9

    move/from16 v0, v24

    if-ge v0, v8, :cond_a

    .line 309
    array-length v0, v6

    move/from16 v24, v0

    move/from16 v0, v24

    if-ge v4, v0, :cond_b

    .line 312
    aget v13, v6, v4

    .line 314
    .local v13, "glyphIndex":I
    iget-object v0, v12, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    move-object/from16 v25, v0

    monitor-enter v25

    .line 315
    :try_start_0
    iget-object v0, v12, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    move-object/from16 v24, v0

    aget-boolean v24, v24, v13

    if-nez v24, :cond_4

    .line 316
    invoke-virtual {v12, v13}, Lcom/cerience/reader/pdf/GfxFont;->loadGlyphPath(I)V

    .line 314
    :cond_4
    monitor-exit v25
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 319
    aget-object v19, v14, v13

    .line 320
    .local v19, "path":Landroid/graphics/Path;
    if-eqz v19, :cond_a

    .line 323
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v11, v0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    .line 324
    .local v11, "fontTransform":[I
    if-nez v18, :cond_5

    .line 325
    new-instance v18, Landroid/graphics/Matrix;

    .end local v18    # "matrix":Landroid/graphics/Matrix;
    invoke-direct/range {v18 .. v18}, Landroid/graphics/Matrix;-><init>()V

    .line 326
    .restart local v18    # "matrix":Landroid/graphics/Matrix;
    const/16 v24, 0x9

    move/from16 v0, v24

    new-array v0, v0, [F

    move-object/from16 v21, v0

    .line 327
    .local v21, "values":[F
    int-to-float v0, v9

    move/from16 v24, v0

    iget v0, v12, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    move/from16 v25, v0

    div-float v10, v24, v25

    .line 328
    .local v10, "fontScale":F
    const/16 v24, 0x0

    const/16 v25, 0x0

    aget v25, v11, v25

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    mul-float v25, v25, v10

    const/high16 v26, 0x42c80000    # 100.0f

    div-float v25, v25, v26

    aput v25, v21, v24

    .line 329
    const/16 v24, 0x3

    const/16 v25, 0x1

    aget v25, v11, v25

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v25, v0

    mul-float v25, v25, v10

    const/high16 v26, 0x42c80000    # 100.0f

    div-float v25, v25, v26

    aput v25, v21, v24

    .line 330
    const/16 v24, 0x1

    neg-float v0, v10

    move/from16 v25, v0

    const/16 v26, 0x2

    aget v26, v11, v26

    move/from16 v0, v26

    int-to-float v0, v0

    move/from16 v26, v0

    mul-float v25, v25, v26

    const/high16 v26, 0x42c80000    # 100.0f

    div-float v25, v25, v26

    aput v25, v21, v24

    .line 331
    const/16 v24, 0x4

    neg-float v0, v10

    move/from16 v25, v0

    const/16 v26, 0x3

    aget v26, v11, v26

    move/from16 v0, v26

    int-to-float v0, v0

    move/from16 v26, v0

    mul-float v25, v25, v26

    const/high16 v26, 0x42c80000    # 100.0f

    div-float v25, v25, v26

    aput v25, v21, v24

    .line 332
    const/16 v24, 0x8

    const/high16 v25, 0x3f800000    # 1.0f

    aput v25, v21, v24

    .line 333
    move-object/from16 v0, v18

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setValues([F)V

    .line 336
    .end local v10    # "fontScale":F
    .end local v21    # "values":[F
    :cond_5
    if-nez v20, :cond_6

    .line 337
    new-instance v20, Landroid/graphics/Path;

    .end local v20    # "scaledPath":Landroid/graphics/Path;
    invoke-direct/range {v20 .. v20}, Landroid/graphics/Path;-><init>()V

    .line 339
    .restart local v20    # "scaledPath":Landroid/graphics/Path;
    :cond_6
    move-object/from16 v0, v19

    move-object/from16 v1, v18

    move-object/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 342
    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v24, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v25, v0

    move-object/from16 v0, v20

    move/from16 v1, v24

    move/from16 v2, v25

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->offset(FF)V

    .line 345
    if-eqz p6, :cond_8

    .line 346
    if-eqz v3, :cond_7

    .line 347
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-char v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    move/from16 v24, v0

    move-object/from16 v0, p1

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 349
    :cond_7
    move-object/from16 v0, p2

    move-object/from16 v1, v20

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 351
    :cond_8
    if-eqz p5, :cond_a

    .line 352
    move-object/from16 v0, p1

    move/from16 v1, p9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 353
    const/high16 v24, -0x1000000

    or-int v24, v24, p8

    move-object/from16 v0, p1

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 354
    if-eqz v3, :cond_9

    .line 355
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-char v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    move/from16 v24, v0

    move-object/from16 v0, p1

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 357
    :cond_9
    sget-object v24, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 358
    move-object/from16 v0, p2

    move-object/from16 v1, v20

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 359
    sget-object v24, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 360
    const/high16 v24, -0x1000000

    or-int v24, v24, p7

    move-object/from16 v0, p1

    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 304
    .end local v11    # "fontTransform":[I
    .end local v13    # "glyphIndex":I
    .end local v19    # "path":Landroid/graphics/Path;
    :cond_a
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_2

    .line 314
    .restart local v13    # "glyphIndex":I
    :catchall_0
    move-exception v24

    :try_start_1
    monitor-exit v25
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v24

    .line 365
    .end local v13    # "glyphIndex":I
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    move-object/from16 v24, v0

    const/16 v25, 0x4

    invoke-virtual/range {v24 .. v25}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 367
    invoke-direct/range {p0 .. p9}, Lcom/cerience/reader/render/TextObj;->renderSystemFont(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[IZZIIF)V

    goto/16 :goto_3
.end method

.method private renderSystemFont(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[IZZIIF)V
    .locals 37
    .param p1, "p"    # Landroid/graphics/Paint;
    .param p2, "c"    # Landroid/graphics/Canvas;
    .param p3, "renderComps"    # Lcom/cerience/reader/render/RenderComps;
    .param p4, "transform"    # [I
    .param p5, "bStroke"    # Z
    .param p6, "bFill"    # Z
    .param p7, "devFillColor"    # I
    .param p8, "devStrokeColor"    # I
    .param p9, "adjStrokeWidth"    # F

    .prologue
    .line 380
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v0, v2, Lcom/cerience/reader/render/FontObj;->rotation:I

    move/from16 v30, v0

    .line 381
    .local v30, "rotation":I
    const/4 v6, 0x0

    .line 382
    .local v6, "fontPixHeight":I
    const/4 v2, 0x3

    aget v2, p4, v2

    if-eqz v2, :cond_c

    .line 383
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->fontSize:I

    const/4 v3, 0x3

    aget v3, p4, v3

    mul-int/2addr v2, v3

    add-int/lit16 v2, v2, 0x1388

    div-int/lit16 v6, v2, 0x2710

    .line 387
    :goto_0
    const/4 v2, 0x1

    if-ge v6, v2, :cond_0

    .line 388
    if-gez v6, :cond_d

    neg-int v6, v6

    .line 391
    :cond_0
    :goto_1
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 392
    int-to-float v2, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 394
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->style:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_e

    const/16 v21, 0x1

    .line 395
    .local v21, "bItalic":Z
    :goto_2
    if-eqz v21, :cond_1

    .line 396
    const/high16 v2, -0x41800000    # -0.25f

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSkewX(F)V

    .line 403
    :cond_1
    const v29, 0xffff

    .line 404
    .local v29, "minChar":C
    const/16 v27, 0x0

    .line 405
    .local v27, "maxChar":C
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_3
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    if-lt v10, v2, :cond_f

    .line 415
    const/16 v31, 0x0

    .line 416
    .local v31, "sysFontWidths":[F
    const/4 v7, 0x0

    .line 417
    .local v7, "gfxFontWidths":[F
    const/16 v28, 0xff

    .line 418
    .local v28, "maxScaledChar":C
    move/from16 v0, v29

    move/from16 v1, v28

    if-gt v0, v1, :cond_2

    .line 419
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    new-array v0, v2, [F

    move-object/from16 v31, v0

    .line 420
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    new-array v7, v2, [F

    .line 421
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    const/4 v3, 0x0

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Paint;->getTextWidths([CII[F)I

    .line 422
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/pdf/GfxFont;->getGlyphWidths([CIII[F)V

    .line 428
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    instance-of v2, v2, Lcom/cerience/reader/pdf/Gfx8BitFont;

    if-nez v2, :cond_3

    const/16 v2, 0x100

    move/from16 v0, v27

    if-ge v0, v2, :cond_4

    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxFont;->isSymbolic()Z

    move-result v2

    if-nez v2, :cond_4

    .line 429
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxFont;->isSerif()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 430
    sget-object v2, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 434
    :cond_4
    const/4 v15, 0x0

    .line 435
    .local v15, "textPath":Landroid/graphics/Path;
    const/16 v22, 0x0

    .line 436
    .local v22, "charPath":[C
    if-eqz v30, :cond_5

    .line 437
    new-instance v15, Landroid/graphics/Path;

    .end local v15    # "textPath":Landroid/graphics/Path;
    invoke-direct {v15}, Landroid/graphics/Path;-><init>()V

    .line 438
    .restart local v15    # "textPath":Landroid/graphics/Path;
    const/4 v2, 0x1

    new-array v0, v2, [C

    move-object/from16 v22, v0

    .line 440
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/TextObj;->hasTransparency()Z

    move-result v20

    .line 441
    .local v20, "bHasTransparency":Z
    if-eqz p5, :cond_12

    move/from16 v0, p7

    move/from16 v1, p8

    if-ne v0, v1, :cond_12

    const/16 v19, 0x1

    .line 442
    .local v19, "bFillAndStrokeTogether":Z
    :goto_4
    if-eqz v19, :cond_6

    if-eqz v20, :cond_6

    .line 443
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v2, v2, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v3, v3, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    if-eq v2, v3, :cond_6

    .line 444
    const/16 v19, 0x0

    .line 447
    :cond_6
    if-eqz p6, :cond_8

    .line 448
    const/high16 v2, -0x1000000

    or-int v2, v2, p7

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 449
    if-eqz v20, :cond_7

    .line 450
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v2, v2, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 452
    :cond_7
    if-eqz v19, :cond_13

    .line 454
    move-object/from16 v0, p1

    move/from16 v1, p9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 455
    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 460
    :goto_5
    const/16 v25, 0x0

    .line 461
    .local v25, "j":I
    const/4 v10, 0x0

    :goto_6
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    if-lt v10, v2, :cond_14

    .line 501
    .end local v25    # "j":I
    :cond_8
    if-eqz p5, :cond_a

    if-nez v19, :cond_a

    .line 503
    move-object/from16 v0, p1

    move/from16 v1, p9

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 504
    const/high16 v2, -0x1000000

    or-int v2, v2, p8

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 505
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/TextObj;->hasTransparency()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 506
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v2, v2, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 508
    :cond_9
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 509
    const/16 v25, 0x0

    .line 510
    .restart local v25    # "j":I
    const/4 v10, 0x0

    :goto_7
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    if-lt v10, v2, :cond_1c

    .line 548
    .end local v25    # "j":I
    :cond_a
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 549
    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextScaleX(F)V

    .line 550
    if-eqz v21, :cond_b

    .line 554
    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSkewX(F)V

    .line 556
    :cond_b
    return-void

    .line 385
    .end local v7    # "gfxFontWidths":[F
    .end local v10    # "i":I
    .end local v15    # "textPath":Landroid/graphics/Path;
    .end local v19    # "bFillAndStrokeTogether":Z
    .end local v20    # "bHasTransparency":Z
    .end local v21    # "bItalic":Z
    .end local v22    # "charPath":[C
    .end local v27    # "maxChar":C
    .end local v28    # "maxScaledChar":C
    .end local v29    # "minChar":C
    .end local v31    # "sysFontWidths":[F
    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->fontSize:I

    const/4 v3, 0x1

    aget v3, p4, v3

    mul-int/2addr v2, v3

    add-int/lit16 v2, v2, 0x1388

    div-int/lit16 v6, v2, 0x2710

    goto/16 :goto_0

    .line 389
    :cond_d
    const/4 v6, 0x1

    goto/16 :goto_1

    .line 394
    :cond_e
    const/16 v21, 0x0

    goto/16 :goto_2

    .line 406
    .restart local v10    # "i":I
    .restart local v21    # "bItalic":Z
    .restart local v27    # "maxChar":C
    .restart local v29    # "minChar":C
    :cond_f
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    move/from16 v0, v29

    if-ge v2, v0, :cond_10

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    const/16 v3, 0x20

    if-le v2, v3, :cond_10

    .line 407
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v29, v2, v10

    .line 409
    :cond_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    move/from16 v0, v27

    if-le v2, v0, :cond_11

    .line 410
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v27, v2, v10

    .line 405
    :cond_11
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    .line 441
    .restart local v7    # "gfxFontWidths":[F
    .restart local v15    # "textPath":Landroid/graphics/Path;
    .restart local v20    # "bHasTransparency":Z
    .restart local v22    # "charPath":[C
    .restart local v28    # "maxScaledChar":C
    .restart local v31    # "sysFontWidths":[F
    :cond_12
    const/16 v19, 0x0

    goto/16 :goto_4

    .line 458
    .restart local v19    # "bFillAndStrokeTogether":Z
    :cond_13
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto/16 :goto_5

    .line 462
    .restart local v25    # "j":I
    :cond_14
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v26, v25, 0x1

    .end local v25    # "j":I
    .local v26, "j":I
    aget v2, v2, v25

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    mul-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    div-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    add-int v33, v2, v3

    .line 463
    .local v33, "x":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v25, v26, 0x1

    .end local v26    # "j":I
    .restart local v25    # "j":I
    aget v2, v2, v26

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    mul-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    div-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    add-int v35, v2, v3

    .line 465
    .local v35, "y":I
    const/high16 v32, 0x3f800000    # 1.0f

    .line 466
    .local v32, "textScale":F
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    const/16 v3, 0x20

    if-le v2, v3, :cond_16

    .line 467
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    move/from16 v0, v28

    if-gt v2, v0, :cond_15

    .line 468
    aget v2, v7, v10

    aget v3, v31, v10

    sub-float v24, v2, v3

    .line 469
    .local v24, "diff":F
    move/from16 v0, v24

    float-to-double v2, v0

    const-wide/high16 v4, -0x4020000000000000L    # -0.5

    cmpg-double v2, v2, v4

    if-gez v2, :cond_17

    .line 470
    aget v2, v7, v10

    aget v3, v31, v10

    div-float v32, v2, v3

    .line 484
    .end local v24    # "diff":F
    :cond_15
    :goto_8
    move-object/from16 v0, p1

    move/from16 v1, v32

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextScaleX(F)V

    .line 485
    if-nez v30, :cond_1b

    .line 486
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    const/4 v11, 0x1

    move/from16 v0, v33

    int-to-float v12, v0

    move/from16 v0, v35

    int-to-float v13, v0

    move-object/from16 v8, p2

    move-object/from16 v14, p1

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 461
    :cond_16
    :goto_9
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_6

    .line 471
    .restart local v24    # "diff":F
    :cond_17
    const/high16 v2, 0x40000000    # 2.0f

    cmpl-float v2, v24, v2

    if-ltz v2, :cond_15

    .line 472
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v24, v2

    float-to-int v0, v2

    move/from16 v23, v0

    .line 473
    .local v23, "delta":I
    if-nez v30, :cond_18

    .line 474
    add-int v33, v33, v23

    .line 475
    goto :goto_8

    :cond_18
    const/16 v2, 0x5a

    move/from16 v0, v30

    if-ne v0, v2, :cond_19

    .line 476
    add-int v35, v35, v23

    .line 477
    goto :goto_8

    :cond_19
    const/16 v2, 0xb4

    move/from16 v0, v30

    if-ne v0, v2, :cond_1a

    .line 478
    sub-int v33, v33, v23

    .line 479
    goto :goto_8

    :cond_1a
    const/16 v2, 0x10e

    move/from16 v0, v30

    if-ne v0, v2, :cond_15

    .line 480
    sub-int v35, v35, v23

    goto :goto_8

    .line 489
    .end local v23    # "delta":I
    .end local v24    # "diff":F
    :cond_1b
    invoke-virtual {v15}, Landroid/graphics/Path;->rewind()V

    .line 490
    move/from16 v0, v33

    int-to-float v2, v0

    move/from16 v0, v35

    int-to-float v3, v0

    invoke-virtual {v15, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 491
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    mul-int/lit8 v2, v2, 0x64

    add-int v34, v33, v2

    .line 492
    .local v34, "x2":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-int/lit8 v2, v2, 0x64

    add-int v36, v35, v2

    .line 493
    .local v36, "y2":I
    move/from16 v0, v34

    int-to-float v2, v0

    move/from16 v0, v36

    int-to-float v3, v0

    invoke-virtual {v15, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 494
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v3, v3, v10

    aput-char v3, v22, v2

    .line 495
    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v11, p2

    move-object/from16 v12, v22

    move-object/from16 v18, p1

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Canvas;->drawTextOnPath([CIILandroid/graphics/Path;FFLandroid/graphics/Paint;)V

    goto :goto_9

    .line 511
    .end local v32    # "textScale":F
    .end local v33    # "x":I
    .end local v34    # "x2":I
    .end local v35    # "y":I
    .end local v36    # "y2":I
    :cond_1c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v26, v25, 0x1

    .end local v25    # "j":I
    .restart local v26    # "j":I
    aget v2, v2, v25

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    mul-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    div-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    add-int v33, v2, v3

    .line 512
    .restart local v33    # "x":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v25, v26, 0x1

    .end local v26    # "j":I
    .restart local v25    # "j":I
    aget v2, v2, v26

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    mul-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    div-int/2addr v2, v3

    move-object/from16 v0, p3

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    add-int v35, v2, v3

    .line 514
    .restart local v35    # "y":I
    const/high16 v32, 0x3f800000    # 1.0f

    .line 515
    .restart local v32    # "textScale":F
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    move/from16 v0, v28

    if-gt v2, v0, :cond_1d

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v2, v2, v10

    const/16 v3, 0x20

    if-le v2, v3, :cond_1d

    .line 516
    aget v2, v7, v10

    aget v3, v31, v10

    sub-float v24, v2, v3

    .line 517
    .restart local v24    # "diff":F
    move/from16 v0, v24

    float-to-double v2, v0

    const-wide/high16 v4, -0x4020000000000000L    # -0.5

    cmpg-double v2, v2, v4

    if-gez v2, :cond_1e

    .line 518
    aget v2, v7, v10

    aget v3, v31, v10

    div-float v32, v2, v3

    .line 532
    .end local v24    # "diff":F
    :cond_1d
    :goto_a
    move-object/from16 v0, p1

    move/from16 v1, v32

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextScaleX(F)V

    .line 533
    if-nez v30, :cond_22

    .line 534
    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    const/4 v11, 0x1

    move/from16 v0, v33

    int-to-float v12, v0

    move/from16 v0, v35

    int-to-float v13, v0

    move-object/from16 v8, p2

    move-object/from16 v14, p1

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 510
    :goto_b
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_7

    .line 519
    .restart local v24    # "diff":F
    :cond_1e
    const/high16 v2, 0x40000000    # 2.0f

    cmpl-float v2, v24, v2

    if-ltz v2, :cond_1d

    .line 520
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v24, v2

    float-to-int v0, v2

    move/from16 v23, v0

    .line 521
    .restart local v23    # "delta":I
    if-nez v30, :cond_1f

    .line 522
    add-int v33, v33, v23

    .line 523
    goto :goto_a

    :cond_1f
    const/16 v2, 0x5a

    move/from16 v0, v30

    if-ne v0, v2, :cond_20

    .line 524
    add-int v35, v35, v23

    .line 525
    goto :goto_a

    :cond_20
    const/16 v2, 0xb4

    move/from16 v0, v30

    if-ne v0, v2, :cond_21

    .line 526
    sub-int v33, v33, v23

    .line 527
    goto :goto_a

    :cond_21
    const/16 v2, 0x10e

    move/from16 v0, v30

    if-ne v0, v2, :cond_1d

    .line 528
    sub-int v35, v35, v23

    goto :goto_a

    .line 537
    .end local v23    # "delta":I
    .end local v24    # "diff":F
    :cond_22
    invoke-virtual {v15}, Landroid/graphics/Path;->rewind()V

    .line 538
    move/from16 v0, v33

    int-to-float v2, v0

    move/from16 v0, v35

    int-to-float v3, v0

    invoke-virtual {v15, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 539
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    mul-int/lit8 v2, v2, 0x64

    add-int v34, v33, v2

    .line 540
    .restart local v34    # "x2":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-int/lit8 v2, v2, 0x64

    add-int v36, v35, v2

    .line 541
    .restart local v36    # "y2":I
    move/from16 v0, v34

    int-to-float v2, v0

    move/from16 v0, v36

    int-to-float v3, v0

    invoke-virtual {v15, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 542
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v3, v3, v10

    aput-char v3, v22, v2

    .line 543
    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v11, p2

    move-object/from16 v12, v22

    move-object/from16 v18, p1

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Canvas;->drawTextOnPath([CIILandroid/graphics/Path;FFLandroid/graphics/Paint;)V

    goto :goto_b
.end method

.method private renderType3Font(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[II)V
    .locals 30
    .param p1, "p"    # Landroid/graphics/Paint;
    .param p2, "c"    # Landroid/graphics/Canvas;
    .param p3, "renderComps"    # Lcom/cerience/reader/render/RenderComps;
    .param p4, "transform"    # [I
    .param p5, "devFillColor"    # I

    .prologue
    .line 560
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v12, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    check-cast v12, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .line 561
    .local v12, "gfxFont":Lcom/cerience/reader/pdf/Gfx8BitFont;
    iget-object v0, v12, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    move-object/from16 v26, v0

    monitor-enter v26

    .line 565
    const/4 v9, 0x0

    .line 566
    .local v9, "fontPixHeight":I
    const/16 v25, 0x3

    :try_start_0
    aget v25, p4, v25

    if-eqz v25, :cond_2

    .line 567
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move/from16 v25, v0

    const/16 v27, 0x3

    aget v27, p4, v27

    mul-int v25, v25, v27

    move/from16 v0, v25

    add-int/lit16 v0, v0, 0x1388

    move/from16 v25, v0

    move/from16 v0, v25

    div-int/lit16 v9, v0, 0x2710

    .line 571
    :goto_0
    const/16 v25, 0x1

    move/from16 v0, v25

    if-ge v9, v0, :cond_0

    .line 572
    if-gez v9, :cond_3

    neg-int v9, v9

    .line 576
    :cond_0
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    move-object/from16 v25, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    move/from16 v27, v0

    move-object/from16 v0, v25

    move/from16 v1, v27

    move/from16 v2, p5

    invoke-virtual {v12, v0, v1, v2}, Lcom/cerience/reader/pdf/Gfx8BitFont;->makeType3Bitmaps([CII)V

    .line 578
    const/4 v15, 0x0

    .line 579
    .local v15, "j":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-object v11, v0, Lcom/cerience/reader/render/FontObj;->baseTransform:[I

    .line 580
    .local v11, "fontTransform":[I
    new-instance v17, Landroid/graphics/Matrix;

    invoke-direct/range {v17 .. v17}, Landroid/graphics/Matrix;-><init>()V

    .line 581
    .local v17, "matrix":Landroid/graphics/Matrix;
    const/16 v25, 0x9

    move/from16 v0, v25

    new-array v0, v0, [F

    move-object/from16 v22, v0

    .line 582
    .local v22, "values":[F
    int-to-float v0, v9

    move/from16 v25, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget-object v0, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    move-object/from16 v27, v0

    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    move/from16 v27, v0

    div-float v10, v25, v27

    .line 583
    .local v10, "fontScale":F
    const/16 v25, 0x0

    const/16 v27, 0x0

    aget v27, v11, v27

    move/from16 v0, v27

    int-to-float v0, v0

    move/from16 v27, v0

    mul-float v27, v27, v10

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v27, v27, v28

    aput v27, v22, v25

    .line 584
    const/16 v25, 0x3

    const/16 v27, 0x1

    aget v27, v11, v27

    move/from16 v0, v27

    int-to-float v0, v0

    move/from16 v27, v0

    mul-float v27, v27, v10

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v27, v27, v28

    aput v27, v22, v25

    .line 585
    const/16 v25, 0x1

    neg-float v0, v10

    move/from16 v27, v0

    const/16 v28, 0x2

    aget v28, v11, v28

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    mul-float v27, v27, v28

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v27, v27, v28

    aput v27, v22, v25

    .line 586
    const/16 v25, 0x4

    neg-float v0, v10

    move/from16 v27, v0

    const/16 v28, 0x3

    aget v28, v11, v28

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    mul-float v27, v27, v28

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v27, v27, v28

    aput v27, v22, v25

    .line 587
    const/16 v25, 0x8

    const/high16 v27, 0x3f800000    # 1.0f

    aput v27, v22, v25

    .line 588
    const/16 v25, 0x1

    move-object/from16 v0, p1

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 589
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/TextObj;->hasTransparency()Z

    move-result v25

    if-eqz v25, :cond_1

    .line 590
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget-char v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    move/from16 v25, v0

    move-object/from16 v0, p1

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 592
    :cond_1
    const/4 v13, 0x0

    .local v13, "i":I
    move/from16 v16, v15

    .end local v15    # "j":I
    .local v16, "j":I
    :goto_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    move/from16 v25, v0

    move/from16 v0, v25

    if-lt v13, v0, :cond_4

    .line 561
    monitor-exit v26

    .line 646
    return-void

    .line 569
    .end local v10    # "fontScale":F
    .end local v11    # "fontTransform":[I
    .end local v13    # "i":I
    .end local v16    # "j":I
    .end local v17    # "matrix":Landroid/graphics/Matrix;
    .end local v22    # "values":[F
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move/from16 v25, v0

    const/16 v27, 0x1

    aget v27, p4, v27

    mul-int v25, v25, v27

    move/from16 v0, v25

    add-int/lit16 v0, v0, 0x1388

    move/from16 v25, v0

    move/from16 v0, v25

    div-int/lit16 v9, v0, 0x2710

    goto/16 :goto_0

    .line 573
    :cond_3
    const/4 v9, 0x1

    goto/16 :goto_1

    .line 593
    .restart local v10    # "fontScale":F
    .restart local v11    # "fontTransform":[I
    .restart local v13    # "i":I
    .restart local v16    # "j":I
    .restart local v17    # "matrix":Landroid/graphics/Matrix;
    .restart local v22    # "values":[F
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    move-object/from16 v25, v0

    aget-char v7, v25, v13

    .line 594
    .local v7, "ch":C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v25, v0

    add-int/lit8 v15, v16, 0x1

    .end local v16    # "j":I
    .restart local v15    # "j":I
    aget v25, v25, v16

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move/from16 v27, v0

    mul-int v25, v25, v27

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    move/from16 v27, v0

    div-int v25, v25, v27

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    move/from16 v27, v0

    add-int v23, v25, v27

    .line 595
    .local v23, "x":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v25, v0

    add-int/lit8 v16, v15, 0x1

    .end local v15    # "j":I
    .restart local v16    # "j":I
    aget v25, v25, v15

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    move/from16 v27, v0

    mul-int v25, v25, v27

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    move/from16 v27, v0

    div-int v25, v25, v27

    move-object/from16 v0, p3

    iget v0, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    move/from16 v27, v0

    add-int v24, v25, v27

    .line 596
    .local v24, "y":I
    const/16 v25, 0x100

    move/from16 v0, v25

    if-ge v7, v0, :cond_6

    .line 597
    iget-object v0, v12, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcType:[I

    move-object/from16 v25, v0

    aget v25, v25, v7

    const/16 v27, 0x2

    move/from16 v0, v25

    move/from16 v1, v27

    if-ne v0, v1, :cond_6

    .line 598
    iget-object v0, v12, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    move-object/from16 v25, v0

    aget-object v25, v25, v7

    move-object/from16 v0, v25

    iget-object v0, v0, Lcom/cerience/reader/render/GlyphObj;->renderObjs:Ljava/util/Vector;

    move-object/from16 v20, v0

    .line 599
    .local v20, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v8

    .local v8, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_5
    :goto_3
    invoke-interface {v8}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v25

    if-nez v25, :cond_7

    .line 592
    .end local v8    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_6
    add-int/lit8 v13, v13, 0x1

    goto/16 :goto_2

    .line 600
    .restart local v8    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_7
    invoke-interface {v8}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/render/RenderObj;

    .line 601
    .local v19, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v19

    instance-of v0, v0, Lcom/cerience/reader/render/ImageObj;

    move/from16 v25, v0

    if-eqz v25, :cond_8

    .line 603
    move-object/from16 v0, v19

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object v14, v0

    .line 604
    .local v14, "imageObj":Lcom/cerience/reader/render/ImageObj;
    iget v0, v14, Lcom/cerience/reader/render/ImageObj;->color:I

    move/from16 v25, v0

    const/high16 v27, -0x1000000

    or-int v25, v25, v27

    move-object/from16 v0, p1

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 605
    iget-object v0, v14, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 606
    .local v6, "bm":Landroid/graphics/Bitmap;
    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setValues([F)V

    .line 607
    iget-object v0, v14, Lcom/cerience/reader/render/ImageObj;->transform:[F

    move-object/from16 v25, v0

    const/16 v27, 0x0

    aget v25, v25, v27

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v27

    move/from16 v0, v27

    int-to-float v0, v0

    move/from16 v27, v0

    div-float v25, v25, v27

    const/high16 v27, 0x42c80000    # 100.0f

    div-float v25, v25, v27

    iget-object v0, v14, Lcom/cerience/reader/render/ImageObj;->transform:[F

    move-object/from16 v27, v0

    const/16 v28, 0x3

    aget v27, v27, v28

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v28

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    div-float v27, v27, v28

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v27, v27, v28

    move-object/from16 v0, v17

    move/from16 v1, v25

    move/from16 v2, v27

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 608
    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v25, v0

    iget v0, v14, Lcom/cerience/reader/render/ImageObj;->ulx:F

    move/from16 v27, v0

    mul-float v27, v27, v10

    const/16 v28, 0x0

    aget v28, v11, v28

    move/from16 v0, v28

    int-to-float v0, v0

    move/from16 v28, v0

    mul-float v27, v27, v28

    const/high16 v28, 0x42c80000    # 100.0f

    div-float v27, v27, v28

    add-float v25, v25, v27

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v27, v0

    iget v0, v14, Lcom/cerience/reader/render/ImageObj;->uly:F

    move/from16 v28, v0

    mul-float v28, v28, v10

    const/16 v29, 0x3

    aget v29, v11, v29

    move/from16 v0, v29

    int-to-float v0, v0

    move/from16 v29, v0

    mul-float v28, v28, v29

    const/high16 v29, 0x42c80000    # 100.0f

    div-float v28, v28, v29

    sub-float v27, v27, v28

    move-object/from16 v0, v17

    move/from16 v1, v25

    move/from16 v2, v27

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 609
    move-object/from16 v0, p2

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    invoke-virtual {v0, v6, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 561
    .end local v6    # "bm":Landroid/graphics/Bitmap;
    .end local v7    # "ch":C
    .end local v8    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v10    # "fontScale":F
    .end local v11    # "fontTransform":[I
    .end local v13    # "i":I
    .end local v14    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v16    # "j":I
    .end local v17    # "matrix":Landroid/graphics/Matrix;
    .end local v19    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v22    # "values":[F
    .end local v23    # "x":I
    .end local v24    # "y":I
    :catchall_0
    move-exception v25

    monitor-exit v26
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v25

    .line 610
    .restart local v7    # "ch":C
    .restart local v8    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v10    # "fontScale":F
    .restart local v11    # "fontTransform":[I
    .restart local v13    # "i":I
    .restart local v16    # "j":I
    .restart local v17    # "matrix":Landroid/graphics/Matrix;
    .restart local v19    # "ro":Lcom/cerience/reader/render/RenderObj;
    .restart local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v22    # "values":[F
    .restart local v23    # "x":I
    .restart local v24    # "y":I
    :cond_8
    :try_start_1
    move-object/from16 v0, v19

    instance-of v0, v0, Lcom/cerience/reader/render/PathObj;

    move/from16 v25, v0

    if-eqz v25, :cond_5

    .line 611
    move-object/from16 v0, v19

    check-cast v0, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v18, v0

    .line 612
    .local v18, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/render/PathObj;->userPath:Landroid/graphics/Path;

    move-object/from16 v25, v0

    if-eqz v25, :cond_5

    .line 613
    move-object/from16 v0, v18

    iget-short v0, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    move/from16 v25, v0

    and-int/lit8 v25, v25, 0x1

    if-eqz v25, :cond_9

    const/4 v4, 0x1

    .line 614
    .local v4, "bFill":Z
    :goto_4
    move-object/from16 v0, v18

    iget-short v0, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    move/from16 v25, v0

    and-int/lit8 v25, v25, 0x2

    if-eqz v25, :cond_a

    const/4 v5, 0x1

    .line 615
    .local v5, "bStroke":Z
    :goto_5
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/PathObj;->color:I

    move/from16 v25, v0

    const/high16 v27, -0x1000000

    or-int v25, v25, v27

    move-object/from16 v0, p1

    move/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 617
    if-nez v5, :cond_b

    .line 618
    sget-object v25, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 633
    :goto_6
    move-object/from16 v0, v17

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->setValues([F)V

    .line 635
    new-instance v21, Landroid/graphics/Path;

    invoke-direct/range {v21 .. v21}, Landroid/graphics/Path;-><init>()V

    .line 636
    .local v21, "scaledPath":Landroid/graphics/Path;
    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/render/PathObj;->userPath:Landroid/graphics/Path;

    move-object/from16 v25, v0

    move-object/from16 v0, v25

    move-object/from16 v1, v17

    move-object/from16 v2, v21

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 637
    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v25, v0

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v27, v0

    move-object/from16 v0, v21

    move/from16 v1, v25

    move/from16 v2, v27

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->offset(FF)V

    .line 638
    move-object/from16 v0, p2

    move-object/from16 v1, v21

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 613
    .end local v4    # "bFill":Z
    .end local v5    # "bStroke":Z
    .end local v21    # "scaledPath":Landroid/graphics/Path;
    :cond_9
    const/4 v4, 0x0

    goto :goto_4

    .line 614
    .restart local v4    # "bFill":Z
    :cond_a
    const/4 v5, 0x0

    goto :goto_5

    .line 621
    .restart local v5    # "bStroke":Z
    :cond_b
    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/PathObj;->userLineWidth:F

    move/from16 v25, v0

    mul-float v3, v25, v10

    .line 622
    .local v3, "adjStrokeWidth":F
    const/high16 v25, 0x3f800000    # 1.0f

    cmpg-float v25, v3, v25

    if-gez v25, :cond_c

    .line 623
    const/high16 v3, 0x3f800000    # 1.0f

    .line 625
    :cond_c
    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 626
    if-nez v4, :cond_d

    .line 627
    sget-object v25, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_6

    .line 629
    :cond_d
    sget-object v25, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p1

    move-object/from16 v1, v25

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6
.end method


# virtual methods
.method public addTextCharOnly(C)V
    .locals 5
    .param p1, "ch"    # C

    const/4 v4, 0x0
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I
    iget v2, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I
    if-ne v1, v2, :cond_text_only_append

    # Grow all three parallel buffers together, while preserving their
    # independent text/glyph lengths.
    mul-int/lit8 v2, v2, 0x2
    iput v2, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I
    new-array v0, v2, [C
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->text:[C
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I
    invoke-static {v3, v4, v0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    new-array v0, v2, [C
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I
    invoke-static {v3, v4, v0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    mul-int/lit8 v2, v2, 0x2
    new-array v0, v2, [I
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I
    mul-int/lit8 v1, v1, 0x2
    invoke-static {v3, v4, v0, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    :cond_text_only_append
    iget-object v0, p0, Lcom/cerience/reader/render/TextObj;->text:[C
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I
    add-int/lit8 v2, v1, 0x1
    iput v2, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I
    aput-char p1, v0, v1
    return-void
.end method

.method public addChar(CCII)V
    .locals 6
    .param p1, "ch"    # C
    .param p2, "glyph"    # C
    .param p3, "x"    # I
    .param p4, "y"    # I

    .prologue
    const/4 v5, 0x0

    # 0xffff is reserved for synthetic punctuation: keep its Unicode text,
    # but do not send an embedded-PDF glyph to the renderer. A system-font
    # vector outline is emitted by TableReflowBuilder instead.
    const/16 v0, 0xffff
    if-ne p2, v0, :cond_add_char_normal
    invoke-virtual {p0, p1}, Lcom/cerience/reader/render/TextObj;->addTextCharOnly(C)V
    return-void
    :cond_add_char_normal

    .line 79
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    mul-int/lit8 v2, v3, 0x2

    .line 80
    .local v2, "xySize":I
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    if-eq v3, v4, :cond_0

    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    if-ne v3, v4, :cond_1

    .line 81
    :cond_0
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    mul-int/lit8 v3, v3, 0x2

    iput v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    .line 82
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    new-array v0, v3, [C

    .line 83
    .local v0, "newCharArray":[C
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    invoke-static {v3, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 84
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    .line 85
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    new-array v0, v3, [C

    .line 86
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    invoke-static {v3, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 87
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    .line 88
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    mul-int/lit8 v3, v3, 0x2

    new-array v1, v3, [I

    .line 89
    .local v1, "newIntArray":[I
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    invoke-static {v3, v5, v1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 90
    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 92
    .end local v0    # "newCharArray":[C
    .end local v1    # "newIntArray":[I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    aput-char p1, v3, v4

    .line 93
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    aput-char p2, v3, v4

    .line 94
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aput p3, v3, v2

    .line 95
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v4, v2, 0x1

    aput p4, v3, v4

    .line 96
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    .line 97
    return-void
.end method

.method public addStringFast([C[C[II)V
    .locals 6
    .param p1, "chars"    # [C
    .param p2, "glyphs"    # [C
    .param p3, "xyPts"    # [I
    .param p4, "numChars"    # I

    .prologue
    const/4 v5, 0x0

    .line 103
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    mul-int/lit8 v2, v3, 0x2

    .line 104
    .local v2, "xySize":I
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    add-int/2addr v3, p4

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    if-gt v3, v4, :cond_0

    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    add-int/2addr v3, p4

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    if-le v3, v4, :cond_1

    .line 105
    :cond_0
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    if-lt v3, v4, :cond_2

    .line 106
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    add-int/2addr v3, p4

    iput v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    .line 110
    :goto_0
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    new-array v0, v3, [C

    .line 111
    .local v0, "newArray":[C
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    invoke-static {v3, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 112
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    .line 113
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    new-array v0, v3, [C

    .line 114
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    invoke-static {v3, v5, v0, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 115
    iput-object v0, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    .line 116
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    mul-int/lit8 v3, v3, 0x2

    new-array v1, v3, [I

    .line 117
    .local v1, "newIntArray":[I
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    invoke-static {v3, v5, v1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 118
    iput-object v1, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 120
    .end local v0    # "newArray":[C
    .end local v1    # "newIntArray":[I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    invoke-static {p1, v5, v3, v4, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 121
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    add-int/2addr v3, p4

    iput v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    .line 122
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    iget v4, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    invoke-static {p2, v5, v3, v4, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 123
    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    mul-int/lit8 v4, p4, 0x2

    invoke-static {p3, v5, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 124
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    add-int/2addr v3, p4

    iput v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    .line 125
    return-void

    .line 108
    :cond_2
    iget v3, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    add-int/2addr v3, p4

    iput v3, p0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    goto :goto_0
.end method

.method public finish(II)V
    .locals 6
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const/16 v5, 0xb4

    const/4 v4, 0x0

    .line 131
    iget-char v2, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    if-ne v2, v5, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    iget v3, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    add-int/lit8 v3, v3, -0x1

    mul-int/lit8 v3, v3, 0x2

    aget v2, v2, v3

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v3, v3, v4

    if-le v2, v3, :cond_0

    .line 132
    iput-char v4, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    .line 134
    :cond_0
    iget-char v2, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    if-nez v2, :cond_3

    .line 138
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    if-gt p1, v2, :cond_2

    .line 139
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    iget-object v4, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v4, v4, Lcom/cerience/reader/render/FontObj;->fontSize:I

    add-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 143
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    if-nez v2, :cond_1

    .line 145
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->fontSize:I

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 181
    :cond_1
    :goto_1
    return-void

    .line 141
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, p1, v3

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_0

    .line 147
    :cond_3
    iget-char v2, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    const/16 v3, 0x5a

    if-ne v2, v3, :cond_4

    .line 148
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v3, p2, v3

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 149
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    if-nez v2, :cond_1

    .line 150
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->fontSize:I

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_1

    .line 152
    :cond_4
    iget-char v2, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    if-ne v2, v5, :cond_5

    .line 156
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    sub-int/2addr v3, p1

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 157
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iput p1, v2, Lcom/cerience/reader/render/XYRect;->x:I

    goto :goto_1

    .line 158
    :cond_5
    iget-char v2, p0, Lcom/cerience/reader/render/TextObj;->direction:C

    const/16 v3, 0x10e

    if-ne v2, v3, :cond_6

    .line 162
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    sub-int/2addr v3, p2

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 163
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iput p2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    goto :goto_1

    .line 166
    :cond_6
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    if-le p1, v2, :cond_7

    .line 167
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, p1, v3

    add-int/lit8 v3, v3, 0xa

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 173
    :goto_2
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    if-le p2, v2, :cond_8

    .line 174
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v3, p2, v3

    add-int/lit8 v3, v3, 0xa

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    goto/16 :goto_1

    .line 169
    :cond_7
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v0, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 170
    .local v0, "savedX":I
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v3, p1, v3

    add-int/lit8 v3, v3, -0xa

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 171
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v4, p1, v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x14

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_2

    .line 176
    .end local v0    # "savedX":I
    :cond_8
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v1, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 177
    .local v1, "savedY":I
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v3, p2, v3

    add-int/lit8 v3, v3, -0xa

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 178
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v1

    iget-object v4, p0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v4, p2, v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x14

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    goto/16 :goto_1
.end method

.method public getColor()I
    .locals 1

    .prologue
    .line 673
    iget v0, p0, Lcom/cerience/reader/render/TextObj;->color:I

    return v0
.end method

.method public getFontSize()I
    .locals 1

    .prologue
    .line 669
    iget-object v0, p0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    return v0
.end method

.method public getGlyphBuffer()[C
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 659
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    new-array v0, v1, [C

    .line 660
    .local v0, "buf":[C
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    iget v2, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 661
    return-object v0
.end method

.method public getObjSize()I
    .locals 2

    .prologue
    .line 69
    invoke-super {p0}, Lcom/cerience/reader/render/RenderObj;->getObjSize()I

    move-result v0

    .line 70
    .local v0, "size":I
    add-int/lit8 v0, v0, 0x24

    .line 71
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    .line 72
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    .line 73
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    .line 74
    return v0
.end method

.method public getStringBuffer()[C
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 653
    iget v1, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    new-array v0, v1, [C

    .line 654
    .local v0, "buf":[C
    iget-object v1, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    iget v2, p0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 655
    return-object v0
.end method

.method public getUserPtsSize()I
    .locals 1

    .prologue
    .line 665
    iget v0, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    mul-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getXYUserPts()[I
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 677
    iget v2, p0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    mul-int/lit8 v1, v2, 0x2

    .line 678
    .local v1, "xySize":I
    new-array v0, v1, [I

    .line 679
    .local v0, "buf":[I
    iget-object v2, p0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    invoke-static {v2, v3, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 680
    return-object v0
.end method

.method public render(Lcom/cerience/reader/render/RenderComps;)V
    .locals 27
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 185
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/render/RenderComps;->userClip:Lcom/cerience/reader/render/XYRect;

    invoke-static {v3, v6}, Lcom/cerience/reader/render/XYRect;->intersects(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 274
    :cond_0
    :goto_0
    return-void

    .line 191
    :cond_1
    const/4 v3, 0x6

    new-array v7, v3, [I

    .line 192
    .local v7, "transform":[I
    const/4 v3, 0x0

    const/4 v6, 0x3

    move-object/from16 v0, p1

    iget v13, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    mul-int/lit16 v13, v13, 0x2710

    move-object/from16 v0, p1

    iget v14, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    div-int/2addr v13, v14

    invoke-static {v13}, Lcom/cerience/reader/render/Fixed32;->tenThouToFP(I)I

    move-result v13

    aput v13, v7, v6

    aput v13, v7, v3

    .line 193
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v3, v3, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxFont;->getFontSrc()I

    move-result v21

    .line 194
    .local v21, "fontSrc":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v3, v3, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-boolean v3, v3, Lcom/cerience/reader/pdf/GfxFont;->bHintedFont:Z

    if-eqz v3, :cond_2

    .line 196
    const/16 v22, 0x0

    .local v22, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    move/from16 v0, v22

    if-lt v0, v3, :cond_b

    .line 203
    .end local v22    # "i":I
    :cond_2
    :goto_2
    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    .line 204
    .local v5, "c":Landroid/graphics/Canvas;
    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    .line 206
    .local v4, "p":Landroid/graphics/Paint;
    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 207
    const/4 v3, 0x0

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 208
    const/4 v3, 0x0

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 209
    const/16 v3, 0xff

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 210
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->style:I

    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_d

    const/4 v9, 0x1

    .line 211
    .local v9, "bFill":Z
    :goto_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->style:I

    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_e

    const/4 v8, 0x1

    .line 213
    .local v8, "bStroke":Z
    :goto_4
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-eqz v3, :cond_4

    .line 214
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/render/TextObj;->setPaintExtraParms(Landroid/graphics/Paint;Lcom/cerience/reader/render/RenderComps;)V

    .line 215
    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/TextObj;->getFlag(C)Z

    move-result v3

    if-nez v3, :cond_0

    .line 217
    if-eqz v9, :cond_3

    const/4 v3, 0x4

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/TextObj;->getFlag(C)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    if-eqz v8, :cond_0

    const/16 v3, 0x8

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/TextObj;->getFlag(C)Z

    move-result v3

    if-nez v3, :cond_0

    .line 222
    :cond_4
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 223
    invoke-virtual {v5}, Landroid/graphics/Canvas;->save()I

    .line 225
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    iget v3, v3, Lcom/cerience/reader/render/ColorMode;->backColor:I

    const/4 v6, -0x1

    if-ne v3, v6, :cond_10

    .line 226
    const/4 v3, 0x3

    move/from16 v0, v21

    if-ne v0, v3, :cond_f

    .line 227
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v10, v3, Lcom/cerience/reader/render/FontObj;->color:I

    .line 228
    .local v10, "devFillColor":I
    move v11, v10

    .line 237
    .local v11, "devStrokeColor":I
    :goto_5
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v6, v6

    div-float v26, v3, v6

    .line 238
    .local v26, "scale":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->strokeWidth:F

    mul-float v12, v3, v26

    .line 239
    .local v12, "adjStrokeWidth":F
    if-nez v9, :cond_5

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v12, v3

    if-gez v3, :cond_5

    const/high16 v12, 0x3f800000    # 1.0f

    .line 240
    :cond_5
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-nez v3, :cond_6

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipPaths:[Landroid/graphics/Path;

    if-eqz v3, :cond_8

    .line 241
    :cond_6
    new-instance v23, Landroid/graphics/Matrix;

    invoke-direct/range {v23 .. v23}, Landroid/graphics/Matrix;-><init>()V

    .line 242
    .local v23, "matrix":Landroid/graphics/Matrix;
    move-object/from16 v0, v23

    move/from16 v1, v26

    move/from16 v2, v26

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 243
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v6, v6

    move-object/from16 v0, v23

    invoke-virtual {v0, v3, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 244
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v3, :cond_7

    .line 245
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v3}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v19

    .line 246
    .local v19, "devClipBox":Landroid/graphics/RectF;
    move-object/from16 v0, v19

    iget v3, v0, Landroid/graphics/RectF;->left:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    move-object/from16 v0, v19

    iput v3, v0, Landroid/graphics/RectF;->left:F

    .line 247
    move-object/from16 v0, v19

    iget v3, v0, Landroid/graphics/RectF;->top:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    move-object/from16 v0, v19

    iput v3, v0, Landroid/graphics/RectF;->top:F

    .line 248
    move-object/from16 v0, v19

    iget v3, v0, Landroid/graphics/RectF;->right:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    move-object/from16 v0, v19

    iput v3, v0, Landroid/graphics/RectF;->right:F

    .line 249
    move-object/from16 v0, v19

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    mul-float v3, v3, v26

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    move-object/from16 v0, v19

    iput v3, v0, Landroid/graphics/RectF;->bottom:F

    .line 250
    move-object/from16 v0, v19

    invoke-virtual {v5, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 252
    .end local v19    # "devClipBox":Landroid/graphics/RectF;
    :cond_7
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipPaths:[Landroid/graphics/Path;

    if-eqz v3, :cond_8

    .line 253
    new-instance v20, Landroid/graphics/Path;

    invoke-direct/range {v20 .. v20}, Landroid/graphics/Path;-><init>()V

    .line 254
    .local v20, "devClipPath":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipPaths:[Landroid/graphics/Path;

    array-length v0, v3

    move/from16 v24, v0

    .line 255
    .local v24, "numPaths":I
    const/16 v25, 0x0

    .local v25, "pathCount":I
    :goto_6
    move/from16 v0, v25

    move/from16 v1, v24

    if-lt v0, v1, :cond_11

    .line 261
    .end local v20    # "devClipPath":Landroid/graphics/Path;
    .end local v23    # "matrix":Landroid/graphics/Matrix;
    .end local v24    # "numPaths":I
    .end local v25    # "pathCount":I
    :cond_8
    const/4 v3, 0x4

    move/from16 v0, v21

    if-eq v0, v3, :cond_9

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-boolean v3, v3, Lcom/cerience/reader/render/FontObj;->bUseSystemFont:Z

    if-eqz v3, :cond_12

    :cond_9
    move-object/from16 v3, p0

    move-object/from16 v6, p1

    .line 263
    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/TextObj;->renderSystemFont(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[IZZIIF)V

    .line 273
    :cond_a
    :goto_7
    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_0

    .line 197
    .end local v4    # "p":Landroid/graphics/Paint;
    .end local v5    # "c":Landroid/graphics/Canvas;
    .end local v8    # "bStroke":Z
    .end local v9    # "bFill":Z
    .end local v10    # "devFillColor":I
    .end local v11    # "devStrokeColor":I
    .end local v12    # "adjStrokeWidth":F
    .end local v26    # "scale":F
    .restart local v22    # "i":I
    :cond_b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    aget-char v3, v3, v22

    const/16 v6, 0x3040

    if-lt v3, v6, :cond_c

    .line 198
    const/16 v21, 0x4

    .line 199
    goto/16 :goto_2

    .line 196
    :cond_c
    add-int/lit8 v22, v22, 0x1

    goto/16 :goto_1

    .line 210
    .end local v22    # "i":I
    .restart local v4    # "p":Landroid/graphics/Paint;
    .restart local v5    # "c":Landroid/graphics/Canvas;
    :cond_d
    const/4 v9, 0x0

    goto/16 :goto_3

    .line 211
    .restart local v9    # "bFill":Z
    :cond_e
    const/4 v8, 0x0

    goto/16 :goto_4

    .line 230
    .restart local v8    # "bStroke":Z
    :cond_f
    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/render/TextObj;->color:I

    .line 231
    .restart local v10    # "devFillColor":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v11, v3, Lcom/cerience/reader/render/FontObj;->strokeColor:I

    .line 233
    .restart local v11    # "devStrokeColor":I
    goto/16 :goto_5

    .line 234
    .end local v10    # "devFillColor":I
    .end local v11    # "devStrokeColor":I
    :cond_10
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    iget v3, v3, Lcom/cerience/reader/render/ColorMode;->foreColor:I

    const v6, 0xffffff

    and-int v10, v3, v6

    .line 235
    .restart local v10    # "devFillColor":I
    move v11, v10

    .restart local v11    # "devStrokeColor":I
    goto/16 :goto_5

    .line 256
    .restart local v12    # "adjStrokeWidth":F
    .restart local v20    # "devClipPath":Landroid/graphics/Path;
    .restart local v23    # "matrix":Landroid/graphics/Matrix;
    .restart local v24    # "numPaths":I
    .restart local v25    # "pathCount":I
    .restart local v26    # "scale":F
    :cond_11
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userClipPaths:[Landroid/graphics/Path;

    aget-object v3, v3, v25

    move-object/from16 v0, v23

    move-object/from16 v1, v20

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;Landroid/graphics/Path;)V

    .line 257
    move-object/from16 v0, v20

    invoke-virtual {v5, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 255
    add-int/lit8 v25, v25, 0x1

    goto :goto_6

    .line 264
    .end local v20    # "devClipPath":Landroid/graphics/Path;
    .end local v23    # "matrix":Landroid/graphics/Matrix;
    .end local v24    # "numPaths":I
    .end local v25    # "pathCount":I
    :cond_12
    const/4 v3, 0x1

    move/from16 v0, v21

    if-eq v0, v3, :cond_13

    const/4 v3, 0x2

    move/from16 v0, v21

    if-ne v0, v3, :cond_14

    :cond_13
    move-object/from16 v3, p0

    move-object/from16 v6, p1

    .line 266
    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/TextObj;->renderEmbeddedFont(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[IZZIIF)V

    goto :goto_7

    .line 267
    :cond_14
    const/4 v3, 0x3

    move/from16 v0, v21

    if-ne v0, v3, :cond_a

    move-object/from16 v13, p0

    move-object v14, v4

    move-object v15, v5

    move-object/from16 v16, p1

    move-object/from16 v17, v7

    move/from16 v18, v10

    .line 268
    invoke-direct/range {v13 .. v18}, Lcom/cerience/reader/render/TextObj;->renderType3Font(Landroid/graphics/Paint;Landroid/graphics/Canvas;Lcom/cerience/reader/render/RenderComps;[II)V

    goto :goto_7
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 649
    iget-object v0, p0, Lcom/cerience/reader/render/TextObj;->text:[C

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
