.class Lcom/cerience/reader/cpdf/PdfMarkupAnnot;
.super Lcom/cerience/reader/cpdf/PdfAnnot;
.source "PdfMarkupAnnot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;
    }
.end annotation


# static fields
.field protected static final INTENT_ARROW:I = 0x5

.field protected static final INTENT_CALLOUT:I = 0x2

.field protected static final INTENT_CLOUD:I = 0x7

.field protected static final INTENT_DIMENSION:I = 0x6

.field protected static final INTENT_FREETEXT:I = 0x1

.field protected static final INTENT_NONE:I = 0x0

.field protected static final INTENT_REPLACE:I = 0x4

.field protected static final INTENT_TEXTEDIT:I = 0x8

.field protected static final INTENT_TYPEWRITER:I = 0x3


# instance fields
.field protected appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

.field protected intent:I

.field protected irtRef:Lcom/cerience/reader/pdf/PDFRef;

.field protected reflowRects:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation
.end field

.field protected renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

.field protected replyType:I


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
    .line 52
    invoke-direct/range {p0 .. p6}, Lcom/cerience/reader/cpdf/PdfAnnot;-><init>(ILcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 53
    invoke-virtual {p0, p2}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->parseMarkupEntries(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 54
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getType(I)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->type:I

    .line 55
    invoke-static {p0}, Lcom/cerience/reader/cpdf/AnnotRenderer;->createInstance(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/AnnotRenderer;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    .line 56
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    new-instance v0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;-><init>(Lcom/cerience/reader/cpdf/PdfMarkupAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    .line 58
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v0, p2}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->parseRootRef(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 60
    :cond_0
    return-void
.end method

.method protected constructor <init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V
    .locals 1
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
    .local p3, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<*>;"
    invoke-direct/range {p0 .. p9}, Lcom/cerience/reader/cpdf/PdfAnnot;-><init>(ILjava/lang/String;Ljava/util/Vector;IILjava/lang/String;IFLcom/cerience/reader/cpdf/PdfAnnotList;)V

    .line 47
    invoke-static {p0}, Lcom/cerience/reader/cpdf/AnnotRenderer;->createInstance(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/AnnotRenderer;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->renderer:Lcom/cerience/reader/cpdf/AnnotRenderer;

    .line 48
    new-instance v0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-direct {v0, p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;-><init>(Lcom/cerience/reader/cpdf/PdfMarkupAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    .line 49
    return-void
.end method

.method private parseReplyType(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 219
    const-string v0, "/Group"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 220
    const/4 v0, 0x1

    .line 223
    :goto_0
    return v0

    .line 221
    :cond_0
    const-string v0, "/R"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 222
    const/4 v0, 0x2

    goto :goto_0

    .line 223
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method protected calcTranslation([Landroid/graphics/PointF;II)[F
    .locals 7
    .param p1, "points"    # [Landroid/graphics/PointF;
    .param p2, "x"    # I
    .param p3, "y"    # I

    .prologue
    .line 361
    const/4 v5, 0x2

    new-array v4, v5, [F

    .line 363
    .local v4, "translate":[F
    const v1, 0x7f7fffff    # Float.MAX_VALUE

    .line 364
    .local v1, "minX":F
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    .line 365
    .local v2, "minY":F
    array-length v3, p1

    .line 366
    .local v3, "size":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v3, :cond_0

    .line 372
    const/4 v5, 0x0

    int-to-float v6, p2

    sub-float/2addr v6, v1

    aput v6, v4, v5

    .line 373
    const/4 v5, 0x1

    int-to-float v6, p3

    sub-float/2addr v6, v2

    aput v6, v4, v5

    .line 374
    return-object v4

    .line 367
    :cond_0
    aget-object v5, p1, v0

    iget v5, v5, Landroid/graphics/PointF;->x:F

    cmpg-float v5, v5, v1

    if-gez v5, :cond_1

    .line 368
    aget-object v5, p1, v0

    iget v1, v5, Landroid/graphics/PointF;->x:F

    .line 369
    :cond_1
    aget-object v5, p1, v0

    iget v5, v5, Landroid/graphics/PointF;->y:F

    cmpg-float v5, v5, v2

    if-gez v5, :cond_2

    .line 370
    aget-object v5, p1, v0

    iget v2, v5, Landroid/graphics/PointF;->y:F

    .line 366
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected createAppearanceStream()Ljava/lang/String;
    .locals 1

    .prologue
    .line 356
    const-string v0, ""

    return-object v0
.end method

.method protected doAppearanceStreamParse()Z
    .locals 1

    .prologue
    .line 168
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->state:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAppearanceRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 151
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getRefs()[Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    return-object v0
.end method

.method public getDevRect()Lcom/cerience/reader/render/XYRect;
    .locals 3

    .prologue
    .line 89
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intent:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    .line 91
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v1, p0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getReplyAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v0

    .line 92
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    if-eqz v0, :cond_0

    .line 93
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 96
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :goto_0
    return-object v1

    :cond_0
    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    goto :goto_0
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
    .line 102
    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    .line 103
    .local v0, "v":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 104
    return-object v0
.end method

.method public getIRTRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->irtRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getNumAppearanceRefs()I
    .locals 2

    .prologue
    .line 157
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->state:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->subtype:I

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getNumRequired(I)I

    move-result v0

    .line 159
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getReflowRects()Ljava/util/Vector;
    .locals 1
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
    .line 109
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->reflowRects:Ljava/util/Vector;

    return-object v0
.end method

.method protected getResourceList()Ljava/lang/String;
    .locals 1

    .prologue
    .line 352
    const-string v0, "/ProcSet[/PDF]"

    return-object v0
.end method

.method protected getType(I)I
    .locals 2
    .param p1, "subType"    # I

    .prologue
    .line 74
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->subtype:I

    packed-switch v0, :pswitch_data_0

    .line 84
    :pswitch_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 76
    :pswitch_1
    const/16 v0, 0x11

    goto :goto_0

    .line 78
    :pswitch_2
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intent:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x6

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    goto :goto_0

    .line 80
    :pswitch_3
    const/16 v0, 0x13

    goto :goto_0

    .line 82
    :pswitch_4
    const/16 v0, 0x14

    goto :goto_0

    .line 74
    nop

    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public inReplyTo()I
    .locals 1

    .prologue
    .line 141
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->replyType:I

    return v0
.end method

.method public isDisplayable()Z
    .locals 1

    .prologue
    .line 69
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->replyType:I

    if-nez v0, :cond_0

    invoke-super {p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDisplayable()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInReplyTo()Z
    .locals 2

    .prologue
    .line 136
    iget v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->replyType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isMarkup()Z
    .locals 1

    .prologue
    .line 64
    const/4 v0, 0x1

    return v0
.end method

.method protected parseAppearanceRef(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFRef;
    .locals 6
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 228
    const-string v4, "/AP"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "apObj":Ljava/lang/Object;
    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_1

    .line 230
    const-string v4, "/AS"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "asObj":Ljava/lang/Object;
    instance-of v4, v1, Ljava/lang/String;

    if-eqz v4, :cond_0

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 231
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "apObj":Ljava/lang/Object;
    const-string v4, "/N"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_1

    .line 232
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj1":Ljava/lang/Object;
    check-cast v1, Ljava/lang/String;

    .end local v1    # "asObj":Ljava/lang/Object;
    invoke-virtual {v2, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_1

    .line 233
    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .line 242
    .end local v3    # "obj2":Ljava/lang/Object;
    :goto_0
    return-object v3

    .line 237
    .restart local v0    # "apObj":Ljava/lang/Object;
    .restart local v1    # "asObj":Ljava/lang/Object;
    :cond_0
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "apObj":Ljava/lang/Object;
    const-string v4, "/N"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj1":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_1

    .line 238
    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .end local v2    # "obj1":Ljava/lang/Object;
    move-object v3, v2

    goto :goto_0

    .line 242
    .end local v1    # "asObj":Ljava/lang/Object;
    :cond_1
    const/4 v3, 0x0

    goto :goto_0
.end method

.method protected parseIntent(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x6

    .line 203
    const-string v1, "/Replace"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 204
    const/4 v0, 0x4

    .line 215
    :cond_0
    :goto_0
    return v0

    .line 206
    :cond_1
    const-string v1, "/StrikeOutTextEdit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 207
    const/16 v0, 0x8

    goto :goto_0

    .line 209
    :cond_2
    const-string v1, "/PolygonCloud"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 210
    const/4 v0, 0x7

    goto :goto_0

    .line 211
    :cond_3
    const-string v1, "/PolyLineDimension"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 213
    const-string v1, "/PolygonDimension"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 215
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected parseMarkupEntries(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 5
    .param p1, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 173
    const-string v3, "/T"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_0

    .line 174
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->author:Ljava/lang/String;

    .line 176
    :cond_0
    const-string v3, "/CreationDate"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v3, :cond_1

    .line 177
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->pdfDateToLong(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->creationDate:J

    .line 179
    :cond_1
    const-string v3, "/CA"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_2

    .line 180
    check-cast v2, Ljava/lang/Number;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 181
    .local v0, "num":D
    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double/2addr v3, v0

    double-to-int v3, v3

    iput v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    .line 183
    .end local v0    # "num":D
    :cond_2
    const-string v3, "/RT"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_6

    move-object v3, v2

    .line 184
    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->parseReplyType(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->replyType:I

    .line 190
    :cond_3
    :goto_0
    const-string v3, "/IT"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_4

    move-object v3, v2

    .line 191
    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->parseIntent(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intent:I

    .line 193
    :cond_4
    iget v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intent:I

    const/16 v4, 0x8

    if-ne v3, v4, :cond_5

    .line 195
    const-string v3, "/IRT"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v3, :cond_5

    move-object v3, v2

    .line 196
    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->irtRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 199
    :cond_5
    return-void

    .line 185
    :cond_6
    const-string v3, "/IRT"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_3

    .line 188
    const/4 v3, 0x2

    iput v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->replyType:I

    goto :goto_0
.end method

.method public setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p1, "refs"    # [Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 164
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->setRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    .line 165
    return-void
.end method

.method public setForeColor(I)V
    .locals 1
    .param p1, "colorA"    # I

    .prologue
    .line 129
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->setForeColor(I)V

    .line 131
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->doAppearanceStreamParse()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->parseStreamRef()V

    .line 133
    :cond_0
    return-void
.end method

.method public setReflowRects(Ljava/util/Vector;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 113
    .local p1, "rects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->reflowRects:Ljava/util/Vector;

    .line 114
    return-void
.end method

.method protected translatePoints([Landroid/graphics/PointF;FF)V
    .locals 4
    .param p1, "points"    # [Landroid/graphics/PointF;
    .param p2, "xTranslate"    # F
    .param p3, "yTranslate"    # F

    .prologue
    .line 378
    array-length v1, p1

    .line 379
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 383
    return-void

    .line 380
    :cond_0
    aget-object v2, p1, v0

    iget v3, v2, Landroid/graphics/PointF;->x:F

    add-float/2addr v3, p2

    iput v3, v2, Landroid/graphics/PointF;->x:F

    .line 381
    aget-object v2, p1, v0

    iget v3, v2, Landroid/graphics/PointF;->y:F

    add-float/2addr v3, p3

    iput v3, v2, Landroid/graphics/PointF;->y:F

    .line 379
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected updateBoundingRect(FF)V
    .locals 4
    .param p1, "oldWidth"    # F
    .param p2, "newWidth"    # F

    .prologue
    .line 118
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 119
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    sub-float v2, p2, p1

    const v3, 0x40855555

    mul-float/2addr v2, v3

    float-to-int v1, v2

    .line 120
    .local v1, "offset":I
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 121
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v1

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 122
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v3, v1, 0x2

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 123
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v3, v1, 0x2

    add-int/2addr v2, v3

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 124
    invoke-super {p0, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 125
    return-void
.end method

.method protected writeAppearanceStream(Lcom/cerience/reader/render/XYRect;)[B
    .locals 10
    .param p1, "userRect"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v9, 0x20

    const/4 v7, 0x4

    const/16 v8, 0xa

    const/16 v6, 0x64

    .line 281
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 282
    .local v2, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Ljava/io/DataOutputStream;

    invoke-direct {v3, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 284
    .local v3, "dos":Ljava/io/DataOutputStream;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->getStreamRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    .line 285
    .local v0, "apRef":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v3, v9}, Ljava/io/DataOutputStream;->write(I)V

    .line 287
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 288
    const-string v5, " obj\n"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 289
    const-string v5, "<<"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 291
    const-string v5, "/Type/XObject"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 292
    const-string v5, "/Subtype/Form"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 293
    const-string v5, "/FormType 1"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 295
    const-string v5, "/Matrix"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 296
    const/16 v5, 0x5b

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 297
    const-string v5, "1.0 0.0 0.0 1.0 "

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 298
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->x:I

    neg-int v5, v5

    invoke-static {v5, v7, v6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 299
    invoke-virtual {v3, v9}, Ljava/io/DataOutputStream;->write(I)V

    .line 300
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    neg-int v5, v5

    invoke-static {v5, v7, v6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 301
    const/16 v5, 0x5d

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->write(I)V

    .line 303
    const-string v5, "/Resources"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 304
    const-string v5, "<<"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 305
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getResourceList()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 306
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    if-eq v5, v6, :cond_0

    .line 307
    const-string v5, "/ExtGState"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 308
    const-string v5, "<<"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 309
    const-string v5, "/R0"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 310
    const-string v5, "<<"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 311
    const-string v5, "/CA "

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 312
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    invoke-static {v5, v8, v6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 313
    const-string v5, "/ca "

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 314
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    invoke-static {v5, v8, v6}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 315
    const-string v5, "/AIS false"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 316
    const-string v5, "/Type/ExtGState"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 317
    const-string v5, ">>"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 318
    const-string v5, ">>"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 320
    :cond_0
    const-string v5, ">>"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 322
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    if-eq v5, v6, :cond_1

    .line 323
    const-string v5, "/Group<</S/Transparency>>"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 326
    :cond_1
    const-string v5, "/BBox"

    invoke-virtual {p0, v3, v5, p1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeRect(Ljava/io/DataOutputStream;Ljava/lang/String;Lcom/cerience/reader/render/XYRect;)V

    .line 327
    const-string v5, "/Filter/FlateDecode"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 329
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->createAppearanceStream()Ljava/lang/String;

    move-result-object v1

    .line 330
    .local v1, "appearances":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-static {v5}, Lcom/cerience/reader/cpdf/PdfUtils;->deflate([B)[B

    move-result-object v4

    .line 332
    .local v4, "stream":[B
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/XRef;->isEncrypted()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 333
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v6

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v7

    invoke-virtual {v5, v4, v6, v7}, Lcom/cerience/reader/pdf/XRef;->encryptData([BII)[B

    move-result-object v4

    .line 335
    :cond_2
    const-string v5, "/Length "

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 336
    array-length v5, v4

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 337
    const-string v5, ">>"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 338
    const-string v5, "stream\n"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 339
    invoke-virtual {v3, v4}, Ljava/io/DataOutputStream;->write([B)V

    .line 340
    invoke-virtual {v3, v8}, Ljava/io/DataOutputStream;->write(I)V

    .line 341
    const-string v5, "endstream\n"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 342
    const-string v5, "endobj\n"

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->flush()V

    .line 345
    invoke-virtual {v3}, Ljava/io/DataOutputStream;->close()V

    .line 346
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 347
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 348
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    return-object v5
.end method

.method protected writeDictEntries(Ljava/io/DataOutputStream;)V
    .locals 6
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v5, 0x64

    .line 253
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->writeDictEntries(Ljava/io/DataOutputStream;)V

    .line 255
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->author:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->author:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 256
    const-string v1, "/T"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 257
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->author:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 259
    :cond_0
    iget-wide v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->creationDate:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    .line 260
    const-string v1, "/CreationDate"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 261
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    iget-wide v2, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->creationDate:J

    invoke-virtual {v1, v2, v3, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfLongDate(JLjava/io/DataOutput;)V

    .line 263
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getSubject()Ljava/lang/String;

    move-result-object v0

    .line 264
    .local v0, "subject":Ljava/lang/String;
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 265
    const-string v1, "/Subj"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 266
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->ectx:Lcom/cerience/reader/cpdf/EncryptionContext;

    invoke-virtual {v1, v0, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 269
    :cond_2
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    if-eq v1, v5, :cond_3

    .line 270
    const-string v1, "/CA "

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 271
    iget v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->opacity:I

    const/16 v2, 0xa

    invoke-static {v1, v2, v5}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->intToFloatString(III)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 273
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-static {v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->access$0(Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 274
    const-string v1, "/AP<</N "

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 275
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->appearanceRefs:Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;

    invoke-static {v1}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->access$0(Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;)Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 276
    const-string v1, ">>"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 278
    :cond_4
    return-void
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
    .line 247
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 248
    .local v0, "userRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->writeAppearanceStream(Lcom/cerience/reader/render/XYRect;)[B

    move-result-object v1

    return-object v1
.end method
