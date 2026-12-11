.class Lcom/cerience/reader/cpdf/ButtonRenderer;
.super Lcom/cerience/reader/cpdf/TextRenderer;
.source "WidgetRenderer.java"


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 1
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 289
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 290
    const/16 v0, 0x11

    iput v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->align:I

    .line 291
    return-void
.end method

.method private isCrossMark()Z
    .locals 2

    .prologue
    .line 298
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    const-string v1, "8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isRoundRadioButton()Z
    .locals 2

    .prologue
    .line 294
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const v1, 0x8000

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    const-string v1, "l"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method protected adjustVertAlignment(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;F)V
    .locals 8
    .param p2, "textRect"    # Lcom/cerience/reader/render/XYRect;
    .param p3, "curY"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/TextObj;",
            ">;",
            "Lcom/cerience/reader/render/XYRect;",
            "F)V"
        }
    .end annotation

    .prologue
    .local p1, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 443
    invoke-virtual {p1, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/TextObj;

    .line 444
    .local v2, "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfFont;->getAscent()I

    move-result v0

    .line 445
    .local v0, "ascent":I
    iget v5, p2, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v5, v0

    div-int/lit8 v5, v5, 0x2

    add-int v1, v0, v5

    .line 446
    .local v1, "baseline":I
    iget v5, p2, Lcom/cerience/reader/render/XYRect;->y:I

    add-int v3, v5, v1

    .line 447
    .local v3, "y":I
    iget-object v5, v2, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v5, v5, v7

    sub-int v4, v3, v5

    .line 448
    .local v4, "yOffset":I
    iget-object v5, v2, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aput v3, v5, v7

    .line 449
    invoke-virtual {p0, v6, v4}, Lcom/cerience/reader/cpdf/ButtonRenderer;->translateCharObjs(II)V

    .line 450
    return-void
.end method

.method protected calcAutoFontSize()F
    .locals 6

    .prologue
    .line 313
    iget-object v3, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 315
    .local v2, "userR":Lcom/cerience/reader/render/XYRect;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    const/4 v0, 0x4

    .line 316
    .local v0, "count":I
    :goto_0
    iget v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    int-to-float v4, v0

    iget-object v5, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserBorderWidth()F

    move-result v5

    mul-float/2addr v4, v5

    sub-float v1, v3, v4

    .line 318
    .local v1, "fontSize":F
    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_0

    const/high16 v1, 0x40800000    # 4.0f

    .line 319
    :cond_0
    return v1

    .line 315
    .end local v0    # "count":I
    .end local v1    # "fontSize":F
    :cond_1
    const/4 v0, 0x6

    goto :goto_0
.end method

.method createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "fontSize"    # F
    .param p3, "color"    # I

    .prologue
    .line 303
    const-string v0, "ZapfDingbats"

    const/high16 v1, -0x1000000

    invoke-super {p0, v0, p2, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v0

    return-object v0
.end method

.method public getCharObjRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 1
    .param p1, "pos"    # I

    .prologue
    .line 308
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method protected renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V
    .locals 24
    .param p1, "clipBox"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "devR"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "Lcom/cerience/reader/render/XYRect;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 405
    .local p3, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ButtonRenderer;->isRoundRadioButton()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 406
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v16

    .line 407
    .local v16, "borderStyle":I
    const/4 v2, 0x4

    move/from16 v0, v16

    if-eq v0, v2, :cond_0

    const/4 v2, 0x3

    move/from16 v0, v16

    if-ne v0, v2, :cond_1

    .line 408
    :cond_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v4

    .line 409
    .local v4, "strokeWidth":F
    move-object/from16 v0, p2

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p2

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v6

    add-int/lit8 v2, v2, -0x1

    int-to-float v0, v2

    move/from16 v20, v0

    .line 410
    .local v20, "x2":F
    move-object/from16 v0, p2

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p2

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v6

    add-int/lit8 v2, v2, -0x1

    int-to-float v0, v2

    move/from16 v22, v0

    .line 411
    .local v22, "y2":F
    move-object/from16 v0, p2

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v2, v2

    add-float v2, v2, v20

    const/high16 v6, 0x40000000    # 2.0f

    div-float v21, v2, v6

    .line 412
    .local v21, "xMid":F
    move-object/from16 v0, p2

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v2

    add-float v2, v2, v22

    const/high16 v6, 0x40000000    # 2.0f

    div-float v23, v2, v6

    .line 413
    .local v23, "yMid":F
    move-object/from16 v0, p2

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, p2

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v2, v6

    const/high16 v6, 0x40400000    # 3.0f

    mul-float/2addr v6, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float v19, v2, v6

    .line 414
    .local v19, "radius":F
    new-instance v18, Landroid/graphics/RectF;

    sub-float v2, v21, v19

    sub-float v6, v23, v19

    add-float v7, v21, v19

    add-float v8, v23, v19

    move-object/from16 v0, v18

    invoke-direct {v0, v2, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 417
    .local v18, "r":Landroid/graphics/RectF;
    const/4 v2, 0x4

    move/from16 v0, v16

    if-ne v0, v2, :cond_2

    .line 418
    const v3, -0x7f7f80

    .line 419
    .local v3, "upperColor":I
    const v17, -0x373738

    .line 425
    .local v17, "lowerColor":I
    :goto_0
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 426
    .local v5, "path":Landroid/graphics/Path;
    const/high16 v2, 0x43070000    # 135.0f

    const/high16 v6, 0x43340000    # 180.0f

    move-object/from16 v0, v18

    invoke-virtual {v5, v0, v2, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 427
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 428
    .local v1, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p3

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 430
    new-instance v5, Landroid/graphics/Path;

    .end local v5    # "path":Landroid/graphics/Path;
    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 431
    .restart local v5    # "path":Landroid/graphics/Path;
    const v2, 0x439d8000    # 315.0f

    const/high16 v6, 0x43340000    # 180.0f

    move-object/from16 v0, v18

    invoke-virtual {v5, v0, v2, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 432
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    const/4 v11, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v6, v1

    move-object/from16 v7, p1

    move/from16 v8, v17

    move v9, v4

    move-object v10, v5

    invoke-direct/range {v6 .. v15}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 433
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p3

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 438
    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v3    # "upperColor":I
    .end local v4    # "strokeWidth":F
    .end local v5    # "path":Landroid/graphics/Path;
    .end local v16    # "borderStyle":I
    .end local v17    # "lowerColor":I
    .end local v18    # "r":Landroid/graphics/RectF;
    .end local v19    # "radius":F
    .end local v20    # "x2":F
    .end local v21    # "xMid":F
    .end local v22    # "y2":F
    .end local v23    # "yMid":F
    :cond_1
    :goto_1
    return-void

    .line 421
    .restart local v4    # "strokeWidth":F
    .restart local v16    # "borderStyle":I
    .restart local v18    # "r":Landroid/graphics/RectF;
    .restart local v19    # "radius":F
    .restart local v20    # "x2":F
    .restart local v21    # "xMid":F
    .restart local v22    # "y2":F
    .restart local v23    # "yMid":F
    :cond_2
    const/4 v3, -0x1

    .line 422
    .restart local v3    # "upperColor":I
    const/high16 v17, -0x410000

    .restart local v17    # "lowerColor":I
    goto :goto_0

    .line 436
    .end local v3    # "upperColor":I
    .end local v4    # "strokeWidth":F
    .end local v16    # "borderStyle":I
    .end local v17    # "lowerColor":I
    .end local v18    # "r":Landroid/graphics/RectF;
    .end local v19    # "radius":F
    .end local v20    # "x2":F
    .end local v21    # "xMid":F
    .end local v22    # "y2":F
    .end local v23    # "yMid":F
    :cond_3
    invoke-super/range {p0 .. p3}, Lcom/cerience/reader/cpdf/TextRenderer;->renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V

    goto :goto_1
.end method

.method public renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 28
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;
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
    .line 328
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v23

    .line 329
    .local v23, "strokeWidth":F
    const/high16 v5, 0x40000000    # 2.0f

    div-float v17, v23, v5

    .line 330
    .local v17, "halfStrokeWidth":F
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, -0x1

    int-to-float v0, v5

    move/from16 v24, v0

    .line 331
    .local v24, "x2":F
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    add-int/lit8 v5, v5, -0x1

    int-to-float v0, v5

    move/from16 v26, v0

    .line 332
    .local v26, "y2":F
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v5, v5

    add-float v5, v5, v24

    const/high16 v6, 0x40000000    # 2.0f

    div-float v25, v5, v6

    .line 333
    .local v25, "xMid":F
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v5, v5

    add-float v5, v5, v26

    const/high16 v6, 0x40000000    # 2.0f

    div-float v27, v5, v6

    .line 334
    .local v27, "yMid":F
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v5, v5

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v6, v6

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v23, v8

    move/from16 v0, v24

    move/from16 v1, v26

    invoke-static {v5, v6, v0, v1, v8}, Lcom/cerience/reader/cpdf/PdfUtils;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 337
    .local v4, "clipBox":Lcom/cerience/reader/render/XYRect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ButtonRenderer;->isRoundRadioButton()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 338
    new-instance v22, Ljava/util/Vector;

    invoke-direct/range {v22 .. v22}, Ljava/util/Vector;-><init>()V

    .line 339
    .local v22, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, p1

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float v21, v5, v17

    .line 341
    .local v21, "radius":F
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFillColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v13

    .line 342
    .local v13, "fillColor":Lcom/cerience/reader/cpdf/PdfColor;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v14

    .line 343
    .local v14, "foreColor":Lcom/cerience/reader/cpdf/PdfColor;
    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    if-eqz v5, :cond_0

    .line 344
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 345
    .local v7, "path":Landroid/graphics/Path;
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v0, v25

    move/from16 v1, v27

    move/from16 v2, v21

    invoke-virtual {v7, v0, v1, v2, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 346
    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    .line 347
    new-instance v3, Lcom/cerience/reader/render/PathObj;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 348
    .local v3, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 351
    .end local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v7    # "path":Landroid/graphics/Path;
    :cond_0
    invoke-virtual {v14}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    if-eqz v5, :cond_1

    .line 352
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 353
    .restart local v7    # "path":Landroid/graphics/Path;
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v0, v25

    move/from16 v1, v27

    move/from16 v2, v21

    invoke-virtual {v7, v0, v1, v2, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 354
    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    .line 355
    new-instance v3, Lcom/cerience/reader/render/PathObj;

    invoke-virtual {v14}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move/from16 v6, v23

    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 356
    .restart local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 360
    .end local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v7    # "path":Landroid/graphics/Path;
    :cond_1
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v22

    invoke-virtual {v0, v4, v1, v2}, Lcom/cerience/reader/cpdf/ButtonRenderer;->renderBorderStyle(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;Ljava/util/Vector;)V

    .line 362
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v16

    .line 363
    .local v16, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v16, :cond_2

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v6, v6, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 364
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 365
    .restart local v7    # "path":Landroid/graphics/Path;
    const/high16 v5, 0x40000000    # 2.0f

    div-float v21, v21, v5

    .line 366
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move/from16 v0, v25

    move/from16 v1, v27

    move/from16 v2, v21

    invoke-virtual {v7, v0, v1, v2, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 367
    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    .line 368
    new-instance v3, Lcom/cerience/reader/render/PathObj;

    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 369
    .restart local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 394
    .end local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v7    # "path":Landroid/graphics/Path;
    .end local v13    # "fillColor":Lcom/cerience/reader/cpdf/PdfColor;
    .end local v14    # "foreColor":Lcom/cerience/reader/cpdf/PdfColor;
    .end local v16    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v21    # "radius":F
    :cond_2
    :goto_0
    return-object v22

    .line 371
    .end local v22    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ButtonRenderer;->isCrossMark()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 372
    invoke-super/range {p0 .. p3}, Lcom/cerience/reader/cpdf/TextRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v22

    .line 373
    .restart local v22    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v16

    .line 374
    .restart local v16    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v16, :cond_2

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v6, v6, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 376
    move/from16 v15, v23

    .line 377
    .local v15, "fullBorderWidth":F
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v5

    const/4 v6, 0x4

    if-eq v5, v6, :cond_4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_5

    .line 378
    :cond_4
    add-float v15, v15, v23

    .line 379
    :cond_5
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v15

    sub-float/2addr v5, v6

    const/high16 v6, 0x40c80000    # 6.25f

    sub-float/2addr v5, v6

    float-to-int v0, v5

    move/from16 v20, v0

    .line 380
    .local v20, "minWidth":I
    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v15

    sub-float/2addr v5, v6

    const/high16 v6, 0x40c80000    # 6.25f

    sub-float/2addr v5, v6

    float-to-int v0, v5

    move/from16 v19, v0

    .line 381
    .local v19, "minHeight":I
    move/from16 v0, v20

    move/from16 v1, v19

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v18, v5, v6

    .line 382
    .local v18, "minDim":F
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 383
    .restart local v7    # "path":Landroid/graphics/Path;
    sub-float v5, v25, v18

    sub-float v6, v27, v18

    invoke-virtual {v7, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 384
    add-float v5, v25, v18

    add-float v6, v27, v18

    invoke-virtual {v7, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 385
    sub-float v5, v25, v18

    add-float v6, v27, v18

    invoke-virtual {v7, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 386
    add-float v5, v25, v18

    sub-float v6, v27, v18

    invoke-virtual {v7, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 387
    new-instance v3, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/ButtonRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    const v6, 0x40855555

    const/4 v8, 0x2

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v3 .. v12}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 388
    .restart local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 392
    .end local v3    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v7    # "path":Landroid/graphics/Path;
    .end local v15    # "fullBorderWidth":F
    .end local v16    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v18    # "minDim":F
    .end local v19    # "minHeight":I
    .end local v20    # "minWidth":I
    .end local v22    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_6
    invoke-super/range {p0 .. p3}, Lcom/cerience/reader/cpdf/TextRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v22

    .restart local v22    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    goto/16 :goto_0
.end method

.method public renderToStream(Lcom/cerience/reader/render/XYRect;)[B
    .locals 1
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 400
    const/4 v0, 0x0

    return-object v0
.end method
