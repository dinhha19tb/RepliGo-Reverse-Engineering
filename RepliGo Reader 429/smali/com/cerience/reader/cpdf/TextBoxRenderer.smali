.class public Lcom/cerience/reader/cpdf/TextBoxRenderer;
.super Lcom/cerience/reader/cpdf/DrawingRenderer;
.source "TextBoxRenderer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    }
.end annotation


# static fields
.field protected static final CS_CJKHAN:I = 0x4

.field protected static final CS_JAPANESE:I = 0x3

.field protected static final CS_KOREAN:I = 0x2

.field protected static final CS_LATIN:I = 0x1

.field protected static final CS_NONE:I = 0x0

.field protected static final CS_OTHER:I = 0x5


# instance fields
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

.field defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

.field protected fonts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/cpdf/BaseFont;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 1
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 56
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/DrawingRenderer;-><init>(Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 39
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    .line 57
    return-void
.end method

.method private addChar(CIIIICLcom/cerience/reader/render/TextObj;)V
    .locals 10
    .param p1, "c"    # C
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "dx"    # I
    .param p5, "dy"    # I
    .param p6, "glyph"    # C
    .param p7, "textObj"    # Lcom/cerience/reader/render/TextObj;

    .prologue
    .line 593
    new-instance v0, Lcom/cerience/reader/blocker/CharObj;

    add-int v3, p2, p4

    add-int v4, p3, p5

    add-int v5, p3, p5

    move v1, p2

    move v2, p3

    move v6, p1

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/cerience/reader/blocker/CharObj;-><init>(IIIIICCLcom/cerience/reader/render/TextObj;)V

    .line 594
    .local v0, "charObj":Lcom/cerience/reader/blocker/CharObj;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 595
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/blocker/CharObj;

    .line 596
    .local v9, "prevChar":Lcom/cerience/reader/blocker/CharObj;
    iput-object v9, v0, Lcom/cerience/reader/blocker/CharObj;->prevChar:Lcom/cerience/reader/blocker/CharObj;

    .line 597
    if-eqz v9, :cond_0

    .line 598
    iput-object v0, v9, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    .line 599
    iget v1, v9, Lcom/cerience/reader/blocker/CharObj;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/cerience/reader/blocker/CharObj;->index:I

    .line 602
    .end local v9    # "prevChar":Lcom/cerience/reader/blocker/CharObj;
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 603
    return-void
.end method

.method private getCharSet(Ljava/lang/String;I)I
    .locals 2
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "index"    # I

    .prologue
    .line 300
    invoke-virtual {p1, p2}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    .line 301
    .local v0, "codePoint":I
    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isKoreanChar(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 302
    const/4 v1, 0x2

    .line 309
    :goto_0
    return v1

    .line 303
    :cond_0
    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isJapaneseChar(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 304
    const/4 v1, 0x3

    goto :goto_0

    .line 305
    :cond_1
    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isCJKChar(I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 306
    const/4 v1, 0x4

    goto :goto_0

    .line 307
    :cond_2
    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isUnicodeChar(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 308
    const/4 v1, 0x5

    goto :goto_0

    .line 309
    :cond_3
    const/4 v1, 0x1

    goto :goto_0
.end method

.method private getFontEncoding(I)Ljava/lang/String;
    .locals 1
    .param p1, "charSet"    # I

    .prologue
    .line 321
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 322
    const-string v0, "UniKS-UCS2-H"

    .line 329
    :goto_0
    return-object v0

    .line 323
    :cond_0
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    .line 324
    const-string v0, "UniJIS-UCS2-H"

    goto :goto_0

    .line 325
    :cond_1
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 326
    const-string v0, "UniJIS-UCS2-H"

    goto :goto_0

    .line 327
    :cond_2
    const/4 v0, 0x5

    if-ne p1, v0, :cond_3

    .line 328
    const-string v0, "UniJIS-UCS2-H"

    goto :goto_0

    .line 329
    :cond_3
    const-string v0, "WinAnsiEncoding"

    goto :goto_0
.end method

.method private getFontRsrcName(I)Ljava/lang/String;
    .locals 1
    .param p1, "charSet"    # I

    .prologue
    .line 313
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 314
    const-string v0, "Helv"

    .line 317
    :goto_0
    return-object v0

    .line 315
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 316
    const-string v0, "DroidSansFallback-UniKS-UCS2-H"

    goto :goto_0

    .line 317
    :cond_1
    const-string v0, "DroidSansFallback-UniJIS-UCS2-H"

    goto :goto_0
.end method

.method private hasCJKChars(Ljava/lang/String;)Z
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 381
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 382
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 386
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 383
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isCJKChar(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 384
    const/4 v2, 0x1

    goto :goto_1

    .line 382
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private hasJapaneseChars(Ljava/lang/String;)Z
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 401
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 402
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 406
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 403
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isJapaneseChar(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 404
    const/4 v2, 0x1

    goto :goto_1

    .line 402
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private hasKoreanChars(Ljava/lang/String;)Z
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 391
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 392
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 396
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 393
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isKoreanChar(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 394
    const/4 v2, 0x1

    goto :goto_1

    .line 392
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private hasUnicodeChars(Ljava/lang/String;)Z
    .locals 3
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 411
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 412
    .local v1, "length":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_0

    .line 416
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 413
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->isUnicodeChar(I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 414
    const/4 v2, 0x1

    goto :goto_1

    .line 412
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private isCJKChar(I)Z
    .locals 1
    .param p1, "codePoint"    # I

    .prologue
    .line 351
    const/16 v0, 0x4e00

    if-lt p1, v0, :cond_0

    const v0, 0x9fff

    if-gt p1, v0, :cond_0

    .line 352
    const/4 v0, 0x1

    .line 353
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isJapaneseChar(I)Z
    .locals 2
    .param p1, "codePoint"    # I

    .prologue
    const/4 v0, 0x1

    .line 343
    const/16 v1, 0x3040

    if-lt p1, v1, :cond_1

    const/16 v1, 0x309f

    if-gt p1, v1, :cond_1

    .line 347
    :cond_0
    :goto_0
    return v0

    .line 345
    :cond_1
    const/16 v1, 0x30a0

    if-lt p1, v1, :cond_2

    const/16 v1, 0x30ff

    if-le p1, v1, :cond_0

    .line 347
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isKoreanChar(I)Z
    .locals 2
    .param p1, "codePoint"    # I

    .prologue
    const/4 v0, 0x1

    .line 333
    const/16 v1, 0x1100

    if-lt p1, v1, :cond_1

    const/16 v1, 0x11ff

    if-gt p1, v1, :cond_1

    .line 339
    :cond_0
    :goto_0
    return v0

    .line 335
    :cond_1
    const/16 v1, 0x3130

    if-lt p1, v1, :cond_2

    const/16 v1, 0x318f

    if-le p1, v1, :cond_0

    .line 337
    :cond_2
    const v1, 0xac00

    if-lt p1, v1, :cond_3

    const v1, 0xd7a3

    if-le p1, v1, :cond_0

    .line 339
    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isUnicodeChar(I)Z
    .locals 5
    .param p1, "codePoint"    # I

    .prologue
    const/16 v4, 0xa1

    const/16 v3, 0x20

    const/4 v1, 0x0

    .line 358
    const/16 v2, 0x18

    if-lt p1, v2, :cond_0

    if-lt p1, v3, :cond_1

    const/16 v2, 0x7e

    if-gt p1, v2, :cond_1

    .line 375
    :cond_0
    :goto_0
    return v1

    .line 360
    :cond_1
    if-lt p1, v4, :cond_2

    const/16 v2, 0xff

    if-le p1, v2, :cond_0

    .line 364
    :cond_2
    const/16 v0, 0x18

    .local v0, "i":I
    :goto_1
    if-lt v0, v3, :cond_3

    .line 369
    const/16 v0, 0x80

    :goto_2
    if-lt v0, v4, :cond_4

    .line 375
    const/4 v1, 0x1

    goto :goto_0

    .line 365
    :cond_3
    sget-object v2, Lcom/cerience/reader/pdf/PDFDocEncoding;->enc:[I

    aget v2, v2, v0

    if-eq p1, v2, :cond_0

    .line 364
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 370
    :cond_4
    sget-object v2, Lcom/cerience/reader/pdf/PDFDocEncoding;->enc:[I

    aget v2, v2, v0

    if-eq p1, v2, :cond_0

    .line 369
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private resizeAnnot(II)I
    .locals 3
    .param p1, "bottom"    # I
    .param p2, "maxY"    # I

    .prologue
    .line 575
    sub-int v1, p1, p2

    .line 576
    .local v1, "growSize":I
    iget-object v2, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 577
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v1

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 578
    iget-object v2, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->assignDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 579
    return p1
.end method


# virtual methods
.method addFont(Lcom/cerience/reader/render/FontObj;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 2
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;

    .prologue
    .line 66
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v1, v1, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v0

    .line 67
    .local v0, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    invoke-static {p1, v0}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v1

    return-object v1
.end method

.method protected appendToTextObj(Ljava/lang/String;IILcom/cerience/reader/cpdf/BaseFont;[C[F[IIILcom/cerience/reader/render/TextObj;)V
    .locals 14
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "font"    # Lcom/cerience/reader/cpdf/BaseFont;
    .param p5, "charCodes"    # [C
    .param p6, "glyphWidths"    # [F
    .param p7, "charXs"    # [I
    .param p8, "top"    # I
    .param p9, "baseline"    # I
    .param p10, "textObj"    # Lcom/cerience/reader/render/TextObj;

    .prologue
    .line 553
    invoke-virtual/range {p4 .. p4}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v7

    .line 554
    .local v7, "fontHeight":I
    move/from16 v11, p2

    .local v11, "i":I
    :goto_0
    move/from16 v0, p3

    if-lt v11, v0, :cond_0

    .line 568
    add-int/lit8 v2, p3, -0x1

    aget v2, p6, v2

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-nez v2, :cond_3

    move-object/from16 v0, p4

    move-object/from16 v1, p6

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/BaseFont;->getMissingWidth([F)F

    move-result v2

    :goto_1
    float-to-int v12, v2

    .line 569
    .local v12, "lastCharWidth":I
    add-int/lit8 v2, p3, -0x1

    aget v2, p7, v2

    add-int/2addr v2, v12

    add-int/lit8 v13, v2, 0x1

    .line 570
    .local v13, "lastX":I
    invoke-virtual/range {p4 .. p4}, Lcom/cerience/reader/cpdf/BaseFont;->getSize()F

    move-result v2

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v2, v4

    float-to-int v2, v2

    add-int v2, v2, p8

    move-object/from16 v0, p10

    invoke-virtual {v0, v13, v2}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 571
    return-void

    .line 555
    .end local v12    # "lastCharWidth":I
    .end local v13    # "lastX":I
    :cond_0
    invoke-virtual {p1, v11}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 556
    .local v3, "c":C
    const/16 v2, 0xa

    if-ne v3, v2, :cond_1

    .line 560
    const/16 v2, 0x20

    const/16 v4, 0x20

    aget v5, p7, v11

    move-object/from16 v0, p10

    move/from16 v1, p9

    invoke-virtual {v0, v2, v4, v5, v1}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 561
    aget v4, p7, v11

    const/4 v6, 0x0

    aget-char v8, p5, v11

    move-object v2, p0

    move/from16 v5, p8

    move-object/from16 v9, p10

    invoke-direct/range {v2 .. v9}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->addChar(CIIIICLcom/cerience/reader/render/TextObj;)V

    .line 554
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 563
    :cond_1
    aget-char v2, p5, v11

    aget v4, p7, v11

    move-object/from16 v0, p10

    move/from16 v1, p9

    invoke-virtual {v0, v3, v2, v4, v1}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 564
    aget v2, p6, v11

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-nez v2, :cond_2

    move-object/from16 v0, p4

    move-object/from16 v1, p6

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/BaseFont;->getMissingWidth([F)F

    move-result v10

    .line 565
    .local v10, "curCharWidth":F
    :goto_3
    aget v4, p7, v11

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v2, v10

    float-to-int v6, v2

    aget-char v8, p5, v11

    move-object v2, p0

    move/from16 v5, p8

    move-object/from16 v9, p10

    invoke-direct/range {v2 .. v9}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->addChar(CIIIICLcom/cerience/reader/render/TextObj;)V

    goto :goto_2

    .line 564
    .end local v10    # "curCharWidth":F
    :cond_2
    aget v10, p6, v11

    goto :goto_3

    .line 568
    .end local v3    # "c":C
    :cond_3
    add-int/lit8 v2, p3, -0x1

    aget v2, p6, v2

    goto :goto_1
.end method

.method protected calcInitialTop(Lcom/cerience/reader/render/XYRect;)I
    .locals 1
    .param p1, "rect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 548
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    return v0
.end method

.method public findFirstCharObj(Ljava/util/Vector;I)Lcom/cerience/reader/blocker/CharObj;
    .locals 8
    .param p2, "y"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/CharObj;",
            ">;I)",
            "Lcom/cerience/reader/blocker/CharObj;"
        }
    .end annotation

    .prologue
    .line 195
    .local p1, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    const/4 v2, 0x0

    .line 196
    .local v2, "minCharObj":Lcom/cerience/reader/blocker/CharObj;
    const/4 v0, 0x0

    .line 197
    .local v0, "curY":I
    const v3, 0x7fffffff

    .line 198
    .local v3, "minDist":I
    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 217
    :cond_1
    return-object v2

    .line 198
    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/blocker/CharObj;

    .line 200
    .local v4, "obj":Lcom/cerience/reader/blocker/CharObj;
    iget v6, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-eq v0, v6, :cond_0

    .line 202
    iget v6, v4, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    if-gt p2, v6, :cond_3

    .line 203
    iget v6, v4, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    sub-int v1, v6, p2

    .line 208
    .local v1, "dist":I
    :goto_1
    if-gt v1, v3, :cond_1

    .line 211
    move v3, v1

    .line 212
    move-object v2, v4

    .line 213
    iget v0, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    goto :goto_0

    .line 204
    .end local v1    # "dist":I
    :cond_3
    iget v6, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-lt p2, v6, :cond_4

    .line 205
    iget v6, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    sub-int v1, p2, v6

    .restart local v1    # "dist":I
    goto :goto_1

    .line 207
    .end local v1    # "dist":I
    :cond_4
    iget v6, v4, Lcom/cerience/reader/blocker/CharObj;->yBegin:I

    sub-int v6, p2, v6

    iget v7, v4, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    sub-int/2addr v7, p2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    .restart local v1    # "dist":I
    goto :goto_1
.end method

.method public getCharObjPos(II)I
    .locals 8
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    const v7, 0x7fffffff

    const/16 v6, 0xa

    .line 154
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v0

    .line 155
    .local v0, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v5

    if-nez v5, :cond_1

    .line 156
    const/4 v2, 0x0

    .line 189
    :cond_0
    :goto_0
    return v2

    .line 157
    :cond_1
    if-eq p1, v7, :cond_2

    if-ne p2, v7, :cond_3

    .line 158
    :cond_2
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v5

    mul-int/lit8 v2, v5, 0x2

    goto :goto_0

    .line 161
    :cond_3
    invoke-virtual {p0, v0, p2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->findFirstCharObj(Ljava/util/Vector;I)Lcom/cerience/reader/blocker/CharObj;

    move-result-object v1

    .line 162
    .local v1, "obj":Lcom/cerience/reader/blocker/CharObj;
    const/4 v3, 0x0

    .line 163
    .local v3, "prevObj":Lcom/cerience/reader/blocker/CharObj;
    iget v4, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    .line 164
    .local v4, "yEnd":I
    const/4 v2, -0x1

    .line 166
    .local v2, "pos":I
    :goto_1
    if-eqz v1, :cond_4

    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->yEnd:I

    if-eq v5, v4, :cond_5

    .line 186
    :cond_4
    :goto_2
    const/4 v5, -0x1

    if-ne v2, v5, :cond_0

    .line 187
    iget v5, v3, Lcom/cerience/reader/blocker/CharObj;->index:I

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v2, v5, 0x1

    goto :goto_0

    .line 167
    :cond_5
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    if-gt p1, v5, :cond_6

    .line 168
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->index:I

    mul-int/lit8 v2, v5, 0x2

    .line 169
    if-eqz v3, :cond_4

    iget-char v5, v3, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-eq v5, v6, :cond_4

    .line 171
    iget v5, v3, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    sub-int v5, p1, v5

    iget v6, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v6, p1

    if-ge v5, v6, :cond_4

    .line 172
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->index:I

    add-int/lit8 v5, v5, -0x1

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v2, v5, 0x1

    .line 173
    goto :goto_2

    .line 174
    :cond_6
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    if-gt p1, v5, :cond_7

    .line 175
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->index:I

    mul-int/lit8 v2, v5, 0x2

    .line 176
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int v5, p1, v5

    iget v6, v1, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    sub-int/2addr v6, p1

    if-le v5, v6, :cond_4

    .line 177
    add-int/lit8 v2, v2, 0x1

    .line 178
    goto :goto_2

    .line 179
    :cond_7
    iget-char v5, v1, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-ne v5, v6, :cond_8

    .line 180
    iget v5, v1, Lcom/cerience/reader/blocker/CharObj;->index:I

    mul-int/lit8 v2, v5, 0x2

    .line 181
    goto :goto_2

    .line 183
    :cond_8
    move-object v3, v1

    .line 184
    iget-object v1, v1, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_1
.end method

.method public getCharObjRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 14
    .param p1, "pos"    # I

    .prologue
    const/16 v11, 0xa

    const/4 v10, 0x0

    const/4 v12, 0x1

    .line 109
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharObjs()Ljava/util/Vector;

    move-result-object v0

    .line 110
    .local v0, "chObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/CharObj;>;"
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v9

    if-nez v9, :cond_2

    .line 112
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 113
    .local v8, "textR":Lcom/cerience/reader/render/XYRect;
    iget v4, v8, Lcom/cerience/reader/render/XYRect;->x:I

    .line 114
    .local v4, "left":I
    iget-object v9, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v9, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getHorzAlignment()I

    move-result v9

    if-ne v9, v12, :cond_1

    .line 115
    iget v9, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget v10, v8, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v10, v10, 0x2

    add-int v4, v9, v10

    .line 118
    :cond_0
    :goto_0
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    iget v10, v8, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v11

    invoke-virtual {v11}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v11

    invoke-direct {v9, v4, v10, v12, v11}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 144
    .end local v4    # "left":I
    .end local v8    # "textR":Lcom/cerience/reader/render/XYRect;
    :goto_1
    return-object v9

    .line 116
    .restart local v4    # "left":I
    .restart local v8    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_1
    iget-object v9, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v9, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getHorzAlignment()I

    move-result v9

    const/4 v10, 0x2

    if-ne v9, v10, :cond_0

    .line 117
    iget v9, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget v10, v8, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v4, v9, v10

    goto :goto_0

    .line 120
    .end local v4    # "left":I
    .end local v8    # "textR":Lcom/cerience/reader/render/XYRect;
    :cond_2
    div-int/lit8 v3, p1, 0x2

    .line 121
    .local v3, "index":I
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v9

    if-ge v3, v9, :cond_4

    .line 123
    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/blocker/CharObj;

    .line 124
    .local v6, "obj":Lcom/cerience/reader/blocker/CharObj;
    iget-object v7, v6, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    .line 125
    .local v7, "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v9, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v9, Lcom/cerience/reader/render/XYRect;->height:I

    .line 126
    .local v2, "height":I
    iget-char v9, v6, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-ne v9, v11, :cond_3

    rem-int/lit8 v9, p1, 0x2

    if-eqz v9, :cond_3

    .line 128
    invoke-virtual {v0, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 129
    .local v1, "firstObj":Lcom/cerience/reader/blocker/CharObj;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v9

    invoke-virtual {v9, v10}, Lcom/cerience/reader/cpdf/BaseFont;->getLineSpacing(I)I

    move-result v5

    .line 130
    .local v5, "lineSpacing":I
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    iget v10, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget-object v11, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v11, v5

    invoke-direct {v9, v10, v11, v12, v2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto :goto_1

    .line 132
    .end local v1    # "firstObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v5    # "lineSpacing":I
    :cond_3
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    iget v10, v6, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget-object v11, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->y:I

    iget v12, v6, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget v13, v6, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    sub-int/2addr v12, v13

    add-int/lit8 v12, v12, 0x1

    invoke-direct {v9, v10, v11, v12, v2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto :goto_1

    .line 135
    .end local v2    # "height":I
    .end local v6    # "obj":Lcom/cerience/reader/blocker/CharObj;
    .end local v7    # "textObj":Lcom/cerience/reader/render/TextObj;
    :cond_4
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    invoke-virtual {v0, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/blocker/CharObj;

    .line 136
    .restart local v6    # "obj":Lcom/cerience/reader/blocker/CharObj;
    iget-object v7, v6, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    .line 137
    .restart local v7    # "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v9, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v2, v9, Lcom/cerience/reader/render/XYRect;->height:I

    .line 138
    .restart local v2    # "height":I
    iget-char v9, v6, Lcom/cerience/reader/blocker/CharObj;->unicodeValue:C

    if-ne v9, v11, :cond_5

    .line 140
    invoke-virtual {v0, v10}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/blocker/CharObj;

    .line 141
    .restart local v1    # "firstObj":Lcom/cerience/reader/blocker/CharObj;
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFont()Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v9

    invoke-virtual {v9, v10}, Lcom/cerience/reader/cpdf/BaseFont;->getLineSpacing(I)I

    move-result v5

    .line 142
    .restart local v5    # "lineSpacing":I
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    iget v10, v1, Lcom/cerience/reader/blocker/CharObj;->xBegin:I

    iget-object v11, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v11, v5

    invoke-direct {v9, v10, v11, v12, v2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    goto/16 :goto_1

    .line 144
    .end local v1    # "firstObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v5    # "lineSpacing":I
    :cond_5
    new-instance v9, Lcom/cerience/reader/render/XYRect;

    iget v10, v6, Lcom/cerience/reader/blocker/CharObj;->xEnd:I

    iget-object v11, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v11, v11, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v9, v10, v11, v12, v2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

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
    .line 583
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getContents()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 584
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 585
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 586
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    .line 589
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    return-object v0
.end method

.method getDefaultFont()Lcom/cerience/reader/cpdf/BaseFont;
    .locals 1

    .prologue
    .line 101
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    return-object v0
.end method

.method getFont()Lcom/cerience/reader/cpdf/BaseFont;
    .locals 2

    .prologue
    .line 95
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    .line 97
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    goto :goto_0
.end method

.method getFontSize()F
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getFontSize()F

    move-result v0

    return v0
.end method

.method getFonts()Ljava/util/ArrayList;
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
    .line 71
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getTextRect()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method protected makeFontSpan(III)Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    .locals 8
    .param p1, "charSet"    # I
    .param p2, "start"    # I
    .param p3, "end"    # I

    .prologue
    .line 279
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFontRsrcName(I)Ljava/lang/String;

    move-result-object v1

    .line 280
    .local v1, "name":Ljava/lang/String;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 287
    iget-object v2, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v2, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .line 289
    .local v2, "textBox":Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
    const/4 v3, 0x1

    if-ne p1, v3, :cond_2

    .line 290
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    .line 295
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 296
    new-instance v3, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    invoke-direct {v3, p0, v0, p2, p3}, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;-><init>(Lcom/cerience/reader/cpdf/TextBoxRenderer;Lcom/cerience/reader/cpdf/BaseFont;II)V

    .end local v2    # "textBox":Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
    :goto_1
    return-object v3

    .line 280
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/BaseFont;

    .line 281
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 283
    new-instance v3, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    invoke-direct {v3, p0, v0, p2, p3}, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;-><init>(Lcom/cerience/reader/cpdf/TextBoxRenderer;Lcom/cerience/reader/cpdf/BaseFont;II)V

    goto :goto_1

    .line 292
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v2    # "textBox":Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
    :cond_2
    const-string v3, "DroidSansFallback"

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFontSize()F

    move-result v4

    .line 293
    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFontEncoding(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v2, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v7

    .line 292
    invoke-static {v3, v4, v5, v6, v7}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v0

    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_0
.end method

.method protected makeFontSpans(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 10
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v9, 0x0

    .line 252
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 253
    .local v5, "spans":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;>;"
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->hasCJKChars(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->hasKoreanChars(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->hasJapaneseChars(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 254
    :cond_0
    invoke-direct {p0, p1, v9}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharSet(Ljava/lang/String;I)I

    move-result v1

    .line 255
    .local v1, "curCharSet":I
    const/4 v6, 0x0

    .line 256
    .local v6, "start":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    .line 257
    .local v3, "length":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v3, :cond_1

    .line 266
    invoke-virtual {p0, v1, v6, v3}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->makeFontSpan(III)Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    move-result-object v4

    .line 267
    .local v4, "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    .end local v1    # "curCharSet":I
    .end local v2    # "i":I
    .end local v3    # "length":I
    .end local v6    # "start":I
    :goto_1
    return-object v5

    .line 258
    .end local v4    # "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    .restart local v1    # "curCharSet":I
    .restart local v2    # "i":I
    .restart local v3    # "length":I
    .restart local v6    # "start":I
    :cond_1
    invoke-direct {p0, p1, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getCharSet(Ljava/lang/String;I)I

    move-result v0

    .line 259
    .local v0, "charSet":I
    if-eq v0, v1, :cond_2

    .line 260
    invoke-virtual {p0, v1, v6, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->makeFontSpan(III)Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    move-result-object v4

    .line 261
    .restart local v4    # "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 262
    move v1, v0

    .line 263
    move v6, v2

    .line 257
    .end local v4    # "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 268
    .end local v0    # "charSet":I
    .end local v1    # "curCharSet":I
    .end local v2    # "i":I
    .end local v3    # "length":I
    .end local v6    # "start":I
    :cond_3
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->hasUnicodeChars(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 269
    const/4 v7, 0x5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {p0, v7, v9, v8}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->makeFontSpan(III)Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    move-result-object v4

    .line 270
    .restart local v4    # "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 272
    .end local v4    # "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    :cond_4
    const/4 v7, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {p0, v7, v9, v8}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->makeFontSpan(III)Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    move-result-object v4

    .line 273
    .restart local v4    # "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1
.end method

.method protected renderAppearanceStream(Ljava/io/DataOutputStream;)V
    .locals 10
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/high16 v9, 0x42c80000    # 100.0f

    .line 608
    invoke-super {p0, p1}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderAppearanceStream(Ljava/io/DataOutputStream;)V

    .line 611
    const-string v4, "q\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 613
    invoke-virtual {p0, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderCTM(Ljava/io/DataOutputStream;)V

    .line 618
    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 619
    .local v3, "userRect":Lcom/cerience/reader/render/XYRect;
    new-instance v2, Landroid/graphics/RectF;

    iget v4, v3, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v4, v4

    div-float/2addr v4, v9

    iget v5, v3, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v5, v5

    div-float/2addr v5, v9

    .line 620
    iget v6, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    div-float/2addr v6, v9

    iget v7, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    add-int/lit8 v7, v7, -0x1

    int-to-float v7, v7

    div-float/2addr v7, v9

    .line 619
    invoke-direct {v2, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 621
    .local v2, "rectF":Landroid/graphics/RectF;
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 622
    .local v1, "matrix":Landroid/graphics/Matrix;
    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRotate()I

    move-result v4

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 623
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 625
    invoke-virtual {p0, v2, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderClipBox(Landroid/graphics/RectF;Ljava/io/DataOutputStream;)V

    .line 627
    const-string v4, "0 g\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 628
    const-string v4, "0 G\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 629
    const-string v4, "1 w\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 633
    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->getContents()Ljava/lang/String;

    move-result-object v0

    .line 634
    .local v0, "displayText":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 635
    const-string v4, "BT\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 636
    invoke-virtual {p0, v1, p1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderTextObjsStream(Landroid/graphics/Matrix;Ljava/io/DataOutputStream;)V

    .line 637
    const-string v4, "ET\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 640
    :cond_0
    const-string v4, "Q\n"

    invoke-virtual {p1, v4}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 641
    return-void
.end method

.method renderCTM(Ljava/io/DataOutputStream;)V
    .locals 2
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 700
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRotate()I

    move-result v0

    .line 701
    .local v0, "rotate":I
    const/16 v1, 0x5a

    if-ne v0, v1, :cond_0

    .line 702
    const-string v1, "0 1 -1 0 0 0 cm\n"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 710
    :goto_0
    return-void

    .line 703
    :cond_0
    const/16 v1, 0xb4

    if-ne v0, v1, :cond_1

    .line 704
    const-string v1, "-1 0 0 -1 0 0 cm\n"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_0

    .line 705
    :cond_1
    const/16 v1, 0x10e

    if-ne v0, v1, :cond_2

    .line 706
    const-string v1, "0 -1 1 0 0 0 cm\n"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_0

    .line 708
    :cond_2
    const-string v1, "1 0 0 1 0 0 cm\n"

    invoke-virtual {p1, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto :goto_0
.end method

.method renderClipBox(Landroid/graphics/RectF;Ljava/io/DataOutputStream;)V
    .locals 7
    .param p1, "rectF"    # Landroid/graphics/RectF;
    .param p2, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v5, 0x40000000    # 2.0f

    const/16 v4, 0x20

    const/4 v3, 0x4

    .line 713
    iget-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserBorderWidth()F

    move-result v0

    .line 714
    .local v0, "strokeWidth":F
    iget v1, p1, Landroid/graphics/RectF;->left:F

    mul-float v2, v0, v5

    add-float/2addr v1, v2

    invoke-static {v1, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 715
    invoke-virtual {p2, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 716
    iget v1, p1, Landroid/graphics/RectF;->top:F

    mul-float v2, v0, v5

    add-float/2addr v1, v2

    invoke-static {v1, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 717
    invoke-virtual {p2, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 718
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float v2, v0, v6

    sub-float/2addr v1, v2

    invoke-static {v1, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 719
    invoke-virtual {p2, v4}, Ljava/io/DataOutputStream;->write(I)V

    .line 720
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float v2, v0, v6

    sub-float/2addr v1, v2

    invoke-static {v1, v3}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 721
    const-string v1, " re\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 722
    const-string v1, "W\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 723
    const-string v1, "n\n"

    invoke-virtual {p2, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 724
    return-void
.end method

.method protected renderFont(Lcom/cerience/reader/cpdf/BaseFont;Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 2
    .param p1, "font"    # Lcom/cerience/reader/cpdf/BaseFont;
    .param p2, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 727
    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 728
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 729
    const/16 v0, 0x20

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 730
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/BaseFont;->getSize()F

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfUtils;->fltToNumberStr(FI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 731
    const-string v0, " Tf\n"

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 732
    return-object p1
.end method

.method protected renderOpacity(Ljava/io/DataOutputStream;)V
    .locals 0
    .param p1, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 646
    return-void
.end method

.method protected renderTextColor(ILjava/io/DataOutputStream;)I
    .locals 2
    .param p1, "color"    # I
    .param p2, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 736
    new-instance v0, Lcom/cerience/reader/cpdf/PdfColor;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/PdfColor;-><init>(I)V

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/cpdf/PdfUtils;->renderColorOp(Lcom/cerience/reader/cpdf/PdfColor;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 737
    const/16 v0, 0xa

    invoke-virtual {p2, v0}, Ljava/io/DataOutputStream;->write(I)V

    .line 738
    return p1
.end method

.method protected renderTextObjs()Ljava/util/Vector;
    .locals 10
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
    .line 234
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    .line 235
    .local v5, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    iget-object v7, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->charObjs:Ljava/util/Vector;

    invoke-virtual {v7}, Ljava/util/Vector;->removeAllElements()V

    .line 237
    iget-object v7, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfAnnot;->getContents()Ljava/lang/String;

    move-result-object v0

    .line 238
    .local v0, "displayText":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    .line 248
    :cond_0
    return-object v5

    .line 241
    :cond_1
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->makeFontSpans(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 242
    .local v1, "fontSpans":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;>;"
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 243
    .local v6, "textRect":Lcom/cerience/reader/render/XYRect;
    new-instance v2, Landroid/graphics/PointF;

    iget v7, v6, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v7, v7

    iget v8, v6, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v8, v8

    invoke-direct {v2, v7, v8}, Landroid/graphics/PointF;-><init>(FF)V

    .line 244
    .local v2, "renderPoint":Landroid/graphics/PointF;
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;

    .line 245
    .local v3, "span":Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;
    iget v8, v3, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->start:I

    iget v9, v3, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->end:I

    invoke-virtual {v0, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 246
    .local v4, "text":Ljava/lang/String;
    iget-object v8, v3, Lcom/cerience/reader/cpdf/TextBoxRenderer$FontSpan;->font:Lcom/cerience/reader/cpdf/BaseFont;

    invoke-virtual {p0, v4, v8, v2, v5}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderTextString(Ljava/lang/String;Lcom/cerience/reader/cpdf/BaseFont;Landroid/graphics/PointF;Ljava/util/Vector;)V

    goto :goto_0
.end method

.method protected renderTextObjsStream(Landroid/graphics/Matrix;Ljava/io/DataOutputStream;)V
    .locals 23
    .param p1, "matrix"    # Landroid/graphics/Matrix;
    .param p2, "dos"    # Ljava/io/DataOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 650
    const/4 v5, 0x0

    .line 652
    .local v5, "curFont":Lcom/cerience/reader/cpdf/BaseFont;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v9

    .line 653
    .local v9, "pageNum":I
    const/16 v19, 0x2

    move/from16 v0, v19

    new-array v12, v0, [F

    .line 654
    .local v12, "pts":[F
    const/high16 v14, -0x1000000

    .line 655
    .local v14, "textColor":I
    const/4 v3, 0x0

    .line 657
    .local v3, "ascent":I
    const/4 v10, 0x0

    .line 658
    .local v10, "prevX":I
    const/4 v11, 0x0

    .line 659
    .local v11, "prevY":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :cond_0
    :goto_0
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-nez v20, :cond_1

    .line 697
    return-void

    .line 659
    :cond_1
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/render/RenderObj;

    .line 660
    .local v8, "obj":Lcom/cerience/reader/render/RenderObj;
    instance-of v0, v8, Lcom/cerience/reader/render/TextObj;

    move/from16 v20, v0

    if-eqz v20, :cond_0

    move-object v15, v8

    .line 661
    check-cast v15, Lcom/cerience/reader/render/TextObj;

    .line 662
    .local v15, "textObj":Lcom/cerience/reader/render/TextObj;
    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v7, v0, Lcom/cerience/reader/render/FontObj;->hashCode:I

    .line 663
    .local v7, "hashCode":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :cond_2
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-nez v21, :cond_5

    .line 674
    :cond_3
    :goto_1
    invoke-virtual {v15}, Lcom/cerience/reader/render/TextObj;->getColor()I

    move-result v20

    move/from16 v0, v20

    if-eq v14, v0, :cond_4

    .line 675
    invoke-virtual {v15}, Lcom/cerience/reader/render/TextObj;->getColor()I

    move-result v20

    move-object/from16 v0, p0

    move/from16 v1, v20

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderTextColor(ILjava/io/DataOutputStream;)I

    move-result v14

    .line 679
    :cond_4
    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v20, v0

    add-int v4, v20, v3

    .line 680
    .local v4, "baseline":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    move-object/from16 v20, v0

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-object/from16 v20, v0

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v20

    iget-object v0, v15, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v21, v0

    move-object/from16 v0, v20

    move/from16 v1, v21

    invoke-virtual {v0, v1, v4, v9}, Lcom/cerience/reader/pdf/CpdfRender;->cvtDevToScaledUser(III)Lcom/cerience/reader/render/XYPoint;

    move-result-object v18

    .line 681
    .local v18, "userPt":Lcom/cerience/reader/render/XYPoint;
    const/16 v20, 0x0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v21, v0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v12, v20

    .line 682
    const/16 v20, 0x1

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v21, v0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    aput v21, v12, v20

    .line 683
    move-object/from16 v0, p1

    invoke-virtual {v0, v12}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 684
    const/16 v20, 0x0

    aget v20, v12, v20

    move/from16 v0, v20

    float-to-int v0, v0

    move/from16 v16, v0

    .line 685
    .local v16, "textX":I
    const/16 v20, 0x1

    aget v20, v12, v20

    move/from16 v0, v20

    float-to-int v0, v0

    move/from16 v17, v0

    .line 686
    .local v17, "textY":I
    sub-int v20, v16, v10

    const/16 v21, 0x4

    const/16 v22, 0x64

    invoke-static/range {v20 .. v22}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, p2

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 687
    const/16 v20, 0x20

    move-object/from16 v0, p2

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->write(I)V

    .line 688
    sub-int v20, v17, v11

    const/16 v21, 0x4

    const/16 v22, 0x64

    invoke-static/range {v20 .. v22}, Lcom/cerience/reader/cpdf/PdfUtils;->intToNumberStr(III)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, p2

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 689
    const-string v20, " Td\n"

    move-object/from16 v0, p2

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 690
    move/from16 v10, v16

    .line 691
    move/from16 v11, v17

    .line 692
    new-instance v13, Ljava/lang/String;

    invoke-virtual {v15}, Lcom/cerience/reader/render/TextObj;->getStringBuffer()[C

    move-result-object v20

    move-object/from16 v0, v20

    invoke-direct {v13, v0}, Ljava/lang/String;-><init>([C)V

    .line 693
    .local v13, "text":Ljava/lang/String;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/BaseFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v20

    const/16 v21, 0x0

    move-object/from16 v0, v20

    move/from16 v1, v21

    invoke-static {v13, v0, v1}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, p2

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 694
    const-string v20, " Tj\n"

    move-object/from16 v0, p2

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 663
    .end local v4    # "baseline":I
    .end local v13    # "text":Ljava/lang/String;
    .end local v16    # "textX":I
    .end local v17    # "textY":I
    .end local v18    # "userPt":Lcom/cerience/reader/render/XYPoint;
    :cond_5
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/cpdf/BaseFont;

    .line 664
    .local v6, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/BaseFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v21

    move-object/from16 v0, v21

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->hashCode:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-ne v0, v7, :cond_2

    .line 665
    if-eq v5, v6, :cond_3

    .line 666
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v6, v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderFont(Lcom/cerience/reader/cpdf/BaseFont;Ljava/io/DataOutputStream;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v5

    .line 667
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/BaseFont;->getAscent()I

    move-result v3

    .line 670
    goto/16 :goto_1
.end method

.method protected renderTextString(Ljava/lang/String;Lcom/cerience/reader/cpdf/BaseFont;Landroid/graphics/PointF;Ljava/util/Vector;)V
    .locals 32
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "font"    # Lcom/cerience/reader/cpdf/BaseFont;
    .param p3, "renderPoint"    # Landroid/graphics/PointF;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/BaseFont;",
            "Landroid/graphics/PointF;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/TextObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 420
    .local p4, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    move-object/from16 v28, v0

    check-cast v28, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .line 421
    .local v28, "textBox":Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
    const/16 v17, 0x0

    .line 422
    .local v17, "curX":F
    const/4 v10, 0x0

    .line 424
    .local v10, "topY":I
    const/4 v2, 0x1

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/BaseFont;->mapToCharCode(Ljava/lang/String;Z)[C

    move-result-object v7

    .line 425
    .local v7, "charCodes":[C
    array-length v0, v7

    move/from16 v22, v0

    .line 426
    .local v22, "length":I
    move/from16 v0, v22

    new-array v9, v0, [I

    .line 428
    .local v9, "charXs":[I
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v31

    .line 429
    .local v31, "textRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v29

    .line 431
    .local v29, "textColor":I
    invoke-virtual/range {p4 .. p4}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_1

    const/16 v19, 0x1

    .line 432
    .local v19, "firstChar":Z
    :goto_0
    const/16 v18, 0x0

    .line 433
    .local v18, "done":Z
    :cond_0
    :goto_1
    if-eqz v18, :cond_2

    .line 544
    int-to-float v2, v10

    move-object/from16 v0, p3

    move/from16 v1, v17

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 545
    return-void

    .line 431
    .end local v18    # "done":Z
    .end local v19    # "firstChar":Z
    :cond_1
    const/16 v19, 0x0

    goto :goto_0

    .line 434
    .restart local v18    # "done":Z
    .restart local v19    # "firstChar":Z
    :cond_2
    const/16 v18, 0x1

    .line 437
    move-object/from16 v0, p3

    iget v0, v0, Landroid/graphics/PointF;->x:F

    move/from16 v17, v0

    .line 438
    move-object/from16 v0, p3

    iget v2, v0, Landroid/graphics/PointF;->y:F

    float-to-int v10, v2

    .line 439
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v2

    add-int v13, v10, v2

    .line 441
    .local v13, "bottomY":I
    const/4 v2, 0x0

    move-object/from16 v0, p2

    move/from16 v1, v22

    invoke-virtual {v0, v7, v2, v1}, Lcom/cerience/reader/cpdf/BaseFont;->getGlyphWidths([CII)[F

    move-result-object v8

    .line 443
    .local v8, "glyphWidths":[F
    const/high16 v26, -0x40800000    # -1.0f

    .line 444
    .local v26, "missingCharWidth":F
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v20

    .line 445
    .local v20, "fontHeight":I
    const/4 v2, 0x0

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/cpdf/BaseFont;->getLineSpacing(I)I

    move-result v23

    .line 447
    .local v23, "lineSpacing":I
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/BaseFont;->getAscent()I

    move-result v2

    add-int v11, v10, v2

    .line 448
    .local v11, "baseline":I
    move-object/from16 v0, v31

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v31

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v3, v3, -0x1

    add-int v24, v2, v3

    .line 449
    .local v24, "maxX":I
    move-object/from16 v0, v31

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v31

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v3, v3, -0x1

    add-int v25, v2, v3

    .line 452
    .local v25, "maxY":I
    move/from16 v0, v25

    if-le v13, v0, :cond_3

    .line 453
    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->allowAutoResize()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 455
    move-object/from16 v0, p0

    move/from16 v1, v25

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->resizeAnnot(II)I

    move-result v25

    .line 457
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v31

    .line 462
    :cond_3
    new-instance v30, Lcom/cerience/reader/render/XYRect;

    move/from16 v0, v17

    float-to-int v2, v0

    const/4 v3, 0x0

    move-object/from16 v0, v30

    move/from16 v1, v20

    invoke-direct {v0, v2, v10, v3, v1}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 463
    .local v30, "textObjRect":Lcom/cerience/reader/render/XYRect;
    new-instance v12, Lcom/cerience/reader/render/TextObj;

    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/BaseFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v2

    move-object/from16 v0, v30

    invoke-direct {v12, v0, v2}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V

    .line 464
    .local v12, "textObj":Lcom/cerience/reader/render/TextObj;
    move/from16 v0, v29

    iput v0, v12, Lcom/cerience/reader/render/TextObj;->color:I

    .line 465
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderOpacity(Lcom/cerience/reader/render/RenderObj;)V

    .line 466
    move-object/from16 v0, v31

    invoke-virtual {v12, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 468
    const/16 v21, 0x0

    .line 469
    .local v21, "index":I
    const/4 v4, 0x0

    .line 470
    .local v4, "startIndex":I
    const/4 v14, -0x1

    .line 473
    .local v14, "breakIndex":I
    :goto_2
    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_5

    .line 528
    move/from16 v0, v22

    if-ge v4, v0, :cond_0

    .line 530
    move/from16 v0, v25

    if-le v13, v0, :cond_4

    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->allowAutoResize()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 532
    move-object/from16 v0, p0

    move/from16 v1, v25

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->resizeAnnot(II)I

    move-result v25

    .line 534
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v31

    .line 535
    move-object/from16 v0, v31

    invoke-virtual {v12, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 537
    :cond_4
    add-int/lit8 v14, v22, -0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v5, v22

    move-object/from16 v6, p2

    .line 540
    invoke-virtual/range {v2 .. v12}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->appendToTextObj(Ljava/lang/String;IILcom/cerience/reader/cpdf/BaseFont;[C[F[IIILcom/cerience/reader/render/TextObj;)V

    .line 541
    move-object/from16 v0, p4

    invoke-virtual {v0, v12}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 474
    :cond_5
    const/16 v27, 0x0

    .line 475
    .local v27, "newLine":Z
    move-object/from16 v0, p1

    move/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v15

    .line 476
    .local v15, "ch":C
    aget v16, v8, v21

    .line 477
    .local v16, "charWidth":F
    const/4 v2, 0x0

    cmpl-float v2, v16, v2

    if-nez v2, :cond_7

    .line 478
    const/high16 v2, -0x40800000    # -1.0f

    cmpl-float v2, v26, v2

    if-nez v2, :cond_6

    .line 479
    move-object/from16 v0, p2

    invoke-virtual {v0, v8}, Lcom/cerience/reader/cpdf/BaseFont;->getMissingWidth([F)F

    move-result v26

    .line 480
    :cond_6
    move/from16 v16, v26

    .line 482
    :cond_7
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v2, v2, v17

    float-to-int v2, v2

    aput v2, v9, v21

    .line 484
    const/16 v2, 0xa

    if-ne v15, v2, :cond_d

    .line 485
    move/from16 v14, v21

    .line 486
    const/16 v27, 0x1

    .line 490
    :cond_8
    :goto_3
    add-float v2, v17, v16

    move/from16 v0, v24

    int-to-float v3, v0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_9

    .line 491
    const/16 v27, 0x1

    .line 495
    :cond_9
    if-eqz v27, :cond_e

    if-eqz v19, :cond_a

    const/16 v2, 0xa

    if-ne v15, v2, :cond_e

    .line 497
    :cond_a
    const/4 v2, -0x1

    if-ne v14, v2, :cond_b

    add-int/lit8 v2, v21, -0x1

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 498
    :cond_b
    add-int/lit8 v5, v14, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v6, p2

    invoke-virtual/range {v2 .. v12}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->appendToTextObj(Ljava/lang/String;IILcom/cerience/reader/cpdf/BaseFont;[C[F[IIILcom/cerience/reader/render/TextObj;)V

    .line 499
    move-object/from16 v0, p4

    invoke-virtual {v0, v12}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 501
    move-object/from16 v0, v31

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v0, v2

    move/from16 v17, v0

    .line 502
    add-int v11, v11, v23

    .line 503
    add-int v10, v10, v23

    .line 504
    add-int v13, v13, v23

    .line 506
    move/from16 v0, v25

    if-le v13, v0, :cond_c

    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->allowAutoResize()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 508
    move-object/from16 v0, p0

    move/from16 v1, v25

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->resizeAnnot(II)I

    move-result v25

    .line 510
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getTextRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v31

    .line 513
    :cond_c
    new-instance v30, Lcom/cerience/reader/render/XYRect;

    .end local v30    # "textObjRect":Lcom/cerience/reader/render/XYRect;
    move/from16 v0, v17

    float-to-int v2, v0

    const/4 v3, 0x0

    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v5

    move-object/from16 v0, v30

    invoke-direct {v0, v2, v10, v3, v5}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 514
    .restart local v30    # "textObjRect":Lcom/cerience/reader/render/XYRect;
    new-instance v12, Lcom/cerience/reader/render/TextObj;

    .end local v12    # "textObj":Lcom/cerience/reader/render/TextObj;
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/BaseFont;->getFontObj()Lcom/cerience/reader/render/FontObj;

    move-result-object v2

    move-object/from16 v0, v30

    invoke-direct {v12, v0, v2}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V

    .line 515
    .restart local v12    # "textObj":Lcom/cerience/reader/render/TextObj;
    move/from16 v0, v29

    iput v0, v12, Lcom/cerience/reader/render/TextObj;->color:I

    .line 516
    move-object/from16 v0, v31

    invoke-virtual {v12, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 517
    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderOpacity(Lcom/cerience/reader/render/RenderObj;)V

    .line 518
    add-int/lit8 v4, v14, 0x1

    .line 519
    const/4 v14, -0x1

    .line 521
    move/from16 v21, v4

    .line 526
    :goto_4
    const/16 v19, 0x0

    goto/16 :goto_2

    .line 487
    :cond_d
    const/16 v2, 0x20

    if-ne v15, v2, :cond_8

    .line 488
    move/from16 v14, v21

    goto/16 :goto_3

    .line 523
    :cond_e
    add-float v17, v17, v16

    .line 524
    add-int/lit8 v21, v21, 0x1

    goto :goto_4
.end method

.method public renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;
    .locals 5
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
    .line 222
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->renderTextObjs()Ljava/util/Vector;

    move-result-object v2

    .line 226
    .local v2, "textObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/TextObj;>;"
    iget-object v3, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    invoke-super {p0, v3, p2, p3}, Lcom/cerience/reader/cpdf/DrawingRenderer;->renderToObjects(Lcom/cerience/reader/render/XYRect;IZ)Ljava/util/Vector;

    move-result-object v1

    .line 227
    .local v1, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 230
    return-object v1

    .line 227
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/RenderObj;

    .line 228
    .local v0, "obj":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method setDefaultFont()V
    .locals 6

    .prologue
    .line 60
    iget-object v0, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v0, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    .line 61
    .local v0, "textBox":Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getDefaultFontName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/TextBoxRenderer;->getFontSize()F

    move-result v2

    .line 62
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v3

    iget-object v4, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v4

    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v5

    .line 61
    invoke-static {v1, v2, v3, v4, v5}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Ljava/lang/String;FIILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    .line 63
    return-void
.end method

.method setFontSize(F)V
    .locals 9
    .param p1, "fontSize"    # F

    .prologue
    .line 79
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 80
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    iget-object v6, v5, Lcom/cerience/reader/cpdf/BaseFont;->name:Ljava/lang/String;

    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v5, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v5

    .line 81
    iget-object v7, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    iget-object v7, v7, Lcom/cerience/reader/cpdf/BaseFont;->encoding:Ljava/lang/String;

    iget-object v8, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v8, v8, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v8

    .line 80
    invoke-static {v6, p1, v5, v7, v8}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->defaultFont:Lcom/cerience/reader/cpdf/BaseFont;

    .line 92
    :goto_0
    return-void

    .line 83
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 84
    .local v3, "newFonts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/cpdf/BaseFont;>;"
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v5, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfTextBoxAnnot;->getTextColor()Lcom/cerience/reader/cpdf/PdfColor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfColor;->intValue()I

    move-result v0

    .line 85
    .local v0, "color":I
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfAnnot;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;

    move-result-object v4

    .line 86
    .local v4, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 90
    iput-object v3, p0, Lcom/cerience/reader/cpdf/TextBoxRenderer;->fonts:Ljava/util/ArrayList;

    goto :goto_0

    .line 86
    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/BaseFont;

    .line 87
    .local v1, "font":Lcom/cerience/reader/cpdf/BaseFont;
    iget-object v6, v1, Lcom/cerience/reader/cpdf/BaseFont;->name:Ljava/lang/String;

    iget-object v7, v1, Lcom/cerience/reader/cpdf/BaseFont;->encoding:Ljava/lang/String;

    invoke-static {v6, p1, v0, v7, v4}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v2

    .line 88
    .local v2, "newFont":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1
.end method
