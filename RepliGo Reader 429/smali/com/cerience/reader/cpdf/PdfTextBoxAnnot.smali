.class public Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
.super Lcom/cerience/reader/cpdf/PdfMarkupAnnot;
.source "PdfTextBoxAnnot.java"


# static fields
.field protected static final ALIGN_BOTTOM:I = 0x20

.field protected static final ALIGN_CENTER:I = 0x1

.field protected static final ALIGN_LEFT:I = 0x0

.field protected static final ALIGN_MIDDLE:I = 0x10

.field protected static final ALIGN_RIGHT:I = 0x2

.field protected static final ALIGN_TOP:I = 0x0

.field public static final BORDER_COLOR:I = 0x2

.field public static final FILL_COLOR:I = 0x1

.field public static final TEXT_COLOR:I = 0x3


# instance fields
.field private fillColor:Lcom/cerience/reader/cpdf/PdfColor;

.field private fontName:Ljava/lang/String;

.field private fontSize:F

.field private inserting:Z

.field private leading:I

.field private quadding:I

.field private textColor:Lcom/cerience/reader/cpdf/PdfColor;

.field private textRect:Lcom/cerience/reader/render/XYRect;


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
    .line 61
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 62
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->parseFreeTextEntries(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 63
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->setDefaultFont()V

    .line 64
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IIFFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 11
    .param p1, "typeA"    # I
    .param p2, "subjectA"    # Ljava/lang/String;
    .param p4, "rotateA"    # I
    .param p5, "pageNumA"    # I
    .param p6, "authorA"    # Ljava/lang/String;
    .param p7, "colorA"    # I
    .param p8, "fillColorA"    # I
    .param p9, "fontSizeA"    # F
    .param p10, "widthA"    # F
    .param p11, "annotListA"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/Vector",
            "<*>;II",
            "Ljava/lang/String;",
            "IIFF",
            "Lcom/cerience/reader/cpdf/PdfAnnotList;",
            ")V"
        }
    .end annotation

    .prologue
    .line 48
    .local p3, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p10

    move-object/from16 v10, p11

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 49
    const/4 v1, 0x3

    iput v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->subtype:I

    .line 50
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;

    .line 51
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setDefaults()V

    .line 52
    new-instance v1, Lcom/cerience/reader/cpdf/PdfColor;

    move/from16 v0, p7

    invoke-direct {v1, v0}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 53
    move/from16 v0, p7

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setForeColor(I)V

    .line 54
    new-instance v1, Lcom/cerience/reader/cpdf/PdfColor;

    move/from16 v0, p8

    invoke-direct {v1, v0}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 55
    move/from16 v0, p9

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    .line 56
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->setDefaultFont()V

    .line 57
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setMinRectSize()V

    .line 58
    return-void
.end method

.method private createTextAppearance()Ljava/lang/String;
    .locals 4

    .prologue
    const/16 v3, 0x20

    .line 495
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 496
    .local v0, "sb":Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/cerience/reader/cpdf/PdfUtils;->formatColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 497
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->leading:I

    if-eqz v1, :cond_0

    .line 498
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 499
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->leading:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 500
    const-string v1, " TL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 502
    :cond_0
    const-string v1, " /"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 503
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getDefaultFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 504
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 505
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 506
    const-string v1, " Tf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 507
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private createTextStyle()Ljava/lang/String;
    .locals 4

    .prologue
    .line 512
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 513
    .local v1, "sb":Ljava/lang/StringBuffer;
    const-string v2, "font: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 514
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getDefaultFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/BaseFont;->getBaseFontName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 515
    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 516
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 517
    const-string v2, "pt"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 518
    const-string v2, "; text-align:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 519
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const-string v0, "center"

    .line 520
    .local v0, "align":Ljava/lang/String;
    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 522
    const-string v2, "; color:#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 523
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->toHexString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 524
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 519
    .end local v0    # "align":Ljava/lang/String;
    :cond_0
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    const-string v0, "right"

    goto :goto_0

    :cond_1
    const-string v0, "left"

    goto :goto_0
.end method

.method private setDefaults()V
    .locals 2

    .prologue
    .line 528
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v0, :cond_0

    .line 529
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    const/high16 v1, -0x1000000

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 530
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v0, :cond_1

    .line 531
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 532
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v0, :cond_2

    .line 533
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 534
    :cond_2
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    if-nez v0, :cond_3

    .line 535
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    .line 536
    :cond_3
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_4

    .line 537
    const/high16 v0, 0x41400000    # 12.0f

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    .line 538
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontName:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 539
    const-string v0, "Helvetica"

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontName:Ljava/lang/String;

    .line 540
    :cond_5
    return-void
.end method

.method private setMinRectSize()V
    .locals 5

    .prologue
    .line 110
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 111
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getDevBorderWidthF()F

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int v1, v2, v3

    .line 112
    .local v1, "minSize":I
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 113
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 114
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 115
    return-void
.end method


# virtual methods
.method public addRenderObj(Lcom/cerience/reader/render/RenderObj;)V
    .locals 2
    .param p1, "renderObj"    # Lcom/cerience/reader/render/RenderObj;

    .prologue
    .line 255
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->addRenderObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 256
    instance-of v1, p1, Lcom/cerience/reader/render/TextObj;

    if-eqz v1, :cond_0

    .line 257
    check-cast p1, Lcom/cerience/reader/render/TextObj;

    .end local p1    # "renderObj":Lcom/cerience/reader/render/RenderObj;
    iget-object v0, p1, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 258
    .local v0, "fontObj":Lcom/cerience/reader/render/FontObj;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->addFont(Lcom/cerience/reader/render/FontObj;)Lcom/cerience/reader/cpdf/BaseFont;

    .line 260
    .end local v0    # "fontObj":Lcom/cerience/reader/render/FontObj;
    :cond_0
    return-void
.end method

.method public allowAutoResize()Z
    .locals 1

    .prologue
    .line 90
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->inserting:Z

    return v0
.end method

.method protected createAppearanceStream()Ljava/lang/String;
    .locals 3

    .prologue
    .line 478
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/AnnotRenderer;->renderToStream(Lcom/cerience/reader/render/XYRect;)[B

    move-result-object v0

    .line 479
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
    .line 264
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/cpdf/AnnotRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method protected foreColorKeyword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 293
    const/4 v0, 0x0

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

.method public getCharObjPos(II)I
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 277
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharObjPos(II)I

    move-result v0

    return v0
.end method

.method public getCharObjRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 1
    .param p1, "pos"    # I

    .prologue
    .line 281
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharObjRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method public getCharRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 6
    .param p1, "pos"    # I

    .prologue
    const/4 v5, 0x1

    .line 285
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharObjRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 286
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    rem-int/lit8 v1, p1, 0x2

    if-nez v1, :cond_0

    .line 287
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v1, v2, v3, v5, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 288
    :goto_0
    return-object v1

    :cond_0
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v1, v2, v3, v5, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto :goto_0
.end method

.method public getDefaultFontName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 141
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontName:Ljava/lang/String;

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
    .line 125
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    return-object v0
.end method

.method public getFontHeight()I
    .locals 1

    .prologue
    .line 273
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v0

    return v0
.end method

.method public getFontRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 7

    .prologue
    .line 218
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 219
    .local v3, "refs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/pdf/PDFRef;>;"
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 226
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 227
    const/4 v4, 0x0

    .line 229
    :goto_0
    return-object v4

    .line 219
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 220
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getSource()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->isDirty()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 221
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getNumRefs()I

    move-result v5

    if-ge v1, v5, :cond_0

    .line 222
    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/BaseFont;->getRef(I)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 228
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .end local v1    # "i":I
    :cond_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v2, v4, [Lcom/cerience/reader/pdf/PDFRef;

    .line 229
    .local v2, "refArray":[Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0
.end method

.method public getFontSize()F
    .locals 1

    .prologue
    .line 133
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    return v0
.end method

.method public getFonts()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/cpdf/BaseFont;",
            ">;"
        }
    .end annotation

    .prologue
    .line 203
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getHorzAlignment()I
    .locals 1

    .prologue
    .line 137
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    return v0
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

.method public getNumFontRefs()I
    .locals 5

    .prologue
    .line 208
    const/4 v0, 0x0

    .line 209
    .local v0, "count":I
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 213
    return v0

    .line 209
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/BaseFont;

    .line 210
    .local v1, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/BaseFont;->getSource()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/BaseFont;->isDirty()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 211
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/BaseFont;->getNumRefs()I

    move-result v3

    add-int/2addr v0, v3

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

.method getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    check-cast v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;

    return-object v0
.end method

.method protected getResourceList()Ljava/lang/String;
    .locals 4

    .prologue
    .line 458
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 459
    .local v1, "sb":Ljava/lang/StringBuffer;
    const-string v2, "/ProcSet[/PDF"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 460
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getContents()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    .line 461
    const/16 v2, 0x5d

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 473
    :goto_0
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 463
    :cond_0
    const-string v2, "/Text]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 464
    const-string v2, "/Font<<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 465
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 471
    const-string v2, ">>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 465
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 466
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    const/16 v3, 0x2f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 467
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 468
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 469
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 100
    const/4 v0, 0x3

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 105
    const-string v0, "FreeText"

    return-object v0
.end method

.method public getTextColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    return-object v0
.end method

.method public getTextRect()Lcom/cerience/reader/render/XYRect;
    .locals 8

    .prologue
    .line 118
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 119
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getDevBorderWidthF()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 120
    .local v1, "pad":I
    new-instance v2, Lcom/cerience/reader/render/XYRect;

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v3, v1

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v4, v1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v6, v1, 0x2

    sub-int/2addr v5, v6

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v7, v1, 0x2

    sub-int/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v2
.end method

.method protected getType(I)I
    .locals 2
    .param p1, "subtypeA"    # I

    .prologue
    .line 95
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->intent:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/16 v0, 0x8

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->intent:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/16 v0, 0x9

    goto :goto_0

    :cond_1
    const/4 v0, 0x7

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

.method public insertChar(CI)I
    .locals 3
    .param p1, "c"    # C
    .param p2, "pos"    # I

    .prologue
    .line 180
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getContents()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 181
    .local v1, "sb":Ljava/lang/StringBuffer;
    add-int/lit8 v2, p2, 0x1

    div-int/lit8 v0, v2, 0x2

    .line 182
    .local v0, "index":I
    invoke-virtual {v1, v0, p1}, Ljava/lang/StringBuffer;->insert(IC)Ljava/lang/StringBuffer;

    .line 183
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setContents(Ljava/lang/String;)V

    .line 184
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 185
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setDirty(Z)V

    .line 186
    add-int/lit8 v2, p2, 0x2

    return v2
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
    .locals 2

    .prologue
    .line 86
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->intent:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->intent:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected parseDefaultStyle(Ljava/lang/String;)V
    .locals 0
    .param p1, "style"    # Ljava/lang/String;

    .prologue
    .line 398
    return-void
.end method

.method protected parseFreeTextEntries(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 298
    const-string v5, "/DA"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj":Ljava/lang/Object;
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v5, :cond_3

    .line 299
    check-cast v4, Lcom/cerience/reader/pdf/PDFString;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v1

    .line 300
    .local v1, "defTextAppearance":Ljava/lang/String;
    new-instance v0, Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-direct {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;-><init>()V

    .line 301
    .local v0, "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/DefaultAppearance;->parse(Ljava/lang/String;)V

    .line 302
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 303
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontName:Ljava/lang/String;

    .line 304
    :cond_0
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 305
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 306
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 308
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontSize()Ljava/lang/Float;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 309
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontSize()Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    iput v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    .line 310
    :cond_2
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getLeading()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 311
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getLeading()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->leading:I

    .line 313
    .end local v0    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    .end local v1    # "defTextAppearance":Ljava/lang/String;
    :cond_3
    const-string v5, "/DS"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj":Ljava/lang/Object;
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v5, :cond_4

    .line 314
    check-cast v4, Lcom/cerience/reader/pdf/PDFString;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    .line 315
    .local v2, "defTextStyle":Ljava/lang/String;
    invoke-virtual {p0, v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->parseDefaultStyle(Ljava/lang/String;)V

    .line 317
    .end local v2    # "defTextStyle":Ljava/lang/String;
    :cond_4
    const-string v5, "/Q"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_5

    .line 318
    check-cast v4, Ljava/lang/Integer;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    .line 320
    :cond_5
    const-string v5, "/C"

    invoke-virtual {p0, p1, v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->parseColor(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 322
    :try_start_0
    const-string v5, "/RD"

    invoke-virtual {p0, p1, v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->parseRect(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;

    .line 323
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->userToDevRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;

    .line 324
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 330
    :goto_0
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setDefaults()V

    .line 331
    return-void

    .line 325
    :catch_0
    move-exception v3

    .line 326
    .local v3, "e":Ljava/lang/Exception;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textRect:Lcom/cerience/reader/render/XYRect;

    goto :goto_0
.end method

.method protected parseIntent(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 402
    const-string v1, "/FreeText"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 409
    :cond_0
    :goto_0
    return v0

    .line 404
    :cond_1
    const-string v1, "/FreeTextCallout"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 405
    const/4 v0, 0x2

    goto :goto_0

    .line 407
    :cond_2
    const-string v1, "/FreeTextTypeWriter"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 408
    const/4 v0, 0x3

    goto :goto_0
.end method

.method public replaceChars(IILjava/lang/String;)I
    .locals 5
    .param p1, "start"    # I
    .param p2, "count"    # I
    .param p3, "s"    # Ljava/lang/String;

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    .line 190
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getContents()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 191
    .local v1, "sb":Ljava/lang/StringBuffer;
    add-int v3, p1, p2

    invoke-virtual {v1, p1, v3, p3}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    .line 192
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setContents(Ljava/lang/String;)V

    .line 193
    iput-boolean v4, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->inserting:Z

    .line 194
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 195
    iput-boolean v2, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->inserting:Z

    .line 196
    invoke-virtual {p0, v4}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setDirty(Z)V

    .line 197
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, p1

    mul-int/lit8 v3, v3, 0x2

    add-int/lit8 v0, v3, -0x1

    .line 198
    .local v0, "pos":I
    const/4 v3, -0x1

    if-ne v0, v3, :cond_0

    move v0, v2

    .end local v0    # "pos":I
    :cond_0
    return v0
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
    .line 146
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->borderWidth:F

    .line 147
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 148
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setDirty(Z)V

    .line 149
    return-void
.end method

.method public setDirty(Z)V
    .locals 4
    .param p1, "dirty"    # Z

    .prologue
    .line 72
    if-nez p1, :cond_1

    .line 75
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 81
    :cond_1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setDirty(Z)V

    .line 82
    return-void

    .line 75
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 76
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getSource()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 77
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/cpdf/BaseFont;->setDirty(Z)V

    goto :goto_0
.end method

.method public setFillColor(I)V
    .locals 1
    .param p1, "newColor"    # I

    .prologue
    .line 161
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 162
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 163
    return-void
.end method

.method public setFontRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 8
    .param p1, "refs"    # [Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    const/4 v7, 0x2

    .line 234
    if-nez p1, :cond_3

    .line 235
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 251
    :cond_1
    return-void

    .line 235
    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 236
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getSource()I

    move-result v6

    if-ne v6, v7, :cond_0

    .line 237
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->clearRefs()V

    .line 238
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/BaseFont;->setDirty(Z)V

    goto :goto_0

    .line 242
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :cond_3
    const/4 v1, 0x0

    .line 243
    .local v1, "i":I
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFonts()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 244
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getSource()I

    move-result v6

    if-ne v6, v7, :cond_4

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->isDirty()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 245
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getNumRefs()I

    move-result v4

    .line 246
    .local v4, "num":I
    const/4 v3, 0x0

    .local v3, "j":I
    move v2, v1

    .end local v1    # "i":I
    .local v2, "i":I
    :goto_2
    if-lt v3, v4, :cond_5

    move v1, v2

    .end local v2    # "i":I
    .restart local v1    # "i":I
    goto :goto_1

    .line 247
    .end local v1    # "i":I
    .restart local v2    # "i":I
    :cond_5
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "i":I
    .restart local v1    # "i":I
    aget-object v6, p1, v2

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/BaseFont;->addRef(Lcom/cerience/reader/pdf/PDFRef;)V

    .line 246
    add-int/lit8 v3, v3, 0x1

    move v2, v1

    .end local v1    # "i":I
    .restart local v2    # "i":I
    goto :goto_2
.end method

.method public setFontSize(F)V
    .locals 1
    .param p1, "fontSize"    # F

    .prologue
    .line 172
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fontSize:F

    .line 173
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getRenderer()Lcom/cerience/reader/cpdf/TextBoxRenderer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->setFontSize(F)V

    .line 174
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 175
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->state:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->state:I

    .line 176
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->markAnnotsModified()V

    .line 177
    return-void
.end method

.method public setForeColor(I)V
    .locals 1
    .param p1, "newColor"    # I

    .prologue
    .line 153
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->textColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 154
    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x64

    div-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->opacity:I

    .line 156
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setForeColor(I)V

    .line 157
    return-void
.end method

.method public setLineSpacing(I)V
    .locals 1
    .param p1, "lineSpacing"    # I

    .prologue
    .line 166
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->leading:I

    .line 167
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 168
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->setDirty(Z)V

    .line 169
    return-void
.end method

.method public bridge synthetic setReflowRects(Ljava/util/Vector;)V
    .locals 0

    .prologue
    .line 1
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->setReflowRects(Ljava/util/Vector;)V

    return-void
.end method

.method protected updateRenderObjsColor()V
    .locals 0

    .prologue
    .line 269
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createRenderObjs()V

    .line 270
    return-void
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
    .line 414
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 416
    const-string v0, "/DA"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 417
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createTextAppearance()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 418
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->borderWidth:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 419
    const-string v0, "/BS<<"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 420
    const-string v0, "/W "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 421
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->borderWidth:F

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 422
    const-string v0, ">>"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 424
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    if-eqz v0, :cond_1

    .line 425
    const-string v0, "/Q "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 426
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->quadding:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 428
    :cond_1
    const-string v0, "/DS"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 429
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->createTextStyle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 430
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->rotate:I

    if-eqz v0, :cond_2

    .line 431
    const-string v0, "/Rotate "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 432
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->rotate:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 434
    :cond_2
    return-void
.end method

.method protected writeFillColor(Ljava/io/DataOutputStream;)V
    .locals 1
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 487
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    const-string v0, "/C"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 489
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->toPDFString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 491
    :cond_0
    return-void
.end method

.method protected writeForeColor(Ljava/io/DataOutputStream;)V
    .locals 0
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 483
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
