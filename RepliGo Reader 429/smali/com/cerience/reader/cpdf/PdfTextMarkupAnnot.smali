.class public Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;
.super Lcom/cerience/reader/cpdf/PdfMarkupAnnot;
.source "PdfTextMarkupAnnot.java"


# static fields
.field public static final CROSSOUT_OFFSET_PERCENT:I = 0x2b

.field protected static final TEXT_BASELINE_BOTTOM:I = 0x0

.field protected static final TEXT_BASELINE_LEFT:I = 0x3

.field protected static final TEXT_BASELINE_RIGHT:I = 0x2

.field protected static final TEXT_BASELINE_TOP:I = 0x1

.field public static final UNDERLINE_OFFSET_PERCENT:I = 0xd


# instance fields
.field public devRects:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation
.end field

.field public quadPoints:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation
.end field

.field public wModes:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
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
    .line 51
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 52
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->parseQuadPoints(Lcom/cerience/reader/pdf/PDFDict;)Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->quadPoints:Ljava/util/Vector;

    .line 53
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 10
    .param p1, "typeA"    # I
    .param p2, "subjectA"    # Ljava/lang/String;
    .param p5, "rotateA"    # I
    .param p6, "pageNumA"    # I
    .param p7, "authorA"    # Ljava/lang/String;
    .param p8, "colorA"    # I
    .param p9, "widthA"    # F
    .param p10, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;",
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;II",
            "Ljava/lang/String;",
            "IF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")V"
        }
    .end annotation

    .prologue
    .line 45
    .local p3, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    .local p4, "wModesA":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v7, p8

    move/from16 v8, p9

    move-object/from16 v9, p10

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 46
    invoke-virtual {p0, p3}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->makeScalarRects(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    .line 47
    iput-object p4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    .line 48
    return-void
.end method

.method private getTextMarkupLine(Lcom/cerience/reader/render/XYRect;I)Lcom/cerience/reader/render/XYRect;
    .locals 13
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "wMode"    # I

    .prologue
    const/4 v11, 0x3

    const/4 v10, 0x2

    .line 367
    const/4 v2, 0x0

    .line 368
    .local v2, "x1":I
    const/4 v3, 0x0

    .line 369
    .local v3, "x2":I
    const/4 v5, 0x0

    .line 370
    .local v5, "y1":I
    const/4 v6, 0x0

    .line 371
    .local v6, "y2":I
    const/4 v1, 0x0

    .line 372
    .local v1, "offset":I
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getTextBaseline(I)I

    move-result v0

    .line 373
    .local v0, "dir":I
    if-nez v0, :cond_2

    .line 374
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 375
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v3, v2, v8

    .line 376
    iget v6, p1, Lcom/cerience/reader/render/XYRect;->y:I

    move v5, v6

    .line 377
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 394
    :cond_0
    :goto_0
    iget v8, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v9, 0xc

    if-ne v8, v9, :cond_5

    .line 395
    mul-int/lit8 v8, v1, 0x2b

    div-int/lit8 v1, v8, 0x64

    .line 400
    :goto_1
    if-eq v0, v10, :cond_1

    if-ne v0, v11, :cond_6

    .line 402
    :cond_1
    move v4, v1

    .line 403
    .local v4, "xOffset":I
    const/4 v7, 0x0

    .line 408
    .local v7, "yOffset":I
    :goto_2
    new-instance v8, Lcom/cerience/reader/render/XYRect;

    add-int v9, v2, v4

    add-int v10, v5, v7

    sub-int v11, v3, v2

    sub-int v12, v6, v5

    invoke-direct {v8, v9, v10, v11, v12}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v8

    .line 378
    .end local v4    # "xOffset":I
    .end local v7    # "yOffset":I
    :cond_2
    const/4 v8, 0x1

    if-ne v0, v8, :cond_3

    .line 379
    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 380
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v3, v2, v8

    .line 381
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v9, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v6, v8, v9

    move v5, v6

    .line 382
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->height:I

    neg-int v1, v8

    .line 383
    goto :goto_0

    :cond_3
    if-ne v0, v10, :cond_4

    .line 384
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v3, v8, v9

    move v2, v3

    .line 385
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 386
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v6, v5, v8

    .line 387
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->width:I

    neg-int v1, v8

    .line 388
    goto :goto_0

    :cond_4
    if-ne v0, v11, :cond_0

    .line 389
    iget v3, p1, Lcom/cerience/reader/render/XYRect;->x:I

    move v2, v3

    .line 390
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 391
    iget v8, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v6, v5, v8

    .line 392
    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_0

    .line 397
    :cond_5
    mul-int/lit8 v8, v1, 0xd

    div-int/lit8 v1, v8, 0x64

    goto :goto_1

    .line 405
    :cond_6
    const/4 v4, 0x0

    .line 406
    .restart local v4    # "xOffset":I
    move v7, v1

    .restart local v7    # "yOffset":I
    goto :goto_2
.end method


# virtual methods
.method protected calcBoundingRect(Ljava/util/Vector;F)Lcom/cerience/reader/render/XYRect;
    .locals 10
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
    .line 155
    .local p1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    .line 156
    .local v1, "numRects":I
    const v4, 0x7fffffff

    .line 157
    .local v4, "xMin":I
    const v6, 0x7fffffff

    .line 158
    .local v6, "yMin":I
    const/high16 v3, -0x80000000

    .line 159
    .local v3, "xMax":I
    const/high16 v5, -0x80000000

    .line 160
    .local v5, "yMax":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 167
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    sub-int v8, v3, v4

    sub-int v9, v5, v6

    invoke-direct {v7, v4, v6, v8, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v7

    .line 161
    :cond_0
    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v7}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 162
    .local v2, "tempRect":Lcom/cerience/reader/render/XYRect;
    iget v7, v2, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 163
    iget v7, v2, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 164
    iget v7, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 165
    iget v7, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 160
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public contains(IIZ)Z
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "readMode"    # Z

    .prologue
    .line 101
    if-eqz p3, :cond_1

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v0

    .line 102
    .local v0, "annotRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    :goto_0
    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYRect;>;"
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 108
    const/4 v3, 0x0

    :goto_1
    return v3

    .line 101
    .end local v0    # "annotRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYRect;>;"
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v0

    goto :goto_0

    .line 103
    .restart local v0    # "annotRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v1    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYRect;>;"
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/XYRect;

    .line 104
    .local v2, "r":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/render/XYRect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 105
    const/4 v3, 0x1

    goto :goto_1
.end method

.method protected createAppearanceStream()Ljava/lang/String;
    .locals 12

    .prologue
    const/16 v11, 0x20

    const/4 v10, 0x4

    const/16 v9, 0x64

    .line 280
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 281
    .local v2, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getQuadPoints()Ljava/util/Vector;

    move-result-object v5

    .line 282
    .local v5, "userRs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v3

    .line 285
    .local v3, "size":I
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 286
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 287
    const-string v7, " RG\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 289
    :cond_0
    iget v7, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->borderWidth:F

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 290
    const-string v7, " w\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 292
    iget v7, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->opacity:I

    if-eq v7, v9, :cond_1

    .line 293
    const-string v7, "/R0 gs\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 295
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v3, :cond_2

    .line 309
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 296
    :cond_2
    invoke-virtual {v5, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 297
    .local v4, "userR":Lcom/cerience/reader/render/XYRect;
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    if-nez v7, :cond_3

    const/4 v6, 0x0

    .line 298
    .local v6, "wMode":I
    :goto_1
    invoke-direct {p0, v4, v6}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getTextMarkupLine(Lcom/cerience/reader/render/XYRect;I)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 299
    .local v1, "r":Lcom/cerience/reader/render/XYRect;
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-static {v7, v10, v9}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 300
    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 301
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v7, v10, v9}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 302
    const-string v7, " m\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 303
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    invoke-static {v7, v10, v9}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 304
    invoke-virtual {v2, v11}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 305
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    invoke-static {v7, v10, v9}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 306
    const-string v7, " l\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 307
    const-string v7, "S\n"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 295
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 297
    .end local v1    # "r":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "wMode":I
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    invoke-virtual {v7, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_1
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 19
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
    .line 182
    new-instance v12, Ljava/util/Vector;

    invoke-direct {v12}, Ljava/util/Vector;-><init>()V

    .line 183
    .local v12, "pathObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v15, v3

    .line 184
    .local v15, "x1":F
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v0, v3

    move/from16 v17, v0

    .line 185
    .local v17, "y1":F
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x1

    int-to-float v0, v3

    move/from16 v16, v0

    .line 186
    .local v16, "x2":F
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v7

    add-int/lit8 v3, v3, -0x1

    int-to-float v0, v3

    move/from16 v18, v0

    .line 188
    .local v18, "y2":F
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 193
    .local v5, "path":Landroid/graphics/Path;
    if-nez p3, :cond_0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    if-nez v3, :cond_3

    :cond_0
    const/4 v14, 0x0

    .line 194
    .local v14, "wMode":I
    :goto_0
    const/4 v6, 0x2

    .line 195
    .local v6, "pathType":I
    const v4, 0x40855555

    .line 196
    .local v4, "strokeWidth":F
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v7, v7

    move-object/from16 v0, p1

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    int-to-float v8, v8

    move-object/from16 v0, p1

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v10, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v9, v10

    int-to-float v9, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v4, v10

    invoke-static {v3, v7, v8, v9, v10}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 198
    .local v2, "clipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v7, 0xc

    if-ne v3, v7, :cond_4

    .line 199
    const/16 v13, 0x2b

    .line 203
    .local v13, "percent":I
    :goto_1
    if-eqz v14, :cond_1

    if-eqz p3, :cond_5

    .line 205
    :cond_1
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/2addr v3, v13

    div-int/lit8 v11, v3, 0x64

    .line 206
    .local v11, "offset":I
    int-to-float v3, v11

    sub-float v3, v18, v3

    invoke-virtual {v5, v15, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 207
    int-to-float v3, v11

    sub-float v3, v18, v3

    move/from16 v0, v16

    invoke-virtual {v5, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 214
    :goto_2
    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 216
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 217
    .local v1, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->opacity:I

    const/16 v7, 0x64

    if-eq v3, v7, :cond_2

    .line 218
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->opacity:I

    int-to-double v7, v3

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    div-double/2addr v7, v9

    invoke-virtual {v1, v7, v8}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 219
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 221
    :cond_2
    invoke-virtual {v12, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 222
    invoke-static {v12, v2}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 224
    return-object v12

    .line 193
    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v2    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .end local v4    # "strokeWidth":F
    .end local v6    # "pathType":I
    .end local v11    # "offset":I
    .end local v13    # "percent":I
    .end local v14    # "wMode":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    move/from16 v0, p2

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto/16 :goto_0

    .line 201
    .restart local v2    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v4    # "strokeWidth":F
    .restart local v6    # "pathType":I
    .restart local v14    # "wMode":I
    :cond_4
    const/16 v13, 0xd

    .restart local v13    # "percent":I
    goto :goto_1

    .line 210
    :cond_5
    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/2addr v3, v13

    div-int/lit8 v11, v3, 0x64

    .line 211
    .restart local v11    # "offset":I
    int-to-float v3, v11

    sub-float v3, v16, v3

    move/from16 v0, v17

    invoke-virtual {v5, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 212
    int-to-float v3, v11

    sub-float v3, v16, v3

    move/from16 v0, v18

    invoke-virtual {v5, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2
.end method

.method public bridge synthetic getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method public getDevRects()Ljava/util/Vector;
    .locals 7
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
    .line 113
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    if-nez v5, :cond_1

    .line 114
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v5

    iget v6, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->pageNum:I

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v5

    if-nez v5, :cond_0

    .line 115
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 126
    :goto_0
    return-object v5

    .line 117
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getQuadPoints()Ljava/util/Vector;

    move-result-object v2

    .line 118
    .local v2, "qp":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v3

    .line 119
    .local v3, "size":I
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5, v3}, Ljava/util/Vector;-><init>(I)V

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    .line 120
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v3, :cond_2

    .line 126
    .end local v1    # "i":I
    .end local v2    # "qp":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v3    # "size":I
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    goto :goto_0

    .line 121
    .restart local v1    # "i":I
    .restart local v2    # "qp":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v3    # "size":I
    :cond_2
    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 122
    .local v4, "userR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 123
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    invoke-virtual {v5, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 120
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public bridge synthetic getIRTRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getIRTRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNumAppearanceRefs()I
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getNumAppearanceRefs()I

    move-result v0

    return v0
.end method

.method public getQuadPoints()Ljava/util/Vector;
    .locals 6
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
    .line 138
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->quadPoints:Ljava/util/Vector;

    if-nez v4, :cond_0

    .line 139
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->quadPoints:Ljava/util/Vector;

    .line 140
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v4

    iget v5, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->pageNum:I

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 141
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v2

    .line 142
    .local v2, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v2, :cond_1

    .line 150
    .end local v1    # "i":I
    .end local v2    # "size":I
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->quadPoints:Ljava/util/Vector;

    return-object v4

    .line 143
    .restart local v1    # "i":I
    .restart local v2    # "size":I
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devRects:Ljava/util/Vector;

    invoke-virtual {v4, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/XYRect;

    .line 145
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-super {p0, v0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 146
    .local v3, "userR":Lcom/cerience/reader/render/XYRect;
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->quadPoints:Ljava/util/Vector;

    invoke-virtual {v4, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 142
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public bridge synthetic getReflowRects()Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 79
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 80
    const/16 v0, 0xa

    .line 84
    :goto_0
    return v0

    .line 81
    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 82
    const/16 v0, 0xc

    goto :goto_0

    .line 84
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 89
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    .line 90
    const-string v0, "Underline"

    .line 96
    :goto_0
    return-object v0

    .line 91
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_1

    .line 92
    const-string v0, "Squiggly"

    goto :goto_0

    .line 93
    :cond_1
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_2

    .line 94
    const-string v0, "StrikeOut"

    goto :goto_0

    .line 96
    :cond_2
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getSubtypeName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method protected getTextBaseline(I)I
    .locals 6
    .param p1, "wMode"    # I

    .prologue
    const/16 v5, 0x10e

    const/16 v4, 0xb4

    const/16 v3, 0x5a

    const/4 v2, 0x1

    .line 412
    const/4 v0, 0x0

    .line 413
    .local v0, "dir":I
    if-nez p1, :cond_0

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-eqz v1, :cond_1

    :cond_0
    if-ne p1, v2, :cond_3

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-ne v1, v5, :cond_3

    .line 414
    :cond_1
    const/4 v0, 0x0

    .line 422
    :cond_2
    :goto_0
    return v0

    .line 415
    :cond_3
    if-nez p1, :cond_4

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-eq v1, v4, :cond_5

    :cond_4
    if-ne p1, v2, :cond_6

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-ne v1, v3, :cond_6

    .line 416
    :cond_5
    const/4 v0, 0x1

    .line 417
    goto :goto_0

    :cond_6
    if-nez p1, :cond_7

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-eq v1, v3, :cond_8

    :cond_7
    if-ne p1, v2, :cond_9

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-nez v1, :cond_9

    .line 418
    :cond_8
    const/4 v0, 0x2

    .line 419
    goto :goto_0

    :cond_9
    if-nez p1, :cond_a

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-eq v1, v5, :cond_b

    :cond_a
    if-ne p1, v2, :cond_2

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->rotate:I

    if-ne v1, v4, :cond_2

    .line 420
    :cond_b
    const/4 v0, 0x3

    goto :goto_0
.end method

.method protected getType(I)I
    .locals 3
    .param p1, "subtypeA"    # I

    .prologue
    const/4 v0, 0x3

    .line 67
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    .line 74
    :cond_0
    :goto_0
    return v0

    .line 69
    :cond_1
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v2, 0xb

    if-eq v1, v2, :cond_0

    .line 71
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->subtype:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_2

    .line 72
    const/4 v0, 0x4

    goto :goto_0

    .line 74
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getUserRect()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    .line 134
    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    goto :goto_0
.end method

.method public bridge synthetic inReplyTo()I
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->inReplyTo()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isDisplayable()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isDisplayable()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isInReplyTo()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isInReplyTo()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isMarkup()Z
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isMarkup()Z

    move-result v0

    return v0
.end method

.method public isSupported()Z
    .locals 1

    .prologue
    .line 57
    const/4 v0, 0x1

    return v0
.end method

.method public isTextMarkup()Z
    .locals 1

    .prologue
    .line 62
    const/4 v0, 0x1

    return v0
.end method

.method protected makeScalarRects(Ljava/util/Vector;)Ljava/util/Vector;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .prologue
    .line 171
    .local p1, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v3

    .line 172
    .local v3, "size":I
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2, v3}, Ljava/util/Vector;-><init>(I)V

    .line 173
    .local v2, "scalerRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v3, :cond_0

    .line 177
    return-object v2

    .line 174
    :cond_0
    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 175
    .local v1, "scalarRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 173
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected parseQuadPoints(Lcom/cerience/reader/pdf/PDFDict;)Ljava/util/Vector;
    .locals 22
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/pdf/PDFDict;",
            ")",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 228
    new-instance v11, Ljava/util/Vector;

    invoke-direct {v11}, Ljava/util/Vector;-><init>()V

    .line 231
    .local v11, "userRs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const-string v18, "/QuadPoints"

    move-object/from16 v0, p1

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .local v7, "obj":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v18, v0

    if-eqz v18, :cond_0

    move-object/from16 v18, v7

    .line 232
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v18

    rem-int/lit8 v18, v18, 0x8

    if-nez v18, :cond_9

    move-object v3, v7

    .line 233
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    .line 234
    .local v3, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    .line 235
    .local v6, "length":I
    const/4 v4, 0x0

    .line 236
    .local v4, "i":I
    :goto_0
    if-lt v4, v6, :cond_1

    .line 259
    .end local v3    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v4    # "i":I
    .end local v6    # "length":I
    :cond_0
    return-object v11

    .line 239
    .restart local v3    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v4    # "i":I
    .restart local v6    # "length":I
    :cond_1
    const v17, 0x7fffffff

    .local v17, "yMin":I
    move/from16 v14, v17

    .line 240
    .local v14, "xMin":I
    const/high16 v16, -0x80000000

    .local v16, "yMax":I
    move/from16 v13, v16

    .line 241
    .local v13, "xMax":I
    const/4 v15, 0x0

    .local v15, "y":I
    move v12, v15

    .line 242
    .local v12, "x":I
    const/4 v9, 0x0

    .local v9, "pt":I
    move v5, v4

    .end local v4    # "i":I
    .local v5, "i":I
    :goto_1
    const/16 v18, 0x4

    move/from16 v0, v18

    if-lt v9, v0, :cond_2

    .line 252
    new-instance v10, Lcom/cerience/reader/render/XYRect;

    sub-int v18, v13, v14

    sub-int v19, v16, v17

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-direct {v10, v14, v0, v1, v2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 253
    .local v10, "userR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v11, v10}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    move v4, v5

    .end local v5    # "i":I
    .restart local v4    # "i":I
    goto :goto_0

    .line 243
    .end local v4    # "i":I
    .end local v10    # "userR":Lcom/cerience/reader/render/XYRect;
    .restart local v5    # "i":I
    :cond_2
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "i":I
    .restart local v4    # "i":I
    invoke-virtual {v3, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .local v8, "obj2":Ljava/lang/Object;
    instance-of v0, v8, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_3

    .line 244
    check-cast v8, Ljava/lang/Number;

    .end local v8    # "obj2":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v18

    const-wide/high16 v20, 0x4059000000000000L    # 100.0

    mul-double v18, v18, v20

    move-wide/from16 v0, v18

    double-to-int v12, v0

    .line 245
    :cond_3
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "i":I
    .restart local v5    # "i":I
    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    .restart local v8    # "obj2":Ljava/lang/Object;
    instance-of v0, v8, Ljava/lang/Number;

    move/from16 v18, v0

    if-eqz v18, :cond_4

    .line 246
    check-cast v8, Ljava/lang/Number;

    .end local v8    # "obj2":Ljava/lang/Object;
    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v18

    const-wide/high16 v20, 0x4059000000000000L    # 100.0

    mul-double v18, v18, v20

    move-wide/from16 v0, v18

    double-to-int v15, v0

    .line 247
    :cond_4
    if-ge v12, v14, :cond_5

    move v14, v12

    .line 248
    :cond_5
    if-le v12, v13, :cond_6

    move v13, v12

    .line 249
    :cond_6
    move/from16 v0, v17

    if-ge v15, v0, :cond_7

    move/from16 v17, v15

    .line 250
    :cond_7
    move/from16 v0, v16

    if-le v15, v0, :cond_8

    move/from16 v16, v15

    .line 242
    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 256
    .end local v3    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v5    # "i":I
    .end local v6    # "length":I
    .end local v9    # "pt":I
    .end local v12    # "x":I
    .end local v13    # "xMax":I
    .end local v14    # "xMin":I
    .end local v15    # "y":I
    .end local v16    # "yMax":I
    .end local v17    # "yMin":I
    :cond_9
    new-instance v18, Ljava/lang/Exception;

    const-string v19, "Bad quadpoints for annotation"

    invoke-direct/range {v18 .. v19}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v18
.end method

.method public bridge synthetic setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    return-void
.end method

.method public bridge synthetic setForeColor(I)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setForeColor(I)V

    return-void
.end method

.method public bridge synthetic setReflowRects(Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setReflowRects(Ljava/util/Vector;)V

    return-void
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 0
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 274
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 275
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->writeQuadPoints(Ljava/io/DataOutputStream;)V

    .line 276
    return-void
.end method

.method protected writeQuadPoints(Ljava/io/DataOutputStream;)V
    .locals 13
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 314
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getQuadPoints()Ljava/util/Vector;

    move-result-object v5

    .line 315
    .local v5, "userRs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    if-eqz v5, :cond_0

    .line 316
    const-string v11, "/QuadPoints"

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 317
    const/16 v11, 0x5b

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 318
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v3

    .line 319
    .local v3, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v2

    .line 320
    .local v2, "numRects":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v2, :cond_1

    .line 362
    const/16 v11, 0x5d

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 364
    .end local v1    # "i":I
    .end local v2    # "numRects":I
    .end local v3    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    :cond_0
    return-void

    .line 321
    .restart local v1    # "i":I
    .restart local v2    # "numRects":I
    .restart local v3    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    :cond_1
    invoke-virtual {v5, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 322
    .local v4, "rect":Lcom/cerience/reader/render/XYRect;
    iget v7, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 323
    .local v7, "x1":I
    iget v11, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v9, v11, v12

    .line 324
    .local v9, "y1":I
    iget v11, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget v12, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v8, v11, v12

    .line 325
    .local v8, "x2":I
    iget v10, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 329
    .local v10, "y2":I
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    if-nez v11, :cond_4

    const/4 v6, 0x0

    .line 330
    .local v6, "wMode":I
    :goto_1
    invoke-virtual {p0, v6}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getTextBaseline(I)I

    move-result v0

    .line 332
    .local v0, "dir":I
    if-lez v1, :cond_2

    .line 333
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 336
    :cond_2
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v7, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 337
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 338
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v9, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 339
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 340
    const/4 v11, 0x2

    if-eq v0, v11, :cond_3

    const/4 v11, 0x3

    if-ne v0, v11, :cond_5

    .line 341
    :cond_3
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v7, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 342
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 343
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 344
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 345
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v8, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 346
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 347
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v9, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 357
    :goto_2
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 358
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v8, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 359
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 360
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 320
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 329
    .end local v0    # "dir":I
    .end local v6    # "wMode":I
    :cond_4
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->wModes:Ljava/util/Vector;

    invoke-virtual {v11, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto/16 :goto_1

    .line 349
    .restart local v0    # "dir":I
    .restart local v6    # "wMode":I
    :cond_5
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v8, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 350
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 351
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v9, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 352
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 353
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v7, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 354
    const/16 v11, 0x20

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->write(I)V

    .line 355
    const/4 v11, 0x4

    const/16 v12, 0x64

    invoke-static {v10, v11, v12}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_2
.end method

.method public writeSubObject(I)[B
    .locals 2
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 265
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->isStreamRef(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 266
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 267
    .local v0, "userRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->writeAppearanceStream(Lcom/cerience/reader/render/XYRect;)[B

    move-result-object v1

    .line 269
    .end local v0    # "userRect":Lcom/cerience/reader/render/XYRect;
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    new-array v1, v1, [B

    goto :goto_0
.end method
