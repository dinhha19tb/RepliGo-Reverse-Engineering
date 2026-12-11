.class public Lcom/cerience/reader/cpdf/TextRenderer;
.super Lcom/cerience/reader/cpdf/WidgetRenderer;
.source "TextRenderer.java"


# static fields
.field protected static final ALIGN_BOTTOM:I = 0x20

.field protected static final ALIGN_CENTER:I = 0x1

.field protected static final ALIGN_LEFT:I = 0x0

.field protected static final ALIGN_MIDDLE:I = 0x10

.field protected static final ALIGN_RIGHT:I = 0x2

.field protected static final ALIGN_TOP:I


# instance fields
.field protected align:I

.field protected allowAnnotResize:Z

.field protected autoFontSizing:Z

.field protected charObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;"
        }
    .end annotation
.end field

.field protected combSegments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/util/Pair",
            "<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;>;"
        }
    .end annotation
.end field

.field protected font:Lcom/cerience/reader/cpdf/PdfFont;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 4
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 52
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/WidgetRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 44
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    .line 53
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getQuadding()I

    move-result v1

    .line 54
    .local v1, "quadding":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    .end local v1    # "quadding":I
    :cond_0
    iput v1, p0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    .line 56
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontSize()F

    move-result v0

    .line 57
    .local v0, "fontSize":F
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-nez v2, :cond_1

    .line 58
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/cerience/reader/cpdf/TextRenderer;->autoFontSizing:Z

    .line 59
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->calcAutoFontSize()F

    move-result v0

    .line 61
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v3

    invoke-virtual {p0, v2, v0, v3}, Lcom/cerience/reader/cpdf/TextRenderer;->createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    .line 62
    return-void
.end method

.method private addChar(IIIICCLcom/cerience/reader/render/TextObj;)V
    .locals 10
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "dx"    # I
    .param p4, "dy"    # I
    .param p5, "c"    # C
    .param p6, "glyph"    # C
    .param p7, "textObj"    # Lcom/cerience/reader/render/TextObj;

    .prologue
    .line 673
    new-instance v0, Lcom/cerience/reader/blocker/CharObj;

    add-int v3, p1, p3

    add-int v4, p2, p4

    add-int v5, p2, p4

    move v1, p1

    move v2, p2

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/cerience/reader/blocker/CharObj;-><init>(IIIIICCLcom/cerience/reader/render/TextObj;)V

    .line 674
    .local v0, "charObj":Lcom/cerience/reader/blocker/CharObj;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 675
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/blocker/CharObj;

    .line 676
    .local v9, "prevChar":Lcom/cerience/reader/blocker/CharObj;
    iput-object v9, v0, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    .line 677
    if-eqz v9, :cond_0

    .line 678
    iput-object v0, v9, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 679
    iget v1, v9, Lcom/cerience/reader/blocker/CharObj;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/cerience/reader/blocker/CharObj;->index:I

    .line 682
    .end local v9    # "prevChar":Lcom/cerience/reader/blocker/CharObj;
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 683
    return-void
.end method

.method private isSingleLineField()Z
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 266
    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v4

    const/16 v5, 0x1000

    invoke-virtual {v4, v5}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 275
    :cond_0
    :goto_0
    return v2

    .line 270
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v4

    const/high16 v5, 0x800000

    invoke-virtual {v4, v5}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 271
    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 272
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfFont;->getFontHeight()I

    move-result v5

    div-int v1, v4, v5

    .line 273
    .local v1, "numberTextLines":I
    const/4 v4, 0x2

    if-lt v1, v4, :cond_0

    move v2, v3

    goto :goto_0

    .end local v0    # "devR":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "numberTextLines":I
    :cond_2
    move v2, v3

    .line 275
    goto :goto_0
.end method

.method private resizeAnnot(II)I
    .locals 3
    .param p1, "bottom"    # I
    .param p2, "maxY"    # I

    .prologue
    .line 655
    sub-int v1, p1, p2

    .line 656
    .local v1, "growSize":I
    iget-object v2, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 657
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v1

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 658
    iget-object v2, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 659
    return p1
.end method


# virtual methods
.method protected adjustHorzAlignment(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/XYRect;F)V
    .locals 10
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "textRect"    # Lcom/cerience/reader/render/XYRect;
    .param p3, "curX"    # F

    .prologue
    const/4 v9, 0x0

    const/high16 v8, 0x3f000000    # 0.5f

    .line 611
    iget v7, p0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    and-int/lit8 v7, v7, 0x1

    if-eqz v7, :cond_2

    .line 612
    add-float v7, p3, v8

    float-to-int v7, v7

    iget v8, p2, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v4, v7, v8

    .line 613
    .local v4, "textObjWidth":I
    iget v7, p2, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v7, v4

    div-int/lit8 v5, v7, 0x2

    .line 614
    .local v5, "xPad":I
    invoke-virtual {p1}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v2

    .line 615
    .local v2, "size":I
    iget-object v6, p1, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 616
    .local v6, "xyUserPts":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v2, :cond_1

    .line 619
    div-int/lit8 v0, v2, 0x2

    .line 620
    .local v0, "count":I
    iget-object v7, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v7

    sub-int v3, v7, v0

    .line 621
    .local v3, "start":I
    invoke-virtual {p0, v3, v0, v5, v9}, Lcom/cerience/reader/cpdf/TextRenderer;->translateCharObjs(IIII)V

    .line 635
    .end local v0    # "count":I
    .end local v1    # "i":I
    .end local v2    # "size":I
    .end local v3    # "start":I
    .end local v4    # "textObjWidth":I
    .end local v5    # "xPad":I
    .end local v6    # "xyUserPts":[I
    :cond_0
    :goto_1
    return-void

    .line 617
    .restart local v1    # "i":I
    .restart local v2    # "size":I
    .restart local v4    # "textObjWidth":I
    .restart local v5    # "xPad":I
    .restart local v6    # "xyUserPts":[I
    :cond_1
    aget v7, v6, v1

    add-int/2addr v7, v5

    aput v7, v6, v1

    .line 616
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 623
    .end local v1    # "i":I
    .end local v2    # "size":I
    .end local v4    # "textObjWidth":I
    .end local v5    # "xPad":I
    .end local v6    # "xyUserPts":[I
    :cond_2
    iget v7, p0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_0

    .line 624
    add-float v7, p3, v8

    float-to-int v7, v7

    iget v8, p2, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v4, v7, v8

    .line 625
    .restart local v4    # "textObjWidth":I
    iget v7, p2, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v5, v7, v4

    .line 626
    .restart local v5    # "xPad":I
    invoke-virtual {p1}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v2

    .line 627
    .restart local v2    # "size":I
    iget-object v6, p1, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 628
    .restart local v6    # "xyUserPts":[I
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-lt v1, v2, :cond_3

    .line 631
    div-int/lit8 v0, v2, 0x2

    .line 632
    .restart local v0    # "count":I
    iget-object v7, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v7

    sub-int v3, v7, v0

    .line 633
    .restart local v3    # "start":I
    invoke-virtual {p0, v3, v0, v5, v9}, Lcom/cerience/reader/cpdf/TextRenderer;->translateCharObjs(IIII)V

    goto :goto_1

    .line 629
    .end local v0    # "count":I
    .end local v3    # "start":I
    :cond_3
    aget v7, v6, v1

    add-int/2addr v7, v5

    aput v7, v6, v1

    .line 628
    add-int/lit8 v1, v1, 0x2

    goto :goto_2
.end method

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
    .line 638
    .local p1, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    iget v7, p0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    and-int/lit8 v7, v7, 0x10

    if-eqz v7, :cond_1

    .line 639
    iget-object v7, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfFont;->getAscent()I

    move-result v0

    .line 640
    .local v0, "ascent":I
    iget v7, p2, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v7, v0

    div-int/lit8 v6, v7, 0x2

    .line 641
    .local v6, "yPad":I
    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/TextObj;>;"
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_2

    .line 649
    const/4 v7, 0x0

    invoke-virtual {p0, v7, v6}, Lcom/cerience/reader/cpdf/TextRenderer;->translateCharObjs(II)V

    .line 651
    .end local v0    # "ascent":I
    .end local v2    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/TextObj;>;"
    .end local v6    # "yPad":I
    :cond_1
    return-void

    .line 642
    .restart local v0    # "ascent":I
    .restart local v2    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/TextObj;>;"
    .restart local v6    # "yPad":I
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/TextObj;

    .line 643
    .local v4, "textObj":Lcom/cerience/reader/render/TextObj;
    invoke-virtual {v4}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v3

    .line 644
    .local v3, "size":I
    iget-object v5, v4, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 645
    .local v5, "xyUserPts":[I
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    if-ge v1, v3, :cond_0

    .line 646
    aget v7, v5, v1

    add-int/2addr v7, v6

    aput v7, v5, v1

    .line 645
    add-int/lit8 v1, v1, 0x2

    goto :goto_0
.end method

.method protected calcAutoFontSize()F
    .locals 7

    .prologue
    const v6, 0x3e75c28f    # 0.24f

    .line 97
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    .line 98
    .local v4, "textR":Lcom/cerience/reader/render/XYRect;
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v5, v5

    mul-float v1, v5, v6

    .line 99
    .local v1, "fieldHeight":F
    iget v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v5, v5

    mul-float v2, v5, v6

    .line 100
    .local v2, "fieldWidth":F
    const v5, 0x3f333333    # 0.7f

    mul-float v3, v1, v5

    .line 101
    .local v3, "fontSize":F
    const/high16 v5, 0x40800000    # 4.0f

    cmpg-float v5, v3, v5

    if-gez v5, :cond_0

    const/high16 v3, 0x40800000    # 4.0f

    .line 105
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    .line 106
    .local v0, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isCombField()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 107
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getMaxLength()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    .line 109
    :cond_1
    cmpg-float v5, v2, v1

    if-gez v5, :cond_2

    .line 111
    const/high16 v5, 0x3f400000    # 0.75f

    mul-float v3, v2, v5

    .line 115
    :cond_2
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_3

    const/16 v5, 0x1000

    invoke-virtual {v0, v5}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 116
    :cond_3
    const/high16 v5, 0x41400000    # 12.0f

    cmpl-float v5, v3, v5

    if-lez v5, :cond_4

    const/high16 v3, 0x41400000    # 12.0f

    .line 118
    :cond_4
    return v3
.end method

.method protected calcAutoFontSize(II)F
    .locals 2
    .param p1, "rectDim"    # I
    .param p2, "textDim"    # I

    .prologue
    .line 122
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    int-to-float v1, p1

    mul-float/2addr v0, v1

    int-to-float v1, p2

    div-float/2addr v0, v1

    return v0
.end method

.method createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "fontSize"    # F
    .param p3, "color"    # I

    .prologue
    .line 68
    const/4 v1, 0x0

    .line 69
    .local v1, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v2

    .line 70
    .local v2, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfFont;->getShortName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 71
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v1, v5, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    .line 84
    :cond_0
    :goto_0
    if-eqz v1, :cond_3

    .line 85
    invoke-static {v1, p2, p3, v2}, Lcom/cerience/reader/cpdf/PdfFont;->createInstance(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v5

    .line 87
    :goto_1
    return-object v5

    .line 73
    :cond_1
    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCacheGet(Ljava/lang/String;)Lcom/cerience/reader/render/FontObj;

    move-result-object v0

    .line 74
    .local v0, "fontObj":Lcom/cerience/reader/render/FontObj;
    if-eqz v0, :cond_2

    .line 75
    iget-object v1, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    .line 76
    goto :goto_0

    .line 77
    :cond_2
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5, p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->findFormFontResource(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-result-object v4

    .line 78
    .local v4, "rsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    if-eqz v4, :cond_0

    .line 79
    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->getXpdfObj()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .line 80
    .local v3, "ref":Lcom/cerience/reader/pdf/PDFRef;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-static {v5, v3, p1}, Lcom/cerience/reader/cpdf/PdfFont;->makeGfxFont(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v1

    goto :goto_0

    .line 87
    .end local v0    # "fontObj":Lcom/cerience/reader/render/FontObj;
    .end local v3    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .end local v4    # "rsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    :cond_3
    invoke-static {p1, p2, p3, v2}, Lcom/cerience/reader/cpdf/PdfFont;->createInstance(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v5

    goto :goto_1
.end method

.method public getCharObjPos(II)I
    .locals 10
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const v7, 0x7fffffff

    const/16 v9, 0xa

    .line 219
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->isSingleLineField()Z

    move-result v5

    .line 220
    .local v5, "singleLine":Z
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v0

    .line 221
    .local v0, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v6

    .line 222
    .local v6, "size":I
    mul-int/lit8 v3, v6, 0x2

    .line 223
    .local v3, "pos":I
    if-lez v6, :cond_1

    if-ne p1, v7, :cond_0

    if-eq p2, v7, :cond_1

    .line 224
    :cond_0
    const/4 v4, 0x0

    .line 225
    .local v4, "prevObj":Lcom/cerience/reader/blocker/CharObj;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v6, :cond_2

    .line 262
    .end local v1    # "i":I
    .end local v4    # "prevObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_1
    :goto_1
    return v3

    .line 226
    .restart local v1    # "i":I
    .restart local v4    # "prevObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/CharObj;

    .line 229
    .local v2, "obj":Lcom/cerience/reader/blocker/CharObj;
    iget v7, v2, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-le p2, v7, :cond_3

    if-eqz v5, :cond_8

    .line 230
    :cond_3
    iget v7, v2, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    if-ge p2, v7, :cond_5

    if-nez v5, :cond_5

    .line 232
    if-nez v4, :cond_4

    .line 233
    const/4 v3, 0x0

    .line 234
    goto :goto_1

    .line 235
    :cond_4
    iget v7, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-ge p2, v7, :cond_5

    iget v7, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    iget v8, v2, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    if-ge v7, v8, :cond_5

    .line 238
    add-int/lit8 v7, v1, -0x1

    mul-int/lit8 v7, v7, 0x2

    add-int/lit8 v3, v7, 0x1

    .line 239
    goto :goto_1

    .line 242
    :cond_5
    iget v7, v2, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    if-gt p1, v7, :cond_6

    .line 243
    mul-int/lit8 v3, v1, 0x2

    .line 244
    if-eqz v4, :cond_1

    iget-char v7, v4, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-eq v7, v9, :cond_1

    .line 246
    iget v7, v4, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    sub-int v7, p1, v7

    iget v8, v2, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v8, p1

    if-ge v7, v8, :cond_1

    iget v7, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-gt p2, v7, :cond_1

    .line 247
    add-int/lit8 v7, v1, -0x1

    mul-int/lit8 v7, v7, 0x2

    add-int/lit8 v3, v7, 0x1

    .line 248
    goto :goto_1

    .line 249
    :cond_6
    iget v7, v2, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    if-gt p1, v7, :cond_7

    .line 250
    mul-int/lit8 v3, v1, 0x2

    .line 251
    iget v7, v2, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int v7, p1, v7

    iget v8, v2, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    sub-int/2addr v8, p1

    if-le v7, v8, :cond_1

    .line 252
    add-int/lit8 v3, v3, 0x1

    .line 253
    goto :goto_1

    .line 254
    :cond_7
    iget-char v7, v2, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-ne v7, v9, :cond_8

    .line 255
    mul-int/lit8 v3, v1, 0x2

    .line 256
    goto :goto_1

    .line 259
    :cond_8
    move-object v4, v2

    .line 225
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public getCharObjRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 24
    .param p1, "pos"    # I

    .prologue
    .line 154
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v4

    .line 155
    .local v4, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v19

    if-nez v19, :cond_7

    .line 157
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v17

    .line 158
    .local v17, "textR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v6

    .line 159
    .local v6, "field":Lcom/cerience/reader/cpdf/PdfField;
    const/high16 v19, 0x1000000

    move/from16 v0, v19

    invoke-virtual {v6, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v19

    if-nez v19, :cond_0

    const/16 v19, 0x1000

    move/from16 v0, v19

    invoke-virtual {v6, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v19

    if-eqz v19, :cond_4

    .line 161
    :cond_0
    move-object/from16 v0, v17

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 162
    .local v11, "left":I
    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfField;->isCombField()Z

    move-result v19

    if-eqz v19, :cond_2

    .line 164
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 165
    .local v5, "devR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v15

    .line 166
    .local v15, "strokeWidth":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfField;->getMaxLength()I

    move-result v13

    .line 167
    .local v13, "numElements":I
    int-to-float v0, v11

    move/from16 v19, v0

    iget v0, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    sub-float v20, v20, v15

    int-to-float v0, v13

    move/from16 v21, v0

    div-float v20, v20, v21

    const/high16 v21, 0x40000000    # 2.0f

    div-float v20, v20, v21

    add-float v19, v19, v20

    move/from16 v0, v19

    float-to-int v11, v0

    .line 173
    .end local v5    # "devR":Lcom/cerience/reader/render/XYRect;
    .end local v13    # "numElements":I
    .end local v15    # "strokeWidth":F
    :cond_1
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfFont;->getFontHeight()I

    move-result v8

    .line 174
    .local v8, "fontHeight":I
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    sub-int v20, v20, v8

    div-int/lit8 v20, v20, 0x2

    add-int v18, v19, v20

    .line 175
    .local v18, "top":I
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    const/16 v20, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v18

    move/from16 v2, v20

    invoke-direct {v0, v11, v1, v2, v8}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 209
    .end local v6    # "field":Lcom/cerience/reader/cpdf/PdfField;
    .end local v8    # "fontHeight":I
    .end local v11    # "left":I
    .end local v17    # "textR":Lcom/cerience/reader/render/XYRect;
    .end local v18    # "top":I
    :goto_1
    return-object v19

    .line 168
    .restart local v6    # "field":Lcom/cerience/reader/cpdf/PdfField;
    .restart local v11    # "left":I
    .restart local v17    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_2
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    move/from16 v19, v0

    and-int/lit8 v19, v19, 0x1

    if-eqz v19, :cond_3

    .line 169
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    div-int/lit8 v20, v20, 0x2

    add-int v11, v19, v20

    .line 170
    goto :goto_0

    :cond_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    move/from16 v19, v0

    and-int/lit8 v19, v19, 0x2

    if-eqz v19, :cond_1

    .line 171
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    add-int v11, v19, v20

    goto :goto_0

    .line 177
    .end local v11    # "left":I
    :cond_4
    move-object/from16 v0, v17

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 178
    .restart local v11    # "left":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    move/from16 v19, v0

    and-int/lit8 v19, v19, 0x1

    if-eqz v19, :cond_6

    .line 179
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    div-int/lit8 v20, v20, 0x2

    add-int v11, v19, v20

    .line 182
    :cond_5
    :goto_2
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v20, v0

    const/16 v21, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/cpdf/PdfFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v22

    move-object/from16 v0, v22

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move/from16 v22, v0

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    invoke-direct {v0, v11, v1, v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto :goto_1

    .line 180
    :cond_6
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->align:I

    move/from16 v19, v0

    and-int/lit8 v19, v19, 0x2

    if-eqz v19, :cond_5

    .line 181
    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    add-int v11, v19, v20

    goto :goto_2

    .line 185
    .end local v6    # "field":Lcom/cerience/reader/cpdf/PdfField;
    .end local v11    # "left":I
    .end local v17    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_7
    div-int/lit8 v10, p1, 0x2

    .line 186
    .local v10, "index":I
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v19

    move/from16 v0, v19

    if-ge v10, v0, :cond_9

    .line 188
    invoke-virtual {v4, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/blocker/CharObj;

    .line 189
    .local v14, "obj":Lcom/cerience/reader/blocker/CharObj;
    iget-object v0, v14, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v16, v0

    .line 190
    .local v16, "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 191
    .local v9, "height":I
    iget-char v0, v14, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v19, v0

    const/16 v20, 0xa

    move/from16 v0, v19

    move/from16 v1, v20

    if-ne v0, v1, :cond_8

    rem-int/lit8 v19, p1, 0x2

    if-eqz v19, :cond_8

    .line 193
    const/16 v19, 0x0

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/blocker/CharObj;

    .line 194
    .local v7, "firstObj":Lcom/cerience/reader/blocker/CharObj;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getLineSpacing()I

    move-result v12

    .line 195
    .local v12, "lineSpacing":I
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v20, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v21, v0

    add-int v21, v21, v12

    const/16 v22, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto/16 :goto_1

    .line 197
    .end local v7    # "firstObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v12    # "lineSpacing":I
    :cond_8
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    iget v0, v14, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v20, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v21, v0

    iget v0, v14, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v22, v0

    iget v0, v14, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v23, v0

    sub-int v22, v22, v23

    add-int/lit8 v22, v22, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto/16 :goto_1

    .line 200
    .end local v9    # "height":I
    .end local v14    # "obj":Lcom/cerience/reader/blocker/CharObj;
    .end local v16    # "textObj":Lcom/cerience/reader/render/TextObj;
    :cond_9
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v19

    add-int/lit8 v19, v19, -0x1

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/blocker/CharObj;

    .line 201
    .restart local v14    # "obj":Lcom/cerience/reader/blocker/CharObj;
    iget-object v0, v14, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v16, v0

    .line 202
    .restart local v16    # "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 203
    .restart local v9    # "height":I
    iget-char v0, v14, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    move/from16 v19, v0

    const/16 v20, 0xa

    move/from16 v0, v19

    move/from16 v1, v20

    if-ne v0, v1, :cond_a

    .line 205
    const/16 v19, 0x0

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/blocker/CharObj;

    .line 206
    .restart local v7    # "firstObj":Lcom/cerience/reader/blocker/CharObj;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getLineSpacing()I

    move-result v12

    .line 207
    .restart local v12    # "lineSpacing":I
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    iget v0, v7, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    move/from16 v20, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v21, v0

    add-int v21, v21, v12

    const/16 v22, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto/16 :goto_1

    .line 209
    .end local v7    # "firstObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v12    # "lineSpacing":I
    :cond_a
    new-instance v19, Lcom/cerience/reader/render/XYRect;

    iget v0, v14, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    move/from16 v20, v0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v21, v0

    const/16 v22, 0x1

    move-object/from16 v0, v19

    move/from16 v1, v20

    move/from16 v2, v21

    move/from16 v3, v22

    invoke-direct {v0, v1, v2, v3, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto/16 :goto_1
.end method

.method public getCharObjs()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 663
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 664
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createRenderObjs()V

    .line 665
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 666
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    .line 669
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    return-object v0
.end method

.method public getFontHeight()I
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfFont;->getFontHeight()I

    move-result v0

    return v0
.end method

.method getFontRsrcName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 139
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v0, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    return-object v0
.end method

.method protected getHorzTextPad()I
    .locals 3

    .prologue
    const/high16 v2, 0x3fc00000    # 1.5f

    .line 594
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 595
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    mul-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 598
    :goto_0
    return v0

    .line 596
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 597
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_0

    .line 598
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected getLeading()F
    .locals 1

    .prologue
    .line 134
    const v0, 0x3f99999a    # 1.2f

    return v0
.end method

.method public getLineSpacing()I
    .locals 2

    .prologue
    .line 130
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfFont;->getLineSpacing(I)I

    move-result v0

    return v0
.end method

.method public getTextRect()Lcom/cerience/reader/render/XYRect;
    .locals 9

    .prologue
    .line 147
    iget-object v3, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 148
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getHorzTextPad()I

    move-result v1

    .line 149
    .local v1, "xPad":I
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getVertTextPad()I

    move-result v2

    .line 150
    .local v2, "yPad":I
    new-instance v3, Lcom/cerience/reader/render/XYRect;

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v4, v1

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v5, v2

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v7, v1, 0x2

    sub-int/2addr v6, v7

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v8, v2, 0x2

    sub-int/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v3
.end method

.method protected getVertTextPad()I
    .locals 3

    .prologue
    const/high16 v2, 0x3fc00000    # 1.5f

    .line 603
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 604
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    mul-float/2addr v0, v2

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 607
    :goto_0
    return v0

    .line 605
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 606
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_0

    .line 607
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public recalcFontSize()V
    .locals 3

    .prologue
    .line 92
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->calcAutoFontSize()F

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/cerience/reader/cpdf/TextRenderer;->createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    .line 93
    return-void
.end method

.method protected renderAppearanceStream(Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    .locals 35
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 687
    new-instance v19, Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;-><init>(Lcom/cerience/reader/cpdf/WidgetRenderer;)V

    .line 688
    .local v19, "result":Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontName()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, v31

    move-object/from16 v1, v19

    iput-object v0, v1, Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;->fontName:Ljava/lang/String;

    .line 691
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/cpdf/TextRenderer;->renderBorders(Ljava/io/DataOutputStream;)V

    .line 694
    const-string v31, "/Tx BMC\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 697
    const-string v31, "q\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 700
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserBorderWidth()F

    move-result v21

    .line 701
    .local v21, "strokeWidth":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v28

    .line 702
    .local v28, "userRect":Lcom/cerience/reader/render/XYRect;
    const/16 v31, 0x4

    move/from16 v0, v21

    move/from16 v1, v31

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 703
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 704
    const/16 v31, 0x4

    move/from16 v0, v21

    move/from16 v1, v31

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 705
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 706
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    if-nez v31, :cond_0

    .line 707
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    const/high16 v32, 0x42c80000    # 100.0f

    div-float v31, v31, v32

    const/high16 v32, 0x40000000    # 2.0f

    mul-float v32, v32, v21

    sub-float v31, v31, v32

    const/16 v32, 0x4

    invoke-static/range {v31 .. v32}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 708
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 709
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    const/high16 v32, 0x42c80000    # 100.0f

    div-float v31, v31, v32

    const/high16 v32, 0x40000000    # 2.0f

    mul-float v32, v32, v21

    sub-float v31, v31, v32

    const/16 v32, 0x4

    invoke-static/range {v31 .. v32}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 715
    :goto_0
    const-string v31, " re\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 716
    const-string v31, "W\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 717
    const-string v31, "n\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 719
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/cpdf/TextRenderer;->renderHighlightsStream(Ljava/io/DataOutputStream;)V

    .line 721
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v31

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v9

    .line 722
    .local v9, "curTextColor":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v31

    const/16 v32, 0x0

    invoke-static/range {v31 .. v32}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 723
    const/16 v31, 0xa

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 726
    const-string v31, "BT\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 727
    const-string v31, "/"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 728
    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;->fontName:Ljava/lang/String;

    move-object/from16 v31, v0

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 729
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 730
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    move/from16 v31, v0

    const/16 v32, 0x2

    invoke-static/range {v31 .. v32}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 731
    const-string v31, " Tf\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 733
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfFont;->getAscent()I

    move-result v4

    .line 734
    .local v4, "ascent":I
    int-to-float v0, v4

    move/from16 v31, v0

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getLeading()F

    move-result v32

    const/high16 v33, 0x3f800000    # 1.0f

    sub-float v32, v32, v33

    mul-float v31, v31, v32

    move/from16 v0, v31

    float-to-int v13, v0

    .line 736
    .local v13, "leading":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    const/16 v32, 0x5a

    move/from16 v0, v31

    move/from16 v1, v32

    if-ne v0, v1, :cond_1

    .line 737
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v31, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v32, v0

    add-int v16, v31, v32

    .line 738
    .local v16, "prevX":I
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v17, v0

    .line 747
    .local v17, "prevY":I
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v18

    .line 748
    .local v18, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v18 .. v18}, Ljava/util/Vector;->size()I

    move-result v20

    .line 749
    .local v20, "size":I
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_2
    move/from16 v0, v20

    if-lt v11, v0, :cond_4

    .line 811
    const-string v31, "ET\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 812
    const-string v31, "Q\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 813
    const-string v31, "EMC\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 814
    return-object v19

    .line 711
    .end local v4    # "ascent":I
    .end local v9    # "curTextColor":I
    .end local v11    # "j":I
    .end local v13    # "leading":I
    .end local v16    # "prevX":I
    .end local v17    # "prevY":I
    .end local v18    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v20    # "size":I
    :cond_0
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    const/high16 v32, 0x42c80000    # 100.0f

    div-float v31, v31, v32

    const/high16 v32, 0x40000000    # 2.0f

    mul-float v32, v32, v21

    sub-float v31, v31, v32

    const/16 v32, 0x4

    invoke-static/range {v31 .. v32}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 712
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 713
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    const/high16 v32, 0x42c80000    # 100.0f

    div-float v31, v31, v32

    const/high16 v32, 0x40000000    # 2.0f

    mul-float v32, v32, v21

    sub-float v31, v31, v32

    const/16 v32, 0x4

    invoke-static/range {v31 .. v32}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 739
    .restart local v4    # "ascent":I
    .restart local v9    # "curTextColor":I
    .restart local v13    # "leading":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    const/16 v32, 0x10e

    move/from16 v0, v31

    move/from16 v1, v32

    if-eq v0, v1, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    const/16 v32, -0x5a

    move/from16 v0, v31

    move/from16 v1, v32

    if-ne v0, v1, :cond_3

    .line 740
    :cond_2
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v16, v0

    .line 741
    .restart local v16    # "prevX":I
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v31, v0

    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v32, v0

    add-int v17, v31, v32

    .line 742
    .restart local v17    # "prevY":I
    goto/16 :goto_1

    .line 743
    .end local v16    # "prevX":I
    .end local v17    # "prevY":I
    :cond_3
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v16, v0

    .line 744
    .restart local v16    # "prevX":I
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v17, v0

    .restart local v17    # "prevY":I
    goto/16 :goto_1

    .line 750
    .restart local v11    # "j":I
    .restart local v18    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v20    # "size":I
    :cond_4
    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/RenderObj;

    .line 751
    .local v15, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v15, Lcom/cerience/reader/render/TextObj;

    move/from16 v31, v0

    if-eqz v31, :cond_5

    move-object/from16 v23, v15

    .line 752
    check-cast v23, Lcom/cerience/reader/render/TextObj;

    .line 753
    .local v23, "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    const v32, 0x3e75c28f    # 0.24f

    mul-float v31, v31, v32

    const/high16 v32, 0x42c80000    # 100.0f

    mul-float v24, v31, v32

    .line 754
    .local v24, "textObjHeight":F
    new-instance v31, Ljava/lang/String;

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/render/TextObj;->getStringBuffer()[C

    move-result-object v32

    invoke-direct/range {v31 .. v32}, Ljava/lang/String;-><init>([C)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v32, v0

    invoke-virtual/range {v32 .. v32}, Lcom/cerience/reader/cpdf/PdfFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v32

    const/16 v33, 0x0

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v22

    .line 755
    .local v22, "text":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    move-object/from16 v31, v0

    if-eqz v31, :cond_8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    move-object/from16 v31, v0

    invoke-interface/range {v31 .. v31}, Ljava/util/List;->size()I

    move-result v31

    if-lez v31, :cond_8

    .line 756
    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/render/TextObj;->getXYUserPts()[I

    move-result-object v30

    .line 757
    .local v30, "xyPts":[I
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v31

    add-int/lit8 v14, v31, -0x2

    .line 758
    .local v14, "lenNoParens":I
    new-array v8, v14, [C

    .line 759
    .local v8, "chars":[C
    const/16 v31, 0x1

    add-int/lit8 v32, v14, 0x1

    const/16 v33, 0x0

    move-object/from16 v0, v22

    move/from16 v1, v31

    move/from16 v2, v32

    move/from16 v3, v33

    invoke-virtual {v0, v1, v2, v8, v3}, Ljava/lang/String;->getChars(II[CI)V

    .line 760
    const/4 v12, 0x0

    .line 761
    .local v12, "lastX":F
    const/4 v7, 0x0

    .line 762
    .local v7, "charY":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    if-eqz v31, :cond_6

    .line 763
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    sub-float v31, v31, v24

    const/high16 v32, 0x40000000    # 2.0f

    div-float v7, v31, v32

    .line 767
    :goto_3
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_4
    move-object/from16 v0, v30

    array-length v0, v0

    move/from16 v31, v0

    div-int/lit8 v31, v31, 0x2

    move/from16 v0, v31

    if-lt v10, v0, :cond_7

    .line 749
    .end local v7    # "charY":F
    .end local v8    # "chars":[C
    .end local v10    # "i":I
    .end local v12    # "lastX":F
    .end local v14    # "lenNoParens":I
    .end local v22    # "text":Ljava/lang/String;
    .end local v23    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v24    # "textObjHeight":F
    .end local v30    # "xyPts":[I
    :cond_5
    :goto_5
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_2

    .line 765
    .restart local v7    # "charY":F
    .restart local v8    # "chars":[C
    .restart local v12    # "lastX":F
    .restart local v14    # "lenNoParens":I
    .restart local v22    # "text":Ljava/lang/String;
    .restart local v23    # "textObj":Lcom/cerience/reader/render/TextObj;
    .restart local v24    # "textObjHeight":F
    .restart local v30    # "xyPts":[I
    :cond_6
    move-object/from16 v0, v28

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    sub-float v31, v31, v24

    const/high16 v32, 0x40000000    # 2.0f

    div-float v7, v31, v32

    goto :goto_3

    .line 768
    .restart local v10    # "i":I
    :cond_7
    mul-int/lit8 v31, v10, 0x2

    aget v31, v30, v31

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v29, v0

    .line 769
    .local v29, "x":F
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v31, v0

    move/from16 v0, v31

    int-to-float v0, v0

    move/from16 v31, v0

    sub-float v31, v29, v31

    const v32, 0x3e75c28f    # 0.24f

    mul-float v31, v31, v32

    const/high16 v32, 0x42c80000    # 100.0f

    mul-float v6, v31, v32

    .line 770
    .local v6, "charX":F
    sub-float v31, v6, v12

    move/from16 v0, v31

    float-to-int v0, v0

    move/from16 v31, v0

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 771
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 772
    float-to-int v0, v7

    move/from16 v31, v0

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 773
    const-string v31, " Td\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 774
    const-string v31, "(%c)"

    const/16 v32, 0x1

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    const/16 v33, 0x0

    aget-char v34, v8, v10

    invoke-static/range {v34 .. v34}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v34

    aput-object v34, v32, v33

    invoke-static/range {v31 .. v32}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 775
    const-string v31, " Tj\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 776
    move v12, v6

    .line 777
    const/4 v7, 0x0

    .line 767
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_4

    .line 781
    .end local v6    # "charX":F
    .end local v7    # "charY":F
    .end local v8    # "chars":[C
    .end local v10    # "i":I
    .end local v12    # "lastX":F
    .end local v14    # "lenNoParens":I
    .end local v29    # "x":F
    .end local v30    # "xyPts":[I
    :cond_8
    move-object/from16 v0, p0

    move-object/from16 v1, v23

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v9, v2}, Lcom/cerience/reader/cpdf/TextRenderer;->renderTextColor(Lcom/cerience/reader/render/TextObj;ILjava/io/DataOutputStream;)I

    move-result v9

    .line 783
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v31, v0

    add-int v31, v31, v4

    add-int v5, v31, v13

    .line 785
    .local v5, "baseline":I
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v31, v0

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v32, v0

    move-object/from16 v0, v32

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v32, v0

    add-int v31, v31, v32

    move/from16 v0, v31

    if-le v5, v0, :cond_9

    .line 786
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v31, v0

    add-int v5, v31, v4

    .line 787
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-object/from16 v31, v0

    invoke-virtual/range {v31 .. v31}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v31

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v32, v0

    const/16 v33, 0x0

    aget v32, v32, v33

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v33, v0

    invoke-virtual/range {v33 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v33

    move-object/from16 v0, v31

    move/from16 v1, v32

    move/from16 v2, v33

    invoke-virtual {v0, v1, v5, v2}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v27

    .line 788
    .local v27, "userPt":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v25, v0

    .line 789
    .local v25, "textX":I
    move-object/from16 v0, v27

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v26, v0

    .line 790
    .local v26, "textY":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    const/16 v32, 0x5a

    move/from16 v0, v31

    move/from16 v1, v32

    if-ne v0, v1, :cond_a

    .line 791
    sub-int v31, v26, v17

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 792
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 793
    sub-int v31, v16, v25

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 803
    :goto_6
    const-string v31, " Td\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 804
    move-object/from16 v0, p1

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 805
    const-string v31, " Tj\n"

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 806
    move/from16 v16, v25

    .line 807
    move/from16 v17, v26

    goto/16 :goto_5

    .line 794
    :cond_a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    const/16 v32, -0x5a

    move/from16 v0, v31

    move/from16 v1, v32

    if-eq v0, v1, :cond_b

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v31, v0

    move-object/from16 v0, v31

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v31, v0

    const/16 v32, 0x10e

    move/from16 v0, v31

    move/from16 v1, v32

    if-ne v0, v1, :cond_c

    .line 795
    :cond_b
    sub-int v31, v17, v26

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 796
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 797
    sub-int v31, v25, v16

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_6

    .line 799
    :cond_c
    sub-int v31, v25, v16

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 800
    const/16 v31, 0x20

    move-object/from16 v0, p1

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 801
    sub-int v31, v26, v17

    const/16 v32, 0x4

    const/16 v33, 0x64

    invoke-static/range {v31 .. v33}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v0, p1

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_6
.end method

.method protected renderBorders(Ljava/io/DataOutputStream;)V
    .locals 16
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 819
    invoke-super/range {p0 .. p1}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderBorders(Ljava/io/DataOutputStream;)V

    .line 822
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserBorderWidth()F

    move-result v2

    .line 823
    .local v2, "borderWidth":F
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v1

    .line 824
    .local v1, "borderColor":Lcom/cerience/reader/cpdf/PdfColor;
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    if-eqz v11, :cond_0

    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lez v11, :cond_0

    const/4 v11, 0x0

    cmpl-float v11, v2, v11

    if-lez v11, :cond_0

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 826
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;>;"
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_1

    .line 842
    const-string v11, "s\n"

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 844
    .end local v3    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;>;"
    :cond_0
    return-void

    .line 827
    .restart local v3    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;>;"
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    .line 828
    .local v7, "segment":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;"
    iget-object v11, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v8

    .line 829
    .local v8, "x":F
    iget-object v11, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v9

    .line 830
    .local v9, "y1":F
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .end local v7    # "segment":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;"
    check-cast v7, Landroid/util/Pair;

    .line 831
    .restart local v7    # "segment":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Float;Ljava/lang/Float;>;"
    iget-object v11, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v10

    .line 832
    .local v10, "y2":F
    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v11, v8

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v11, v12

    float-to-int v4, v11

    .line 833
    .local v4, "lineX":I
    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v11, v9

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v11, v12

    float-to-int v5, v11

    .line 834
    .local v5, "lineY1":I
    const v11, 0x3e75c28f    # 0.24f

    mul-float/2addr v11, v10

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v11, v12

    float-to-int v6, v11

    .line 835
    .local v6, "lineY2":I
    const-string v11, "%s %s m\n"

    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/Object;

    const/4 v13, 0x0

    .line 836
    const/4 v14, 0x4

    const/16 v15, 0x64

    invoke-static {v4, v14, v15}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    const/4 v13, 0x1

    .line 837
    const/4 v14, 0x4

    const/16 v15, 0x64

    invoke-static {v6, v14, v15}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 835
    invoke-static {v11, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 838
    const-string v11, "%s %s l\n"

    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/Object;

    const/4 v13, 0x0

    .line 839
    const/4 v14, 0x4

    const/16 v15, 0x64

    invoke-static {v4, v14, v15}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    const/4 v13, 0x1

    .line 840
    const/4 v14, 0x4

    const/16 v15, 0x64

    invoke-static {v5, v14, v15}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 838
    invoke-static {v11, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v0, p1

    invoke-virtual {v0, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method protected renderCombObjs(Lcom/cerience/reader/render/XYRect;I)Ljava/util/Vector;
    .locals 23
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "rectIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 340
    new-instance v18, Ljava/util/Vector;

    invoke-direct/range {v18 .. v18}, Ljava/util/Vector;-><init>()V

    .line 341
    .local v18, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v5

    .line 342
    .local v5, "strokeWidth":F
    const/high16 v7, 0x40000000    # 2.0f

    div-float v13, v5, v7

    .line 343
    .local v13, "halfStrokeWidth":F
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v7, v7

    add-float v19, v7, v13

    .line 344
    .local v19, "x":F
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v7, v7

    add-float v21, v7, v13

    .line 345
    .local v21, "y1":F
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p1

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x1

    int-to-float v7, v7

    sub-float v20, v7, v13

    .line 346
    .local v20, "x2":F
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p1

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x1

    int-to-float v7, v7

    sub-float v22, v7, v13

    .line 347
    .local v22, "y2":F
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v7, v7

    move-object/from16 v0, p1

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v8, v8

    move/from16 v0, v20

    move/from16 v1, v22

    invoke-static {v7, v8, v0, v1, v13}, Lcom/cerience/reader/cpdf/PdfUtils;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 351
    .local v3, "clipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v7

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v4

    .line 352
    .local v4, "borderColor":I
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v7

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfField;->getMaxLength()I

    move-result v15

    .line 353
    .local v15, "numElements":I
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v7, v7

    sub-float/2addr v7, v5

    int-to-float v8, v15

    div-float v12, v7, v8

    .line 354
    .local v12, "dx":F
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_0
    add-int/lit8 v7, v15, -0x1

    if-lt v14, v7, :cond_0

    .line 368
    return-object v18

    .line 355
    :cond_0
    add-float v19, v19, v12

    .line 356
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 357
    .local v6, "path":Landroid/graphics/Path;
    move/from16 v0, v19

    move/from16 v1, v21

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 358
    move/from16 v0, v19

    move/from16 v1, v22

    invoke-virtual {v6, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 359
    invoke-virtual {v6}, Landroid/graphics/Path;->close()V

    .line 360
    new-instance v2, Lcom/cerience/reader/render/PathObj;

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 361
    .local v2, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 363
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v7, v7

    add-float v16, v7, v13

    .line 364
    .local v16, "offx":F
    move-object/from16 v0, p1

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v7, v7

    add-float v17, v7, v13

    .line 365
    .local v17, "offy":F
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    new-instance v8, Landroid/util/Pair;

    sub-float v9, v19, v16

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    sub-float v10, v21, v17

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 366
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    new-instance v8, Landroid/util/Pair;

    sub-float v9, v19, v16

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    sub-float v10, v22, v17

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 354
    add-int/lit8 v14, v14, 0x1

    goto :goto_0
.end method

.method protected renderHighlightsStream(Ljava/io/DataOutputStream;)V
    .locals 0
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 853
    return-void
.end method

.method protected renderTextColor(Lcom/cerience/reader/render/TextObj;ILjava/io/DataOutputStream;)I
    .locals 0
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "textColor"    # I
    .param p3, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 848
    return p2
.end method

.method protected renderTextObjs()Ljava/util/Vector;
    .locals 48
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/TextObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 372
    new-instance v45, Ljava/util/Vector;

    invoke-direct/range {v45 .. v45}, Ljava/util/Vector;-><init>()V

    .line 374
    .local v45, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDisplayText()Ljava/lang/String;

    move-result-object v22

    .line 375
    .local v22, "displayText":Ljava/lang/String;
    if-nez v22, :cond_1

    .line 589
    :cond_0
    return-object v45

    .line 378
    :cond_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    const/4 v4, 0x1

    move-object/from16 v0, v22

    invoke-virtual {v3, v0, v4}, Lcom/cerience/reader/cpdf/PdfFont;->mapToCharCode(Ljava/lang/String;Z)[C

    move-result-object v28

    .line 379
    .local v28, "glyphBuf":[C
    move-object/from16 v0, v28

    array-length v0, v0

    move/from16 v33, v0

    .line 381
    .local v33, "length":I
    move/from16 v0, v33

    new-array v0, v0, [C

    move-object/from16 v47, v0

    .line 382
    .local v47, "unicodeValues":[C
    move/from16 v0, v33

    new-array v0, v0, [C

    move-object/from16 v29, v0

    .line 383
    .local v29, "glyphValues":[C
    move/from16 v0, v33

    new-array v0, v0, [I

    move-object/from16 v17, v0

    .line 385
    .local v17, "charX":[I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    const/16 v4, 0x1000

    invoke-virtual {v3, v4}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v3

    if-nez v3, :cond_8

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_8

    const/16 v38, 0x0

    .line 386
    .local v38, "multiLineText":Z
    :goto_0
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->isCombField()Z

    move-result v18

    .line 387
    .local v18, "comb":Z
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v42

    .line 388
    .local v42, "textColor":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v3

    if-eqz v3, :cond_9

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v12

    .line 390
    .local v12, "borderWidth":F
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v46

    .line 392
    .local v46, "textRect":Lcom/cerience/reader/render/XYRect;
    const/16 v23, 0x0

    .line 393
    .local v23, "done":Z
    :cond_2
    :goto_2
    if-nez v23, :cond_0

    .line 394
    const/16 v23, 0x1

    .line 395
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    .line 397
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    const/4 v4, 0x0

    move-object/from16 v0, v28

    move/from16 v1, v33

    invoke-virtual {v3, v0, v4, v1}, Lcom/cerience/reader/cpdf/PdfFont;->getGlyphWidths([CII)[F

    move-result-object v30

    .line 398
    .local v30, "glyphWidths":[F
    const/high16 v37, -0x40800000    # -1.0f

    .line 399
    .local v37, "missingCharWidth":F
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfFont;->getFontHeight()I

    move-result v7

    .line 400
    .local v7, "fontHeight":I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getLineSpacing()I

    move-result v34

    .line 403
    .local v34, "lineSpacing":I
    if-eqz v38, :cond_a

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->hasDropDown()Z

    move-result v3

    if-nez v3, :cond_a

    .line 404
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v4, v34, v7

    add-int v5, v3, v4

    .line 406
    .local v5, "topY":I
    :goto_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfFont;->getAscent()I

    move-result v3

    add-int/2addr v3, v5

    sub-int v4, v34, v7

    add-int v11, v3, v4

    .line 407
    .local v11, "baseline":I
    add-int v13, v5, v7

    .line 408
    .local v13, "bottomY":I
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v4, v4, -0x1

    add-int v35, v3, v4

    .line 409
    .local v35, "maxX":I
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v4, v4, -0x1

    add-int v36, v3, v4

    .line 412
    .local v36, "maxY":I
    move/from16 v0, v36

    if-le v13, v0, :cond_c

    .line 413
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->allowAnnotResize:Z

    if-eqz v3, :cond_b

    .line 415
    move-object/from16 v0, p0

    move/from16 v1, v36

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->resizeAnnot(II)I

    move-result v36

    .line 435
    :cond_3
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v41

    .line 438
    .local v41, "textClipR":Lcom/cerience/reader/render/XYRect;
    new-instance v44, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    const/4 v4, 0x0

    move-object/from16 v0, v44

    invoke-direct {v0, v3, v5, v4, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 439
    .local v44, "textObjRect":Lcom/cerience/reader/render/XYRect;
    new-instance v10, Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v3

    move-object/from16 v0, v44

    invoke-direct {v10, v0, v3}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V

    .line 440
    .local v10, "textObj":Lcom/cerience/reader/render/TextObj;
    move/from16 v0, v42

    iput v0, v10, Lcom/cerience/reader/render/TextObj;->color:I

    .line 441
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getOpacity()I

    move-result v3

    const/16 v4, 0x64

    if-eq v3, v4, :cond_4

    .line 442
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getOpacity()I

    move-result v3

    int-to-double v3, v3

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v8

    invoke-virtual {v10, v3, v4}, Lcom/cerience/reader/render/TextObj;->setFillOpacity(D)V

    .line 443
    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Lcom/cerience/reader/render/TextObj;->setBlendMode(I)V

    .line 445
    :cond_4
    move-object/from16 v0, v41

    invoke-virtual {v10, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 447
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v0, v3

    move/from16 v20, v0

    .line 448
    .local v20, "curX":F
    const/16 v40, 0x0

    .line 449
    .local v40, "startIndex":I
    const/4 v14, -0x1

    .line 450
    .local v14, "breakIndex":I
    const/16 v32, 0x0

    .line 452
    .local v32, "index":I
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v21

    .line 453
    .local v21, "devR":Lcom/cerience/reader/render/XYRect;
    const/16 v24, 0x0

    .line 454
    .local v24, "elementPad":F
    const/16 v25, 0x0

    .line 455
    .local v25, "elementWidth":F
    if-eqz v18, :cond_5

    .line 456
    move-object/from16 v0, v21

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v3, v3

    sub-float/2addr v3, v12

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfField;->getMaxLength()I

    move-result v4

    int-to-float v4, v4

    div-float v25, v3, v4

    .line 457
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v12, v3

    add-float v20, v20, v3

    .line 461
    :cond_5
    :goto_5
    move/from16 v0, v32

    move/from16 v1, v33

    if-lt v0, v1, :cond_d

    .line 545
    move/from16 v0, v40

    move/from16 v1, v33

    if-ge v0, v1, :cond_7

    .line 547
    move/from16 v0, v36

    if-le v13, v0, :cond_6

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->allowAnnotResize:Z

    if-eqz v3, :cond_6

    .line 549
    move-object/from16 v0, p0

    move/from16 v1, v36

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->resizeAnnot(II)I

    move-result v36

    .line 550
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v41

    .line 551
    move-object/from16 v0, v41

    invoke-virtual {v10, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 553
    :cond_6
    add-int/lit8 v14, v33, -0x1

    .line 554
    move/from16 v31, v40

    .local v31, "i":I
    :goto_6
    move/from16 v0, v31

    if-le v0, v14, :cond_1d

    .line 565
    const/high16 v3, 0x3f800000    # 1.0f

    add-float v3, v3, v20

    float-to-int v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    iget v4, v4, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v4, v6

    float-to-int v4, v4

    add-int/2addr v4, v5

    invoke-virtual {v10, v3, v4}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 566
    move-object/from16 v0, v45

    invoke-virtual {v0, v10}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 567
    move-object/from16 v0, p0

    move-object/from16 v1, v46

    move/from16 v2, v20

    invoke-virtual {v0, v10, v1, v2}, Lcom/cerience/reader/cpdf/TextRenderer;->adjustHorzAlignment(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/XYRect;F)V

    .line 570
    .end local v31    # "i":I
    :cond_7
    int-to-float v3, v13

    move-object/from16 v0, p0

    move-object/from16 v1, v45

    move-object/from16 v2, v46

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/TextRenderer;->adjustVertAlignment(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;F)V

    .line 573
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->autoFontSizing:Z

    if-eqz v3, :cond_2

    .line 575
    iget-object v0, v10, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v43, v0

    .line 576
    .local v43, "textObjR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v43

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v43

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v4, v4, -0x1

    add-int v26, v3, v4

    .line 577
    .local v26, "endX":I
    move/from16 v0, v26

    move/from16 v1, v35

    if-le v0, v1, :cond_20

    .line 578
    invoke-virtual/range {v45 .. v45}, Ljava/util/Vector;->removeAllElements()V

    .line 579
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontName()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v43

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6}, Lcom/cerience/reader/cpdf/TextRenderer;->calcAutoFontSize(II)F

    move-result v4

    move-object/from16 v0, p0

    move/from16 v1, v42

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    .line 580
    const/16 v23, 0x0

    .line 581
    goto/16 :goto_2

    .line 385
    .end local v5    # "topY":I
    .end local v7    # "fontHeight":I
    .end local v10    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v11    # "baseline":I
    .end local v12    # "borderWidth":F
    .end local v13    # "bottomY":I
    .end local v14    # "breakIndex":I
    .end local v18    # "comb":Z
    .end local v20    # "curX":F
    .end local v21    # "devR":Lcom/cerience/reader/render/XYRect;
    .end local v23    # "done":Z
    .end local v24    # "elementPad":F
    .end local v25    # "elementWidth":F
    .end local v26    # "endX":I
    .end local v30    # "glyphWidths":[F
    .end local v32    # "index":I
    .end local v34    # "lineSpacing":I
    .end local v35    # "maxX":I
    .end local v36    # "maxY":I
    .end local v37    # "missingCharWidth":F
    .end local v38    # "multiLineText":Z
    .end local v40    # "startIndex":I
    .end local v41    # "textClipR":Lcom/cerience/reader/render/XYRect;
    .end local v42    # "textColor":I
    .end local v43    # "textObjR":Lcom/cerience/reader/render/XYRect;
    .end local v44    # "textObjRect":Lcom/cerience/reader/render/XYRect;
    .end local v46    # "textRect":Lcom/cerience/reader/render/XYRect;
    :cond_8
    const/16 v38, 0x1

    goto/16 :goto_0

    .line 388
    .restart local v18    # "comb":Z
    .restart local v38    # "multiLineText":Z
    .restart local v42    # "textColor":I
    :cond_9
    const/4 v12, 0x0

    goto/16 :goto_1

    .line 405
    .restart local v7    # "fontHeight":I
    .restart local v12    # "borderWidth":F
    .restart local v23    # "done":Z
    .restart local v30    # "glyphWidths":[F
    .restart local v34    # "lineSpacing":I
    .restart local v37    # "missingCharWidth":F
    .restart local v46    # "textRect":Lcom/cerience/reader/render/XYRect;
    :cond_a
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v4, v7

    div-int/lit8 v4, v4, 0x2

    add-int v5, v3, v4

    .restart local v5    # "topY":I
    goto/16 :goto_3

    .line 416
    .restart local v11    # "baseline":I
    .restart local v13    # "bottomY":I
    .restart local v35    # "maxX":I
    .restart local v36    # "maxY":I
    :cond_b
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->autoFontSizing:Z

    if-nez v3, :cond_3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    .line 417
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFormatType()I

    move-result v27

    .line 418
    .local v27, "formatType":I
    if-nez v27, :cond_3

    .line 423
    move/from16 v0, v36

    invoke-static {v0, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfFont;->getAscent()I

    move-result v6

    add-int/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v11

    .line 426
    goto/16 :goto_4

    .end local v27    # "formatType":I
    :cond_c
    if-le v11, v13, :cond_3

    .line 427
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_3

    .line 431
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfFont;->getAscent()I

    move-result v4

    add-int/2addr v3, v4

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    goto/16 :goto_4

    .line 462
    .restart local v10    # "textObj":Lcom/cerience/reader/render/TextObj;
    .restart local v14    # "breakIndex":I
    .restart local v20    # "curX":F
    .restart local v21    # "devR":Lcom/cerience/reader/render/XYRect;
    .restart local v24    # "elementPad":F
    .restart local v25    # "elementWidth":F
    .restart local v32    # "index":I
    .restart local v40    # "startIndex":I
    .restart local v41    # "textClipR":Lcom/cerience/reader/render/XYRect;
    .restart local v44    # "textObjRect":Lcom/cerience/reader/render/XYRect;
    :cond_d
    const/16 v39, 0x0

    .line 463
    .local v39, "newLine":Z
    move-object/from16 v0, v22

    move/from16 v1, v32

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v15

    .line 464
    .local v15, "ch":C
    aget v16, v30, v32

    .line 465
    .local v16, "charWidth":F
    const/4 v3, 0x0

    cmpl-float v3, v16, v3

    if-nez v3, :cond_f

    .line 466
    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v3, v37, v3

    if-nez v3, :cond_e

    .line 467
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v0, v30

    invoke-virtual {v3, v0}, Lcom/cerience/reader/cpdf/PdfFont;->getMissingCharWidth([F)F

    move-result v37

    .line 468
    :cond_e
    move/from16 v16, v37

    .line 470
    :cond_f
    if-eqz v18, :cond_10

    .line 471
    sub-float v3, v25, v16

    const/high16 v4, 0x40000000    # 2.0f

    div-float v24, v3, v4

    .line 472
    add-float v20, v20, v24

    .line 474
    :cond_10
    aput-char v15, v47, v32

    .line 475
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v3, v15}, Lcom/cerience/reader/cpdf/PdfFont;->mapToCharCode(C)C

    move-result v3

    aput-char v3, v29, v32

    .line 476
    const/high16 v3, 0x3f000000    # 0.5f

    add-float v3, v3, v20

    float-to-int v3, v3

    aput v3, v17, v32

    .line 478
    const/16 v3, 0xa

    if-ne v15, v3, :cond_18

    .line 479
    move/from16 v14, v32

    .line 480
    const/16 v39, 0x1

    .line 484
    :cond_11
    :goto_7
    add-float v3, v20, v16

    move/from16 v0, v35

    int-to-float v4, v0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_12

    .line 485
    const/16 v39, 0x1

    .line 487
    :cond_12
    if-nez v38, :cond_13

    .line 488
    const/16 v39, 0x0

    .line 492
    :cond_13
    if-eqz v39, :cond_1c

    if-gtz v32, :cond_14

    const/16 v3, 0xa

    if-ne v15, v3, :cond_1c

    .line 494
    :cond_14
    const/4 v3, -0x1

    if-ne v14, v3, :cond_15

    add-int/lit8 v3, v32, -0x1

    move/from16 v0, v40

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 495
    :cond_15
    move/from16 v31, v40

    .restart local v31    # "i":I
    :goto_8
    move/from16 v0, v31

    if-le v0, v14, :cond_19

    .line 508
    const/high16 v3, 0x3f800000    # 1.0f

    add-float v3, v3, v20

    float-to-int v3, v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    iget v4, v4, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v4, v6

    float-to-int v4, v4

    add-int/2addr v4, v5

    invoke-virtual {v10, v3, v4}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 509
    move-object/from16 v0, v45

    invoke-virtual {v0, v10}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 510
    move-object/from16 v0, p0

    move-object/from16 v1, v46

    move/from16 v2, v20

    invoke-virtual {v0, v10, v1, v2}, Lcom/cerience/reader/cpdf/TextRenderer;->adjustHorzAlignment(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/XYRect;F)V

    .line 512
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v0, v3

    move/from16 v20, v0

    .line 513
    add-int v11, v11, v34

    .line 514
    add-int v5, v5, v34

    .line 515
    add-int v13, v13, v34

    .line 517
    move/from16 v0, v36

    if-le v13, v0, :cond_16

    .line 518
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->allowAnnotResize:Z

    if-eqz v3, :cond_16

    .line 520
    move-object/from16 v0, p0

    move/from16 v1, v36

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->resizeAnnot(II)I

    move-result v36

    .line 521
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v41

    .line 525
    :cond_16
    new-instance v44, Lcom/cerience/reader/render/XYRect;

    .end local v44    # "textObjRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v46

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfFont;->getFontHeight()I

    move-result v6

    move-object/from16 v0, v44

    invoke-direct {v0, v3, v5, v4, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 526
    .restart local v44    # "textObjRect":Lcom/cerience/reader/render/XYRect;
    new-instance v10, Lcom/cerience/reader/render/TextObj;

    .end local v10    # "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v3

    move-object/from16 v0, v44

    invoke-direct {v10, v0, v3}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V

    .line 527
    .restart local v10    # "textObj":Lcom/cerience/reader/render/TextObj;
    move/from16 v0, v42

    iput v0, v10, Lcom/cerience/reader/render/TextObj;->color:I

    .line 528
    move-object/from16 v0, v41

    invoke-virtual {v10, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 529
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getOpacity()I

    move-result v3

    const/16 v4, 0x64

    if-eq v3, v4, :cond_17

    .line 530
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getOpacity()I

    move-result v3

    int-to-double v3, v3

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v8

    invoke-virtual {v10, v3, v4}, Lcom/cerience/reader/render/TextObj;->setFillOpacity(D)V

    .line 531
    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Lcom/cerience/reader/render/TextObj;->setBlendMode(I)V

    .line 533
    :cond_17
    add-int/lit8 v40, v14, 0x1

    .line 534
    const/4 v14, -0x1

    .line 536
    move/from16 v32, v40

    .line 537
    goto/16 :goto_5

    .line 481
    .end local v31    # "i":I
    :cond_18
    const/16 v3, 0x20

    if-ne v15, v3, :cond_11

    .line 482
    move/from16 v14, v32

    goto/16 :goto_7

    .line 499
    .restart local v31    # "i":I
    :cond_19
    aget-char v3, v47, v31

    const/16 v4, 0xa

    if-ne v3, v4, :cond_1a

    .line 500
    const/16 v3, 0x20

    const/16 v4, 0x20

    aget v6, v17, v31

    invoke-virtual {v10, v3, v4, v6, v11}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 501
    aget v4, v17, v31

    const/4 v6, 0x0

    aget-char v8, v47, v31

    aget-char v9, v29, v31

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v10}, Lcom/cerience/reader/cpdf/TextRenderer;->addChar(IIIICCLcom/cerience/reader/render/TextObj;)V

    .line 495
    :goto_9
    add-int/lit8 v31, v31, 0x1

    goto/16 :goto_8

    .line 503
    :cond_1a
    aget-char v3, v47, v31

    aget-char v4, v29, v31

    aget v6, v17, v31

    invoke-virtual {v10, v3, v4, v6, v11}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 504
    aget v3, v30, v31

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_1b

    move/from16 v19, v37

    .line 505
    .local v19, "curCharWidth":F
    :goto_a
    aget v4, v17, v31

    const/high16 v3, 0x3f000000    # 0.5f

    add-float v3, v3, v19

    float-to-int v6, v3

    aget-char v8, v47, v31

    aget-char v9, v29, v31

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v10}, Lcom/cerience/reader/cpdf/TextRenderer;->addChar(IIIICCLcom/cerience/reader/render/TextObj;)V

    goto :goto_9

    .line 504
    .end local v19    # "curCharWidth":F
    :cond_1b
    aget v19, v30, v31

    goto :goto_a

    .line 538
    .end local v31    # "i":I
    :cond_1c
    add-float v20, v20, v16

    .line 539
    add-int/lit8 v32, v32, 0x1

    .line 540
    if-eqz v18, :cond_5

    move/from16 v0, v32

    move/from16 v1, v33

    if-ge v0, v1, :cond_5

    .line 541
    add-float v20, v20, v24

    goto/16 :goto_5

    .line 556
    .end local v15    # "ch":C
    .end local v16    # "charWidth":F
    .end local v39    # "newLine":Z
    .restart local v31    # "i":I
    :cond_1d
    aget-char v3, v47, v31

    const/16 v4, 0xa

    if-ne v3, v4, :cond_1e

    .line 557
    const/16 v3, 0x20

    const/16 v4, 0x20

    aget v6, v17, v31

    invoke-virtual {v10, v3, v4, v6, v11}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 558
    aget v4, v17, v31

    const/4 v6, 0x0

    aget-char v8, v47, v31

    aget-char v9, v29, v31

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v10}, Lcom/cerience/reader/cpdf/TextRenderer;->addChar(IIIICCLcom/cerience/reader/render/TextObj;)V

    .line 554
    :goto_b
    add-int/lit8 v31, v31, 0x1

    goto/16 :goto_6

    .line 560
    :cond_1e
    aget-char v3, v47, v31

    aget-char v4, v29, v31

    aget v6, v17, v31

    invoke-virtual {v10, v3, v4, v6, v11}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 561
    aget v3, v30, v31

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-nez v3, :cond_1f

    move/from16 v19, v37

    .line 562
    .restart local v19    # "curCharWidth":F
    :goto_c
    aget v4, v17, v31

    const/high16 v3, 0x3f000000    # 0.5f

    add-float v3, v3, v19

    float-to-int v6, v3

    aget-char v8, v47, v31

    aget-char v9, v29, v31

    move-object/from16 v3, p0

    invoke-direct/range {v3 .. v10}, Lcom/cerience/reader/cpdf/TextRenderer;->addChar(IIIICCLcom/cerience/reader/render/TextObj;)V

    goto :goto_b

    .line 561
    .end local v19    # "curCharWidth":F
    :cond_1f
    aget v19, v30, v31

    goto :goto_c

    .line 581
    .end local v31    # "i":I
    .restart local v26    # "endX":I
    .restart local v43    # "textObjR":Lcom/cerience/reader/render/XYRect;
    :cond_20
    move/from16 v0, v36

    if-le v13, v0, :cond_2

    .line 583
    invoke-virtual/range {v45 .. v45}, Ljava/util/Vector;->removeAllElements()V

    .line 584
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontName()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move-object/from16 v0, v46

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v8, v13, v36

    add-int/2addr v6, v8

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v6}, Lcom/cerience/reader/cpdf/TextRenderer;->calcAutoFontSize(II)F

    move-result v4

    move-object/from16 v0, p0

    move/from16 v1, v42

    invoke-virtual {v0, v3, v4, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->createFont(Ljava/lang/String;FI)Lcom/cerience/reader/cpdf/PdfFont;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    .line 585
    const/16 v23, 0x0

    goto/16 :goto_2
.end method

.method public renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 8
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
    .line 303
    invoke-super {p0, p1, p2, p3}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v4

    .line 304
    .local v4, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iget-object v6, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getForeColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v0

    .line 305
    .local v0, "borderColor":Lcom/cerience/reader/cpdf/PdfColor;
    iget-object v6, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfField;->isCombField()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 306
    iget-object v6, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v1

    .line 307
    .local v1, "borderStyle":I
    const/4 v6, 0x1

    if-eq v1, v6, :cond_0

    const/4 v6, 0x2

    if-eq v1, v6, :cond_0

    if-nez v1, :cond_1

    .line 308
    :cond_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, p0, Lcom/cerience/reader/cpdf/TextRenderer;->combSegments:Ljava/util/List;

    .line 309
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/cpdf/TextRenderer;->renderCombObjs(Lcom/cerience/reader/render/XYRect;I)Ljava/util/Vector;

    move-result-object v2

    .line 310
    .local v2, "combObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_3

    .line 315
    .end local v1    # "borderStyle":I
    .end local v2    # "combObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/cpdf/TextRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDisplayText()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 316
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->renderTextObjs()Ljava/util/Vector;

    move-result-object v5

    .line 318
    .local v5, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    invoke-virtual {v5}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_4

    .line 322
    .end local v5    # "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    :cond_2
    return-object v4

    .line 310
    .restart local v1    # "borderStyle":I
    .restart local v2    # "combObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/RenderObj;

    .line 311
    .local v3, "obj":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v4, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 318
    .end local v1    # "borderStyle":I
    .end local v2    # "combObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v3    # "obj":Lcom/cerience/reader/render/RenderObj;
    .restart local v5    # "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    :cond_4
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/TextObj;

    .line 319
    .local v3, "obj":Lcom/cerience/reader/render/TextObj;
    invoke-virtual {v4, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public renderToStream(Lcom/cerience/reader/render/XYRect;)[B
    .locals 4
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 327
    const/4 v2, 0x0

    .line 329
    .local v2, "result":[B
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 330
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 331
    .local v1, "dos":Ljava/io/DataOutputStream;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/cpdf/TextRenderer;->renderAppearanceStream(Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;

    .line 332
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 333
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 334
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 336
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "dos":Ljava/io/DataOutputStream;
    :goto_0
    return-object v2

    .line 335
    :catch_0
    move-exception v3

    goto :goto_0
.end method

.method setAllowGrow(Z)V
    .locals 0
    .param p1, "allowAnnotResize"    # Z

    .prologue
    .line 143
    iput-boolean p1, p0, Lcom/cerience/reader/cpdf/TextRenderer;->allowAnnotResize:Z

    .line 144
    return-void
.end method

.method public translateCharObjs(II)V
    .locals 4
    .param p1, "dx"    # I
    .param p2, "dy"    # I

    .prologue
    .line 279
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v0

    .line 280
    .local v0, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 287
    return-void

    .line 280
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 281
    .local v1, "charObj":Lcom/cerience/reader/blocker/CharObj;
    iget v3, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    add-int/2addr v3, p1

    iput v3, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    .line 282
    iget v3, v1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    add-int/2addr v3, p2

    iput v3, v1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    .line 283
    iget v3, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    add-int/2addr v3, p1

    iput v3, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    .line 284
    iget v3, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    add-int/2addr v3, p2

    iput v3, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    .line 285
    iget v3, v1, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    add-int/2addr v3, p2

    iput v3, v1, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    goto :goto_0
.end method

.method protected translateCharObjs(IIII)V
    .locals 5
    .param p1, "start"    # I
    .param p2, "count"    # I
    .param p3, "dx"    # I
    .param p4, "dy"    # I

    .prologue
    .line 290
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v0

    .line 291
    .local v0, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    add-int v2, p1, p2

    .line 292
    .local v2, "end":I
    move v3, p1

    .local v3, "i":I
    :goto_0
    if-lt v3, v2, :cond_0

    .line 300
    return-void

    .line 293
    :cond_0
    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 294
    .local v1, "charObj":Lcom/cerience/reader/blocker/CharObj;
    iget v4, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    add-int/2addr v4, p3

    iput v4, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    .line 295
    iget v4, v1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    add-int/2addr v4, p4

    iput v4, v1, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    .line 296
    iget v4, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    add-int/2addr v4, p3

    iput v4, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    .line 297
    iget v4, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    add-int/2addr v4, p4

    iput v4, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    .line 298
    iget v4, v1, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    add-int/2addr v4, p4

    iput v4, v1, Lcom/cerience/reader/blocker/CharObj;->baseline:I

    .line 292
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method
