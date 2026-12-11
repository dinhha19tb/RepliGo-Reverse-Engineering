.class Lcom/cerience/reader/cpdf/PdfLineAnnot;
.super Lcom/cerience/reader/cpdf/PdfDrawingAnnot;
.source "PdfLineAnnot.java"


# static fields
.field private static final END_POINT:I = 0x2

.field protected static final LINE_ENDING_ARROW:I = 0x1

.field protected static final LINE_ENDING_CLOSED_ARROW:I = 0x2

.field protected static final LINE_ENDING_NONE:I = 0x0

.field private static final START_POINT:I = 0x1


# instance fields
.field private devEndPt:Lcom/cerience/reader/render/XYPoint;

.field private devStartPt:Lcom/cerience/reader/render/XYPoint;

.field protected lineEndings:[I

.field private userLineRect:Lcom/cerience/reader/render/XYRect;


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
    .line 53
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 54
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->parseLinePoints(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 55
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->parseLineEndings(Lcom/cerience/reader/pdf/PDFDict;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    .line 56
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
    .line 46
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

    .line 47
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->type:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 48
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setLineEndings(II)V

    .line 50
    :cond_0
    return-void
.end method

.method private calcArrow(FFFFFZ)[F
    .locals 17
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "width"    # F
    .param p4, "height"    # F
    .param p5, "strokeWidth"    # F
    .param p6, "invert"    # Z

    .prologue
    .line 351
    const v13, 0x40f96a16    # 7.7942f

    mul-float v7, v13, p5

    .line 352
    .local v7, "xOffset":F
    const/high16 v13, 0x40900000    # 4.5f

    mul-float v11, v13, p5

    .line 353
    .local v11, "yOffset":F
    if-eqz p6, :cond_0

    .line 354
    neg-float v7, v7

    .line 355
    move/from16 v0, p5

    neg-float v0, v0

    move/from16 p5, v0

    .line 359
    :cond_0
    move/from16 v0, p4

    float-to-double v13, v0

    move/from16 v0, p3

    float-to-double v15, v0

    invoke-static/range {v13 .. v16}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v13

    double-to-float v4, v13

    .line 360
    .local v4, "theta":F
    float-to-double v13, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v3, v13

    .line 361
    .local v3, "sin":F
    float-to-double v13, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v1, v13

    .line 363
    .local v1, "cos":F
    mul-float v13, v1, v7

    neg-float v14, v3

    mul-float/2addr v14, v11

    add-float/2addr v13, v14

    add-float v5, v13, p1

    .line 364
    .local v5, "x1":F
    mul-float v13, v3, v7

    mul-float v14, v1, v11

    add-float/2addr v13, v14

    add-float v9, v13, p2

    .line 365
    .local v9, "y1":F
    mul-float v13, v1, v7

    neg-float v14, v3

    neg-float v15, v11

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    add-float v6, v13, p1

    .line 366
    .local v6, "x2":F
    mul-float v13, v3, v7

    neg-float v14, v11

    mul-float/2addr v14, v1

    add-float/2addr v13, v14

    add-float v10, v13, p2

    .line 368
    .local v10, "y2":F
    mul-float v13, v1, p5

    add-float v8, v13, p1

    .line 369
    .local v8, "xOrigin":F
    mul-float v13, v3, p5

    add-float v12, v13, p2

    .line 371
    .local v12, "yOrigin":F
    const/4 v13, 0x6

    new-array v2, v13, [F

    .line 372
    .local v2, "points":[F
    const/4 v13, 0x0

    aput v5, v2, v13

    .line 373
    const/4 v13, 0x1

    aput v9, v2, v13

    .line 374
    const/4 v13, 0x2

    aput v8, v2, v13

    .line 375
    const/4 v13, 0x3

    aput v12, v2, v13

    .line 376
    const/4 v13, 0x4

    aput v6, v2, v13

    .line 377
    const/4 v13, 0x5

    aput v10, v2, v13

    .line 379
    return-object v2
.end method

.method private closeToLine(FFFFFFF)Z
    .locals 9
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "x"    # F
    .param p6, "y"    # F
    .param p7, "maxDist"    # F

    .prologue
    .line 568
    sub-float v3, p3, p1

    .line 569
    .local v3, "xDelta":F
    sub-float v5, p4, p2

    .line 573
    .local v5, "yDelta":F
    const/4 v6, 0x0

    cmpl-float v6, v3, v6

    if-nez v6, :cond_0

    const/4 v6, 0x0

    cmpl-float v6, v5, v6

    if-nez v6, :cond_0

    .line 575
    move v2, p1

    .line 576
    .local v2, "xClosest":F
    move v4, p2

    .line 591
    .local v4, "yClosest":F
    :goto_0
    sub-float v6, v2, p5

    sub-float v7, v2, p5

    mul-float/2addr v6, v7

    sub-float v7, v4, p6

    sub-float v8, v4, p6

    mul-float/2addr v7, v8

    add-float v0, v6, v7

    .line 592
    .local v0, "distSquared":F
    mul-float v6, p7, p7

    cmpg-float v6, v0, v6

    if-gez v6, :cond_3

    const/4 v6, 0x1

    :goto_1
    return v6

    .line 578
    .end local v0    # "distSquared":F
    .end local v2    # "xClosest":F
    .end local v4    # "yClosest":F
    :cond_0
    sub-float v6, p5, p1

    mul-float/2addr v6, v3

    sub-float v7, p6, p2

    mul-float/2addr v7, v5

    add-float/2addr v6, v7

    mul-float v7, v3, v3

    mul-float v8, v5, v5

    add-float/2addr v7, v8

    div-float v1, v6, v7

    .line 579
    .local v1, "u":F
    const/4 v6, 0x0

    cmpg-float v6, v1, v6

    if-gez v6, :cond_1

    .line 580
    move v2, p1

    .line 581
    .restart local v2    # "xClosest":F
    move v4, p2

    .line 582
    .restart local v4    # "yClosest":F
    goto :goto_0

    .end local v2    # "xClosest":F
    .end local v4    # "yClosest":F
    :cond_1
    const/high16 v6, 0x3f800000    # 1.0f

    cmpl-float v6, v1, v6

    if-lez v6, :cond_2

    .line 583
    move v2, p3

    .line 584
    .restart local v2    # "xClosest":F
    move v4, p4

    .line 585
    .restart local v4    # "yClosest":F
    goto :goto_0

    .line 586
    .end local v2    # "xClosest":F
    .end local v4    # "yClosest":F
    :cond_2
    mul-float v6, v1, v3

    add-float v2, p1, v6

    .line 587
    .restart local v2    # "xClosest":F
    mul-float v6, v1, v5

    add-float v4, p2, v6

    .restart local v4    # "yClosest":F
    goto :goto_0

    .line 592
    .end local v1    # "u":F
    .restart local v0    # "distSquared":F
    :cond_3
    const/4 v6, 0x0

    goto :goto_1
.end method

.method private getArrowRect([F)Lcom/cerience/reader/render/XYRect;
    .locals 11
    .param p1, "points"    # [F

    .prologue
    .line 546
    const v4, 0x7fffffff

    .line 547
    .local v4, "xMin":I
    const v7, 0x7fffffff

    .line 548
    .local v7, "yMin":I
    const/high16 v3, -0x80000000

    .line 549
    .local v3, "xMax":I
    const/high16 v6, -0x80000000

    .line 550
    .local v6, "yMax":I
    const/4 v0, 0x0

    .local v0, "i":I
    move v1, v0

    .line 551
    .end local v0    # "i":I
    .local v1, "i":I
    :goto_0
    const/4 v8, 0x6

    if-lt v1, v8, :cond_0

    .line 559
    new-instance v8, Lcom/cerience/reader/render/XYRect;

    sub-int v9, v3, v4

    add-int/lit8 v9, v9, 0x1

    sub-int v10, v6, v7

    add-int/lit8 v10, v10, 0x1

    invoke-direct {v8, v4, v7, v9, v10}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v8

    .line 552
    :cond_0
    add-int/lit8 v0, v1, 0x1

    .end local v1    # "i":I
    .restart local v0    # "i":I
    aget v8, p1, v1

    float-to-int v2, v8

    .line 553
    .local v2, "x":I
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .restart local v1    # "i":I
    aget v8, p1, v0

    float-to-int v5, v8

    .line 554
    .local v5, "y":I
    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 555
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 556
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 557
    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_0
.end method

.method private getDevPoint(I)Lcom/cerience/reader/render/XYPoint;
    .locals 7
    .param p1, "type"    # I

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 202
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    if-nez v3, :cond_1

    .line 203
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v3

    iget v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 205
    new-instance v3, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v3, v5, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 214
    :goto_0
    return-object v3

    .line 208
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 209
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 210
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 211
    .local v2, "pt2":Lcom/cerience/reader/render/XYPoint;
    iget v3, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-direct {p0, v6, v3, v4}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    .line 212
    const/4 v3, 0x2

    iget v4, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-direct {p0, v3, v4, v5}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    .line 214
    .end local v0    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    .end local v1    # "pt1":Lcom/cerience/reader/render/XYPoint;
    .end local v2    # "pt2":Lcom/cerience/reader/render/XYPoint;
    :cond_1
    if-ne p1, v6, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devEndPt:Lcom/cerience/reader/render/XYPoint;

    goto :goto_0
.end method

.method private getUserPoint(I)Lcom/cerience/reader/render/XYPoint;
    .locals 6
    .param p1, "type"    # I

    .prologue
    .line 219
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v2

    iget v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 220
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    .line 221
    .local v0, "devPt":Lcom/cerience/reader/render/XYPoint;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v2

    iget v3, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v2, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 227
    .end local v0    # "devPt":Lcom/cerience/reader/render/XYPoint;
    .local v1, "userPt":Lcom/cerience/reader/render/XYPoint;
    :goto_0
    return-object v1

    .line 223
    .end local v1    # "userPt":Lcom/cerience/reader/render/XYPoint;
    :cond_0
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    .line 224
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .restart local v1    # "userPt":Lcom/cerience/reader/render/XYPoint;
    goto :goto_0

    .line 225
    .end local v1    # "userPt":Lcom/cerience/reader/render/XYPoint;
    :cond_1
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .restart local v1    # "userPt":Lcom/cerience/reader/render/XYPoint;
    goto :goto_0
.end method

.method private setDevPoint(III)Lcom/cerience/reader/render/XYPoint;
    .locals 1
    .param p1, "type"    # I
    .param p2, "x"    # I
    .param p3, "y"    # I

    .prologue
    .line 231
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 232
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    if-nez v0, :cond_0

    .line 233
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v0, p2, p3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    .line 238
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    .line 246
    :goto_1
    return-object v0

    .line 235
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    iput p2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 236
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devStartPt:Lcom/cerience/reader/render/XYPoint;

    iput p3, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_0

    .line 240
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devEndPt:Lcom/cerience/reader/render/XYPoint;

    if-nez v0, :cond_2

    .line 241
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v0, p2, p3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devEndPt:Lcom/cerience/reader/render/XYPoint;

    .line 246
    :goto_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devEndPt:Lcom/cerience/reader/render/XYPoint;

    goto :goto_1

    .line 243
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devEndPt:Lcom/cerience/reader/render/XYPoint;

    iput p2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 244
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->devEndPt:Lcom/cerience/reader/render/XYPoint;

    iput p3, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_2
.end method


# virtual methods
.method protected calcBoundingRect(Ljava/util/Vector;F)Lcom/cerience/reader/render/XYRect;
    .locals 13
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
    .line 147
    .local p1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/render/XYRect;

    .line 148
    .local v8, "devR":Lcom/cerience/reader/render/XYRect;
    const/4 v0, 0x1

    iget v1, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, v8, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {p0, v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    .line 149
    .local v12, "startPt":Lcom/cerience/reader/render/XYPoint;
    const/4 v0, 0x2

    iget v1, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, v8, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    iget v2, v8, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v8, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    invoke-direct {p0, v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v9

    .line 150
    .local v9, "endPt":Lcom/cerience/reader/render/XYPoint;
    invoke-virtual {p0, v8}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 152
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->type:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 153
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x40855555

    mul-float v5, v0, v1

    .line 155
    .local v5, "strokeWidth":F
    iget v0, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v1, v0

    iget v0, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v2, v0

    iget v0, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v3, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v0, v3

    add-int/lit8 v0, v0, 0x1

    int-to-float v3, v0

    iget v0, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v4, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v0, v4

    add-int/lit8 v0, v0, 0x1

    int-to-float v4, v0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v11

    .line 156
    .local v11, "points":[F
    invoke-direct {p0, v11}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getArrowRect([F)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 157
    .local v7, "arrowRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v8, v7}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 160
    .end local v5    # "strokeWidth":F
    .end local v7    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    .end local v11    # "points":[F
    :cond_0
    const v0, 0x40855555

    mul-float/2addr v0, p2

    float-to-int v0, v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v10, v0, 0x5

    .line 161
    .local v10, "pad":I
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v0, v10

    iput v0, v8, Lcom/cerience/reader/render/XYRect;->x:I

    .line 162
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v0, v10

    iput v0, v8, Lcom/cerience/reader/render/XYRect;->y:I

    .line 163
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v1, v10, 0x2

    add-int/2addr v0, v1

    iput v0, v8, Lcom/cerience/reader/render/XYRect;->width:I

    .line 164
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v1, v10, 0x2

    add-int/2addr v0, v1

    iput v0, v8, Lcom/cerience/reader/render/XYRect;->height:I

    .line 165
    return-object v8
.end method

.method public contains(IIZ)Z
    .locals 12
    .param p1, "devX"    # I
    .param p2, "devY"    # I
    .param p3, "readMode"    # Z

    .prologue
    const/4 v0, 0x0

    .line 80
    if-eqz p3, :cond_1

    .line 91
    :cond_0
    :goto_0
    return v0

    .line 84
    :cond_1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 85
    .local v8, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v8, p1, p2}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 86
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x41100000    # 9.0f

    add-float/2addr v0, v1

    const v1, 0x40855555

    mul-float/2addr v0, v1

    float-to-int v10, v0

    .line 87
    .local v10, "maxDist":I
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v11

    .line 88
    .local v11, "startPt":Lcom/cerience/reader/render/XYPoint;
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v9

    .line 89
    .local v9, "endPt":Lcom/cerience/reader/render/XYPoint;
    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v1, v0

    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v2, v0

    iget v0, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v3, v0

    iget v0, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v4, v0

    int-to-float v5, p1

    int-to-float v6, p2

    int-to-float v7, v10

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->closeToLine(FFFFFFF)Z

    move-result v0

    goto :goto_0
.end method

.method protected createAppearanceStream()Ljava/lang/String;
    .locals 12

    .prologue
    .line 481
    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    .line 483
    .local v9, "sb":Ljava/lang/StringBuffer;
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 484
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 485
    const-string v0, " RG\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 487
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 488
    const-string v0, " w\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 490
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    const/16 v1, 0x64

    if-eq v0, v1, :cond_1

    .line 491
    const-string v0, "/R0 gs\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 494
    :cond_1
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getUserPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v11

    .line 495
    .local v11, "userStartPt":Lcom/cerience/reader/render/XYPoint;
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getUserPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v10

    .line 497
    .local v10, "userEndPt":Lcom/cerience/reader/render/XYPoint;
    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    const/4 v1, 0x4

    const/16 v2, 0x64

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 498
    const/16 v0, 0x20

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 499
    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    const/4 v1, 0x4

    const/16 v2, 0x64

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 500
    const-string v0, " m\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 501
    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    const/4 v1, 0x4

    const/16 v2, 0x64

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 502
    const/16 v0, 0x20

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 503
    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    const/4 v1, 0x4

    const/16 v2, 0x64

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 504
    const-string v0, " l\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 505
    const-string v0, "S\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 507
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intent:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_3

    .line 508
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 509
    .local v5, "strokeWidth":F
    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v1, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v3, v0, v1

    .line 510
    .local v3, "width":F
    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v1, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v4, v0, v1

    .line 511
    .local v4, "height":F
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-eqz v0, :cond_2

    .line 512
    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v1, v0, v1

    iget v0, v11, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v2, v0, v2

    .line 513
    const/4 v6, 0x0

    move-object v0, p0

    .line 512
    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v8

    .line 514
    .local v8, "points":[F
    const/4 v0, 0x0

    aget v0, v8, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 515
    const/16 v0, 0x20

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 516
    const/4 v0, 0x1

    aget v0, v8, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 517
    const-string v0, " m\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 518
    const/4 v7, 0x2

    .local v7, "i":I
    :goto_0
    array-length v0, v8

    if-lt v7, v0, :cond_4

    .line 524
    const-string v0, "S\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 526
    .end local v7    # "i":I
    .end local v8    # "points":[F
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    if-eqz v0, :cond_3

    .line 527
    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float v1, v0, v1

    iget v0, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v2, v0, v2

    .line 528
    const/4 v6, 0x1

    move-object v0, p0

    .line 527
    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v8

    .line 529
    .restart local v8    # "points":[F
    const/4 v0, 0x0

    aget v0, v8, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 530
    const/16 v0, 0x20

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 531
    const/4 v0, 0x1

    aget v0, v8, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 532
    const-string v0, " m\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 533
    const/4 v7, 0x2

    .restart local v7    # "i":I
    :goto_1
    array-length v0, v8

    if-lt v7, v0, :cond_5

    .line 539
    const-string v0, "S\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 542
    .end local v3    # "width":F
    .end local v4    # "height":F
    .end local v5    # "strokeWidth":F
    .end local v7    # "i":I
    .end local v8    # "points":[F
    :cond_3
    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 519
    .restart local v3    # "width":F
    .restart local v4    # "height":F
    .restart local v5    # "strokeWidth":F
    .restart local v7    # "i":I
    .restart local v8    # "points":[F
    :cond_4
    aget v0, v8, v7

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 520
    const/16 v0, 0x20

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 521
    add-int/lit8 v0, v7, 0x1

    aget v0, v8, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 522
    const-string v0, " l\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 518
    add-int/lit8 v7, v7, 0x2

    goto :goto_0

    .line 534
    :cond_5
    aget v0, v8, v7

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 535
    const/16 v0, 0x20

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 536
    add-int/lit8 v0, v7, 0x1

    aget v0, v8, v0

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToFloatString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 537
    const-string v0, " l\n"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 533
    add-int/lit8 v7, v7, 0x2

    goto :goto_1
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 26
    .param p1, "devRect"    # Lcom/cerience/reader/render/XYRect;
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
    .line 265
    new-instance v18, Ljava/util/Vector;

    invoke-direct/range {v18 .. v18}, Ljava/util/Vector;-><init>()V

    .line 266
    .local v18, "pathObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const v11, 0x40855555

    mul-float v7, v6, v11

    .line 268
    .local v7, "strokeWidth":F
    new-instance v21, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 269
    .local v21, "tempRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v0, v6

    move/from16 v22, v0

    .line 270
    .local v22, "x1":F
    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v0, v6

    move/from16 v24, v0

    .line 271
    .local v24, "y1":F
    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v21

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v11

    add-int/lit8 v6, v6, -0x1

    int-to-float v0, v6

    move/from16 v23, v0

    .line 272
    .local v23, "x2":F
    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v21

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v11

    add-int/lit8 v6, v6, -0x1

    int-to-float v0, v6

    move/from16 v25, v0

    .line 274
    .local v25, "y2":F
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 275
    .local v8, "path":Landroid/graphics/Path;
    move/from16 v0, v22

    move/from16 v1, v24

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 276
    move/from16 v0, v23

    move/from16 v1, v25

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 277
    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 280
    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v7, v6

    move/from16 v0, v22

    move/from16 v1, v24

    move/from16 v2, v23

    move/from16 v3, v25

    invoke-static {v0, v1, v2, v3, v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 281
    .local v5, "clipBox":Lcom/cerience/reader/render/XYRect;
    new-instance v4, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v6

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 282
    .local v4, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    const/16 v11, 0x64

    if-eq v6, v11, :cond_0

    .line 283
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    int-to-double v11, v6

    const-wide/high16 v13, 0x4059000000000000L    # 100.0

    div-double/2addr v11, v13

    invoke-virtual {v4, v11, v12}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 284
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 286
    :cond_0
    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 287
    move-object/from16 v0, v18

    invoke-static {v0, v5}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 289
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    if-eqz v6, :cond_6

    .line 290
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v11, 0x0

    aget v6, v6, v11

    if-eqz v6, :cond_3

    .line 291
    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v12, v6

    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v13, v6

    const/4 v15, 0x0

    move-object/from16 v9, p0

    move/from16 v10, v22

    move/from16 v11, v24

    move v14, v7

    invoke-direct/range {v9 .. v15}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v19

    .line 292
    .local v19, "points":[F
    const/4 v10, 0x2

    .line 294
    .local v10, "numSegments":I
    new-instance v8, Landroid/graphics/Path;

    .end local v8    # "path":Landroid/graphics/Path;
    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 295
    .restart local v8    # "path":Landroid/graphics/Path;
    const/4 v6, 0x0

    aget v6, v19, v6

    const/4 v11, 0x1

    aget v11, v19, v11

    invoke-virtual {v8, v6, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 296
    const/4 v6, 0x2

    aget v6, v19, v6

    const/4 v11, 0x3

    aget v11, v19, v11

    invoke-virtual {v8, v6, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 297
    const/4 v6, 0x4

    aget v6, v19, v6

    const/4 v11, 0x5

    aget v11, v19, v11

    invoke-virtual {v8, v6, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 299
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v11, 0x1

    aget v6, v6, v11

    const/4 v11, 0x2

    if-ne v6, v11, :cond_1

    .line 300
    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 301
    add-int/lit8 v10, v10, 0x1

    .line 304
    :cond_1
    const/4 v9, 0x2

    .line 305
    .local v9, "pathType":I
    new-instance v20, Landroid/graphics/RectF;

    invoke-direct/range {v20 .. v20}, Landroid/graphics/RectF;-><init>()V

    .line 307
    .local v20, "rectF":Landroid/graphics/RectF;
    const/4 v6, 0x1

    move-object/from16 v0, v20

    invoke-virtual {v8, v0, v6}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 308
    move-object/from16 v0, v20

    iget v6, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v20

    iget v11, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v20

    iget v12, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v20

    iget v13, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v14, 0x40000000    # 2.0f

    div-float v14, v7, v14

    invoke-static {v6, v11, v12, v13, v14}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 309
    new-instance v4, Lcom/cerience/reader/render/PathObj;

    .end local v4    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v6

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 310
    .restart local v4    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    const/16 v11, 0x64

    if-eq v6, v11, :cond_2

    .line 311
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    int-to-double v11, v6

    const-wide/high16 v13, 0x4059000000000000L    # 100.0

    div-double/2addr v11, v13

    invoke-virtual {v4, v11, v12}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 312
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 314
    :cond_2
    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 315
    move-object/from16 v0, v18

    invoke-static {v0, v5}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 317
    .end local v9    # "pathType":I
    .end local v10    # "numSegments":I
    .end local v19    # "points":[F
    .end local v20    # "rectF":Landroid/graphics/RectF;
    :cond_3
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v11, 0x1

    aget v6, v6, v11

    if-eqz v6, :cond_6

    .line 318
    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v14, v6

    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v15, v6

    const/16 v17, 0x1

    move-object/from16 v11, p0

    move/from16 v12, v23

    move/from16 v13, v25

    move/from16 v16, v7

    invoke-direct/range {v11 .. v17}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v19

    .line 319
    .restart local v19    # "points":[F
    const/4 v10, 0x2

    .line 321
    .restart local v10    # "numSegments":I
    new-instance v8, Landroid/graphics/Path;

    .end local v8    # "path":Landroid/graphics/Path;
    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 322
    .restart local v8    # "path":Landroid/graphics/Path;
    const/4 v6, 0x0

    aget v6, v19, v6

    const/4 v11, 0x1

    aget v11, v19, v11

    invoke-virtual {v8, v6, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 323
    const/4 v6, 0x2

    aget v6, v19, v6

    const/4 v11, 0x3

    aget v11, v19, v11

    invoke-virtual {v8, v6, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 324
    const/4 v6, 0x4

    aget v6, v19, v6

    const/4 v11, 0x5

    aget v11, v19, v11

    invoke-virtual {v8, v6, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 326
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v11, 0x1

    aget v6, v6, v11

    const/4 v11, 0x2

    if-ne v6, v11, :cond_4

    .line 327
    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 328
    add-int/lit8 v10, v10, 0x1

    .line 331
    :cond_4
    const/4 v9, 0x2

    .line 332
    .restart local v9    # "pathType":I
    new-instance v20, Landroid/graphics/RectF;

    invoke-direct/range {v20 .. v20}, Landroid/graphics/RectF;-><init>()V

    .line 334
    .restart local v20    # "rectF":Landroid/graphics/RectF;
    const/4 v6, 0x1

    move-object/from16 v0, v20

    invoke-virtual {v8, v0, v6}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 335
    move-object/from16 v0, v20

    iget v6, v0, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v20

    iget v11, v0, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v20

    iget v12, v0, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v20

    iget v13, v0, Landroid/graphics/RectF;->bottom:F

    const/high16 v14, 0x40000000    # 2.0f

    div-float v14, v7, v14

    invoke-static {v6, v11, v12, v13, v14}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 336
    new-instance v4, Lcom/cerience/reader/render/PathObj;

    .end local v4    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v6

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v4 .. v13}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 337
    .restart local v4    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    const/16 v11, 0x64

    if-eq v6, v11, :cond_5

    .line 338
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->opacity:I

    int-to-double v11, v6

    const-wide/high16 v13, 0x4059000000000000L    # 100.0

    div-double/2addr v11, v13

    invoke-virtual {v4, v11, v12}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 339
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 341
    :cond_5
    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 342
    move-object/from16 v0, v18

    invoke-static {v0, v5}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 346
    .end local v9    # "pathType":I
    .end local v10    # "numSegments":I
    .end local v19    # "points":[F
    .end local v20    # "rectF":Landroid/graphics/RectF;
    :cond_6
    return-object v18
.end method

.method public getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 8

    .prologue
    .line 96
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 97
    .local v1, "startPt":Lcom/cerience/reader/render/XYPoint;
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    .line 98
    .local v0, "endPt":Lcom/cerience/reader/render/XYPoint;
    new-instance v2, Lcom/cerience/reader/render/XYRect;

    iget v3, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v5, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v6, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iget v6, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v7, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v2
.end method

.method public getDevRects()Ljava/util/Vector;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 105
    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    .line 106
    .local v0, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 107
    return-object v0
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 70
    const/4 v0, 0x4

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 75
    const-string v0, "Line"

    return-object v0
.end method

.method protected getType(I)I
    .locals 2
    .param p1, "subtypeA"    # I

    .prologue
    .line 65
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intent:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/16 v0, 0xb

    :goto_0
    return v0

    :cond_0
    const/16 v0, 0xa

    goto :goto_0
.end method

.method public isSupported()Z
    .locals 1

    .prologue
    .line 60
    const/4 v0, 0x1

    return v0
.end method

.method protected parseIntent(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x6

    .line 396
    const-string v1, "/LineArrow"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 397
    const/4 v0, 0x5

    .line 400
    :cond_0
    :goto_0
    return v0

    .line 398
    :cond_1
    const-string v1, "/LineDimension"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0
.end method

.method protected parseLineEndings(Lcom/cerience/reader/pdf/PDFDict;)[I
    .locals 10
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 405
    const-string v6, "/LE"

    invoke-virtual {p1, v6}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj":Ljava/lang/Object;
    instance-of v6, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_7

    move-object v0, v3

    .line 406
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 407
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    .line 408
    .local v2, "length":I
    if-eq v2, v9, :cond_0

    .line 409
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "Bad line ending array for annotation"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    .line 411
    :cond_0
    new-array v1, v9, [I

    .line 413
    .local v1, "endings":[I
    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj2":Ljava/lang/Object;
    instance-of v6, v4, Ljava/lang/String;

    if-nez v6, :cond_1

    .line 414
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "Bad line ending for annotation"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    :cond_1
    move-object v5, v4

    .line 416
    check-cast v5, Ljava/lang/String;

    .line 417
    .local v5, "s":Ljava/lang/String;
    const-string v6, "/OpenArrow"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 418
    aput v8, v1, v7

    .line 423
    :goto_0
    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    instance-of v6, v4, Ljava/lang/String;

    if-nez v6, :cond_4

    .line 424
    new-instance v6, Ljava/lang/Exception;

    const-string v7, "Bad line ending for annotation"

    invoke-direct {v6, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v6

    .line 419
    :cond_2
    const-string v6, "/ClosedArrow"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 420
    aput v9, v1, v7

    goto :goto_0

    .line 421
    :cond_3
    aput v7, v1, v7

    goto :goto_0

    :cond_4
    move-object v5, v4

    .line 426
    check-cast v5, Ljava/lang/String;

    .line 427
    const-string v6, "/OpenArrow"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 428
    aput v8, v1, v8

    .line 435
    :goto_1
    const/4 v6, 0x5

    iput v6, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intent:I

    .line 438
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "endings":[I
    .end local v2    # "length":I
    .end local v4    # "obj2":Ljava/lang/Object;
    .end local v5    # "s":Ljava/lang/String;
    :goto_2
    return-object v1

    .line 429
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v1    # "endings":[I
    .restart local v2    # "length":I
    .restart local v4    # "obj2":Ljava/lang/Object;
    .restart local v5    # "s":Ljava/lang/String;
    :cond_5
    const-string v6, "/ClosedArrow"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 430
    aput v9, v1, v8

    goto :goto_1

    .line 431
    :cond_6
    aput v7, v1, v8

    goto :goto_1

    .line 438
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "endings":[I
    .end local v2    # "length":I
    .end local v4    # "obj2":Ljava/lang/Object;
    .end local v5    # "s":Ljava/lang/String;
    :cond_7
    const/4 v1, 0x0

    goto :goto_2
.end method

.method public parseLinePoints(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 383
    const-string v3, "/L"

    invoke-virtual {p0, p1, v3}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->parseRect(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    .line 385
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v3

    iget v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 386
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 387
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 388
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->userLineRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v0, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->cvtScaledUserToDev(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 389
    .local v2, "pt2":Lcom/cerience/reader/render/XYPoint;
    const/4 v3, 0x1

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-direct {p0, v3, v4, v5}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    .line 390
    const/4 v3, 0x2

    iget v4, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v5, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-direct {p0, v3, v4, v5}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    .line 392
    .end local v0    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    .end local v1    # "pt1":Lcom/cerience/reader/render/XYPoint;
    .end local v2    # "pt2":Lcom/cerience/reader/render/XYPoint;
    :cond_0
    return-void
.end method

.method public setDevRect(Lcom/cerience/reader/render/XYRect;)V
    .locals 16
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 112
    const/4 v1, 0x1

    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v14

    .line 113
    .local v14, "startPt":Lcom/cerience/reader/render/XYPoint;
    const/4 v1, 0x2

    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->setDevPoint(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v9

    .line 116
    .local v9, "endPt":Lcom/cerience/reader/render/XYPoint;
    new-instance v12, Lcom/cerience/reader/render/XYRect;

    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-direct {v12, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 117
    .local v12, "padRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intent:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 118
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x40855555

    mul-float v6, v1, v2

    .line 120
    .local v6, "strokeWidth":F
    iget v1, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, v14, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v1, v2

    add-int/lit8 v15, v1, 0x1

    .line 121
    .local v15, "width":I
    iget v1, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, v14, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v1, v2

    add-int/lit8 v10, v1, 0x1

    .line 122
    .local v10, "height":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-eqz v1, :cond_0

    .line 123
    iget v1, v14, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v2, v1

    iget v1, v14, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v3, v1

    int-to-float v4, v15

    int-to-float v5, v10

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v13

    .line 124
    .local v13, "points":[F
    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getArrowRect([F)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 125
    .local v8, "arrowRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v12, v8}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 127
    .end local v8    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    .end local v13    # "points":[F
    :cond_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    if-eqz v1, :cond_1

    .line 128
    iget v1, v9, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v2, v1

    iget v1, v9, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v3, v1

    int-to-float v4, v15

    int-to-float v5, v10

    const/4 v7, 0x1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v13

    .line 129
    .restart local v13    # "points":[F
    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getArrowRect([F)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 130
    .restart local v8    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v12, v8}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 135
    .end local v6    # "strokeWidth":F
    .end local v8    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    .end local v10    # "height":I
    .end local v13    # "points":[F
    .end local v15    # "width":I
    :cond_1
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const v2, 0x40855555

    mul-float/2addr v1, v2

    float-to-int v1, v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v11, v1, 0x5

    .line 136
    .local v11, "pad":I
    iget v1, v12, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v11

    iput v1, v12, Lcom/cerience/reader/render/XYRect;->x:I

    .line 137
    iget v1, v12, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v11

    iput v1, v12, Lcom/cerience/reader/render/XYRect;->y:I

    .line 138
    iget v1, v12, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v2, v11, 0x2

    add-int/2addr v1, v2

    iput v1, v12, Lcom/cerience/reader/render/XYRect;->width:I

    .line 139
    iget v1, v12, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v2, v11, 0x2

    add-int/2addr v1, v2

    iput v1, v12, Lcom/cerience/reader/render/XYRect;->height:I

    .line 140
    move-object/from16 v0, p0

    invoke-super {v0, v12}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 141
    return-void
.end method

.method public setLineEndings(II)V
    .locals 3
    .param p1, "start"    # I
    .param p2, "stop"    # I

    .prologue
    const/4 v0, 0x0

    .line 255
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    if-nez v1, :cond_0

    .line 256
    const/4 v1, 0x2

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    .line 258
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    aput p1, v1, v0

    .line 259
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v2, 0x1

    aput p2, v1, v2

    .line 260
    if-nez p1, :cond_1

    if-nez p2, :cond_1

    :goto_0
    iput v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intent:I

    .line 261
    return-void

    .line 260
    :cond_1
    const/4 v0, 0x5

    goto :goto_0
.end method

.method protected updateBoundingRect(FF)V
    .locals 16
    .param p1, "oldWidth"    # F
    .param p2, "newWidth"    # F

    .prologue
    .line 171
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v9

    .line 172
    .local v9, "devR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->type:I

    const/16 v2, 0xb

    if-ne v1, v2, :cond_1

    .line 174
    const/high16 v1, 0x3f800000    # 1.0f

    move/from16 v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x40855555

    mul-float v6, v1, v2

    .line 176
    .local v6, "strokeWidth":F
    const/4 v1, 0x1

    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v14

    .line 177
    .local v14, "startPt":Lcom/cerience/reader/render/XYPoint;
    const/4 v1, 0x2

    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getDevPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v10

    .line 178
    .local v10, "endPt":Lcom/cerience/reader/render/XYPoint;
    iget v1, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, v14, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v1, v2

    add-int/lit8 v15, v1, 0x1

    .line 179
    .local v15, "width":I
    iget v1, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, v14, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v1, v2

    add-int/lit8 v11, v1, 0x1

    .line 180
    .local v11, "height":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-eqz v1, :cond_0

    .line 181
    iget v1, v14, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v2, v1

    iget v1, v14, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v3, v1

    int-to-float v4, v15

    int-to-float v5, v11

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v13

    .line 182
    .local v13, "points":[F
    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getArrowRect([F)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 183
    .local v8, "arrowRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v9, v8}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 185
    .end local v8    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    .end local v13    # "points":[F
    :cond_0
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    if-eqz v1, :cond_1

    .line 186
    iget v1, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v2, v1

    iget v1, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v3, v1

    int-to-float v4, v15

    int-to-float v5, v11

    const/4 v7, 0x1

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->calcArrow(FFFFFZ)[F

    move-result-object v13

    .line 187
    .restart local v13    # "points":[F
    move-object/from16 v0, p0

    invoke-direct {v0, v13}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getArrowRect([F)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 188
    .restart local v8    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v9, v8}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 192
    .end local v6    # "strokeWidth":F
    .end local v8    # "arrowRect":Lcom/cerience/reader/render/XYRect;
    .end local v10    # "endPt":Lcom/cerience/reader/render/XYPoint;
    .end local v11    # "height":I
    .end local v13    # "points":[F
    .end local v14    # "startPt":Lcom/cerience/reader/render/XYPoint;
    .end local v15    # "width":I
    :cond_1
    const v1, 0x40855555

    mul-float v1, v1, p2

    float-to-int v1, v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v12, v1, 0x5

    .line 193
    .local v12, "pad":I
    iget v1, v9, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v12

    iput v1, v9, Lcom/cerience/reader/render/XYRect;->x:I

    .line 194
    iget v1, v9, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v12

    iput v1, v9, Lcom/cerience/reader/render/XYRect;->y:I

    .line 195
    iget v1, v9, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v2, v12, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lcom/cerience/reader/render/XYRect;->width:I

    .line 196
    iget v1, v9, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v2, v12, 0x2

    add-int/2addr v1, v2

    iput v1, v9, Lcom/cerience/reader/render/XYRect;->height:I

    .line 198
    move-object/from16 v0, p0

    invoke-super {v0, v9}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 199
    return-void
.end method

.method protected userToDevPoint(II)Lcom/cerience/reader/render/XYPoint;
    .locals 4
    .param p1, "userX"    # I
    .param p2, "userY"    # I

    .prologue
    .line 251
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    int-to-float v1, p1

    int-to-float v2, p2

    iget v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->pageNum:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->cvtUserToDev(FFI)Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    return-object v0
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 10
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x1

    const/16 v8, 0x20

    const/4 v7, 0x2

    const/16 v6, 0x64

    const/4 v5, 0x4

    .line 443
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 446
    iget v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_0

    .line 447
    const-string v3, "/BS<<"

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 448
    const-string v3, "/W "

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 449
    iget v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->borderWidth:F

    const/4 v4, 0x3

    invoke-static {v3, v4}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 450
    const-string v3, ">>"

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 453
    :cond_0
    invoke-direct {p0, v9}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getUserPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 454
    .local v1, "pt1":Lcom/cerience/reader/render/XYPoint;
    invoke-direct {p0, v7}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->getUserPoint(I)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    .line 455
    .local v2, "pt2":Lcom/cerience/reader/render/XYPoint;
    const-string v3, "/L["

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 456
    iget v3, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    invoke-static {v3, v5, v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 457
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 458
    iget v3, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v3, v5, v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 459
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 460
    iget v3, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    invoke-static {v3, v5, v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 461
    invoke-virtual {p1, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 462
    iget v3, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v3, v5, v6}, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 463
    const/16 v3, 0x5d

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 465
    iget v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->intent:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_1

    .line 466
    const-string v3, "/IT/LineArrow"

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 467
    const-string v3, "/LE["

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 468
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v7, :cond_2

    .line 476
    const/16 v3, 0x5d

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    .line 478
    .end local v0    # "i":I
    :cond_1
    return-void

    .line 469
    .restart local v0    # "i":I
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    aget v3, v3, v0

    if-ne v3, v9, :cond_3

    .line 470
    const-string v3, "/OpenArrow"

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 468
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 471
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfLineAnnot;->lineEndings:[I

    aget v3, v3, v0

    if-ne v3, v7, :cond_4

    .line 472
    const-string v3, "/ClosedArrow"

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_1

    .line 474
    :cond_4
    const-string v3, "/None"

    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_1
.end method
