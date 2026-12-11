.class public Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
.super Lcom/cerience/reader/cpdf/PdfAnnot;
.source "PdfWidgetAnnot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;,
        Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;
    }
.end annotation


# instance fields
.field aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

.field appear:Lcom/cerience/reader/cpdf/Appearance;

.field appearState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

.field appearanceRefs:[Lcom/cerience/reader/pdf/PDFRef;

.field appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

.field calcAction:Z

.field caption:Ljava/lang/String;

.field defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

.field field:Lcom/cerience/reader/cpdf/PdfField;

.field fillColor:Lcom/cerience/reader/cpdf/PdfColor;

.field formatType:I

.field onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

.field renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

.field widgetParent:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

.field widgetType:I

.field xref:Lcom/cerience/reader/pdf/XRef;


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
    .line 57
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 58
    const/16 v0, 0x15

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->type:I

    .line 59
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 60
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->formatType:I

    .line 61
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->parseWidgetEntries(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 62
    return-void
.end method

.method private createAppearanceStream()Ljava/lang/String;
    .locals 1

    .prologue
    .line 792
    const-string v0, ""

    return-object v0
.end method

.method private createTextAppearance()Ljava/lang/String;
    .locals 5

    .prologue
    const/16 v4, 0x20

    .line 775
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 776
    .local v1, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->formatColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 777
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getLeading()I

    move-result v0

    .line 778
    .local v0, "leading":I
    if-eqz v0, :cond_0

    .line 779
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 780
    int-to-float v2, v0

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;

    .line 781
    const-string v2, " TL"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 783
    :cond_0
    const-string v2, " /"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 784
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/WidgetRenderer;->getFontRsrcName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 785
    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 786
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontSize()F

    move-result v2

    const/4 v3, 0x2

    invoke-static {v2, v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 787
    const-string v2, " Tf"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 788
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getBorderStyleName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 761
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderStyle:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 762
    const-string v0, "/B"

    .line 770
    :goto_0
    return-object v0

    .line 763
    :cond_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderStyle:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 764
    const-string v0, "/I"

    goto :goto_0

    .line 765
    :cond_1
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderStyle:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 766
    const-string v0, "/U"

    goto :goto_0

    .line 767
    :cond_2
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderStyle:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 768
    const-string v0, "/D"

    goto :goto_0

    .line 770
    :cond_3
    const-string v0, "/S"

    goto :goto_0
.end method

.method private nameArrayContains(Lcom/cerience/reader/cpdf/ParseObject$ParseArray;Ljava/lang/String;)Z
    .locals 4
    .param p1, "array"    # Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 674
    const/4 v0, 0x0

    .line 675
    .local v0, "found":Z
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->size()I

    move-result v2

    if-lez v2, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 676
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 683
    :cond_1
    :goto_0
    return v0

    .line 676
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/ParseObject;

    .line 677
    .local v1, "pobj":Lcom/cerience/reader/cpdf/ParseObject;
    check-cast v1, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .end local v1    # "pobj":Lcom/cerience/reader/cpdf/ParseObject;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 678
    const/4 v0, 0x1

    .line 679
    goto :goto_0
.end method

.method private replaceStreamAppearanceObject(Ljava/io/DataOutputStream;)V
    .locals 24
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 619
    const/4 v13, 0x0

    .line 620
    .local v13, "normalRef":Lcom/cerience/reader/pdf/PDFRef;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/Appearance;->getNormal()Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/ParseObject;->getXpdfObj()Ljava/lang/Object;

    move-result-object v16

    .line 621
    .local v16, "pdfObj":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v20, v0

    if-eqz v20, :cond_5

    .line 622
    check-cast v16, Lcom/cerience/reader/pdf/PDFDict;

    .end local v16    # "pdfObj":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/PDFDict;->values()Ljava/util/Collection;

    move-result-object v20

    invoke-interface/range {v20 .. v20}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v20

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .end local v13    # "normalRef":Lcom/cerience/reader/pdf/PDFRef;
    check-cast v13, Lcom/cerience/reader/pdf/PDFRef;

    .line 625
    .restart local v13    # "normalRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/Appearance;->getAppearanceDictionary()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v14

    .line 626
    .local v14, "obj":Ljava/lang/Object;
    invoke-static {v14}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    .line 629
    .local v8, "apStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 630
    .local v3, "apByteStr":Ljava/io/ByteArrayOutputStream;
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-direct {v4, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 631
    .local v4, "apDataStr":Ljava/io/DataOutputStream;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderAppearanceStream(Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;

    move-result-object v9

    .line 632
    .local v9, "appearResult":Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    .line 633
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 634
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v7

    .line 635
    .local v7, "apStr":[B
    if-nez v7, :cond_1

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v7, v0, [B

    .end local v7    # "apStr":[B
    :cond_1
    invoke-static {v7}, Lcom/cerience/reader/cpdf/PdfUtils;->deflate([B)[B

    move-result-object v19

    .line 636
    .local v19, "streamData":[B
    move-object/from16 v0, v19

    invoke-virtual {v8, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->setData([B)V

    .line 639
    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->getDictionary()Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-result-object v5

    .line 640
    .local v5, "apDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    const-string v20, "/Filter"

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v22, "/FlateDecode"

    invoke-direct/range {v21 .. v22}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v5, v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 641
    const-string v20, "/Length"

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;

    move-object/from16 v0, v19

    array-length v0, v0

    move/from16 v22, v0

    move/from16 v0, v22

    int-to-long v0, v0

    move-wide/from16 v22, v0

    invoke-direct/range {v21 .. v23}, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;-><init>(J)V

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v5, v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 645
    const-string v20, "/Resources"

    move-object/from16 v0, v20

    invoke-virtual {v5, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v17

    .line 646
    .local v17, "pobj":Lcom/cerience/reader/cpdf/ParseObject;
    move-object/from16 v0, v17

    instance-of v0, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move/from16 v20, v0

    if-eqz v20, :cond_6

    move-object/from16 v6, v17

    .line 647
    check-cast v6, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .line 652
    .local v6, "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    :goto_1
    if-nez v6, :cond_2

    .line 653
    new-instance v6, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .end local v6    # "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    const/16 v20, 0x0

    move-object/from16 v0, v20

    invoke-direct {v6, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    .line 654
    .restart local v6    # "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    :cond_2
    iget-object v0, v9, Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;->fontName:Ljava/lang/String;

    move-object/from16 v20, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->findFormFontResource(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-result-object v12

    .line 655
    .local v12, "fontRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    if-eqz v12, :cond_3

    .line 656
    new-instance v11, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const/16 v20, 0x0

    move-object/from16 v0, v20

    invoke-direct {v11, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    .line 657
    .local v11, "fontDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    new-instance v20, Ljava/lang/StringBuilder;

    const-string v21, "/"

    invoke-direct/range {v20 .. v21}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v9, Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;->fontName:Ljava/lang/String;

    move-object/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v11, v0, v12}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 658
    const-string v20, "/Font"

    move-object/from16 v0, v20

    invoke-virtual {v6, v0, v11}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 660
    .end local v11    # "fontDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    :cond_3
    const-string v20, "/ProcSet"

    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;

    .line 661
    .local v18, "procSet":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    if-nez v18, :cond_7

    .line 662
    const/16 v20, 0x2

    move/from16 v0, v20

    new-array v15, v0, [Lcom/cerience/reader/cpdf/ParseObject;

    const/16 v20, 0x0

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v22, "/PDF"

    invoke-direct/range {v21 .. v22}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    aput-object v21, v15, v20

    const/16 v20, 0x1

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v22, "/Text"

    invoke-direct/range {v21 .. v22}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    aput-object v21, v15, v20

    .line 663
    .local v15, "objArray":[Lcom/cerience/reader/cpdf/ParseObject;
    const-string v20, "/ProcSet"

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;

    move-object/from16 v0, v21

    invoke-direct {v0, v15}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;-><init>([Lcom/cerience/reader/cpdf/ParseObject;)V

    move-object/from16 v0, v20

    move-object/from16 v1, v21

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 669
    .end local v15    # "objArray":[Lcom/cerience/reader/cpdf/ParseObject;
    :cond_4
    :goto_2
    new-instance v10, Lcom/cerience/reader/cpdf/EncryptionContext;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/EncryptionContext;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v20

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v21

    invoke-virtual {v13}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v22

    move-object/from16 v0, v20

    move/from16 v1, v21

    move/from16 v2, v22

    invoke-direct {v10, v0, v1, v2}, Lcom/cerience/reader/cpdf/EncryptionContext;-><init>(Lcom/cerience/reader/pdf/XRef;II)V

    .line 670
    .local v10, "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    new-instance v20, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-object/from16 v0, v20

    invoke-direct {v0, v13}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    move-object/from16 v0, v20

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v10, v8}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 671
    return-void

    .line 623
    .end local v3    # "apByteStr":Ljava/io/ByteArrayOutputStream;
    .end local v4    # "apDataStr":Ljava/io/DataOutputStream;
    .end local v5    # "apDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .end local v6    # "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .end local v8    # "apStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    .end local v9    # "appearResult":Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    .end local v10    # "ec":Lcom/cerience/reader/cpdf/EncryptionContext;
    .end local v12    # "fontRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .end local v14    # "obj":Ljava/lang/Object;
    .end local v17    # "pobj":Lcom/cerience/reader/cpdf/ParseObject;
    .end local v18    # "procSet":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    .end local v19    # "streamData":[B
    .restart local v16    # "pdfObj":Ljava/lang/Object;
    :cond_5
    move-object/from16 v0, v16

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v20, v0

    if-eqz v20, :cond_0

    move-object/from16 v13, v16

    .line 624
    check-cast v13, Lcom/cerience/reader/pdf/PDFRef;

    goto/16 :goto_0

    .line 649
    .end local v16    # "pdfObj":Ljava/lang/Object;
    .restart local v3    # "apByteStr":Ljava/io/ByteArrayOutputStream;
    .restart local v4    # "apDataStr":Ljava/io/DataOutputStream;
    .restart local v5    # "apDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .restart local v8    # "apStream":Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
    .restart local v9    # "appearResult":Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    .restart local v14    # "obj":Ljava/lang/Object;
    .restart local v17    # "pobj":Lcom/cerience/reader/cpdf/ParseObject;
    .restart local v19    # "streamData":[B
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/Appearance;->getAppearanceDictionary()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v21

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/cpdf/ParseObject;->getXpdfObj()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v14

    .line 650
    new-instance v6, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-direct {v6, v14}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    .restart local v6    # "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    goto/16 :goto_1

    .line 664
    .restart local v12    # "fontRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .restart local v18    # "procSet":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    :cond_7
    const-string v20, "Text"

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, v20

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->nameArrayContains(Lcom/cerience/reader/cpdf/ParseObject$ParseArray;Ljava/lang/String;)Z

    move-result v20

    if-nez v20, :cond_4

    .line 665
    const/16 v20, 0x0

    new-instance v21, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v22, "/Text"

    invoke-direct/range {v21 .. v22}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    move-object/from16 v0, v18

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V

    goto :goto_2
.end method

.method private writeBorderEntries(Ljava/io/DataOutputStream;)V
    .locals 3
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 746
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderWidth:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderStyle:I

    if-eq v0, v2, :cond_3

    .line 747
    :cond_0
    const-string v0, "/BS<<"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 748
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderWidth:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    .line 749
    const-string v0, "/W "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 750
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderWidth:F

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fltToNumberString(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 752
    :cond_1
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderStyle:I

    if-eq v0, v2, :cond_2

    .line 753
    const-string v0, "/S"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 754
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getBorderStyleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 756
    :cond_2
    const-string v0, ">>"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 758
    :cond_3
    return-void
.end method

.method private writeMKEntries(Ljava/io/DataOutputStream;)V
    .locals 5
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 797
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 798
    const-string v0, "/BC %s"

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->toPDFString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 800
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 801
    const-string v0, "/BG %s "

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->toPDFString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 803
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 804
    const-string v0, "/CA"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 805
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 808
    :cond_2
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    if-eqz v0, :cond_3

    .line 809
    const-string v0, "/R %d "

    new-array v1, v4, [Ljava/lang/Object;

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 811
    :cond_3
    return-void
.end method


# virtual methods
.method public allowTextInput(Ljava/lang/String;)Z
    .locals 16
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 243
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isSupported()Z

    move-result v13

    if-nez v13, :cond_0

    .line 244
    const/4 v13, 0x0

    .line 312
    :goto_0
    return v13

    .line 245
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isAutoFontSizing()Z

    move-result v13

    if-nez v13, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_2

    .line 246
    :cond_1
    const/4 v13, 0x1

    goto :goto_0

    .line 247
    :cond_2
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v13

    const/4 v14, 0x2

    if-ne v13, v14, :cond_3

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/high16 v14, 0x800000

    invoke-virtual {v13, v14}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 248
    :cond_3
    const/4 v13, 0x1

    goto :goto_0

    .line 251
    :cond_4
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderObjs:Ljava/util/Vector;

    invoke-virtual {v13}, Ljava/util/Vector;->size()I

    move-result v6

    .line 252
    .local v6, "size":I
    if-lez v6, :cond_b

    .line 253
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    check-cast v10, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 254
    .local v10, "textRenderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v9

    .line 256
    .local v9, "textR":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderObjs:Ljava/util/Vector;

    add-int/lit8 v14, v6, -0x1

    invoke-virtual {v13, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    .line 257
    .local v5, "obj":Ljava/lang/Object;
    instance-of v13, v5, Lcom/cerience/reader/render/TextObj;

    if-eqz v13, :cond_c

    move-object v8, v5

    .line 258
    check-cast v8, Lcom/cerience/reader/render/TextObj;

    .line 259
    .local v8, "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v13, v10, Lcom/cerience/reader/cpdf/TextRenderer;->font:Lcom/cerience/reader/cpdf/PdfFont;

    move-object/from16 v0, p1

    invoke-virtual {v13, v0}, Lcom/cerience/reader/cpdf/PdfFont;->getTextWidth(Ljava/lang/String;)F

    move-result v13

    float-to-int v11, v13

    .line 260
    .local v11, "textWidth":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/16 v14, 0x1000

    invoke-virtual {v13, v14}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v13

    if-eqz v13, :cond_a

    .line 261
    iget v13, v9, Lcom/cerience/reader/render/XYRect;->y:I

    iget v14, v9, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v14, v14, -0x1

    add-int v4, v13, v14

    .line 262
    .local v4, "maxY":I
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/TextRenderer;->getLineSpacing()I

    move-result v3

    .line 263
    .local v3, "lineSpacing":I
    iget-object v13, v8, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v13, v13, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v14, v8, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v14, v14, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v14, v14, -0x1

    add-int v12, v13, v14

    .line 267
    .local v12, "y2":I
    :goto_1
    iget v13, v9, Lcom/cerience/reader/render/XYRect;->width:I

    if-gt v11, v13, :cond_6

    .line 271
    const/4 v7, 0x0

    .line 272
    .local v7, "startOfTextLine":Z
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v2

    .line 273
    .local v2, "charObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v13

    if-lez v13, :cond_5

    .line 277
    invoke-virtual {v2}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 278
    .local v1, "chObj":Lcom/cerience/reader/blocker/CharObj;
    iget-char v13, v1, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    const/16 v14, 0xa

    if-ne v13, v14, :cond_5

    .line 279
    const/4 v7, 0x1

    .line 280
    add-int/2addr v12, v3

    .line 285
    .end local v1    # "chObj":Lcom/cerience/reader/blocker/CharObj;
    :cond_5
    if-lt v12, v4, :cond_7

    .line 286
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 268
    .end local v2    # "charObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    .end local v7    # "startOfTextLine":Z
    :cond_6
    add-int/2addr v12, v3

    .line 269
    iget v13, v9, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v11, v13

    goto :goto_1

    .line 289
    .restart local v2    # "charObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    .restart local v7    # "startOfTextLine":Z
    :cond_7
    add-int v13, v12, v3

    if-lt v13, v4, :cond_c

    .line 290
    const/16 v13, 0xa

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    const/4 v14, -0x1

    if-eq v13, v14, :cond_8

    .line 291
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 292
    :cond_8
    if-eqz v7, :cond_9

    .line 293
    iget v13, v9, Lcom/cerience/reader/render/XYRect;->width:I

    if-le v11, v13, :cond_c

    .line 294
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 295
    :cond_9
    iget-object v13, v8, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v13, v13, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v14, v8, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v14, v14, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v14, v14, -0x1

    add-int/2addr v13, v14

    add-int/2addr v13, v11

    iget v14, v9, Lcom/cerience/reader/render/XYRect;->x:I

    iget v15, v9, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v15, v15, -0x1

    add-int/2addr v14, v15

    if-lt v13, v14, :cond_c

    .line 296
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 301
    .end local v2    # "charObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    .end local v3    # "lineSpacing":I
    .end local v4    # "maxY":I
    .end local v7    # "startOfTextLine":Z
    .end local v12    # "y2":I
    :cond_a
    iget-object v13, v8, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v13, v13, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v14, v8, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v14, v14, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v13, v14

    add-int/2addr v13, v11

    add-int/lit8 v13, v13, 0x5

    iget v14, v9, Lcom/cerience/reader/render/XYRect;->x:I

    iget v15, v9, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v14, v15

    if-lt v13, v14, :cond_c

    .line 302
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 305
    .end local v5    # "obj":Ljava/lang/Object;
    .end local v8    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v9    # "textR":Lcom/cerience/reader/render/XYRect;
    .end local v10    # "textRenderer":Lcom/cerience/reader/cpdf/TextRenderer;
    .end local v11    # "textWidth":I
    :cond_b
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/16 v14, 0x1000

    invoke-virtual {v13, v14}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v13

    if-eqz v13, :cond_c

    const/16 v13, 0xa

    move-object/from16 v0, p1

    invoke-virtual {v0, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    const/4 v14, -0x1

    if-eq v13, v14, :cond_c

    .line 307
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    check-cast v10, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 308
    .restart local v10    # "textRenderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/TextRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v9

    .line 309
    .restart local v9    # "textR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/TextRenderer;->getFontHeight()I

    move-result v13

    mul-int/lit8 v13, v13, 0x2

    iget v14, v9, Lcom/cerience/reader/render/XYRect;->height:I

    if-lt v13, v14, :cond_c

    .line 310
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 312
    .end local v9    # "textR":Lcom/cerience/reader/render/XYRect;
    .end local v10    # "textRenderer":Lcom/cerience/reader/cpdf/TextRenderer;
    :cond_c
    const/4 v13, 0x1

    goto/16 :goto_0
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
    .line 547
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public createRenderObjs()V
    .locals 2

    .prologue
    .line 538
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 540
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->borderWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfColor;->isValid()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 541
    :cond_1
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 543
    :cond_2
    return-void
.end method

.method protected findFormFontResource(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .locals 9
    .param p1, "fontName"    # Ljava/lang/String;

    .prologue
    .line 687
    const/4 v6, 0x0

    .line 688
    .local v6, "result":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    iget-object v7, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfField;->getFormResources()Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-result-object v2

    .line 689
    .local v2, "formResources":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    if-eqz v2, :cond_1

    .line 690
    const/4 v1, 0x0

    .line 691
    .local v1, "fontResources":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    const-string v7, "/Font"

    invoke-virtual {v2, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v3

    .line 692
    .local v3, "obj":Lcom/cerience/reader/cpdf/ParseObject;
    if-eqz v3, :cond_0

    .line 693
    instance-of v7, v3, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    if-eqz v7, :cond_2

    .line 694
    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/ParseObject;->getXpdfObj()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    .line 695
    .local v5, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getXpdfObj()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 696
    .local v0, "dictObj":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v7

    invoke-virtual {v7, v5}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v4

    .line 697
    .local v4, "obj2":Ljava/lang/Object;
    if-eqz v4, :cond_0

    instance-of v7, v4, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v7, :cond_0

    .line 698
    new-instance v1, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .end local v1    # "fontResources":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    invoke-direct {v1, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    .line 703
    .end local v0    # "dictObj":Lcom/cerience/reader/pdf/PDFDict;
    .end local v4    # "obj2":Ljava/lang/Object;
    .end local v5    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v1    # "fontResources":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    .line 704
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v6

    .end local v6    # "result":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    check-cast v6, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    .line 707
    .end local v1    # "fontResources":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .end local v3    # "obj":Lcom/cerience/reader/cpdf/ParseObject;
    .restart local v6    # "result":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    :cond_1
    return-object v6

    .line 699
    .restart local v1    # "fontResources":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .restart local v3    # "obj":Lcom/cerience/reader/cpdf/ParseObject;
    :cond_2
    instance-of v7, v3, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    if-eqz v7, :cond_0

    move-object v1, v3

    .line 700
    check-cast v1, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    goto :goto_0
.end method

.method public getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 416
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceRefs:[Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getAppearanceText()Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    .locals 1

    .prologue
    .line 390
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    return-object v0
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
    .line 159
    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    .line 160
    .local v0, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 161
    return-object v0
.end method

.method public getDisplayText()Ljava/lang/String;
    .locals 14

    .prologue
    const/4 v10, 0x0

    const/4 v8, 0x0

    .line 317
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_5

    .line 318
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 319
    .local v0, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    if-eqz v10, :cond_0

    if-nez v0, :cond_1

    .line 386
    .end local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    :cond_0
    :goto_0
    return-object v8

    .line 321
    .restart local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v10

    if-eqz v10, :cond_2

    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    if-eqz v10, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v10

    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 325
    :cond_2
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_0

    .line 327
    :cond_3
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfField;->isRadioButton()Z

    move-result v10

    if-eqz v10, :cond_4

    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    const-string v11, "l"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    :cond_4
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    const-string v11, "8"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    .line 329
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    goto :goto_0

    .line 330
    .end local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    :cond_5
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v11

    const/4 v12, 0x2

    if-ne v11, v12, :cond_6

    .line 331
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v10}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 332
    .restart local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v10

    if-eqz v10, :cond_0

    .line 333
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v8

    .line 334
    .local v8, "s":Ljava/lang/String;
    iget-object v10, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/16 v11, 0x2000

    invoke-virtual {v10, v11}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 335
    const-string v10, "."

    const-string v11, "*"

    invoke-virtual {v8, v10, v11}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    .line 339
    .end local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v8    # "s":Ljava/lang/String;
    :cond_6
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v11

    const/4 v12, 0x3

    if-ne v11, v12, :cond_0

    .line 340
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->hasDropDown()Z

    move-result v11

    if-eqz v11, :cond_e

    .line 343
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 344
    .restart local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v0, :cond_0

    .line 347
    const/4 v9, 0x0

    .line 348
    .local v9, "text":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v11

    if-eqz v11, :cond_9

    .line 349
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v11

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getName()Ljava/lang/String;

    move-result-object v9

    .line 352
    :cond_7
    :goto_1
    if-eqz v9, :cond_0

    .line 354
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getOptArray()[Ljava/lang/Object;

    move-result-object v7

    .line 355
    .local v7, "options":[Ljava/lang/Object;
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getOptExport()[Ljava/lang/String;

    move-result-object v6

    .line 356
    .local v6, "optExports":[Ljava/lang/Object;
    if-eqz v7, :cond_8

    if-eqz v6, :cond_8

    aget-object v11, v6, v10

    if-nez v11, :cond_a

    :cond_8
    move-object v8, v9

    .line 357
    goto/16 :goto_0

    .line 350
    .end local v6    # "optExports":[Ljava/lang/Object;
    .end local v7    # "options":[Ljava/lang/Object;
    :cond_9
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v11

    if-eqz v11, :cond_7

    .line 351
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    .line 358
    .restart local v6    # "optExports":[Ljava/lang/Object;
    .restart local v7    # "options":[Ljava/lang/Object;
    :cond_a
    const/4 v3, 0x0

    .line 359
    .local v3, "index":I
    array-length v11, v6

    :goto_2
    if-lt v10, v11, :cond_c

    .line 364
    :cond_b
    array-length v10, v6

    if-ge v3, v10, :cond_0

    .line 365
    aget-object v10, v7, v3

    check-cast v10, Ljava/lang/String;

    move-object v8, v10

    goto/16 :goto_0

    .line 359
    :cond_c
    aget-object v5, v6, v10

    .line 360
    .local v5, "obj":Ljava/lang/Object;
    if-eqz v5, :cond_d

    check-cast v5, Ljava/lang/String;

    .end local v5    # "obj":Ljava/lang/Object;
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b

    .line 362
    :cond_d
    add-int/lit8 v3, v3, 0x1

    .line 359
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 372
    .end local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v3    # "index":I
    .end local v6    # "optExports":[Ljava/lang/Object;
    .end local v7    # "options":[Ljava/lang/Object;
    .end local v9    # "text":Ljava/lang/String;
    :cond_e
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/PdfField;->getOptArray()[Ljava/lang/Object;

    move-result-object v7

    .line 373
    .restart local v7    # "options":[Ljava/lang/Object;
    if-eqz v7, :cond_0

    .line 375
    const/4 v1, 0x0

    .line 376
    .local v1, "i":I
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4}, Ljava/lang/String;-><init>()V

    .line 377
    .local v4, "items":Ljava/lang/String;
    array-length v11, v7

    move v2, v1

    .end local v1    # "i":I
    .local v2, "i":I
    :goto_3
    if-lt v10, v11, :cond_f

    move-object v8, v4

    .line 383
    goto/16 :goto_0

    .line 377
    :cond_f
    aget-object v5, v7, v10

    .line 378
    .restart local v5    # "obj":Ljava/lang/Object;
    instance-of v12, v5, Ljava/lang/String;

    if-eqz v12, :cond_11

    .line 379
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "i":I
    .restart local v1    # "i":I
    if-lez v2, :cond_10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v13, "\n"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 380
    :cond_10
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v5, Ljava/lang/String;

    .end local v5    # "obj":Ljava/lang/Object;
    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 377
    :goto_4
    add-int/lit8 v10, v10, 0x1

    move v2, v1

    .end local v1    # "i":I
    .restart local v2    # "i":I
    goto :goto_3

    .restart local v5    # "obj":Ljava/lang/Object;
    :cond_11
    move v1, v2

    .end local v2    # "i":I
    .restart local v1    # "i":I
    goto :goto_4
.end method

.method public getField()Lcom/cerience/reader/cpdf/PdfField;
    .locals 1

    .prologue
    .line 126
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    return-object v0
.end method

.method public getFillColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    return-object v0
.end method

.method getFontName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 192
    const/4 v1, 0x0

    .line 193
    .local v1, "fontName":Ljava/lang/String;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v2, :cond_0

    .line 194
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontName()Ljava/lang/String;

    move-result-object v1

    .line 196
    :cond_0
    if-nez v1, :cond_1

    .line 197
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getDefaultAppearance()Lcom/cerience/reader/cpdf/DefaultAppearance;

    move-result-object v0

    .line 198
    .local v0, "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    if-eqz v0, :cond_1

    .line 199
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontName()Ljava/lang/String;

    move-result-object v1

    .line 201
    .end local v0    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    :cond_1
    if-eqz v1, :cond_2

    .line 203
    .end local v1    # "fontName":Ljava/lang/String;
    :goto_0
    return-object v1

    .restart local v1    # "fontName":Ljava/lang/String;
    :cond_2
    const-string v1, "Helv"

    goto :goto_0
.end method

.method protected getFontSize()F
    .locals 3

    .prologue
    .line 207
    const/4 v1, 0x0

    .line 208
    .local v1, "fontSize":Ljava/lang/Float;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v2, :cond_0

    .line 209
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontSize()Ljava/lang/Float;

    move-result-object v1

    .line 210
    :cond_0
    if-nez v1, :cond_1

    .line 211
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getDefaultAppearance()Lcom/cerience/reader/cpdf/DefaultAppearance;

    move-result-object v0

    .line 212
    .local v0, "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    if-eqz v0, :cond_1

    .line 213
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontSize()Ljava/lang/Float;

    move-result-object v1

    .line 215
    .end local v0    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    :cond_1
    if-eqz v1, :cond_2

    .line 216
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    .line 217
    :goto_0
    return v2

    :cond_2
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public getFormatType()I
    .locals 2

    .prologue
    .line 144
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->formatType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 145
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->formatType:I

    .line 149
    :goto_0
    return v0

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_1

    .line 147
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getFormatType()I

    move-result v0

    goto :goto_0

    .line 149
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected getLeading()I
    .locals 3

    .prologue
    .line 225
    const/4 v1, 0x0

    .line 226
    .local v1, "leading":Ljava/lang/Integer;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v2, :cond_0

    .line 227
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getLeading()Ljava/lang/Integer;

    move-result-object v1

    .line 228
    :cond_0
    if-nez v1, :cond_1

    .line 229
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getDefaultAppearance()Lcom/cerience/reader/cpdf/DefaultAppearance;

    move-result-object v0

    .line 230
    .local v0, "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    if-eqz v0, :cond_1

    .line 231
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getLeading()Ljava/lang/Integer;

    move-result-object v1

    .line 233
    .end local v0    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    :cond_1
    if-eqz v1, :cond_2

    .line 234
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 235
    :goto_0
    return v2

    :cond_2
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public getModifiedRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 505
    const/4 v3, 0x0

    .line 506
    .local v3, "result":[Lcom/cerience/reader/pdf/PDFRef;
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_2

    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    if-eqz v4, :cond_2

    .line 507
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v1

    .line 508
    .local v1, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isDirty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 509
    :cond_1
    const/4 v4, 0x1

    new-array v3, v4, [Lcom/cerience/reader/pdf/PDFRef;

    .line 511
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/Appearance;->getNormal()Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/ParseObject;->getXpdfObj()Ljava/lang/Object;

    move-result-object v2

    .line 512
    .local v2, "pdfObj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_3

    move-object v0, v2

    .line 513
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 514
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->size()I

    move-result v4

    if-lez v4, :cond_2

    .line 515
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    aput-object v4, v3, v6

    .line 520
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v1    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v2    # "pdfObj":Ljava/lang/Object;
    :cond_2
    :goto_0
    return-object v3

    .line 516
    .restart local v1    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .restart local v2    # "pdfObj":Ljava/lang/Object;
    :cond_3
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_2

    .line 517
    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .end local v2    # "pdfObj":Ljava/lang/Object;
    aput-object v2, v3, v6

    goto :goto_0
.end method

.method public getNumAppearanceRefs()I
    .locals 3

    .prologue
    .line 395
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    if-nez v1, :cond_2

    .line 400
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v0

    .line 401
    .local v0, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isString()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isDirty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 402
    :cond_1
    const/4 v1, 0x1

    .line 404
    .end local v0    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    :goto_0
    return v1

    :cond_2
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;
    .locals 1

    .prologue
    .line 153
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    return-object v0
.end method

.method protected getSubtype(I)I
    .locals 1
    .param p1, "typeA"    # I

    .prologue
    .line 131
    const/16 v0, 0x14

    return v0
.end method

.method protected getSubtypeName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 136
    const-string v0, "Widget"

    return-object v0
.end method

.method protected getTextColor()Lcom/cerience/reader/cpdf/PdfColor;
    .locals 3

    .prologue
    .line 177
    const/4 v1, 0x0

    .line 178
    .local v1, "textColor":Lcom/cerience/reader/cpdf/PdfColor;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v2, :cond_0

    .line 179
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v1

    .line 181
    :cond_0
    if-nez v1, :cond_1

    .line 182
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getDefaultAppearance()Lcom/cerience/reader/cpdf/DefaultAppearance;

    move-result-object v0

    .line 183
    .local v0, "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    if-eqz v0, :cond_1

    .line 184
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v1

    .line 186
    .end local v0    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    :cond_1
    if-eqz v1, :cond_2

    .line 188
    .end local v1    # "textColor":Lcom/cerience/reader/cpdf/PdfColor;
    :goto_0
    return-object v1

    .restart local v1    # "textColor":Lcom/cerience/reader/cpdf/PdfColor;
    :cond_2
    new-instance v1, Lcom/cerience/reader/cpdf/PdfColor;

    .end local v1    # "textColor":Lcom/cerience/reader/cpdf/PdfColor;
    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    goto :goto_0
.end method

.method public getUserRect()Lcom/cerience/reader/render/XYRect;
    .locals 2

    .prologue
    .line 168
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    return-object v0
.end method

.method public getWidgetType()I
    .locals 1

    .prologue
    .line 140
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->widgetType:I

    return v0
.end method

.method public isAutoFontSizing()Z
    .locals 2

    .prologue
    .line 221
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getFontSize()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCalculatedField()Z
    .locals 2

    .prologue
    .line 118
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    .line 119
    .local v0, "f":Lcom/cerience/reader/cpdf/PdfField;
    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isCalculatedField()Z

    move-result v1

    .line 122
    :goto_0
    return v1

    :cond_0
    iget-boolean v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->calcAction:Z

    goto :goto_0
.end method

.method public isFormField()Z
    .locals 1

    .prologue
    .line 110
    const/4 v0, 0x1

    return v0
.end method

.method public isSupported()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 91
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    if-nez v2, :cond_1

    .line 105
    :cond_0
    :goto_0
    return v0

    .line 96
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v2

    if-nez v2, :cond_0

    iget v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->flags:I

    and-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_0

    .line 98
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/high16 v3, 0x100000

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/16 v3, 0x2000

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 100
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_2

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3

    :cond_2
    move v0, v1

    .line 101
    goto :goto_0

    .line 102
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    if-ne v2, v1, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/high16 v3, 0x10000

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    .line 103
    goto :goto_0
.end method

.method public isTextField()Z
    .locals 2

    .prologue
    .line 114
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected parseAppearanceOnState(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 838
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    if-nez v4, :cond_1

    .line 868
    :cond_0
    :goto_0
    return-void

    .line 840
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/Appearance;->getNormal()Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v0

    .line 841
    .local v0, "apObj":Lcom/cerience/reader/cpdf/ParseObject;
    instance-of v4, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    if-eqz v4, :cond_3

    .line 842
    check-cast v0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .end local v0    # "apObj":Lcom/cerience/reader/cpdf/ParseObject;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->keys()Ljava/lang/Iterable;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 843
    .local v2, "key":Ljava/lang/String;
    const-string v5, "Off"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 844
    new-instance v4, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v4, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    goto :goto_0

    .line 849
    .end local v2    # "key":Ljava/lang/String;
    .restart local v0    # "apObj":Lcom/cerience/reader/cpdf/ParseObject;
    :cond_3
    const/4 v1, 0x0

    .line 851
    .local v1, "appearDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/AP"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    .line 852
    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    .end local v3    # "obj":Ljava/lang/Object;
    const-string v4, "/N"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 853
    .restart local v3    # "obj":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_6

    move-object v1, v3

    .line 854
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .line 858
    .end local v3    # "obj":Ljava/lang/Object;
    :cond_4
    :goto_1
    if-eqz v1, :cond_0

    .line 859
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDict;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 860
    .restart local v2    # "key":Ljava/lang/String;
    const-string v5, "/Off"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 861
    new-instance v4, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v4, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->onState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    goto :goto_0

    .line 855
    .end local v2    # "key":Ljava/lang/String;
    .restart local v3    # "obj":Ljava/lang/Object;
    :cond_6
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_4

    .line 856
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .end local v3    # "obj":Ljava/lang/Object;
    invoke-virtual {v4, v3}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "appearDict":Lcom/cerience/reader/pdf/PDFDict;
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .restart local v1    # "appearDict":Lcom/cerience/reader/pdf/PDFDict;
    goto :goto_1
.end method

.method protected parseRect(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/render/XYRect;
    .locals 2
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "keyword"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 552
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->parseRect(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 554
    .local v0, "r":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    return-object v1
.end method

.method protected parseWidgetEntries(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v5, 0x0

    .line 559
    const-string v4, "/AP"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    .line 560
    new-instance v4, Lcom/cerience/reader/cpdf/Appearance;

    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-direct {v4, v2}, Lcom/cerience/reader/cpdf/Appearance;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    .line 563
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/Appearance;->getNormal()Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v4

    if-nez v4, :cond_0

    .line 564
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appear:Lcom/cerience/reader/cpdf/Appearance;

    .line 567
    :cond_0
    const-string v4, "/MK"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_2

    move-object v3, v2

    .line 568
    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    .line 569
    .local v3, "subDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/BC"

    invoke-virtual {p0, v3, v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->parseColor(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 570
    const-string v4, "/BG"

    invoke-virtual {p0, v3, v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->parseColor(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 573
    const-string v4, "/CA"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_1

    .line 574
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    .line 576
    :cond_1
    const-string v4, "/R"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Ljava/lang/Integer;

    if-eqz v4, :cond_2

    move-object v4, v2

    .line 578
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    .line 582
    .end local v3    # "subDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_2
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v4, :cond_3

    .line 583
    new-instance v4, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v4, v5}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->color:Lcom/cerience/reader/cpdf/PdfColor;

    .line 584
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    if-nez v4, :cond_4

    .line 585
    new-instance v4, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v4, v5}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->fillColor:Lcom/cerience/reader/cpdf/PdfColor;

    .line 587
    :cond_4
    const-string v4, "/DA"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_5

    .line 588
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    .line 589
    .local v0, "defTextAppearance":Ljava/lang/String;
    new-instance v4, Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-direct {v4}, Lcom/cerience/reader/cpdf/DefaultAppearance;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    .line 590
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    invoke-virtual {v4, v0}, Lcom/cerience/reader/cpdf/DefaultAppearance;->parse(Ljava/lang/String;)V

    .line 593
    .end local v0    # "defTextAppearance":Ljava/lang/String;
    :cond_5
    const-string v4, "/AS"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Ljava/lang/String;

    if-eqz v4, :cond_6

    .line 594
    new-instance v4, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v4, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearState:Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .line 597
    :cond_6
    const/4 v1, 0x0

    .line 598
    .local v1, "jsFunc":Ljava/lang/String;
    const-string v4, "/AA"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_8

    .line 599
    invoke-static {v2}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    move-object v4, v2

    .line 600
    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    invoke-static {v4}, Lcom/cerience/reader/cpdf/PdfField;->parseFormatAction(Lcom/cerience/reader/pdf/PDFDict;)Ljava/lang/String;

    move-result-object v1

    .line 601
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 602
    invoke-static {v1}, Lcom/cerience/reader/cpdf/PdfField;->parseFormatType(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->formatType:I

    .line 604
    :cond_7
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-static {v2}, Lcom/cerience/reader/cpdf/PdfField;->parseCalculateAction(Lcom/cerience/reader/pdf/PDFDict;)Ljava/lang/String;

    move-result-object v1

    .line 605
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_8

    .line 606
    invoke-static {v1}, Lcom/cerience/reader/cpdf/PdfField;->parseCalculation(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->calcAction:Z

    .line 610
    :cond_8
    const-string v4, "/Parent"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_9

    .line 611
    new-instance v4, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-direct {v4, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;-><init>(Ljava/lang/Object;)V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->widgetParent:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    .line 614
    :cond_9
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->parseAppearanceOnState(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 615
    return-void
.end method

.method public setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p1, "refs"    # [Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 409
    if-eqz p1, :cond_0

    array-length v0, p1

    if-nez v0, :cond_1

    .line 412
    :cond_0
    :goto_0
    return-void

    .line 411
    :cond_1
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceRefs:[Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0
.end method

.method setField(Lcom/cerience/reader/cpdf/PdfField;)V
    .locals 2
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;

    .prologue
    .line 66
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    .line 67
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 68
    new-instance v0, Lcom/cerience/reader/cpdf/ButtonRenderer;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/ButtonRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    .line 69
    new-instance v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    invoke-direct {v0, p0, p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    .line 70
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 72
    const v0, 0x8000

    invoke-virtual {p1, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsSet(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    const-string v0, "l"

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    .line 87
    :cond_0
    :goto_0
    return-void

    .line 74
    :cond_1
    const/high16 v0, 0x10000

    invoke-virtual {p1, v0}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    const-string v0, "4"

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->caption:Ljava/lang/String;

    goto :goto_0

    .line 77
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 78
    new-instance v0, Lcom/cerience/reader/cpdf/TextRenderer;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/TextRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    .line 79
    new-instance v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;

    invoke-direct {v0, p0, p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    goto :goto_0

    .line 80
    :cond_3
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 81
    new-instance v0, Lcom/cerience/reader/cpdf/ChoiceRenderer;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/ChoiceRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    .line 82
    new-instance v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;

    invoke-direct {v0, p0, p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$TextAppearanceWriter;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    goto :goto_0

    .line 84
    :cond_4
    new-instance v0, Lcom/cerience/reader/cpdf/WidgetRenderer;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/WidgetRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    .line 85
    new-instance v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    invoke-direct {v0, p0, p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;-><init>(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    goto :goto_0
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
    .line 712
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 714
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->writeBorderEntries(Ljava/io/DataOutputStream;)V

    .line 716
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    if-eqz v0, :cond_0

    .line 717
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceWriter:Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot$AnnotAppearanceWriter;->writeAnnotAppearance(Ljava/io/DataOutputStream;)V

    .line 719
    :cond_0
    const-string v0, "/MK <<"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 720
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->writeMKEntries(Ljava/io/DataOutputStream;)V

    .line 721
    const-string v0, ">> "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 725
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isMerged()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 726
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfField;->writeFieldDictionary(Ljava/io/DataOutput;)V

    .line 733
    :cond_1
    :goto_0
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->formatType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    if-eqz v0, :cond_2

    .line 734
    const-string v0, "/AA"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 735
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->aaDict:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 738
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->widgetParent:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isMerged()Z

    move-result v0

    if-nez v0, :cond_3

    .line 739
    const-string v0, "/Parent "

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 740
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->widgetParent:Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 742
    :cond_3
    return-void

    .line 727
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->defaultAppearance:Lcom/cerience/reader/cpdf/DefaultAppearance;

    if-eqz v0, :cond_1

    .line 729
    const-string v0, "/DA"

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 730
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createTextAppearance()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    goto :goto_0
.end method

.method public writeModifiedObject(I)[B
    .locals 3
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 525
    if-nez p1, :cond_0

    .line 526
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 527
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 528
    .local v1, "dos":Ljava/io/DataOutputStream;
    invoke-direct {p0, v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->replaceStreamAppearanceObject(Ljava/io/DataOutputStream;)V

    .line 529
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 530
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 532
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "dos":Ljava/io/DataOutputStream;
    :goto_0
    return-object v2

    :cond_0
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeModifiedObject(I)[B

    move-result-object v2

    goto :goto_0
.end method

.method public writeSubObject(I)[B
    .locals 25
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 421
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->appearanceRefs:[Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    aget-object v19, v21, v22

    .line 424
    .local v19, "ref":Lcom/cerience/reader/pdf/PDFRef;
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 425
    .local v10, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v12, Ljava/io/DataOutputStream;

    invoke-direct {v12, v10}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 427
    .local v12, "dos":Ljava/io/DataOutputStream;
    const-string v21, "%d %d obj\n"

    const/16 v22, 0x2

    move/from16 v0, v22

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v22, v0

    const/16 v23, 0x0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    aput-object v24, v22, v23

    const/16 v23, 0x1

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v24

    aput-object v24, v22, v23

    invoke-static/range {v21 .. v22}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 428
    const-string v21, "<<"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 429
    const-string v21, "/Type/XObject"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 430
    const-string v21, "/Subtype/Form"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 431
    const-string v21, "/FormType 1"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 433
    const-string v21, "/Matrix"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 434
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v21, v0

    const/16 v22, 0x5a

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_6

    .line 435
    const-string v21, "[0.0 1.0 -1.0 0.0 "

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 436
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v21, v0

    const/16 v22, 0x4

    const/16 v23, 0x64

    invoke-static/range {v21 .. v23}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 437
    const-string v21, " 0.0]"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 447
    :goto_0
    const-string v21, "/Resources "

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 449
    new-instance v7, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-direct {v7, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    .line 450
    .local v7, "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    const-string v14, "Helv"

    .line 451
    .local v14, "fontName":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->field:Lcom/cerience/reader/cpdf/PdfField;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/cpdf/PdfField;->getDefaultAppearance()Lcom/cerience/reader/cpdf/DefaultAppearance;

    move-result-object v11

    .line 452
    .local v11, "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    if-eqz v11, :cond_0

    .line 453
    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/DefaultAppearance;->getFontName()Ljava/lang/String;

    move-result-object v14

    .line 454
    :cond_0
    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->findFormFontResource(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;

    move-result-object v15

    .line 455
    .local v15, "fontRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    if-eqz v15, :cond_1

    .line 456
    new-instance v13, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-direct {v13, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    .line 457
    .local v13, "fontDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    new-instance v21, Ljava/lang/StringBuilder;

    const-string v22, "/"

    invoke-direct/range {v21 .. v22}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v13, v0, v15}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 458
    const-string v21, "/Font"

    move-object/from16 v0, v21

    invoke-virtual {v7, v0, v13}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 460
    .end local v13    # "fontDict":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    :cond_1
    const-string v21, "/ProcSet"

    move-object/from16 v0, v21

    invoke-virtual {v7, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;

    .line 461
    .local v17, "procSet":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    if-nez v17, :cond_9

    .line 462
    const/16 v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [Lcom/cerience/reader/cpdf/ParseObject;

    move-object/from16 v16, v0

    const/16 v21, 0x0

    new-instance v22, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v23, "/PDF"

    invoke-direct/range {v22 .. v23}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    aput-object v22, v16, v21

    const/16 v21, 0x1

    new-instance v22, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v23, "/Text"

    invoke-direct/range {v22 .. v23}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    aput-object v22, v16, v21

    .line 463
    .local v16, "objArray":[Lcom/cerience/reader/cpdf/ParseObject;
    const-string v21, "/ProcSet"

    new-instance v22, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;

    move-object/from16 v0, v22

    move-object/from16 v1, v16

    invoke-direct {v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;-><init>([Lcom/cerience/reader/cpdf/ParseObject;)V

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-virtual {v7, v0, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 467
    .end local v16    # "objArray":[Lcom/cerience/reader/cpdf/ParseObject;
    :cond_2
    :goto_1
    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v7, v12, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 470
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v21, v0

    const/16 v22, 0x5a

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_3

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v21, v0

    const/16 v22, 0x10e

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_3

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v21, v0

    const/16 v22, -0x5a

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_a

    .line 471
    :cond_3
    new-instance v18, Lcom/cerience/reader/render/XYRect;

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v24, v0

    move-object/from16 v0, v18

    move/from16 v1, v21

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 475
    .local v18, "r":Lcom/cerience/reader/render/XYRect;
    :goto_2
    const-string v21, "/BBox"

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move-object/from16 v2, v18

    invoke-virtual {v0, v12, v1, v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->writeRect(Ljava/io/DataOutputStream;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V

    .line 476
    const-string v21, "/Filter/FlateDecode"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 477
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 478
    .local v5, "apByteStr":Ljava/io/ByteArrayOutputStream;
    new-instance v6, Ljava/io/DataOutputStream;

    invoke-direct {v6, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 479
    .local v6, "apDataStr":Ljava/io/DataOutputStream;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->renderer:Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/WidgetRenderer;->renderAppearanceStream(Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;

    move-result-object v9

    .line 480
    .local v9, "appearResult":Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    invoke-virtual {v6}, Ljava/io/DataOutputStream;->flush()V

    .line 481
    invoke-virtual {v6}, Ljava/io/DataOutputStream;->close()V

    .line 482
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v8

    .line 483
    .local v8, "apStr":[B
    if-nez v8, :cond_4

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v8, v0, [B

    .end local v8    # "apStr":[B
    :cond_4
    invoke-static {v8}, Lcom/cerience/reader/cpdf/PdfUtils;->deflate([B)[B

    move-result-object v20

    .line 485
    .local v20, "stream":[B
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object/from16 v21, v0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v21

    if-eqz v21, :cond_5

    .line 486
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object/from16 v21, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v22

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v23

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    move/from16 v2, v22

    move/from16 v3, v23

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/XRef;->encryptData([BII)[B

    move-result-object v20

    .line 487
    :cond_5
    const-string v21, "/Length "

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 488
    move-object/from16 v0, v20

    array-length v0, v0

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 489
    const-string v21, ">>\n"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 490
    const-string v21, "stream\n"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 491
    move-object/from16 v0, v20

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 492
    const/16 v21, 0xa

    move/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 493
    const-string v21, "endstream\n"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 494
    const-string v21, "endobj\n"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 496
    invoke-virtual {v12}, Ljava/io/DataOutputStream;->flush()V

    .line 497
    invoke-virtual {v12}, Ljava/io/DataOutputStream;->close()V

    .line 498
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 499
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 500
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v21

    return-object v21

    .line 438
    .end local v5    # "apByteStr":Ljava/io/ByteArrayOutputStream;
    .end local v6    # "apDataStr":Ljava/io/DataOutputStream;
    .end local v7    # "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .end local v9    # "appearResult":Lcom/cerience/reader/cpdf/WidgetRenderer$RenderAppearanceResult;
    .end local v11    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    .end local v14    # "fontName":Ljava/lang/String;
    .end local v15    # "fontRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .end local v17    # "procSet":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    .end local v18    # "r":Lcom/cerience/reader/render/XYRect;
    .end local v20    # "stream":[B
    :cond_6
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v21, v0

    const/16 v22, 0x10e

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_7

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->rotate:I

    move/from16 v21, v0

    const/16 v22, -0x5a

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_8

    .line 439
    :cond_7
    const-string v21, "[0.0 -1.0 1.0 0.0 0.0 "

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 440
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v21, v0

    const/16 v22, 0x4

    const/16 v23, 0x64

    invoke-static/range {v21 .. v23}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 441
    const-string v21, "]"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 444
    :cond_8
    const-string v21, "[1.0 0.0 0.0 1.0 0.0 0.0]"

    move-object/from16 v0, v21

    invoke-virtual {v12, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 464
    .restart local v7    # "apDictRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .restart local v11    # "da":Lcom/cerience/reader/cpdf/DefaultAppearance;
    .restart local v14    # "fontName":Ljava/lang/String;
    .restart local v15    # "fontRsrcs":Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
    .restart local v17    # "procSet":Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
    :cond_9
    const-string v21, "Text"

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, v21

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->nameArrayContains(Lcom/cerience/reader/cpdf/ParseObject$ParseArray;Ljava/lang/String;)Z

    move-result v21

    if-nez v21, :cond_2

    .line 465
    const/16 v21, 0x0

    new-instance v22, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    const-string v23, "/Text"

    invoke-direct/range {v22 .. v23}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V

    goto/16 :goto_1

    .line 473
    :cond_a
    new-instance v18, Lcom/cerience/reader/render/XYRect;

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v23, v0

    move-object/from16 v0, v23

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->userRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v24, v0

    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v24, v0

    move-object/from16 v0, v18

    move/from16 v1, v21

    move/from16 v2, v22

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .restart local v18    # "r":Lcom/cerience/reader/render/XYRect;
    goto/16 :goto_2
.end method
