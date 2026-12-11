.class abstract Lcom/cerience/reader/pdf/OutputDev;
.super Ljava/lang/Object;
.source "OutputDev.java"


# static fields
.field public static MAX_SMALL_IMAGE_COUNT:I

.field public static MAX_SMALL_IMAGE_SIZE:I


# instance fields
.field private defCTM:[F

.field private defICTM:[F

.field private numSmallImages:I

.field public pdfObserver:Lcom/cerience/reader/render/PDFObserver;

.field public pdfRender:Lcom/cerience/reader/pdf/CpdfRender;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 25
    const/16 v0, 0x19

    sput v0, Lcom/cerience/reader/pdf/OutputDev;->MAX_SMALL_IMAGE_COUNT:I

    .line 26
    const/16 v0, 0x640

    sput v0, Lcom/cerience/reader/pdf/OutputDev;->MAX_SMALL_IMAGE_SIZE:I

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x6

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    .line 32
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    .line 20
    return-void
.end method


# virtual methods
.method axialShadedFill(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxAxialShading;)Z
    .locals 1
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "shading"    # Lcom/cerience/reader/pdf/GfxAxialShading;

    .prologue
    .line 452
    const/4 v0, 0x0

    return v0
.end method

.method beginString(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/String;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    .line 503
    return-void
.end method

.method beginStringOp(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 491
    return-void
.end method

.method beginTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;[FLcom/cerience/reader/pdf/GfxColorSpace;ZZZ)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bbox"    # [F
    .param p3, "blendingColorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p4, "isolated"    # Z
    .param p5, "knockout"    # Z
    .param p6, "forSoftMask"    # Z

    .prologue
    .line 678
    return-void
.end method

.method beginType3Char(Lcom/cerience/reader/pdf/GfxState;IIIII[II)Z
    .locals 1
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "dx"    # I
    .param p5, "dy"    # I
    .param p6, "code"    # I
    .param p7, "u"    # [I
    .param p8, "uLen"    # I

    .prologue
    .line 559
    const/4 v0, 0x0

    return v0
.end method

.method cancelled()Z
    .locals 1

    .prologue
    .line 710
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    if-eqz v0, :cond_0

    .line 711
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-interface {v0}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v0

    .line 713
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method checkPageSlice(Lcom/cerience/reader/pdf/Page;IIIZZIIIIZLcom/cerience/reader/pdf/Catalog;)Z
    .locals 1
    .param p1, "page"    # Lcom/cerience/reader/pdf/Page;
    .param p2, "hDPI"    # I
    .param p3, "vDPI"    # I
    .param p4, "rotate"    # I
    .param p5, "useMediaBox"    # Z
    .param p6, "crop"    # Z
    .param p7, "sliceX"    # I
    .param p8, "sliceY"    # I
    .param p9, "sliceW"    # I
    .param p10, "sliceH"    # I
    .param p11, "printing"    # Z
    .param p12, "catalog"    # Lcom/cerience/reader/pdf/Catalog;

    .prologue
    .line 139
    const/4 v0, 0x1

    return v0
.end method

.method clearSoftMask(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 693
    return-void
.end method

.method clip(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 470
    return-void
.end method

.method clipToStrokePath(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 483
    return-void
.end method

.method drawChar(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "dx"    # F
    .param p5, "dy"    # F
    .param p6, "originX"    # F
    .param p7, "originY"    # F
    .param p8, "glyph"    # C
    .param p9, "nBytes"    # I
    .param p10, "text"    # C

    .prologue
    .line 518
    return-void
.end method

.method drawCharFast(Lcom/cerience/reader/pdf/GfxState;FFFCC)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "dx"    # F
    .param p5, "text"    # C
    .param p6, "glyph"    # C

    .prologue
    .line 536
    return-void
.end method

.method drawCharType3(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC[F)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "dx"    # F
    .param p5, "dy"    # F
    .param p6, "originX"    # F
    .param p7, "originY"    # F
    .param p8, "glyph"    # C
    .param p9, "nBytes"    # I
    .param p10, "text"    # C
    .param p11, "transform"    # [F

    .prologue
    .line 530
    return-void
.end method

.method drawForm(Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0
    .param p1, "id"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 661
    return-void
.end method

.method drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 4
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "ref"    # Ljava/lang/Object;
    .param p3, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "colorMap"    # Lcom/cerience/reader/pdf/GfxImageColorMap;
    .param p7, "maskColors"    # [I
    .param p8, "inlineImg"    # Z
    .param p9, "bAddToList"    # Z

    .prologue
    .line 604
    if-eqz p8, :cond_0

    .line 605
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 606
    invoke-virtual {p6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getNumPixelComps()I

    move-result v2

    mul-int/2addr v2, p4

    .line 607
    invoke-virtual {p6}, Lcom/cerience/reader/pdf/GfxImageColorMap;->getBits()I

    move-result v3

    mul-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x7

    div-int/lit8 v2, v2, 0x8

    .line 606
    mul-int v1, p5, v2

    .line 608
    .local v1, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_1

    .line 611
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 613
    .end local v0    # "i":I
    .end local v1    # "n":I
    :cond_0
    const/4 v2, 0x0

    return-object v2

    .line 609
    .restart local v0    # "i":I
    .restart local v1    # "n":I
    :cond_1
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 608
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method drawImageMask(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IIZZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 3
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "ref"    # Ljava/lang/Object;
    .param p3, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "invert"    # Z
    .param p7, "inlineImg"    # Z
    .param p8, "bAddToList"    # Z

    .prologue
    .line 583
    if-eqz p7, :cond_0

    .line 584
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 585
    add-int/lit8 v2, p4, 0x7

    div-int/lit8 v2, v2, 0x8

    mul-int v1, p5, v2

    .line 586
    .local v1, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v1, :cond_1

    .line 589
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 591
    .end local v0    # "i":I
    .end local v1    # "n":I
    :cond_0
    const/4 v2, 0x0

    return-object v2

    .line 587
    .restart local v0    # "i":I
    .restart local v1    # "n":I
    :cond_1
    invoke-virtual {p3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 586
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method drawMaskedImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IIZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 11
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "ref"    # Ljava/lang/Object;
    .param p3, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "colorMap"    # Lcom/cerience/reader/pdf/GfxImageColorMap;
    .param p7, "maskStr"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p8, "maskWidth"    # I
    .param p9, "maskHeight"    # I
    .param p10, "maskInvert"    # Z
    .param p11, "bAddToList"    # Z

    .prologue
    .line 624
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v9, p11

    invoke-virtual/range {v0 .. v9}, Lcom/cerience/reader/pdf/OutputDev;->drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;

    move-result-object v10

    .line 625
    .local v10, "imgObj":Lcom/cerience/reader/render/ImageObj;
    return-object v10
.end method

.method drawSoftMaskedImage(Lcom/cerience/reader/render/PDFObserver;Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Z)Lcom/cerience/reader/render/ImageObj;
    .locals 1
    .param p1, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p3, "ref"    # Ljava/lang/Object;
    .param p4, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p5, "width"    # I
    .param p6, "height"    # I
    .param p7, "colorMap"    # Lcom/cerience/reader/pdf/GfxImageColorMap;
    .param p8, "maskStr"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p9, "maskWidth"    # I
    .param p10, "maskHeight"    # I
    .param p11, "maskColorMap"    # Lcom/cerience/reader/pdf/GfxImageColorMap;
    .param p12, "bAddToList"    # Z

    .prologue
    .line 637
    const/4 v0, 0x0

    return-object v0
.end method

.method drawString(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/String;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    .line 542
    return-void
.end method

.method drawStringFast(Lcom/cerience/reader/pdf/GfxState;[C[C[FFI)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "text"    # [C
    .param p3, "glyphs"    # [C
    .param p4, "xPts"    # [F
    .param p5, "yPt"    # F
    .param p6, "numChars"    # I

    .prologue
    .line 548
    return-void
.end method

.method dump()V
    .locals 0

    .prologue
    .line 171
    return-void
.end method

.method endPage()V
    .locals 0

    .prologue
    .line 153
    return-void
.end method

.method endString(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 509
    return-void
.end method

.method endStringOp(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 497
    return-void
.end method

.method endSubPage()V
    .locals 0

    .prologue
    .line 165
    return-void
.end method

.method endTextObject(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 569
    return-void
.end method

.method endTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 681
    return-void
.end method

.method endType3Char(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 566
    return-void
.end method

.method eoClip(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 477
    return-void
.end method

.method eoFill(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 424
    return-void
.end method

.method eoFillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 436
    return-void
.end method

.method fastText()Z
    .locals 1

    .prologue
    .line 207
    const/4 v0, 0x0

    return v0
.end method

.method fill(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 418
    return-void
.end method

.method fillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 430
    return-void
.end method

.method functionShadedFill(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxFunctionShading;)Z
    .locals 1
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "shading"    # Lcom/cerience/reader/pdf/GfxFunctionShading;

    .prologue
    .line 444
    const/4 v0, 0x0

    return v0
.end method

.method getDefCTM()[F
    .locals 1

    .prologue
    .line 177
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    return-object v0
.end method

.method getDefICTM()[F
    .locals 1

    .prologue
    .line 184
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    return-object v0
.end method

.method getNumSmallImages()I
    .locals 1

    .prologue
    .line 90
    iget v0, p0, Lcom/cerience/reader/pdf/OutputDev;->numSmallImages:I

    return v0
.end method

.method incNumSmallImages()V
    .locals 1

    .prologue
    .line 97
    iget v0, p0, Lcom/cerience/reader/pdf/OutputDev;->numSmallImages:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/OutputDev;->numSmallImages:I

    .line 98
    return-void
.end method

.method abstract interpretType3Chars()Z
.end method

.method isSmallTransform(Lcom/cerience/reader/pdf/GfxState;)Z
    .locals 6
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    const/4 v5, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 101
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v0

    .line 102
    .local v0, "ctm":[I
    aget v3, v0, v5

    sget v4, Lcom/cerience/reader/pdf/OutputDev;->MAX_SMALL_IMAGE_SIZE:I

    if-gt v3, v4, :cond_0

    aget v3, v0, v5

    sget v4, Lcom/cerience/reader/pdf/OutputDev;->MAX_SMALL_IMAGE_SIZE:I

    neg-int v4, v4

    if-ge v3, v4, :cond_1

    .line 103
    :cond_0
    aget v3, v0, v2

    sget v4, Lcom/cerience/reader/pdf/OutputDev;->MAX_SMALL_IMAGE_SIZE:I

    if-gt v3, v4, :cond_2

    aget v3, v0, v2

    sget v4, Lcom/cerience/reader/pdf/OutputDev;->MAX_SMALL_IMAGE_SIZE:I

    neg-int v4, v4

    if-lt v3, v4, :cond_2

    .line 104
    :cond_1
    aget v3, v0, v1

    if-nez v3, :cond_2

    const/4 v3, 0x2

    aget v3, v0, v3

    if-nez v3, :cond_2

    .line 102
    :goto_0
    return v1

    :cond_2
    move v1, v2

    goto :goto_0
.end method

.method needNonText()Z
    .locals 1

    .prologue
    .line 83
    const/4 v0, 0x1

    return v0
.end method

.method paintTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;[F)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bbox"    # [F

    .prologue
    .line 685
    return-void
.end method

.method processLink(Lcom/cerience/reader/pdf/Link;Lcom/cerience/reader/pdf/Catalog;)V
    .locals 0
    .param p1, "link"    # Lcom/cerience/reader/pdf/Link;
    .param p2, "catalog"    # Lcom/cerience/reader/pdf/Catalog;

    .prologue
    .line 698
    return-void
.end method

.method psXObject(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 0
    .param p1, "psStream"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "level1Stream"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 669
    return-void
.end method

.method radialShadedFill(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxRadialShading;)Z
    .locals 1
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "shading"    # Lcom/cerience/reader/pdf/GfxRadialShading;

    .prologue
    .line 460
    const/4 v0, 0x0

    return v0
.end method

.method restoreState(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 199
    return-void
.end method

.method saveState(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 193
    return-void
.end method

.method setDefaultCTM([F)V
    .locals 11
    .param p1, "ctm"    # [F

    .prologue
    const/4 v10, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 116
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x6

    if-lt v1, v2, :cond_0

    .line 119
    const/high16 v2, 0x3f800000    # 1.0f

    iget-object v3, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, v3, v6

    iget-object v4, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v4, v4, v9

    mul-float/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v4, v4, v7

    iget-object v5, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v5, v5, v8

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    div-float v0, v2, v3

    .line 120
    .local v0, "det":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    iget-object v3, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, v3, v9

    mul-float/2addr v3, v0

    aput v3, v2, v6

    .line 121
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    iget-object v3, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, v3, v7

    neg-float v3, v3

    mul-float/2addr v3, v0

    aput v3, v2, v7

    .line 122
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    iget-object v3, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, v3, v8

    neg-float v3, v3

    mul-float/2addr v3, v0

    aput v3, v2, v8

    .line 123
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    iget-object v3, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, v3, v6

    mul-float/2addr v3, v0

    aput v3, v2, v9

    .line 124
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    iget-object v3, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, v3, v8

    iget-object v4, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    const/4 v5, 0x5

    aget v4, v4, v5

    mul-float/2addr v3, v4

    iget-object v4, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v4, v4, v9

    iget-object v5, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v5, v5, v10

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v3, v0

    aput v3, v2, v10

    .line 125
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defICTM:[F

    const/4 v3, 0x5

    iget-object v4, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v4, v4, v7

    iget-object v5, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v5, v5, v10

    mul-float/2addr v4, v5

    iget-object v5, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v5, v5, v6

    iget-object v6, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    const/4 v7, 0x5

    aget v6, v6, v7

    mul-float/2addr v5, v6

    sub-float/2addr v4, v5

    mul-float/2addr v4, v0

    aput v4, v2, v3

    .line 126
    return-void

    .line 117
    .end local v0    # "det":F
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/OutputDev;->defCTM:[F

    aget v3, p1, v1

    aput v3, v2, v1

    .line 116
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method setSoftMask(Lcom/cerience/reader/pdf/GfxState;[FZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bbox"    # [F
    .param p3, "alpha"    # Z
    .param p4, "transferFunc"    # Lcom/cerience/reader/pdf/Function;
    .param p5, "backdropColor"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 690
    return-void
.end method

.method startPage(ILcom/cerience/reader/pdf/GfxState;)V
    .locals 1
    .param p1, "pageNum"    # I
    .param p2, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 146
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/OutputDev;->numSmallImages:I

    .line 147
    return-void
.end method

.method startSubPage()V
    .locals 0

    .prologue
    .line 159
    return-void
.end method

.method stroke(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 406
    return-void
.end method

.method stroke(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxRGB;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "rgb"    # Lcom/cerience/reader/pdf/GfxRGB;

    .prologue
    .line 412
    return-void
.end method

.method type3D0(Lcom/cerience/reader/pdf/GfxState;FF)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "wx"    # F
    .param p3, "wy"    # F

    .prologue
    .line 646
    return-void
.end method

.method type3D1(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "wx"    # F
    .param p3, "wy"    # F
    .param p4, "llx"    # F
    .param p5, "lly"    # F
    .param p6, "urx"    # F
    .param p7, "ury"    # F

    .prologue
    .line 653
    return-void
.end method

.method updateAll(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 214
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineDash(Lcom/cerience/reader/pdf/GfxState;)V

    .line 215
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateFlatness(Lcom/cerience/reader/pdf/GfxState;)V

    .line 216
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineJoin(Lcom/cerience/reader/pdf/GfxState;)V

    .line 217
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineCap(Lcom/cerience/reader/pdf/GfxState;)V

    .line 218
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateMiterLimit(Lcom/cerience/reader/pdf/GfxState;)V

    .line 219
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineWidth(Lcom/cerience/reader/pdf/GfxState;)V

    .line 220
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeAdjust(Lcom/cerience/reader/pdf/GfxState;)V

    .line 221
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 222
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 223
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 224
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 225
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateBlendMode(Lcom/cerience/reader/pdf/GfxState;)V

    .line 226
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateFillOpacity(Lcom/cerience/reader/pdf/GfxState;)V

    .line 227
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeOpacity(Lcom/cerience/reader/pdf/GfxState;)V

    .line 228
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateFillOverprint(Lcom/cerience/reader/pdf/GfxState;)V

    .line 229
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeOverprint(Lcom/cerience/reader/pdf/GfxState;)V

    .line 230
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateTransfer(Lcom/cerience/reader/pdf/GfxState;)V

    .line 231
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/OutputDev;->updateFont(Lcom/cerience/reader/pdf/GfxState;)V

    .line 232
    return-void
.end method

.method updateBlendMode(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 311
    return-void
.end method

.method updateCTM(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "m11"    # F
    .param p3, "m12"    # F
    .param p4, "m21"    # F
    .param p5, "m22"    # F
    .param p6, "m31"    # F
    .param p7, "m32"    # F

    .prologue
    .line 239
    return-void
.end method

.method updateCharSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 361
    return-void
.end method

.method updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 299
    return-void
.end method

.method updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 287
    return-void
.end method

.method updateFillOpacity(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 317
    return-void
.end method

.method updateFillOverprint(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 329
    return-void
.end method

.method updateFlatness(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 251
    return-void
.end method

.method updateFont(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 349
    return-void
.end method

.method updateHorizScaling(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 385
    return-void
.end method

.method updateLineCap(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 263
    return-void
.end method

.method updateLineDash(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 245
    return-void
.end method

.method updateLineJoin(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 257
    return-void
.end method

.method updateLineWidth(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 275
    return-void
.end method

.method updateMiterLimit(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 269
    return-void
.end method

.method updateProgress(II)V
    .locals 1
    .param p1, "status"    # I
    .param p2, "progress"    # I

    .prologue
    .line 704
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    if-eqz v0, :cond_0

    .line 705
    iget-object v0, p0, Lcom/cerience/reader/pdf/OutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-interface {v0, p1, p2}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 707
    :cond_0
    return-void
.end method

.method updateRender(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 367
    return-void
.end method

.method updateRise(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 373
    return-void
.end method

.method updateStrokeAdjust(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 281
    return-void
.end method

.method updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 305
    return-void
.end method

.method updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 293
    return-void
.end method

.method updateStrokeOpacity(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 323
    return-void
.end method

.method updateStrokeOverprint(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 335
    return-void
.end method

.method updateTextMat(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 355
    return-void
.end method

.method updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 391
    return-void
.end method

.method updateTextShift(Lcom/cerience/reader/pdf/GfxState;F)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "shift"    # F

    .prologue
    .line 398
    return-void
.end method

.method updateTransfer(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 341
    return-void
.end method

.method updateWordSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 0
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 379
    return-void
.end method

.method abstract upsideDown()Z
.end method

.method abstract useDrawChar()Z
.end method

.method useDrawForm()Z
    .locals 1

    .prologue
    .line 70
    const/4 v0, 0x0

    return v0
.end method

.method useShadedFills()Z
    .locals 1

    .prologue
    .line 62
    const/4 v0, 0x0

    return v0
.end method

.method useTilingPatternFill()Z
    .locals 1

    .prologue
    .line 53
    const/4 v0, 0x0

    return v0
.end method
