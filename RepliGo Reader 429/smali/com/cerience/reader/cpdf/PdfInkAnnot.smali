.class public Lcom/cerience/reader/cpdf/PdfInkAnnot;
.super Lcom/cerience/reader/cpdf/PdfDrawingAnnot;
.source "PdfInkAnnot.java"


# static fields
.field private static final MIN_INK_POINT_DIST:F = 3.0f


# instance fields
.field protected devInkList:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation
.end field

.field protected unscaledBorderWidth:F

.field protected unscaledDevInkList:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation
.end field

.field protected unscaledDevRect:Lcom/cerience/reader/render/XYRect;

.field protected userInkList:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 1
    .param p1, "subtypeA"    # I
    .param p2, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 49
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 50
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->parseInkList(Lcom/cerience/reader/pdf/PDFDict;)Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    .line 51
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 11
    .param p1, "typeA"    # I
    .param p2, "subjectA"    # Ljava/lang/String;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "authorA"    # Ljava/lang/String;
    .param p7, "colorA"    # I
    .param p8, "widthA"    # F
    .param p9, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;II",
            "Ljava/lang/String;",
            "IF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")V"
        }
    .end annotation

    .prologue
    .line 44
    .local p3, "coordsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IIFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 45
    invoke-direct {p0, p3}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->convertToDevInkList(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    .line 46
    return-void
.end method

.method private convertToDevInkList(Ljava/util/Vector;)Ljava/util/Vector;
    .locals 15
    .param p1, "coordsA"    # Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector;",
            ")",
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation

    .prologue
    .line 408
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    .line 409
    .local v6, "list":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-virtual/range {p1 .. p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .local v5, "iter":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_0

    .line 441
    return-object v6

    .line 410
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Vector;

    .line 411
    .local v12, "xyPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    invoke-virtual {v12}, Ljava/util/Vector;->size()I

    move-result v11

    .line 412
    .local v11, "size":I
    mul-int/lit8 v13, v11, 0x2

    new-array v8, v13, [F

    .line 413
    .local v8, "points":[F
    const/4 v0, 0x0

    .line 414
    .local v0, "cnt":I
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/render/XYPoint;

    .line 415
    .local v9, "prevPt":Lcom/cerience/reader/render/XYPoint;
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "cnt":I
    .local v1, "cnt":I
    iget v13, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v13, v13

    aput v13, v8, v0

    .line 416
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "cnt":I
    .restart local v0    # "cnt":I
    iget v13, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v13, v13

    aput v13, v8, v1

    .line 417
    const/4 v4, 0x1

    .local v4, "i":I
    move v1, v0

    .end local v0    # "cnt":I
    .restart local v1    # "cnt":I
    :goto_1
    if-lt v4, v11, :cond_3

    .line 428
    const/4 v13, 0x2

    if-ne v1, v13, :cond_1

    .line 430
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "cnt":I
    .restart local v0    # "cnt":I
    iget v13, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v13, v13

    aput v13, v8, v1

    .line 431
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "cnt":I
    .restart local v1    # "cnt":I
    iget v13, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v13, v13

    aput v13, v8, v0

    :cond_1
    move v0, v1

    .line 433
    .end local v1    # "cnt":I
    .restart local v0    # "cnt":I
    array-length v13, v8

    if-ge v0, v13, :cond_2

    .line 435
    new-array v7, v0, [F

    .line 436
    .local v7, "newPoints":[F
    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static {v8, v13, v7, v14, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 437
    move-object v8, v7

    .line 439
    .end local v7    # "newPoints":[F
    :cond_2
    invoke-virtual {v6, v8}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 418
    .end local v0    # "cnt":I
    .restart local v1    # "cnt":I
    :cond_3
    invoke-virtual {v12, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/render/XYPoint;

    .line 420
    .local v10, "pt":Lcom/cerience/reader/render/XYPoint;
    iget v13, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v14, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 421
    .local v2, "dx":I
    iget v13, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v14, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 422
    .local v3, "dy":I
    int-to-float v13, v2

    const/high16 v14, 0x40400000    # 3.0f

    cmpl-float v13, v13, v14

    if-gtz v13, :cond_4

    int-to-float v13, v3

    const/high16 v14, 0x40400000    # 3.0f

    cmpl-float v13, v13, v14

    if-lez v13, :cond_5

    .line 423
    :cond_4
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "cnt":I
    .restart local v0    # "cnt":I
    iget v13, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v13, v13

    aput v13, v8, v1

    .line 424
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "cnt":I
    .restart local v1    # "cnt":I
    iget v13, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v13, v13

    aput v13, v8, v0

    .line 425
    move-object v9, v10

    move v0, v1

    .line 417
    .end local v1    # "cnt":I
    .restart local v0    # "cnt":I
    :goto_2
    add-int/lit8 v4, v4, 0x1

    move v1, v0

    .end local v0    # "cnt":I
    .restart local v1    # "cnt":I
    goto :goto_1

    :cond_5
    move v0, v1

    .end local v1    # "cnt":I
    .restart local v0    # "cnt":I
    goto :goto_2
.end method

.method private createBezierFromInkList(Ljava/util/Vector;)Ljava/util/Vector;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<[F>;)",
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation

    .prologue
    .line 452
    .local p1, "list":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 453
    .local v2, "beziers":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-virtual/range {p1 .. p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v9

    .local v9, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-nez v21, :cond_0

    .line 501
    return-object v2

    .line 454
    :cond_0
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [F

    .line 455
    .local v16, "points":[F
    move-object/from16 v0, v16

    array-length v15, v0

    .line 459
    .local v15, "numXYs":I
    div-int/lit8 v14, v15, 0x2

    .line 460
    .local v14, "numPoints":I
    mul-int/lit8 v21, v14, 0x3

    add-int/lit8 v12, v21, 0x1

    .line 461
    .local v12, "numBezierPts":I
    mul-int/lit8 v13, v12, 0x2

    .line 462
    .local v13, "numBezierXYs":I
    new-array v1, v13, [F

    .line 463
    .local v1, "bezierPts":[F
    const/16 v21, 0x0

    aget v19, v16, v21

    .line 464
    .local v19, "startX":F
    const/16 v21, 0x1

    aget v20, v16, v21

    .line 465
    .local v20, "startY":F
    move/from16 v3, v19

    .line 466
    .local v3, "curX":F
    move/from16 v4, v20

    .line 467
    .local v4, "curY":F
    const/4 v7, 0x0

    .line 468
    .local v7, "endX":F
    const/4 v8, 0x0

    .line 471
    .local v8, "endY":F
    const/16 v21, 0x0

    aput v3, v1, v21

    .line 472
    const/16 v21, 0x1

    aput v4, v1, v21

    .line 473
    const/16 v17, 0x2

    .line 474
    .local v17, "si":I
    const/4 v5, 0x2

    .local v5, "di":I
    move v6, v5

    .end local v5    # "di":I
    .local v6, "di":I
    move/from16 v18, v17

    .line 475
    .end local v17    # "si":I
    .local v18, "si":I
    :goto_1
    move/from16 v0, v18

    if-lt v0, v15, :cond_1

    .line 493
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "di":I
    .restart local v5    # "di":I
    add-float v21, v19, v3

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v6

    .line 494
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "di":I
    .restart local v6    # "di":I
    add-float v21, v20, v4

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v5

    .line 495
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "di":I
    .restart local v5    # "di":I
    add-float v21, v7, v3

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v6

    .line 496
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "di":I
    .restart local v6    # "di":I
    add-float v21, v8, v4

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v5

    .line 497
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "di":I
    .restart local v5    # "di":I
    aput v3, v1, v6

    .line 498
    aput v4, v1, v5

    .line 499
    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 476
    .end local v5    # "di":I
    .restart local v6    # "di":I
    :cond_1
    add-int/lit8 v17, v18, 0x1

    .end local v18    # "si":I
    .restart local v17    # "si":I
    aget v10, v16, v18

    .line 477
    .local v10, "nextX":F
    add-int/lit8 v18, v17, 0x1

    .end local v17    # "si":I
    .restart local v18    # "si":I
    aget v11, v16, v17

    .line 478
    .local v11, "nextY":F
    add-float v21, v10, v3

    const/high16 v22, 0x40000000    # 2.0f

    div-float v7, v21, v22

    .line 479
    add-float v21, v11, v4

    const/high16 v22, 0x40000000    # 2.0f

    div-float v8, v21, v22

    .line 481
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "di":I
    .restart local v5    # "di":I
    add-float v21, v19, v3

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v6

    .line 482
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "di":I
    .restart local v6    # "di":I
    add-float v21, v20, v4

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v5

    .line 483
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "di":I
    .restart local v5    # "di":I
    add-float v21, v7, v3

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v6

    .line 484
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "di":I
    .restart local v6    # "di":I
    add-float v21, v8, v4

    const/high16 v22, 0x40000000    # 2.0f

    div-float v21, v21, v22

    aput v21, v1, v5

    .line 485
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "di":I
    .restart local v5    # "di":I
    aput v7, v1, v6

    .line 486
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "di":I
    .restart local v6    # "di":I
    aput v8, v1, v5

    .line 487
    move/from16 v19, v7

    .line 488
    move/from16 v20, v8

    .line 489
    move v3, v10

    .line 490
    move v4, v11

    goto :goto_1
.end method


# virtual methods
.method protected calcBoundingRect(Ljava/util/Vector;F)Lcom/cerience/reader/render/XYRect;
    .locals 12
    .param p2, "borderWidthA"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<*>;F)",
            "Lcom/cerience/reader/render/XYRect;"
        }
    .end annotation

    .prologue
    .line 91
    .local p1, "coords":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    const v5, 0x7fffffff

    .line 92
    .local v5, "xMin":I
    const v8, 0x7fffffff

    .line 93
    .local v8, "yMin":I
    const/high16 v4, -0x80000000

    .line 94
    .local v4, "xMax":I
    const/high16 v7, -0x80000000

    .line 95
    .local v7, "yMax":I
    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "iterPaths":Ljava/util/Iterator;, "Ljava/util/Iterator<*>;"
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_1

    .line 106
    const v9, 0x40855555

    mul-float/2addr v9, p2

    float-to-int v2, v9

    .line 107
    .local v2, "offset":I
    sub-int/2addr v5, v2

    .line 108
    sub-int/2addr v8, v2

    .line 109
    add-int/2addr v4, v2

    .line 110
    add-int/2addr v7, v2

    .line 111
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    sub-int v10, v4, v5

    sub-int v11, v7, v8

    invoke-direct {v9, v5, v8, v10, v11}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v9

    .line 96
    .end local v2    # "offset":I
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Vector;

    .line 97
    .local v6, "xyPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "iterPts":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 98
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/XYPoint;

    .line 99
    .local v3, "pt":Lcom/cerience/reader/render/XYPoint;
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 100
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 101
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 102
    iget v9, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    goto :goto_0
.end method

.method protected convertPoints([F)[Landroid/graphics/PointF;
    .locals 9
    .param p1, "points"    # [F

    .prologue
    .line 226
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v5

    .line 227
    .local v5, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    array-length v6, p1

    div-int/lit8 v3, v6, 0x2

    .line 228
    .local v3, "length":I
    new-array v4, v3, [Landroid/graphics/PointF;

    .line 229
    .local v4, "out":[Landroid/graphics/PointF;
    const/4 v2, 0x0

    .local v2, "i":I
    const/4 v0, 0x0

    .local v0, "cur":I
    move v1, v0

    .end local v0    # "cur":I
    .local v1, "cur":I
    :goto_0
    if-lt v2, v3, :cond_0

    .line 232
    return-object v4

    .line 230
    :cond_0
    new-instance v6, Landroid/graphics/PointF;

    add-int/lit8 v0, v1, 0x1

    .end local v1    # "cur":I
    .restart local v0    # "cur":I
    aget v7, p1, v1

    add-int/lit8 v1, v0, 0x1

    .end local v0    # "cur":I
    .restart local v1    # "cur":I
    aget v8, p1, v0

    invoke-direct {v6, v7, v8}, Landroid/graphics/PointF;-><init>(FF)V

    aput-object v6, v4, v2

    .line 229
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected createAppearanceStream()Ljava/lang/String;
    .locals 12

    .prologue
    const/16 v11, 0x20

    const/4 v10, 0x4

    .line 299
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    .line 301
    .local v6, "sb":Ljava/lang/StringBuffer;
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 302
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 303
    const-string v8, " RG\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 305
    :cond_0
    iget v8, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->borderWidth:F

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 306
    const-string v8, " w\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 308
    iget v8, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->opacity:I

    const/16 v9, 0x64

    if-eq v8, v9, :cond_1

    .line 309
    const-string v8, "/R0 gs\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 311
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getUserInkList()Ljava/util/Vector;

    move-result-object v7

    .line 314
    .local v7, "userInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-direct {p0, v7}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->createBezierFromInkList(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object v0

    .line 315
    .local v0, "bezierPaths":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_2

    .line 341
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v8

    return-object v8

    .line 316
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 317
    .local v5, "points":[F
    array-length v1, v5

    .line 318
    .local v1, "count":I
    const/4 v2, 0x0

    .line 320
    .local v2, "i":I
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .local v3, "i":I
    aget v8, v5, v2

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 321
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 322
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v8, v5, v3

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 323
    const-string v8, " m\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v3, v2

    .line 325
    .end local v2    # "i":I
    .restart local v3    # "i":I
    :goto_1
    if-lt v3, v1, :cond_3

    .line 339
    const-string v8, "S\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 326
    :cond_3
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v8, v5, v3

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 327
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 328
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v8, v5, v2

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 329
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 330
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v8, v5, v3

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 331
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 332
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v8, v5, v2

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 333
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 334
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget v8, v5, v3

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 335
    invoke-virtual {v6, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 336
    add-int/lit8 v3, v2, 0x1

    .end local v2    # "i":I
    .restart local v3    # "i":I
    aget v8, v5, v2

    invoke-static {v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 337
    const-string v8, " c\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 23
    .param p1, "pathRect"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "rectIndex"    # I
    .param p3, "readMode"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 179
    new-instance v19, Ljava/util/Vector;

    invoke-direct/range {v19 .. v19}, Ljava/util/Vector;-><init>()V

    .line 180
    .local v19, "pathObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->borderWidth:F

    const v6, 0x40855555

    mul-float v22, v5, v6

    .line 181
    .local v22, "strokeWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getDevInkList()Ljava/util/Vector;

    move-result-object v5

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->createBezierFromInkList(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object v13

    .line 182
    .local v13, "bezierPaths":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v17

    .line 185
    .local v17, "numPaths":I
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_0
    move/from16 v0, v17

    if-lt v15, v0, :cond_0

    .line 220
    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addObjectRect(Ljava/util/Vector;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 221
    return-object v19

    .line 186
    :cond_0
    invoke-virtual {v13, v15}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, [F

    .line 187
    .local v21, "pointsArray":[F
    move-object/from16 v0, v21

    array-length v0, v0

    move/from16 v18, v0

    .line 188
    .local v18, "numValues":I
    const/16 v5, 0x8

    move/from16 v0, v18

    if-lt v0, v5, :cond_2

    rem-int/lit8 v5, v18, 0x6

    const/4 v6, 0x2

    if-ne v5, v6, :cond_2

    .line 189
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->convertPoints([F)[Landroid/graphics/PointF;

    move-result-object v20

    .line 190
    .local v20, "points":[Landroid/graphics/PointF;
    move-object/from16 v0, v20

    array-length v9, v0

    .line 192
    .local v9, "numPoints":I
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 193
    .local v2, "path":Landroid/graphics/Path;
    const/4 v5, 0x0

    aget-object v5, v20, v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x0

    aget-object v6, v20, v6

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 194
    const/16 v16, 0x1

    .local v16, "j":I
    :goto_1
    move/from16 v0, v16

    if-lt v0, v9, :cond_3

    .line 199
    new-instance v14, Landroid/graphics/RectF;

    invoke-direct {v14}, Landroid/graphics/RectF;-><init>()V

    .line 200
    .local v14, "bounds":Landroid/graphics/RectF;
    const/4 v5, 0x1

    invoke-virtual {v2, v14, v5}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 206
    iget v5, v14, Landroid/graphics/RectF;->left:F

    iget v6, v14, Landroid/graphics/RectF;->top:F

    iget v7, v14, Landroid/graphics/RectF;->right:F

    iget v8, v14, Landroid/graphics/RectF;->bottom:F

    const/4 v10, 0x0

    invoke-static {v5, v6, v7, v8, v10}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 210
    .local v4, "clipBox":Lcom/cerience/reader/render/XYRect;
    new-instance v3, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    const/16 v8, 0xa

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move/from16 v6, v22

    move-object v7, v2

    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 211
    .local v3, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->opacity:I

    const/16 v6, 0x64

    if-eq v5, v6, :cond_1

    .line 212
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->opacity:I

    int-to-double v5, v5

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    div-double/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 213
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 215
    :cond_1
    move-object/from16 v0, v19

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 216
    move-object/from16 v0, v19

    invoke-static {v0, v4}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 185
    .end local v2    # "path":Landroid/graphics/Path;
    .end local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v4    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .end local v9    # "numPoints":I
    .end local v14    # "bounds":Landroid/graphics/RectF;
    .end local v16    # "j":I
    .end local v20    # "points":[Landroid/graphics/PointF;
    :cond_2
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_0

    .line 195
    .restart local v2    # "path":Landroid/graphics/Path;
    .restart local v9    # "numPoints":I
    .restart local v16    # "j":I
    .restart local v20    # "points":[Landroid/graphics/PointF;
    :cond_3
    aget-object v5, v20, v16

    iget v3, v5, Landroid/graphics/PointF;->x:F

    aget-object v5, v20, v16

    iget v4, v5, Landroid/graphics/PointF;->y:F

    add-int/lit8 v5, v16, 0x1

    aget-object v5, v20, v5

    iget v5, v5, Landroid/graphics/PointF;->x:F

    add-int/lit8 v6, v16, 0x1

    aget-object v6, v20, v6

    iget v6, v6, Landroid/graphics/PointF;->y:F

    add-int/lit8 v7, v16, 0x2

    aget-object v7, v20, v7

    iget v7, v7, Landroid/graphics/PointF;->x:F

    add-int/lit8 v8, v16, 0x2

    aget-object v8, v20, v8

    iget v8, v8, Landroid/graphics/PointF;->y:F

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 194
    add-int/lit8 v16, v16, 0x3

    goto :goto_1
.end method

.method public bridge synthetic getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method protected getDevInkList()Ljava/util/Vector;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation

    .prologue
    .line 365
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    if-nez v6, :cond_1

    .line 366
    new-instance v6, Ljava/util/Vector;

    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/Vector;-><init>(I)V

    iput-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    .line 367
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v6

    iget v7, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->pageNum:I

    invoke-virtual {v6, v7}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 368
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    .line 369
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "iter":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 382
    .end local v4    # "iter":Ljava/util/Iterator;
    :cond_0
    const/4 v6, 0x0

    iput-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    .line 385
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    return-object v6

    .line 370
    .restart local v4    # "iter":Ljava/util/Iterator;
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 371
    .local v5, "points":[F
    array-length v0, v5

    .line 372
    .local v0, "count":I
    new-array v2, v0, [F

    .line 373
    .local v2, "devPts":[F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-lt v3, v0, :cond_3

    .line 378
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    invoke-virtual {v6, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 374
    :cond_3
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v6

    aget v7, v5, v3

    add-int/lit8 v8, v3, 0x1

    aget v8, v5, v8

    iget v9, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->pageNum:I

    invoke-virtual {v6, v7, v8, v9}, Lcom/cerience/reader/pdf/CpdfRender;->cvtUserToDevF(FFI)Landroid/graphics/PointF;

    move-result-object v1

    .line 375
    .local v1, "devPoint":Landroid/graphics/PointF;
    iget v6, v1, Landroid/graphics/PointF;->x:F

    aput v6, v2, v3

    .line 376
    add-int/lit8 v6, v3, 0x1

    iget v7, v1, Landroid/graphics/PointF;->y:F

    aput v7, v2, v6

    .line 373
    add-int/lit8 v3, v3, 0x2

    goto :goto_1
.end method

.method public bridge synthetic getDevRects()Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getIRTRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getIRTRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNumAppearanceRefs()I
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getNumAppearanceRefs()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getReflowRects()Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 60
    const/16 v0, 0xf

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 70
    const-string v0, "Ink"

    return-object v0
.end method

.method protected getType(I)I
    .locals 1
    .param p1, "subtypeA"    # I

    .prologue
    .line 65
    const/16 v0, 0x12

    return v0
.end method

.method protected getUnscaledDevInkList()Ljava/util/Vector;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation

    .prologue
    .line 389
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevInkList:Ljava/util/Vector;

    if-nez v6, :cond_0

    .line 391
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getDevInkList()Ljava/util/Vector;

    move-result-object v1

    .line 392
    .local v1, "devInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    new-instance v6, Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/Vector;-><init>(I)V

    iput-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevInkList:Ljava/util/Vector;

    .line 393
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "iter":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 404
    .end local v1    # "devInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    .end local v4    # "iter":Ljava/util/Iterator;
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevInkList:Ljava/util/Vector;

    return-object v6

    .line 394
    .restart local v1    # "devInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    .restart local v4    # "iter":Ljava/util/Iterator;
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [F

    .line 395
    .local v5, "points":[F
    array-length v0, v5

    .line 396
    .local v0, "count":I
    new-array v2, v0, [F

    .line 397
    .local v2, "devPts":[F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-lt v3, v0, :cond_2

    .line 401
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevInkList:Ljava/util/Vector;

    invoke-virtual {v6, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 398
    :cond_2
    aget v6, v5, v3

    aput v6, v2, v3

    .line 399
    add-int/lit8 v6, v3, 0x1

    add-int/lit8 v7, v3, 0x1

    aget v7, v5, v7

    aput v7, v2, v6

    .line 397
    add-int/lit8 v3, v3, 0x2

    goto :goto_1
.end method

.method getUnscaledDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 2

    .prologue
    .line 74
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevRect:Lcom/cerience/reader/render/XYRect;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevRect:Lcom/cerience/reader/render/XYRect;

    .line 76
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->borderWidth:F

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledBorderWidth:F

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledDevRect:Lcom/cerience/reader/render/XYRect;

    return-object v0
.end method

.method protected getUserInkList()Ljava/util/Vector;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation

    .prologue
    .line 345
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    if-nez v6, :cond_0

    .line 346
    new-instance v6, Ljava/util/Vector;

    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/Vector;-><init>(I)V

    iput-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    .line 347
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    .line 348
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "iter":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 361
    .end local v2    # "iter":Ljava/util/Iterator;
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    return-object v6

    .line 349
    .restart local v2    # "iter":Ljava/util/Iterator;
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 350
    .local v3, "points":[F
    array-length v0, v3

    .line 351
    .local v0, "count":I
    new-array v5, v0, [F

    .line 352
    .local v5, "userPts":[F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v0, :cond_2

    .line 357
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    invoke-virtual {v6, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 353
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v6

    aget v7, v3, v1

    add-int/lit8 v8, v1, 0x1

    aget v8, v3, v8

    iget v9, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->pageNum:I

    invoke-virtual {v6, v7, v8, v9}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToUserF(FFI)Landroid/graphics/PointF;

    move-result-object v4

    .line 354
    .local v4, "userPoint":Landroid/graphics/PointF;
    iget v6, v4, Landroid/graphics/PointF;->x:F

    aput v6, v5, v1

    .line 355
    add-int/lit8 v6, v1, 0x1

    iget v7, v4, Landroid/graphics/PointF;->y:F

    aput v7, v5, v6

    .line 352
    add-int/lit8 v1, v1, 0x2

    goto :goto_1
.end method

.method public bridge synthetic inReplyTo()I
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->inReplyTo()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isDisplayable()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->isDisplayable()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isInReplyTo()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->isInReplyTo()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isMarkup()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->isMarkup()Z

    move-result v0

    return v0
.end method

.method public isSupported()Z
    .locals 1

    .prologue
    .line 55
    const/4 v0, 0x1

    return v0
.end method

.method protected parseInkList(Lcom/cerience/reader/pdf/PDFDict;)Ljava/util/Vector;
    .locals 11
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/pdf/PDFDict;",
            ")",
            "Ljava/util/Vector",
            "<[F>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 237
    const-string v9, "/InkList"

    invoke-virtual {p1, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .local v6, "obj":Ljava/lang/Object;
    instance-of v9, v6, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v9, :cond_0

    .line 238
    new-instance v9, Ljava/lang/Exception;

    const-string v10, "Malformed ink list array"

    invoke-direct {v9, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v9

    .line 240
    :cond_0
    new-instance v8, Ljava/util/Vector;

    invoke-direct {v8}, Ljava/util/Vector;-><init>()V

    .local v8, "userInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    move-object v0, v6

    .line 241
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 242
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    .line 243
    .local v4, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v4, :cond_1

    .line 259
    return-object v8

    .line 244
    :cond_1
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 245
    instance-of v9, v6, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v9, :cond_2

    .line 246
    new-instance v9, Ljava/lang/Exception;

    const-string v10, "Malformed ink list array"

    invoke-direct {v9, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v9

    :cond_2
    move-object v1, v6

    .line 248
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    .line 249
    .local v1, "a2":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    .line 250
    .local v5, "length2":I
    new-array v7, v5, [F

    .line 251
    .local v7, "points":[F
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    if-lt v3, v5, :cond_3

    .line 257
    invoke-virtual {v8, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 243
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 252
    :cond_3
    invoke-virtual {v1, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v9, v6, Ljava/lang/Number;

    if-nez v9, :cond_4

    .line 253
    new-instance v9, Ljava/lang/Exception;

    const-string v10, "Malformed ink list array"

    invoke-direct {v9, v10}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v9

    :cond_4
    move-object v9, v6

    .line 255
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    aput v9, v7, v3

    .line 251
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public bridge synthetic setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    return-void
.end method

.method public setDevRect(Lcom/cerience/reader/render/XYRect;)V
    .locals 1
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 84
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 85
    .local v0, "r":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->updateInkList(Lcom/cerience/reader/render/XYRect;)V

    .line 86
    invoke-super {p0, v0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 87
    return-void
.end method

.method public bridge synthetic setReflowRects(Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setReflowRects(Ljava/util/Vector;)V

    return-void
.end method

.method protected updateInkList(Lcom/cerience/reader/render/XYRect;)V
    .locals 25
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 124
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getUnscaledDevInkList()Ljava/util/Vector;

    move-result-object v9

    .line 126
    .local v9, "unscaledDevInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-virtual {v9}, Ljava/util/Vector;->isEmpty()Z

    move-result v22

    if-nez v22, :cond_0

    .line 127
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v22}, Ljava/util/Vector;->removeAllElements()V

    .line 128
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getUnscaledDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v11

    .line 129
    .local v11, "unscaledRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->borderWidth:F

    move/from16 v22, v0

    const v23, 0x40855555

    mul-float v22, v22, v23

    const/high16 v23, 0x40000000    # 2.0f

    mul-float v8, v22, v23

    .line 130
    .local v8, "strokePad":F
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->unscaledBorderWidth:F

    move/from16 v22, v0

    const v23, 0x40855555

    mul-float v22, v22, v23

    const/high16 v23, 0x40000000    # 2.0f

    mul-float v12, v22, v23

    .line 131
    .local v12, "unscaledStrokePad":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v8, v23

    add-float v22, v22, v23

    iget v0, v11, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    const/high16 v24, 0x40000000    # 2.0f

    div-float v24, v12, v24

    add-float v23, v23, v24

    sub-float v17, v22, v23

    .line 132
    .local v17, "xTranslate":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v8, v23

    add-float v22, v22, v23

    iget v0, v11, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v23, v0

    const/high16 v24, 0x40000000    # 2.0f

    div-float v24, v12, v24

    add-float v23, v23, v24

    sub-float v21, v22, v23

    .line 133
    .local v21, "yTranslate":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v22, v0

    iget v0, v11, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_3

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v22, v0

    iget v0, v11, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v23, v0

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_3

    .line 135
    invoke-virtual {v9}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .local v6, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-nez v22, :cond_1

    .line 175
    .end local v6    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    .end local v8    # "strokePad":F
    .end local v11    # "unscaledRect":Lcom/cerience/reader/render/XYRect;
    .end local v12    # "unscaledStrokePad":F
    .end local v17    # "xTranslate":F
    .end local v21    # "yTranslate":F
    :cond_0
    const/16 v22, 0x0

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/cpdf/PdfInkAnnot;->userInkList:Ljava/util/Vector;

    .line 176
    return-void

    .line 136
    .restart local v6    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    .restart local v8    # "strokePad":F
    .restart local v11    # "unscaledRect":Lcom/cerience/reader/render/XYRect;
    .restart local v12    # "unscaledStrokePad":F
    .restart local v17    # "xTranslate":F
    .restart local v21    # "yTranslate":F
    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    .line 137
    .local v7, "points":[F
    array-length v2, v7

    .line 138
    .local v2, "count":I
    new-array v3, v2, [F

    .line 139
    .local v3, "devPts":[F
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-lt v4, v2, :cond_2

    .line 143
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 140
    :cond_2
    aget v22, v7, v4

    add-float v22, v22, v17

    aput v22, v3, v4

    .line 141
    add-int/lit8 v22, v4, 0x1

    add-int/lit8 v23, v4, 0x1

    aget v23, v7, v23

    add-float v23, v23, v21

    aput v23, v3, v22

    .line 139
    add-int/lit8 v4, v4, 0x2

    goto :goto_1

    .line 147
    .end local v2    # "count":I
    .end local v3    # "devPts":[F
    .end local v4    # "i":I
    .end local v6    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    .end local v7    # "points":[F
    :cond_3
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    sub-float v13, v22, v12

    .line 148
    .local v13, "unscaledWidth":F
    const/16 v22, 0x0

    cmpl-float v22, v13, v22

    if-nez v22, :cond_4

    const/high16 v13, 0x3f800000    # 1.0f

    .line 149
    :cond_4
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    sub-float v10, v22, v12

    .line 150
    .local v10, "unscaledHeight":F
    const/16 v22, 0x0

    cmpl-float v22, v10, v22

    if-nez v22, :cond_5

    const/high16 v10, 0x3f800000    # 1.0f

    .line 151
    :cond_5
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    sub-float v22, v22, v8

    div-float v16, v22, v13

    .line 152
    .local v16, "xScale":F
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    sub-float v22, v22, v8

    div-float v20, v22, v10

    .line 153
    .local v20, "yScale":F
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v12, v23

    add-float v15, v22, v23

    .line 154
    .local v15, "xOrigin":F
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    const/high16 v23, 0x40000000    # 2.0f

    div-float v23, v12, v23

    add-float v19, v22, v23

    .line 155
    .local v19, "yOrigin":F
    invoke-virtual {v9}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .restart local v6    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_0

    .line 156
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [F

    .line 157
    .restart local v7    # "points":[F
    array-length v2, v7

    .line 158
    .restart local v2    # "count":I
    new-array v3, v2, [F

    .line 159
    .restart local v3    # "devPts":[F
    const/4 v4, 0x0

    .restart local v4    # "i":I
    move v5, v4

    .line 160
    .end local v4    # "i":I
    .local v5, "i":I
    :goto_3
    if-lt v5, v2, :cond_6

    .line 169
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->devInkList:Ljava/util/Vector;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_2

    .line 162
    :cond_6
    aget v14, v7, v5

    .line 163
    .local v14, "x":F
    sub-float v22, v14, v15

    mul-float v22, v22, v16

    add-float v22, v22, v15

    add-float v14, v22, v17

    .line 164
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    aput v14, v3, v5

    .line 165
    aget v18, v7, v4

    .line 166
    .local v18, "y":F
    sub-float v22, v18, v19

    mul-float v22, v22, v20

    add-float v22, v22, v19

    add-float v18, v22, v21

    .line 167
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    aput v18, v3, v4

    goto :goto_3
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 264
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 267
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->borderWidth:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 268
    const-string v0, "/BS<<"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 269
    const-string v0, "/W "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 270
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfInkAnnot;->borderWidth:F

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 271
    const-string v0, ">>"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 273
    :cond_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->writeInkList(Ljava/io/DataOutputStream;)V

    .line 274
    return-void
.end method

.method protected writeInkList(Ljava/io/DataOutputStream;)V
    .locals 8
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v7, 0x20

    const/4 v6, 0x3

    .line 277
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->getUserInkList()Ljava/util/Vector;

    move-result-object v4

    .line 278
    .local v4, "userInks":Ljava/util/Vector;, "Ljava/util/Vector<[F>;"
    invoke-virtual {v4}, Ljava/util/Vector;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 279
    const-string v5, "/InkList["

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 280
    invoke-virtual {v4}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 293
    const-string v5, "]"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 295
    .end local v2    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :cond_0
    return-void

    .line 281
    .restart local v2    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<[F>;"
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 282
    .local v3, "points":[F
    const-string v5, "["

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 283
    array-length v0, v3

    .line 284
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v0, :cond_2

    .line 291
    const-string v5, "]"

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_0

    .line 285
    :cond_2
    if-eqz v1, :cond_3

    .line 286
    invoke-virtual {p1, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 287
    :cond_3
    aget v5, v3, v1

    invoke-static {v5, v6}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 288
    invoke-virtual {p1, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 289
    add-int/lit8 v5, v1, 0x1

    aget v5, v3, v5

    invoke-static {v5, v6}, Lcom/cerience/reader/cpdf/PdfInkAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 284
    add-int/lit8 v1, v1, 0x2

    goto :goto_1
.end method

.method public bridge synthetic writeSubObject(I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->writeSubObject(I)[B

    move-result-object v0

    return-object v0
.end method
