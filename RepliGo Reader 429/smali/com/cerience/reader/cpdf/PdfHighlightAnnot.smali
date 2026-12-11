.class Lcom/cerience/reader/cpdf/PdfHighlightAnnot;
.super Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;
.source "PdfHighlightAnnot.java"


# static fields
.field protected static HIGHLIGHT_APPEARANCE_FORM:Ljava/lang/String;

.field protected static HIGHLIGHT_APPEARANCE_RRFORM:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 27
    const-string v0, "/R0 gs\n/RRForm Do\n"

    sput-object v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->HIGHLIGHT_APPEARANCE_FORM:Ljava/lang/String;

    .line 28
    const-string v0, "/Form Do\n"

    sput-object v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->HIGHLIGHT_APPEARANCE_RRFORM:Ljava/lang/String;

    return-void
.end method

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
    .line 36
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 37
    const/4 v0, 0x2

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->type:I

    .line 38
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 0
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
    .line 32
    .local p3, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    .local p4, "wModesA":Ljava/util/Vector;, "Ljava/util/Vector<Ljava/lang/Integer;>;"
    invoke-direct/range {p0 .. p10}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 33
    return-void
.end method


# virtual methods
.method protected createAppearanceStream()Ljava/lang/String;
    .locals 21

    .prologue
    .line 315
    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    .line 316
    .local v6, "sb":Ljava/lang/StringBuffer;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getQuadPoints()Ljava/util/Vector;

    move-result-object v8

    .line 317
    .local v8, "userRs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v7

    .line 319
    .local v7, "size":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v18

    if-eqz v18, :cond_0

    .line 320
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/cpdf/PdfColor;->toString()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 321
    const-string v18, " rg\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 323
    :cond_0
    const-string v18, "0.9568"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 324
    const-string v18, " w\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 326
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v7, :cond_1

    .line 425
    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v18

    return-object v18

    .line 327
    :cond_1
    invoke-virtual {v8, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/render/XYRect;

    .line 329
    .local v5, "rect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->wModes:Ljava/util/Vector;

    move-object/from16 v18, v0

    if-nez v18, :cond_4

    const/4 v9, 0x0

    .line 330
    .local v9, "wMode":I
    :goto_1
    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getTextBaseline(I)I

    move-result v2

    .line 332
    .local v2, "dir":I
    iget v10, v5, Lcom/cerience/reader/render/XYRect;->x:I

    .line 333
    .local v10, "x1":I
    iget v14, v5, Lcom/cerience/reader/render/XYRect;->y:I

    .line 334
    .local v14, "y1":I
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v18, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    add-int v11, v18, v19

    .line 335
    .local v11, "x2":I
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v15, v18, v19

    .line 337
    .local v15, "y2":I
    const/16 v18, 0x2

    move/from16 v0, v18

    if-eq v2, v0, :cond_2

    const/16 v18, 0x3

    move/from16 v0, v18

    if-ne v2, v0, :cond_5

    .line 338
    :cond_2
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v18, v0

    div-int/lit8 v4, v18, 0x4

    .line 340
    .local v4, "offset":I
    :goto_2
    const/16 v18, 0x4

    const/16 v19, 0x64

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v10, v0, v1}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v12

    .line 341
    .local v12, "xBegin":Ljava/lang/String;
    const/16 v18, 0x4

    const/16 v19, 0x64

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v14, v0, v1}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v16

    .line 342
    .local v16, "yBegin":Ljava/lang/String;
    const/16 v18, 0x4

    const/16 v19, 0x64

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v11, v0, v1}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v13

    .line 343
    .local v13, "xEnd":Ljava/lang/String;
    const/16 v18, 0x4

    const/16 v19, 0x64

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-static {v15, v0, v1}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v17

    .line 345
    .local v17, "yEnd":Ljava/lang/String;
    if-eqz v2, :cond_3

    const/16 v18, 0x1

    move/from16 v0, v18

    if-ne v2, v0, :cond_6

    .line 347
    :cond_3
    invoke-virtual {v6, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 348
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 349
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 350
    const-string v18, " m\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 352
    sub-int v18, v10, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 353
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 354
    add-int v18, v14, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 355
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 356
    sub-int v18, v10, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 357
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 358
    sub-int v18, v15, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 359
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 360
    invoke-virtual {v6, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 361
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 362
    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 363
    const-string v18, " c\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 365
    invoke-virtual {v6, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 366
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 367
    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 368
    const-string v18, " l\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 370
    add-int v18, v11, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 371
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 372
    sub-int v18, v15, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 373
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 374
    add-int v18, v11, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 375
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 376
    add-int v18, v14, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 377
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 378
    invoke-virtual {v6, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 379
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 380
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 381
    const-string v18, " c\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 423
    :goto_3
    const-string v18, "f\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 326
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 329
    .end local v2    # "dir":I
    .end local v4    # "offset":I
    .end local v9    # "wMode":I
    .end local v10    # "x1":I
    .end local v11    # "x2":I
    .end local v12    # "xBegin":Ljava/lang/String;
    .end local v13    # "xEnd":Ljava/lang/String;
    .end local v14    # "y1":I
    .end local v15    # "y2":I
    .end local v16    # "yBegin":Ljava/lang/String;
    .end local v17    # "yEnd":Ljava/lang/String;
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->wModes:Ljava/util/Vector;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Integer;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto/16 :goto_1

    .line 339
    .restart local v2    # "dir":I
    .restart local v9    # "wMode":I
    .restart local v10    # "x1":I
    .restart local v11    # "x2":I
    .restart local v14    # "y1":I
    .restart local v15    # "y2":I
    :cond_5
    iget v0, v5, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v18, v0

    div-int/lit8 v4, v18, 0x4

    .restart local v4    # "offset":I
    goto/16 :goto_2

    .line 387
    .restart local v12    # "xBegin":Ljava/lang/String;
    .restart local v13    # "xEnd":Ljava/lang/String;
    .restart local v16    # "yBegin":Ljava/lang/String;
    .restart local v17    # "yEnd":Ljava/lang/String;
    :cond_6
    invoke-virtual {v6, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 388
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 389
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 390
    const-string v18, " m\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 392
    sub-int v18, v11, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 393
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 394
    sub-int v18, v14, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 395
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 396
    add-int v18, v10, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 397
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 398
    sub-int v18, v14, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 399
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 400
    invoke-virtual {v6, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 401
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 402
    move-object/from16 v0, v16

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 403
    const-string v18, " c\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 405
    invoke-virtual {v6, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 406
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 407
    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 408
    const-string v18, " l\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 410
    add-int v18, v10, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 411
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 412
    add-int v18, v15, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 413
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 414
    sub-int v18, v11, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 415
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 416
    add-int v18, v15, v4

    const/16 v19, 0x4

    const/16 v20, 0x64

    invoke-static/range {v18 .. v20}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 417
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 418
    invoke-virtual {v6, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 419
    const/16 v18, 0x20

    move/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 420
    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 421
    const-string v18, " c\n"

    move-object/from16 v0, v18

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_3
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 34
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;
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
    .line 136
    new-instance v27, Ljava/util/Vector;

    invoke-direct/range {v27 .. v27}, Ljava/util/Vector;-><init>()V

    .line 137
    .local v27, "pathObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v29, p1

    .line 138
    .local v29, "scalarRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v14, v3

    .line 139
    .local v14, "x1":F
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v15, v3

    .line 140
    .local v15, "y1":F
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v29

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    int-to-float v7, v3

    .line 141
    .local v7, "x2":F
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v29

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    int-to-float v8, v3

    .line 143
    .local v8, "y2":F
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 148
    .local v2, "path":Landroid/graphics/Path;
    if-nez p3, :cond_0

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->wModes:Ljava/util/Vector;

    if-nez v3, :cond_3

    :cond_0
    const/16 v31, 0x0

    .line 149
    .local v31, "wMode":I
    :goto_0
    const/16 v28, 0x1

    .line 150
    .local v28, "pathType":I
    const/high16 v30, 0x3f800000    # 1.0f

    .line 151
    .local v30, "strokeWidth":F
    if-eqz v31, :cond_1

    if-eqz p3, :cond_4

    .line 154
    :cond_1
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v32, v3, 0x4

    .line 155
    .local v32, "xOffset":I
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v33, v3, 0x4

    .line 156
    .local v33, "yOffset":I
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, v3, v32

    int-to-float v3, v3

    move-object/from16 v0, v29

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v4, v4, v33

    int-to-float v4, v4

    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v29

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    mul-int/lit8 v6, v32, 0x2

    add-int/2addr v5, v6

    int-to-float v5, v5

    move-object/from16 v0, v29

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v29

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v9

    mul-int/lit8 v9, v33, 0x2

    add-int/2addr v6, v9

    int-to-float v6, v6

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v30, v9

    invoke-static {v3, v4, v5, v6, v9}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v17

    .line 157
    .local v17, "clipBox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v2, v14, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 158
    invoke-virtual {v2, v7, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 159
    move/from16 v0, v32

    int-to-float v3, v0

    add-float/2addr v3, v7

    move/from16 v0, v33

    int-to-float v4, v0

    add-float/2addr v4, v15

    move/from16 v0, v32

    int-to-float v5, v0

    add-float/2addr v5, v7

    move/from16 v0, v33

    int-to-float v6, v0

    sub-float v6, v8, v6

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 160
    invoke-virtual {v2, v14, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 161
    move/from16 v0, v32

    int-to-float v3, v0

    sub-float v10, v14, v3

    move/from16 v0, v33

    int-to-float v3, v0

    sub-float v11, v8, v3

    move/from16 v0, v32

    int-to-float v3, v0

    sub-float v12, v14, v3

    move/from16 v0, v33

    int-to-float v3, v0

    add-float v13, v15, v3

    move-object v9, v2

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 174
    :goto_1
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 176
    new-instance v16, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v18

    const/16 v22, 0x8

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move/from16 v19, v30

    move-object/from16 v20, v2

    move/from16 v21, v28

    invoke-direct/range {v16 .. v25}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 177
    .local v16, "pathObj":Lcom/cerience/reader/render/PathObj;
    const/4 v3, 0x1

    move-object/from16 v0, v16

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 178
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->opacity:I

    const/16 v4, 0x64

    if-eq v3, v4, :cond_2

    .line 179
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->opacity:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v5

    move-object/from16 v0, v16

    invoke-virtual {v0, v3, v4}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 180
    const/4 v3, 0x0

    move-object/from16 v0, v16

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 182
    :cond_2
    move-object/from16 v0, v27

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 183
    move-object/from16 v0, v27

    move-object/from16 v1, v17

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V

    .line 185
    return-object v27

    .line 148
    .end local v16    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v17    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .end local v28    # "pathType":I
    .end local v30    # "strokeWidth":F
    .end local v31    # "wMode":I
    .end local v32    # "xOffset":I
    .end local v33    # "yOffset":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->wModes:Ljava/util/Vector;

    move/from16 v0, p2

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v31

    goto/16 :goto_0

    .line 165
    .restart local v28    # "pathType":I
    .restart local v30    # "strokeWidth":F
    .restart local v31    # "wMode":I
    :cond_4
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v32, v3, 0x4

    .line 166
    .restart local v32    # "xOffset":I
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v33, v3, 0x4

    .line 167
    .restart local v33    # "yOffset":I
    move-object/from16 v0, v29

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, v3, v32

    int-to-float v3, v3

    move-object/from16 v0, v29

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v4, v4, v33

    int-to-float v4, v4

    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v29

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    mul-int/lit8 v6, v32, 0x2

    add-int/2addr v5, v6

    int-to-float v5, v5

    move-object/from16 v0, v29

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v29

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v6, v9

    mul-int/lit8 v9, v33, 0x2

    add-int/2addr v6, v9

    int-to-float v6, v6

    const/high16 v9, 0x40000000    # 2.0f

    div-float v9, v30, v9

    invoke-static {v3, v4, v5, v6, v9}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v26

    .line 168
    .local v26, "clipBox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v2, v14, v15}, Landroid/graphics/Path;->moveTo(FF)V

    .line 169
    move/from16 v0, v32

    int-to-float v3, v0

    add-float v17, v14, v3

    move/from16 v0, v33

    int-to-float v3, v0

    sub-float v18, v15, v3

    move/from16 v0, v32

    int-to-float v3, v0

    sub-float v19, v7, v3

    move/from16 v0, v33

    int-to-float v3, v0

    sub-float v20, v15, v3

    move-object/from16 v16, v2

    move/from16 v21, v7

    move/from16 v22, v15

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 170
    invoke-virtual {v2, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 171
    move/from16 v0, v32

    int-to-float v3, v0

    sub-float v17, v7, v3

    move/from16 v0, v33

    int-to-float v3, v0

    add-float v18, v8, v3

    move/from16 v0, v32

    int-to-float v3, v0

    add-float v19, v14, v3

    move/from16 v0, v33

    int-to-float v3, v0

    add-float v20, v8, v3

    move-object/from16 v16, v2

    move/from16 v21, v14

    move/from16 v22, v8

    invoke-virtual/range {v16 .. v22}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 172
    invoke-virtual {v2, v14, v15}, Landroid/graphics/Path;->lineTo(FF)V

    move-object/from16 v17, v26

    .end local v26    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v17    # "clipBox":Lcom/cerience/reader/render/XYRect;
    goto/16 :goto_1
.end method

.method protected devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 2
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 93
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/cerience/reader/render/XYRect;->equals(Lcom/cerience/reader/render/XYRect;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 95
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->expandDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 96
    .local v0, "r":Lcom/cerience/reader/render/XYRect;
    invoke-super {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 98
    .end local v0    # "r":Lcom/cerience/reader/render/XYRect;
    :goto_0
    return-object v1

    :cond_0
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->devToUserRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    goto :goto_0
.end method

.method protected expandDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 19
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 103
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v1

    .line 104
    .local v1, "devRs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v6

    .line 105
    .local v6, "numRects":I
    const/high16 v5, -0x80000000

    .line 106
    .local v5, "maxWidth":I
    const/high16 v4, -0x80000000

    .line 107
    .local v4, "maxHeight":I
    const/4 v10, 0x0

    .line 108
    .local v10, "width":I
    const/4 v2, 0x0

    .line 109
    .local v2, "height":I
    const/4 v8, 0x0

    .line 110
    .local v8, "textDir":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v6, :cond_2

    .line 125
    const/4 v11, 0x0

    .local v11, "xPad":I
    const/4 v12, 0x0

    .line 126
    .local v12, "yPad":I
    and-int/lit8 v13, v8, 0x1

    if-eqz v13, :cond_0

    .line 127
    div-int/lit8 v11, v4, 0x4

    .line 128
    :cond_0
    and-int/lit8 v13, v8, 0x2

    if-eqz v13, :cond_1

    .line 129
    div-int/lit8 v12, v5, 0x4

    .line 131
    :cond_1
    new-instance v13, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget v14, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v14, v11

    move-object/from16 v0, p1

    iget v15, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v15, v12

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v16, v0

    mul-int/lit8 v17, v11, 0x2

    add-int v16, v16, v17

    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v17, v0

    mul-int/lit8 v18, v12, 0x2

    add-int v17, v17, v18

    invoke-direct/range {v13 .. v17}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v13

    .line 111
    .end local v11    # "xPad":I
    .end local v12    # "yPad":I
    :cond_2
    invoke-virtual {v1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/render/XYRect;

    .line 112
    .local v7, "tempRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->wModes:Ljava/util/Vector;

    if-nez v13, :cond_3

    const/4 v9, 0x0

    .line 114
    .local v9, "wMode":I
    :goto_1
    const/4 v13, 0x1

    if-ne v9, v13, :cond_4

    .line 115
    iget v10, v7, Lcom/cerience/reader/render/XYRect;->width:I

    .line 116
    or-int/lit8 v8, v8, 0x2

    .line 122
    :goto_2
    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 123
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 110
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 112
    .end local v9    # "wMode":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->wModes:Ljava/util/Vector;

    invoke-virtual {v13, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_1

    .line 119
    .restart local v9    # "wMode":I
    :cond_4
    iget v2, v7, Lcom/cerience/reader/render/XYRect;->height:I

    .line 120
    or-int/lit8 v8, v8, 0x1

    goto :goto_2
.end method

.method public getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 12

    .prologue
    .line 66
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->hasDevRect()Z

    move-result v10

    if-nez v10, :cond_1

    .line 67
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v10

    iget v11, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->pageNum:I

    invoke-virtual {v10, v11}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v10

    if-nez v10, :cond_0

    .line 68
    new-instance v10, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v10}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 88
    :goto_0
    return-object v10

    .line 71
    :cond_0
    const v6, 0x7fffffff

    .line 72
    .local v6, "x1":I
    const v8, 0x7fffffff

    .line 73
    .local v8, "y1":I
    const/high16 v7, -0x80000000

    .line 74
    .local v7, "x2":I
    const/high16 v9, -0x80000000

    .line 75
    .local v9, "y2":I
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getQuadPoints()Ljava/util/Vector;

    move-result-object v3

    .line 76
    .local v3, "qp":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v2

    .line 77
    .local v2, "numRects":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v2, :cond_2

    .line 84
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    sub-int v10, v7, v6

    add-int/lit8 v10, v10, 0x1

    sub-int v11, v9, v8

    add-int/lit8 v11, v11, 0x1

    invoke-direct {v5, v6, v8, v10, v11}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 85
    .local v5, "userR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v5}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 86
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 88
    .end local v0    # "devR":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "i":I
    .end local v2    # "numRects":I
    .end local v3    # "qp":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v5    # "userR":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "x1":I
    .end local v7    # "x2":I
    .end local v8    # "y1":I
    .end local v9    # "y2":I
    :cond_1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v10

    goto :goto_0

    .line 78
    .restart local v1    # "i":I
    .restart local v2    # "numRects":I
    .restart local v3    # "qp":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v6    # "x1":I
    .restart local v7    # "x2":I
    .restart local v8    # "y1":I
    .restart local v9    # "y2":I
    :cond_2
    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 79
    .local v4, "r":Lcom/cerience/reader/render/XYRect;
    iget v10, v4, Lcom/cerience/reader/render/XYRect;->x:I

    if-le v6, v10, :cond_3

    iget v6, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 80
    :cond_3
    iget v10, v4, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v8, v10, :cond_4

    iget v8, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 81
    :cond_4
    iget v10, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget v11, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v10, v11

    if-ge v7, v10, :cond_5

    iget v10, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget v11, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v7, v10, v11

    .line 82
    :cond_5
    iget v10, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v11, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v10, v11

    if-ge v9, v10, :cond_6

    iget v10, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget v11, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v9, v10, v11

    .line 77
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 55
    const/16 v0, 0x9

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 60
    const-string v0, "Highlight"

    return-object v0
.end method

.method protected getType(I)I
    .locals 1
    .param p1, "subtypeA"    # I

    .prologue
    .line 50
    const/4 v0, 0x2

    return v0
.end method

.method public setDirty(Z)V
    .locals 1
    .param p1, "dirty"    # Z

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->removeFormObjectRefs()V

    .line 45
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfTextMarkupAnnot;->setDirty(Z)V

    .line 46
    return-void
.end method

.method public writeAppearanceForm()Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 207
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 208
    .local v1, "sb":Ljava/lang/StringBuffer;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRootRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    .line 209
    .local v0, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 210
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 211
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 212
    const-string v3, " obj\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 213
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 215
    const-string v3, "/Type/XObject"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 216
    const-string v3, "/Subtype/Form"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 217
    const-string v3, "/FormType 1"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 219
    const-string v3, "/Matrix[1.0 0.0 0.0 1.0 0.0 0.0]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 220
    const-string v3, "/Resources"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 221
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 223
    const-string v3, "/XObject"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 227
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 228
    const-string v3, "/RRForm "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 229
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRRFormRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 230
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 232
    const-string v3, "/ProcSet[/PDF]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 233
    const-string v3, "/ExtGState"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 234
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 235
    const-string v3, "/R0"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 236
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 237
    const-string v3, "/BM/Multiply"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 238
    const-string v3, "/AIS false"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 239
    const-string v3, "/Type/ExtGState"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 240
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 242
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 243
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 245
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 246
    .local v2, "userRect":Lcom/cerience/reader/render/XYRect;
    iput v4, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 247
    iput v4, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 248
    const-string v3, "/BBox"

    invoke-virtual {p0, v1, v3, v2}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->writeRect(Ljava/lang/StringBuffer;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V

    .line 250
    const-string v3, "/Length "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 251
    sget-object v3, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->HIGHLIGHT_APPEARANCE_FORM:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 252
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 254
    const-string v3, "stream\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 255
    sget-object v3, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->HIGHLIGHT_APPEARANCE_FORM:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 256
    const-string v3, "endstream\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 258
    const-string v3, "endobj\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 260
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public writeAppearanceRRForm()Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 264
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 265
    .local v1, "sb":Ljava/lang/StringBuffer;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRRFormRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    .line 266
    .local v0, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 267
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 268
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 269
    const-string v3, " obj\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 270
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 272
    const-string v3, "/Type/XObject"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 273
    const-string v3, "/Subtype/Form"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 274
    const-string v3, "/FormType 1"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 276
    const-string v3, "/Matrix[1.0 0.0 0.0 1.0 0.0 0.0]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 278
    const-string v3, "/Group"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 279
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 280
    const-string v3, "/S/Transparency"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 281
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 283
    const-string v3, "/Resources"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 284
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 286
    const-string v3, "/XObject"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 287
    const-string v3, "<<"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 288
    const-string v3, "/Form "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 289
    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getStreamRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 290
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 292
    const-string v3, "/ProcSet[/PDF]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 293
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 295
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 296
    .local v2, "userRect":Lcom/cerience/reader/render/XYRect;
    iput v4, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 297
    iput v4, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 298
    const-string v3, "/BBox"

    invoke-virtual {p0, v1, v3, v2}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->writeRect(Ljava/lang/StringBuffer;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V

    .line 300
    const-string v3, "/Length "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 301
    sget-object v3, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->HIGHLIGHT_APPEARANCE_RRFORM:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 302
    const-string v3, ">>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 304
    const-string v3, "stream\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 305
    sget-object v3, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->HIGHLIGHT_APPEARANCE_RRFORM:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 306
    const-string v3, "endstream\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 308
    const-string v3, "endobj\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 310
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public writeSubObject(I)[B
    .locals 1
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 191
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->isStreamRef(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 192
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->writeAppearanceStream(Lcom/cerience/reader/render/XYRect;)[B

    move-result-object v0

    .line 203
    :goto_0
    return-object v0

    .line 193
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->state:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 195
    if-nez p1, :cond_1

    .line 197
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->writeAppearanceForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    goto :goto_0

    .line 198
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 200
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfHighlightAnnot;->writeAppearanceRRForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    goto :goto_0

    .line 203
    :cond_2
    const/4 v0, 0x0

    new-array v0, v0, [B

    goto :goto_0
.end method
