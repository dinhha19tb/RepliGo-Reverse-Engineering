.class public Lcom/cerience/reader/cpdf/PdfDrawingAnnot;
.super Lcom/cerience/reader/cpdf/PdfMarkupAnnot;
.source "PdfDrawingAnnot.java"


# instance fields
.field protected fillColor:Lcom/cerience/reader/cpdf/PdfColor;

.field private rectDiffs:[I


# direct methods
.method protected constructor <init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 0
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
    .line 38
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 39
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->parseDrawingEntries(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 40
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IIFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 11
    .param p1, "typeA"    # I
    .param p2, "subjectA"    # Ljava/lang/String;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "authorA"    # Ljava/lang/String;
    .param p7, "colorA"    # I
    .param p8, "fillColorA"    # I
    .param p9, "widthA"    # F
    .param p10, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;II",
            "Ljava/lang/String;",
            "IIF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")V"
        }
    .end annotation

    .prologue
    .line 29
    .local p3, "coordsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 30
    const/4 v1, 0x4

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    .line 31
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_1

    .line 32
    :cond_0
    new-instance v1, Lcom/cerience/reader/cpdf/PdfColor;

    move/from16 v0, p8

    invoke-direct {v1, v0}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 33
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v6, 0x2

    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v8, 0x3

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float v9, v9, p9

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    float-to-int v9, v9

    aput v9, v7, v8

    aput v9, v5, v6

    aput v9, v3, v4

    aput v9, v1, v2

    .line 35
    :cond_1
    return-void
.end method


# virtual methods
.method protected createAppearanceStream()Ljava/lang/String;
    .locals 3

    .prologue
    .line 212
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/AnnotRenderer;->renderToStream(Lcom/cerience/reader/render/XYRect;)[B

    move-result-object v0

    .line 213
    .local v0, "b":[B
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public createRenderObjs(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 1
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
    .line 133
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/cpdf/AnnotRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method public getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 91
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getDevRects()Ljava/util/Vector;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public getFillColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 1

    .prologue
    .line 96
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    return-object v0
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
    .line 67
    const/16 v0, 0xc

    if-ne p1, v0, :cond_0

    .line 68
    const/4 v0, 0x5

    .line 72
    :goto_0
    return v0

    .line 69
    :cond_0
    const/16 v0, 0xd

    if-ne p1, v0, :cond_1

    .line 70
    const/4 v0, 0x6

    goto :goto_0

    .line 72
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 77
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 78
    const-string v0, "Square"

    .line 86
    :goto_0
    return-object v0

    .line 79
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 80
    const-string v0, "Circle"

    goto :goto_0

    .line 81
    :cond_1
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_2

    .line 82
    const-string v0, "Polygon"

    goto :goto_0

    .line 83
    :cond_2
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    .line 84
    const-string v0, "PolyLine"

    goto :goto_0

    .line 86
    :cond_3
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getSubtypeName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method protected getType(I)I
    .locals 2
    .param p1, "subtypeA"    # I

    .prologue
    const/4 v1, 0x7

    .line 53
    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    .line 54
    const/16 v0, 0xc

    .line 62
    :goto_0
    return v0

    .line 55
    :cond_0
    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    .line 56
    const/16 v0, 0xd

    goto :goto_0

    .line 57
    :cond_1
    if-ne p1, v1, :cond_3

    .line 58
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intent:I

    if-ne v0, v1, :cond_2

    const/16 v0, 0xe

    goto :goto_0

    :cond_2
    const/16 v0, 0xf

    goto :goto_0

    .line 59
    :cond_3
    const/16 v0, 0x8

    if-ne p1, v0, :cond_4

    .line 60
    const/16 v0, 0x10

    goto :goto_0

    .line 62
    :cond_4
    const/4 v0, 0x0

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

.method public isDrawing()Z
    .locals 1

    .prologue
    .line 48
    const/4 v0, 0x1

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
    .locals 2

    .prologue
    .line 44
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected parseDrawingEntries(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 137
    const/4 v1, 0x4

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    .line 138
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 141
    :cond_0
    :try_start_0
    const-string v1, "/RD"

    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->parseNumericArray(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)[I

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    .line 142
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 143
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v4, 0x3

    aget v3, v3, v4

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 144
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    add-int/2addr v3, v4

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 145
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    iget-object v3, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    add-int/2addr v3, v4

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 148
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v1

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->pageNum:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->hasCTM(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 149
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 150
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 152
    .end local v0    # "devR":Lcom/cerience/reader/render/XYRect;
    :cond_1
    const-string v1, "/IC"

    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->parseColor(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 155
    :cond_2
    :goto_0
    return-void

    .line 153
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public bridge synthetic setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    return-void
.end method

.method public setBorderWidth(F)V
    .locals 1
    .param p1, "newWidth"    # F

    .prologue
    .line 125
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->borderWidth:F

    invoke-virtual {p0, v0, p1}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->updateBoundingRect(FF)V

    .line 126
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->borderWidth:F

    .line 127
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->createRenderObjs()V

    .line 128
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setDirty(Z)V

    .line 129
    return-void
.end method

.method public setFillColor(I)V
    .locals 1
    .param p1, "newColor"    # I

    .prologue
    .line 119
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 120
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->createRenderObjs()V

    .line 121
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setDirty(Z)V

    .line 122
    return-void
.end method

.method public setForeColor(I)V
    .locals 1
    .param p1, "newColor"    # I

    .prologue
    .line 112
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 113
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->createRenderObjs()V

    .line 114
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->setDirty(Z)V

    .line 115
    return-void
.end method

.method public bridge synthetic setReflowRects(Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setReflowRects(Ljava/util/Vector;)V

    return-void
.end method

.method protected updateBoundingRect(FF)V
    .locals 10
    .param p1, "oldWidth"    # F
    .param p2, "newWidth"    # F

    .prologue
    .line 101
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v5, 0x2

    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v7, 0x3

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v8, p2

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    float-to-int v8, v8

    aput v8, v6, v7

    aput v8, v4, v5

    aput v8, v2, v3

    aput v8, v0, v1

    .line 108
    :goto_0
    return-void

    .line 107
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->updateBoundingRect(FF)V

    goto :goto_0
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 5
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x3

    const/16 v3, 0x20

    .line 187
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 190
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->borderWidth:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_0

    .line 191
    const-string v1, "/BS<<"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 192
    const-string v1, "/W "

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 193
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->borderWidth:F

    invoke-static {v1, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 194
    const-string v1, ">>"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 196
    :cond_0
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 197
    :cond_1
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->borderWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v1, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v0

    .line 198
    .local v0, "halfWidth":Ljava/lang/String;
    const-string v1, "/RD["

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 199
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 200
    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 201
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 203
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 204
    invoke-virtual {p1, v3}, Ljava/io/DataOutputStream;->write(I)V

    .line 205
    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 206
    const-string v1, "]"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 208
    .end local v0    # "halfWidth":Ljava/lang/String;
    :cond_2
    return-void
.end method

.method protected writeFillColor(Ljava/io/DataOutputStream;)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 218
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->subtype:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 220
    const-string v0, "/IC"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 221
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->toPDFString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 224
    :cond_1
    return-void
.end method

.method protected writeRect(Ljava/io/DataOutputStream;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V
    .locals 6
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "r"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v5, 0x20

    const/16 v4, 0x64

    const/4 v3, 0x4

    .line 173
    invoke-virtual {p1, p2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 174
    const/16 v0, 0x5b

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 175
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    sub-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 177
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    sub-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 178
    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 179
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    add-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 180
    invoke-virtual {p1, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 181
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    add-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 182
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 183
    return-void
.end method

.method protected writeRect(Ljava/lang/StringBuffer;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V
    .locals 6
    .param p1, "sb"    # Ljava/lang/StringBuffer;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "r"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/16 v5, 0x20

    const/16 v4, 0x64

    const/4 v3, 0x4

    .line 159
    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 160
    const/16 v0, 0x5b

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 161
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    sub-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 162
    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 163
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    sub-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 164
    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 165
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    add-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 166
    invoke-virtual {p1, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 167
    iget v0, p3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->rectDiffs:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    add-int/2addr v0, v1

    invoke-static {v0, v3, v4}, Lcom/cerience/reader/cpdf/PdfDrawingAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 168
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 169
    return-void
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
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeSubObject(I)[B

    move-result-object v0

    return-object v0
.end method
