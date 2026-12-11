.class Lcom/cerience/reader/cpdf/ChoiceRenderer;
.super Lcom/cerience/reader/cpdf/TextRenderer;
.source "WidgetRenderer.java"


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 1
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 456
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 457
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->align:I

    .line 458
    return-void
.end method

.method private appendHighlightStream(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Ljava/io/DataOutputStream;)V
    .locals 10
    .param p1, "curTextObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "prevTextObj"    # Lcom/cerience/reader/render/TextObj;
    .param p3, "nextTextObj"    # Lcom/cerience/reader/render/TextObj;
    .param p4, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 640
    iget-object v7, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v7, v7, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v2

    .line 641
    .local v2, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 644
    .local v1, "fieldR":Lcom/cerience/reader/render/XYRect;
    iget-object v7, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v8, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v0, v7, v8

    .line 645
    .local v0, "bottom":I
    if-eqz p3, :cond_0

    .line 646
    iget-object v7, p3, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v7, v0

    div-int/lit8 v0, v7, 0x2

    .line 647
    :cond_0
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v8, v8, -0x1

    add-int/2addr v7, v8

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 648
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v8, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidth()I

    move-result v8

    sub-int/2addr v7, v8

    .line 649
    iget-object v8, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v8

    .line 648
    invoke-virtual {v2, v7, v0, v8}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v4

    .line 651
    .local v4, "userPt1":Lcom/cerience/reader/render/XYPoint;
    iget-object v7, p1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getLineSpacing()I

    move-result v8

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getFontHeight()I

    move-result v9

    sub-int/2addr v8, v9

    sub-int v3, v7, v8

    .line 652
    .local v3, "top":I
    if-eqz p2, :cond_1

    .line 653
    iget-object v7, p2, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v8, p2, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v8, v8, -0x1

    add-int/2addr v7, v8

    add-int/2addr v7, v3

    div-int/lit8 v3, v7, 0x2

    .line 654
    :cond_1
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 655
    iget v7, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v8, v8, -0x1

    add-int/2addr v7, v8

    iget-object v8, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidth()I

    move-result v8

    add-int/2addr v7, v8

    .line 656
    iget-object v8, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v8

    .line 655
    invoke-virtual {v2, v7, v3, v8}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v5

    .line 658
    .local v5, "userPt2":Lcom/cerience/reader/render/XYPoint;
    iget-object v7, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 659
    .local v6, "userRect":Lcom/cerience/reader/render/XYRect;
    iget-object v7, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget v7, v7, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    const/16 v8, 0x5a

    if-ne v7, v8, :cond_2

    .line 660
    iget v7, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v7, v8

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 661
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 662
    iget v7, v6, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    iget v8, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v7, v8

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 663
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 664
    iget v7, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 665
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 666
    iget v7, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v8, v5, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 684
    :goto_0
    const-string v7, " re\n"

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 685
    const-string v7, "f\n"

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 686
    return-void

    .line 667
    :cond_2
    iget-object v7, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget v7, v7, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    const/16 v8, -0x5a

    if-eq v7, v8, :cond_3

    iget-object v7, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget v7, v7, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    const/16 v8, 0x10e

    if-ne v7, v8, :cond_4

    .line 668
    :cond_3
    iget v7, v6, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    iget v8, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 669
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 670
    iget v7, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v7, v8

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 671
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 672
    iget v7, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 673
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 674
    iget v7, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v8, v5, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_0

    .line 676
    :cond_4
    iget v7, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v7, v8

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 677
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 678
    iget v7, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v7, v8

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 679
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 680
    iget v7, v5, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v8, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 681
    const/16 v7, 0x20

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->write(I)V

    .line 682
    iget v7, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v8, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v7, v8

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x4

    const/16 v9, 0x64

    invoke-static {v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToNumberString(III)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p4, v7}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method private isSelectedItem(Lcom/cerience/reader/render/TextObj;[Ljava/lang/String;)Z
    .locals 6
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "selected"    # [Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 711
    new-instance v0, Ljava/lang/String;

    iget-object v3, p1, Lcom/cerience/reader/render/TextObj;->text:[C

    invoke-direct {v0, v3}, Ljava/lang/String;-><init>([C)V

    .line 712
    .local v0, "item":Ljava/lang/String;
    array-length v4, p2

    move v3, v2

    :goto_0
    if-lt v3, v4, :cond_0

    .line 718
    :goto_1
    return v2

    .line 712
    :cond_0
    aget-object v1, p2, v3

    .line 714
    .local v1, "value":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 715
    const/4 v2, 0x1

    goto :goto_1

    .line 712
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method private renderHighlightObjects(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;)Lcom/cerience/reader/render/PathObj;
    .locals 17
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "prevTextObj"    # Lcom/cerience/reader/render/TextObj;
    .param p3, "nextTextObj"    # Lcom/cerience/reader/render/TextObj;

    .prologue
    .line 722
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v11

    .line 723
    .local v11, "fieldR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p1

    iget-object v12, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    .line 724
    .local v12, "userBBox":Lcom/cerience/reader/render/XYRect;
    iget v3, v11, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidth()I

    move-result v4

    sub-int v13, v3, v4

    .line 725
    .local v13, "x1":I
    iget v3, v11, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, v11, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidth()I

    move-result v4

    add-int v14, v3, v4

    .line 728
    .local v14, "x2":I
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getLineSpacing()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getFontHeight()I

    move-result v7

    sub-int/2addr v4, v7

    sub-int v15, v3, v4

    .line 729
    .local v15, "y1":I
    if-eqz p2, :cond_0

    .line 730
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p2

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p2

    iget-object v7, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v7, v7, -0x1

    add-int/2addr v4, v7

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1

    div-int/lit8 v15, v3, 0x2

    .line 731
    :cond_0
    iget v3, v11, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-static {v15, v3}, Ljava/lang/Math;->max(II)I

    move-result v15

    .line 732
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v12, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v16, v3, v4

    .line 733
    .local v16, "y2":I
    if-eqz p3, :cond_1

    .line 734
    move-object/from16 v0, p3

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    add-int v3, v3, v16

    add-int/lit8 v3, v3, 0x1

    div-int/lit8 v16, v3, 0x2

    .line 735
    :cond_1
    iget v3, v11, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v11, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v4, v4, -0x1

    add-int/2addr v3, v4

    move/from16 v0, v16

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 737
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 738
    .local v5, "path":Landroid/graphics/Path;
    int-to-float v3, v13

    int-to-float v4, v15

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 739
    int-to-float v3, v13

    move/from16 v0, v16

    int-to-float v4, v0

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 740
    int-to-float v3, v14

    move/from16 v0, v16

    int-to-float v4, v0

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 741
    int-to-float v3, v14

    int-to-float v4, v15

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 742
    int-to-float v3, v13

    int-to-float v4, v15

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 743
    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 745
    const/4 v6, 0x1

    .line 746
    .local v6, "pathType":I
    int-to-float v3, v13

    int-to-float v4, v15

    int-to-float v7, v14

    move/from16 v0, v16

    int-to-float v8, v0

    const/4 v9, 0x0

    invoke-static {v3, v4, v7, v8, v9}, Lcom/cerience/reader/cpdf/PdfUtils;->createClipBox(FFFFF)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 747
    .local v2, "clipBox":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    const v3, -0xcc6601

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 748
    .local v1, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getOpacity()I

    move-result v3

    const/16 v4, 0x64

    if-eq v3, v4, :cond_2

    .line 749
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getOpacity()I

    move-result v3

    int-to-double v3, v3

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    div-double/2addr v3, v7

    invoke-virtual {v1, v3, v4}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 750
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 752
    :cond_2
    return-object v1
.end method


# virtual methods
.method public getCharObjRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 1
    .param p1, "pos"    # I

    .prologue
    .line 462
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method protected getHorzTextPad()I
    .locals 2

    .prologue
    .line 584
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 585
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 586
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_0
.end method

.method protected getLeading()F
    .locals 1

    .prologue
    .line 578
    const v0, 0x3f93f7cf    # 1.156f

    return v0
.end method

.method public getLineSpacing()I
    .locals 2

    .prologue
    .line 572
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getLeading()F

    move-result v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method protected getVertTextPad()I
    .locals 2

    .prologue
    .line 591
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyle()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 592
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidthF()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 593
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevBorderWidth()I

    move-result v0

    goto :goto_0
.end method

.method protected renderHighlightsStream(Ljava/io/DataOutputStream;)V
    .locals 13
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 598
    iget-object v10, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v10

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfField;->hasDropDown()Z

    move-result v10

    if-nez v10, :cond_2

    .line 600
    iget-object v10, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v10

    invoke-static {v10}, Lcom/cerience/reader/cpdf/PdfUtils;->getFieldValues(Lcom/cerience/reader/cpdf/PdfField;)[Ljava/lang/String;

    move-result-object v8

    .line 601
    .local v8, "selected":[Ljava/lang/String;
    if-eqz v8, :cond_2

    .line 602
    iget-object v10, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v7

    .line 603
    .local v7, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/4 v3, 0x1

    .line 604
    .local v3, "initFillColor":Z
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 605
    .local v2, "fieldR":Lcom/cerience/reader/render/XYRect;
    iget v9, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 606
    .local v9, "top":I
    iget v10, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v11, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v11, v11, -0x1

    add-int v0, v10, v11

    .line 607
    .local v0, "bottom":I
    const/4 v1, 0x0

    .line 608
    .local v1, "curTextObj":Lcom/cerience/reader/render/TextObj;
    const/4 v6, 0x0

    .line 609
    .local v6, "prevTextObj":Lcom/cerience/reader/render/TextObj;
    invoke-virtual {v7}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_3

    .line 628
    if-eqz v1, :cond_2

    invoke-direct {p0, v1, v8}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->isSelectedItem(Lcom/cerience/reader/render/TextObj;[Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 629
    iget-object v10, v1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v10, v10, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v10, v0, :cond_2

    iget-object v10, v1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v10, v10, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v11, v1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v10, v11

    if-le v10, v9, :cond_2

    .line 630
    if-eqz v3, :cond_1

    .line 631
    const-string v10, "0.2 0.6 1 rg\n"

    invoke-virtual {p1, v10}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 632
    :cond_1
    const/4 v10, 0x0

    invoke-direct {p0, v1, v6, v10, p1}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->appendHighlightStream(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Ljava/io/DataOutputStream;)V

    .line 637
    .end local v0    # "bottom":I
    .end local v1    # "curTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v2    # "fieldR":Lcom/cerience/reader/render/XYRect;
    .end local v3    # "initFillColor":Z
    .end local v6    # "prevTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v7    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v8    # "selected":[Ljava/lang/String;
    .end local v9    # "top":I
    :cond_2
    return-void

    .line 609
    .restart local v0    # "bottom":I
    .restart local v1    # "curTextObj":Lcom/cerience/reader/render/TextObj;
    .restart local v2    # "fieldR":Lcom/cerience/reader/render/XYRect;
    .restart local v3    # "initFillColor":Z
    .restart local v6    # "prevTextObj":Lcom/cerience/reader/render/TextObj;
    .restart local v7    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v8    # "selected":[Ljava/lang/String;
    .restart local v9    # "top":I
    :cond_3
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/render/RenderObj;

    .line 610
    .local v5, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v11, v5, Lcom/cerience/reader/render/TextObj;

    if-eqz v11, :cond_0

    move-object v4, v5

    .line 611
    check-cast v4, Lcom/cerience/reader/render/TextObj;

    .line 612
    .local v4, "nextTextObj":Lcom/cerience/reader/render/TextObj;
    if-eqz v1, :cond_5

    .line 613
    iget-object v11, v1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v11, v0, :cond_5

    iget-object v11, v1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v12, v1, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v12, v12, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v11, v12

    if-le v11, v9, :cond_5

    .line 614
    invoke-direct {p0, v1, v8}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->isSelectedItem(Lcom/cerience/reader/render/TextObj;[Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 615
    if-eqz v3, :cond_4

    .line 616
    const-string v11, "0.2 0.6 1 rg\n"

    invoke-virtual {p1, v11}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 617
    const/4 v3, 0x0

    .line 619
    :cond_4
    invoke-direct {p0, v1, v6, v4, p1}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->appendHighlightStream(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Ljava/io/DataOutputStream;)V

    .line 623
    :cond_5
    move-object v6, v1

    .line 624
    move-object v1, v4

    .line 625
    goto :goto_0
.end method

.method protected renderTextColor(Lcom/cerience/reader/render/TextObj;ILjava/io/DataOutputStream;)I
    .locals 4
    .param p1, "textObj"    # Lcom/cerience/reader/render/TextObj;
    .param p2, "curTextColor"    # I
    .param p3, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 690
    iget-object v2, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->hasDropDown()Z

    move-result v2

    if-nez v2, :cond_0

    .line 692
    iget-object v2, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/cpdf/PdfUtils;->getFieldValues(Lcom/cerience/reader/cpdf/PdfField;)[Ljava/lang/String;

    move-result-object v0

    .line 693
    .local v0, "selected":[Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 694
    iget-object v2, p0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v1

    .line 695
    .local v1, "textColor":I
    invoke-direct {p0, p1, v0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->isSelectedItem(Lcom/cerience/reader/render/TextObj;[Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 696
    const/4 v2, -0x1

    if-eq p2, v2, :cond_0

    .line 697
    const-string v2, "1 g\n"

    invoke-virtual {p3, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 698
    const/4 p2, -0x1

    .line 707
    .end local v0    # "selected":[Ljava/lang/String;
    .end local v1    # "textColor":I
    :cond_0
    :goto_0
    return p2

    .line 700
    .restart local v0    # "selected":[Ljava/lang/String;
    .restart local v1    # "textColor":I
    :cond_1
    if-eq p2, v1, :cond_0

    .line 701
    new-instance v2, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v2, v1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 702
    const/16 v2, 0xa

    invoke-virtual {p3, v2}, Ljava/io/DataOutputStream;->write(I)V

    .line 703
    move p2, v1

    goto :goto_0
.end method

.method public renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 26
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
    .line 467
    invoke-super/range {p0 .. p3}, Lcom/cerience/reader/cpdf/TextRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v13

    .line 470
    .local v13, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfField;->hasDropDown()Z

    move-result v23

    if-nez v23, :cond_1

    .line 472
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v23, v0

    invoke-virtual/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v23

    invoke-static/range {v23 .. v23}, Lcom/cerience/reader/cpdf/PdfUtils;->getFieldValues(Lcom/cerience/reader/cpdf/PdfField;)[Ljava/lang/String;

    move-result-object v14

    .line 473
    .local v14, "selected":[Ljava/lang/String;
    if-eqz v14, :cond_1

    .line 475
    const/16 v22, 0x0

    .line 476
    .local v22, "yMin":I
    const/16 v21, 0x0

    .line 477
    .local v21, "yMax":I
    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v23

    move/from16 v0, v23

    new-array v0, v0, [I

    move-object/from16 v17, v0

    .line 478
    .local v17, "textYs":[I
    const/4 v6, 0x0

    .local v6, "i":I
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_0
    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v23

    move/from16 v0, v23

    if-lt v6, v0, :cond_2

    .line 495
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v16

    .line 496
    .local v16, "textR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v2, v23, v24

    .line 498
    .local v2, "bottom":I
    const/4 v5, 0x0

    .line 499
    .local v5, "dy":I
    move/from16 v0, v21

    if-le v0, v2, :cond_0

    .line 501
    sub-int v23, v21, v22

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_7

    .line 502
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    sub-int v5, v23, v22

    .line 514
    :cond_0
    :goto_1
    const/4 v4, 0x0

    .line 515
    .local v4, "curTextObj":Lcom/cerience/reader/render/TextObj;
    const/4 v12, 0x0

    .line 516
    .local v12, "prevTextObj":Lcom/cerience/reader/render/TextObj;
    const/4 v3, 0x0

    .line 517
    .local v3, "curIndex":I
    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v23

    move/from16 v0, v23

    if-lt v6, v0, :cond_9

    .line 551
    if-eqz v4, :cond_1

    .line 552
    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-ge v0, v2, :cond_1

    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v23, v23, v24

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_1

    .line 553
    new-instance v7, Ljava/lang/String;

    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->text:[C

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    invoke-direct {v7, v0}, Ljava/lang/String;-><init>([C)V

    .line 554
    .local v7, "item":Ljava/lang/String;
    array-length v0, v14

    move/from16 v24, v0

    const/16 v23, 0x0

    :goto_3
    move/from16 v0, v23

    move/from16 v1, v24

    if-lt v0, v1, :cond_10

    .line 567
    .end local v2    # "bottom":I
    .end local v3    # "curIndex":I
    .end local v4    # "curTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v5    # "dy":I
    .end local v6    # "i":I
    .end local v7    # "item":Ljava/lang/String;
    .end local v8    # "j":I
    .end local v12    # "prevTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v14    # "selected":[Ljava/lang/String;
    .end local v16    # "textR":Lcom/cerience/reader/render/XYRect;
    .end local v17    # "textYs":[I
    .end local v21    # "yMax":I
    .end local v22    # "yMin":I
    :cond_1
    :goto_4
    return-object v13

    .line 479
    .restart local v6    # "i":I
    .restart local v8    # "j":I
    .restart local v14    # "selected":[Ljava/lang/String;
    .restart local v17    # "textYs":[I
    .restart local v21    # "yMax":I
    .restart local v22    # "yMin":I
    :cond_2
    invoke-virtual {v13, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/render/RenderObj;

    .line 480
    .local v10, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v10, Lcom/cerience/reader/render/TextObj;

    move/from16 v23, v0

    if-eqz v23, :cond_3

    move-object v15, v10

    .line 481
    check-cast v15, Lcom/cerience/reader/render/TextObj;

    .line 482
    .local v15, "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    aput v23, v17, v6

    .line 483
    new-instance v7, Ljava/lang/String;

    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->text:[C

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    invoke-direct {v7, v0}, Ljava/lang/String;-><init>([C)V

    .line 484
    .restart local v7    # "item":Ljava/lang/String;
    array-length v0, v14

    move/from16 v24, v0

    const/16 v23, 0x0

    :goto_5
    move/from16 v0, v23

    move/from16 v1, v24

    if-lt v0, v1, :cond_4

    .line 478
    .end local v7    # "item":Ljava/lang/String;
    .end local v15    # "textObj":Lcom/cerience/reader/render/TextObj;
    :cond_3
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 484
    .restart local v7    # "item":Ljava/lang/String;
    .restart local v15    # "textObj":Lcom/cerience/reader/render/TextObj;
    :cond_4
    aget-object v18, v14, v23

    .line 486
    .local v18, "value":Ljava/lang/String;
    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v25

    if-eqz v25, :cond_6

    .line 487
    if-nez v22, :cond_5

    .line 488
    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v22, v0

    .line 489
    :cond_5
    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v21, v23, v24

    .line 490
    goto :goto_6

    .line 484
    :cond_6
    add-int/lit8 v23, v23, 0x1

    goto :goto_5

    .line 505
    .end local v7    # "item":Ljava/lang/String;
    .end local v10    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v15    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v18    # "value":Ljava/lang/String;
    .restart local v2    # "bottom":I
    .restart local v5    # "dy":I
    .restart local v16    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_7
    move-object/from16 v0, v17

    array-length v0, v0

    move/from16 v24, v0

    const/16 v23, 0x0

    :goto_7
    move/from16 v0, v23

    move/from16 v1, v24

    if-ge v0, v1, :cond_0

    aget v20, v17, v23

    .line 506
    .local v20, "y":I
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v25, v0

    add-int v25, v25, v20

    move/from16 v0, v25

    move/from16 v1, v21

    if-lt v0, v1, :cond_8

    .line 507
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    sub-int v5, v23, v20

    .line 508
    goto/16 :goto_1

    .line 505
    :cond_8
    add-int/lit8 v23, v23, 0x1

    goto :goto_7

    .line 518
    .end local v20    # "y":I
    .restart local v3    # "curIndex":I
    .restart local v4    # "curTextObj":Lcom/cerience/reader/render/TextObj;
    .restart local v12    # "prevTextObj":Lcom/cerience/reader/render/TextObj;
    :cond_9
    invoke-virtual {v13, v6}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/cerience/reader/render/RenderObj;

    .line 519
    .restart local v10    # "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v10, Lcom/cerience/reader/render/TextObj;

    move/from16 v23, v0

    if-eqz v23, :cond_c

    move-object v9, v10

    .line 520
    check-cast v9, Lcom/cerience/reader/render/TextObj;

    .line 522
    .local v9, "nextTextObj":Lcom/cerience/reader/render/TextObj;
    if-eqz v5, :cond_a

    .line 523
    iget-object v0, v9, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v24, v0

    add-int v24, v24, v5

    move/from16 v0, v24

    move-object/from16 v1, v23

    iput v0, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 524
    invoke-virtual {v9}, Lcom/cerience/reader/render/TextObj;->getUserPtsSize()I

    move-result v19

    .line 525
    .local v19, "xySize":I
    const/4 v8, 0x1

    :goto_8
    move/from16 v0, v19

    if-lt v8, v0, :cond_d

    .line 529
    .end local v19    # "xySize":I
    :cond_a
    if-eqz v4, :cond_b

    .line 530
    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    move/from16 v0, v23

    if-ge v0, v2, :cond_b

    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v23, v0

    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    add-int v23, v23, v24

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    if-le v0, v1, :cond_b

    .line 531
    new-instance v7, Ljava/lang/String;

    iget-object v0, v4, Lcom/cerience/reader/render/TextObj;->text:[C

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    invoke-direct {v7, v0}, Ljava/lang/String;-><init>([C)V

    .line 532
    .restart local v7    # "item":Ljava/lang/String;
    array-length v0, v14

    move/from16 v24, v0

    const/16 v23, 0x0

    :goto_9
    move/from16 v0, v23

    move/from16 v1, v24

    if-lt v0, v1, :cond_e

    .line 544
    .end local v7    # "item":Ljava/lang/String;
    :cond_b
    :goto_a
    move-object v12, v4

    .line 545
    move-object v4, v9

    .line 546
    const/4 v9, 0x0

    .line 547
    move v3, v6

    .line 517
    .end local v9    # "nextTextObj":Lcom/cerience/reader/render/TextObj;
    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_2

    .line 526
    .restart local v9    # "nextTextObj":Lcom/cerience/reader/render/TextObj;
    .restart local v19    # "xySize":I
    :cond_d
    iget-object v0, v9, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v23, v0

    aget v24, v23, v8

    add-int v24, v24, v5

    aput v24, v23, v8

    .line 525
    add-int/lit8 v8, v8, 0x2

    goto :goto_8

    .line 532
    .end local v19    # "xySize":I
    .restart local v7    # "item":Ljava/lang/String;
    :cond_e
    aget-object v18, v14, v23

    .line 534
    .restart local v18    # "value":Ljava/lang/String;
    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v25

    if-eqz v25, :cond_f

    .line 535
    const/16 v23, -0x1

    move/from16 v0, v23

    iput v0, v4, Lcom/cerience/reader/render/TextObj;->color:I

    .line 536
    move-object/from16 v0, p0

    invoke-direct {v0, v4, v12, v9}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->renderHighlightObjects(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;)Lcom/cerience/reader/render/PathObj;

    move-result-object v11

    .line 537
    .local v11, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v13, v11, v3}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 538
    add-int/lit8 v6, v6, 0x1

    .line 539
    goto :goto_a

    .line 532
    .end local v11    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_f
    add-int/lit8 v23, v23, 0x1

    goto :goto_9

    .line 554
    .end local v9    # "nextTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v10    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v18    # "value":Ljava/lang/String;
    :cond_10
    aget-object v18, v14, v23

    .line 556
    .restart local v18    # "value":Ljava/lang/String;
    move-object/from16 v0, v18

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v25

    if-eqz v25, :cond_11

    .line 557
    const/16 v23, -0x1

    move/from16 v0, v23

    iput v0, v4, Lcom/cerience/reader/render/TextObj;->color:I

    .line 558
    const/16 v23, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    invoke-direct {v0, v4, v12, v1}, Lcom/cerience/reader/cpdf/ChoiceRenderer;->renderHighlightObjects(Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;Lcom/cerience/reader/render/TextObj;)Lcom/cerience/reader/render/PathObj;

    move-result-object v11

    .line 559
    .restart local v11    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {v13, v11, v3}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    goto/16 :goto_4

    .line 554
    .end local v11    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_11
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_3
.end method
