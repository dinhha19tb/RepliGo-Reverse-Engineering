.class public Lcom/cerience/reader/pdf/RenderOutputDev;
.super Lcom/cerience/reader/pdf/OutputDev;
.source "RenderOutputDev.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;,
        Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;,
        Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;
    }
.end annotation


# static fields
.field private static final FASTTEXT_CHARSPACE_FLAG:I = 0x4

.field private static final FASTTEXT_CTM_FLAG:I = 0x1

.field private static final FASTTEXT_FONT_FLAG:I = 0x2

.field private static final FASTTEXT_HORIZSCALING_FLAG:I = 0x80

.field private static final FASTTEXT_NONMARKINGFILL_FLAG:I = 0x100

.field private static final FASTTEXT_NONMARKINGSTROKE_FLAG:I = 0x200

.field private static final FASTTEXT_RENDER_FLAG:I = 0x10

.field private static final FASTTEXT_RISE_FLAG:I = 0x20

.field private static final FASTTEXT_TEXTMAT_FLAG:I = 0x8

.field private static final FASTTEXT_TRUE:I = 0x0

.field private static final FASTTEXT_WORDSPACE_FLAG:I = 0x40

.field public static final GROUP_ANNOTATION:I = 0x1

.field public static final GROUP_NONE:I


# instance fields
.field private annotationObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field private curTextObj:Lcom/cerience/reader/render/TextObj;

.field private groupNum:I

.field private groupType:I

.field private lastFontID:Lcom/cerience/reader/pdf/PDFRef;

.field private lastTextA:I

.field private lastTextB:I

.field private lastTextBaseline:I

.field private lastTextC:I

.field private lastTextD:I

.field private lastTextObj:Lcom/cerience/reader/render/TextObj;

.field private lastTextPosition:I

.field private lastTextRenderMode:I

.field private loadingObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field private maxTextPositionX:I

.field private maxTextPositionY:I

.field private numberObjsRendered:I

.field private numberObjsSized:I

.field private objs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation
.end field

.field private objsSize:I

.field private pageHeight:I

.field private pageWidth:I

.field private renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

.field private smallImageObjs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/ImageObj;",
            ">;"
        }
    .end annotation
.end field

.field private transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "pdfRenderA"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 81
    invoke-direct {p0}, Lcom/cerience/reader/pdf/OutputDev;-><init>()V

    .line 82
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 83
    return-void
.end method

.method private getImageInfo([I)Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;
    .locals 40
    .param p1, "ctm"    # [I

    .prologue
    .line 571
    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x3

    aget v2, p1, v2

    mul-int/2addr v1, v2

    const/4 v2, 0x1

    aget v2, p1, v2

    const/4 v3, 0x2

    aget v3, p1, v3

    mul-int/2addr v2, v3

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-nez v1, :cond_0

    .line 574
    const/4 v1, -0x1

    const-string v2, "Singular CTM in drawImage"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 575
    const/4 v1, 0x0

    .line 693
    :goto_0
    return-object v1

    .line 579
    :cond_0
    const/4 v1, 0x1

    aget v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/4 v2, 0x0

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v1, v2, :cond_4

    const/16 v23, 0x1

    .line 581
    .local v23, "rot":Z
    :goto_1
    if-eqz v23, :cond_5

    .line 582
    const/4 v1, 0x1

    aget v1, p1, v1

    neg-int v1, v1

    int-to-float v0, v1

    move/from16 v34, v0

    .line 584
    .local v34, "xScale":F
    const/4 v1, 0x2

    aget v1, p1, v1

    neg-int v1, v1

    const/4 v2, 0x0

    aget v2, p1, v2

    int-to-long v2, v2

    const/4 v4, 0x3

    aget v4, p1, v4

    int-to-long v4, v4

    mul-long/2addr v2, v4

    const/4 v4, 0x1

    aget v4, p1, v4

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    int-to-float v0, v1

    move/from16 v37, v0

    .line 586
    .local v37, "yScale":F
    const/4 v1, 0x3

    aget v1, p1, v1

    mul-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    div-float v35, v1, v37

    .line 587
    .local v35, "xShear":F
    const/4 v1, 0x0

    aget v1, p1, v1

    neg-int v1, v1

    mul-int/lit8 v1, v1, 0x64

    const/4 v2, 0x1

    aget v2, p1, v2

    div-int/2addr v1, v2

    int-to-float v0, v1

    move/from16 v38, v0

    .line 596
    .local v38, "yShear":F
    :goto_2
    const/4 v1, 0x2

    aget v1, p1, v1

    const/4 v2, 0x4

    aget v2, p1, v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v26, v1, v2

    .line 597
    .local v26, "tx":F
    const/4 v1, 0x3

    aget v1, p1, v1

    const/4 v2, 0x5

    aget v2, p1, v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v27, v1, v2

    .line 608
    .local v27, "ty":F
    invoke-static/range {v34 .. v34}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v25, v1, v2

    .line 609
    .local v25, "scaledWidth":F
    const/4 v1, 0x0

    cmpg-float v1, v34, v1

    if-gez v1, :cond_6

    const/4 v1, -0x1

    :goto_3
    int-to-float v0, v1

    move/from16 v36, v0

    .line 610
    .local v36, "xSign":F
    invoke-static/range {v37 .. v37}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v24, v1, v2

    .line 611
    .local v24, "scaledHeight":F
    const/4 v1, 0x0

    cmpg-float v1, v37, v1

    if-gez v1, :cond_7

    const/4 v1, -0x1

    :goto_4
    int-to-float v0, v1

    move/from16 v39, v0

    .line 614
    .local v39, "ySign":F
    const/16 v28, 0x0

    .line 615
    .local v28, "ulx1":F
    const/16 v29, 0x0

    .line 616
    .local v29, "uly1":F
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v25, v1

    mul-float v31, v36, v1

    .line 617
    .local v31, "urx1":F
    mul-float v1, v38, v31

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v33, v1, v2

    .line 618
    .local v33, "ury1":F
    mul-float v1, v35, v39

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v2, v24, v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float v16, v1, v2

    .line 619
    .local v16, "llx1":F
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v24, v1

    mul-float v1, v1, v39

    mul-float v2, v38, v16

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    add-float v18, v1, v2

    .line 620
    .local v18, "lly1":F
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v25, v1

    mul-float v1, v1, v36

    mul-float v2, v35, v39

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v3, v24, v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    add-float v20, v1, v2

    .line 621
    .local v20, "lrx1":F
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v24, v1

    mul-float v1, v1, v39

    mul-float v2, v38, v20

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    add-float v22, v1, v2

    .line 622
    .local v22, "lry1":F
    if-eqz v23, :cond_8

    .line 623
    add-float v6, v26, v29

    .local v6, "ulx":F
    sub-float v7, v27, v28

    .line 624
    .local v7, "uly":F
    add-float v30, v26, v33

    .local v30, "urx":F
    sub-float v32, v27, v31

    .line 625
    .local v32, "ury":F
    add-float v15, v26, v18

    .local v15, "llx":F
    sub-float v17, v27, v16

    .line 626
    .local v17, "lly":F
    add-float v19, v26, v22

    .local v19, "lrx":F
    sub-float v21, v27, v20

    .line 638
    .local v21, "lry":F
    :goto_5
    cmpg-float v1, v6, v30

    if-gez v1, :cond_c

    cmpg-float v1, v6, v15

    if-gez v1, :cond_a

    cmpg-float v1, v6, v19

    if-gez v1, :cond_9

    move v11, v6

    .line 642
    .local v11, "bx0":F
    :goto_6
    cmpl-float v1, v6, v30

    if-lez v1, :cond_13

    cmpl-float v1, v6, v15

    if-lez v1, :cond_11

    cmpl-float v1, v6, v19

    if-lez v1, :cond_10

    move v12, v6

    .line 646
    .local v12, "bx1":F
    :goto_7
    cmpg-float v1, v7, v32

    if-gez v1, :cond_1a

    cmpg-float v1, v7, v17

    if-gez v1, :cond_18

    cmpg-float v1, v7, v21

    if-gez v1, :cond_17

    move v13, v7

    .line 650
    .local v13, "by0":F
    :goto_8
    cmpl-float v1, v7, v32

    if-lez v1, :cond_21

    cmpl-float v1, v7, v17

    if-lez v1, :cond_1f

    cmpl-float v1, v7, v21

    if-lez v1, :cond_1e

    move v14, v7

    .line 655
    .local v14, "by1":F
    :goto_9
    float-to-double v1, v11

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v11, v1

    .line 656
    float-to-double v1, v13

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v13, v1

    .line 657
    float-to-double v1, v12

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v12, v1

    .line 658
    float-to-double v1, v14

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v14, v1

    .line 659
    sub-float v1, v12, v11

    const/high16 v2, 0x3f800000    # 1.0f

    add-float v10, v1, v2

    .line 660
    .local v10, "bw":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v10, v1

    if-gez v1, :cond_1

    const/high16 v10, 0x3f800000    # 1.0f

    .line 661
    :cond_1
    sub-float v1, v14, v13

    const/high16 v2, 0x3f800000    # 1.0f

    add-float v9, v1, v2

    .line 662
    .local v9, "bh":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, v9, v1

    if-gez v1, :cond_2

    const/high16 v9, 0x3f800000    # 1.0f

    .line 666
    :cond_2
    const/4 v1, 0x0

    cmpg-float v1, v25, v1

    if-lez v1, :cond_3

    const/4 v1, 0x0

    cmpg-float v1, v24, v1

    if-gtz v1, :cond_25

    .line 670
    :cond_3
    const/4 v1, 0x0

    goto/16 :goto_0

    .line 579
    .end local v6    # "ulx":F
    .end local v7    # "uly":F
    .end local v9    # "bh":F
    .end local v10    # "bw":F
    .end local v11    # "bx0":F
    .end local v12    # "bx1":F
    .end local v13    # "by0":F
    .end local v14    # "by1":F
    .end local v15    # "llx":F
    .end local v16    # "llx1":F
    .end local v17    # "lly":F
    .end local v18    # "lly1":F
    .end local v19    # "lrx":F
    .end local v20    # "lrx1":F
    .end local v21    # "lry":F
    .end local v22    # "lry1":F
    .end local v23    # "rot":Z
    .end local v24    # "scaledHeight":F
    .end local v25    # "scaledWidth":F
    .end local v26    # "tx":F
    .end local v27    # "ty":F
    .end local v28    # "ulx1":F
    .end local v29    # "uly1":F
    .end local v30    # "urx":F
    .end local v31    # "urx1":F
    .end local v32    # "ury":F
    .end local v33    # "ury1":F
    .end local v34    # "xScale":F
    .end local v35    # "xShear":F
    .end local v36    # "xSign":F
    .end local v37    # "yScale":F
    .end local v38    # "yShear":F
    .end local v39    # "ySign":F
    :cond_4
    const/16 v23, 0x0

    goto/16 :goto_1

    .line 589
    .restart local v23    # "rot":Z
    :cond_5
    const/4 v1, 0x0

    aget v1, p1, v1

    int-to-float v0, v1

    move/from16 v34, v0

    .line 591
    .restart local v34    # "xScale":F
    const/4 v1, 0x3

    aget v1, p1, v1

    neg-int v1, v1

    const/4 v2, 0x1

    aget v2, p1, v2

    int-to-long v2, v2

    const/4 v4, 0x2

    aget v4, p1, v4

    int-to-long v4, v4

    mul-long/2addr v2, v4

    const/4 v4, 0x0

    aget v4, p1, v4

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    int-to-float v0, v1

    move/from16 v37, v0

    .line 593
    .restart local v37    # "yScale":F
    const/4 v1, 0x2

    aget v1, p1, v1

    neg-int v1, v1

    mul-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    div-float v35, v1, v37

    .line 594
    .restart local v35    # "xShear":F
    const/4 v1, 0x1

    aget v1, p1, v1

    mul-int/lit8 v1, v1, 0x64

    const/4 v2, 0x0

    aget v2, p1, v2

    div-int/2addr v1, v2

    int-to-float v0, v1

    move/from16 v38, v0

    .restart local v38    # "yShear":F
    goto/16 :goto_2

    .line 609
    .restart local v25    # "scaledWidth":F
    .restart local v26    # "tx":F
    .restart local v27    # "ty":F
    :cond_6
    const/4 v1, 0x1

    goto/16 :goto_3

    .line 611
    .restart local v24    # "scaledHeight":F
    .restart local v36    # "xSign":F
    :cond_7
    const/4 v1, 0x1

    goto/16 :goto_4

    .line 628
    .restart local v16    # "llx1":F
    .restart local v18    # "lly1":F
    .restart local v20    # "lrx1":F
    .restart local v22    # "lry1":F
    .restart local v28    # "ulx1":F
    .restart local v29    # "uly1":F
    .restart local v31    # "urx1":F
    .restart local v33    # "ury1":F
    .restart local v39    # "ySign":F
    :cond_8
    add-float v6, v26, v28

    .restart local v6    # "ulx":F
    add-float v7, v27, v29

    .line 629
    .restart local v7    # "uly":F
    add-float v30, v26, v31

    .restart local v30    # "urx":F
    add-float v32, v27, v33

    .line 630
    .restart local v32    # "ury":F
    add-float v15, v26, v16

    .restart local v15    # "llx":F
    add-float v17, v27, v18

    .line 631
    .restart local v17    # "lly":F
    add-float v19, v26, v20

    .restart local v19    # "lrx":F
    add-float v21, v27, v22

    .restart local v21    # "lry":F
    goto/16 :goto_5

    :cond_9
    move/from16 v11, v19

    .line 638
    goto/16 :goto_6

    .line 639
    :cond_a
    cmpg-float v1, v15, v19

    if-gez v1, :cond_b

    move v11, v15

    goto/16 :goto_6

    :cond_b
    move/from16 v11, v19

    goto/16 :goto_6

    .line 640
    :cond_c
    cmpg-float v1, v30, v15

    if-gez v1, :cond_e

    cmpg-float v1, v30, v19

    if-gez v1, :cond_d

    move/from16 v11, v30

    goto/16 :goto_6

    :cond_d
    move/from16 v11, v19

    goto/16 :goto_6

    .line 641
    :cond_e
    cmpg-float v1, v15, v19

    if-gez v1, :cond_f

    move v11, v15

    goto/16 :goto_6

    :cond_f
    move/from16 v11, v19

    goto/16 :goto_6

    .restart local v11    # "bx0":F
    :cond_10
    move/from16 v12, v19

    .line 642
    goto/16 :goto_7

    .line 643
    :cond_11
    cmpl-float v1, v15, v19

    if-lez v1, :cond_12

    move v12, v15

    goto/16 :goto_7

    :cond_12
    move/from16 v12, v19

    goto/16 :goto_7

    .line 644
    :cond_13
    cmpl-float v1, v30, v15

    if-lez v1, :cond_15

    cmpl-float v1, v30, v19

    if-lez v1, :cond_14

    move/from16 v12, v30

    goto/16 :goto_7

    :cond_14
    move/from16 v12, v19

    goto/16 :goto_7

    .line 645
    :cond_15
    cmpl-float v1, v15, v19

    if-lez v1, :cond_16

    move v12, v15

    goto/16 :goto_7

    :cond_16
    move/from16 v12, v19

    goto/16 :goto_7

    .restart local v12    # "bx1":F
    :cond_17
    move/from16 v13, v21

    .line 646
    goto/16 :goto_8

    .line 647
    :cond_18
    cmpg-float v1, v17, v21

    if-gez v1, :cond_19

    move/from16 v13, v17

    goto/16 :goto_8

    :cond_19
    move/from16 v13, v21

    goto/16 :goto_8

    .line 648
    :cond_1a
    cmpg-float v1, v32, v17

    if-gez v1, :cond_1c

    cmpg-float v1, v32, v21

    if-gez v1, :cond_1b

    move/from16 v13, v32

    goto/16 :goto_8

    :cond_1b
    move/from16 v13, v21

    goto/16 :goto_8

    .line 649
    :cond_1c
    cmpg-float v1, v17, v21

    if-gez v1, :cond_1d

    move/from16 v13, v17

    goto/16 :goto_8

    :cond_1d
    move/from16 v13, v21

    goto/16 :goto_8

    .restart local v13    # "by0":F
    :cond_1e
    move/from16 v14, v21

    .line 650
    goto/16 :goto_9

    .line 651
    :cond_1f
    cmpl-float v1, v17, v21

    if-lez v1, :cond_20

    move/from16 v14, v17

    goto/16 :goto_9

    :cond_20
    move/from16 v14, v21

    goto/16 :goto_9

    .line 652
    :cond_21
    cmpl-float v1, v32, v17

    if-lez v1, :cond_23

    cmpl-float v1, v32, v21

    if-lez v1, :cond_22

    move/from16 v14, v32

    goto/16 :goto_9

    :cond_22
    move/from16 v14, v21

    goto/16 :goto_9

    .line 653
    :cond_23
    cmpl-float v1, v17, v21

    if-lez v1, :cond_24

    move/from16 v14, v17

    goto/16 :goto_9

    :cond_24
    move/from16 v14, v21

    goto/16 :goto_9

    .line 673
    .restart local v9    # "bh":F
    .restart local v10    # "bw":F
    .restart local v14    # "by1":F
    :cond_25
    const/4 v8, 0x0

    .line 674
    .local v8, "rotationMirror":I
    const/4 v1, 0x0

    aget v1, p1, v1

    if-nez v1, :cond_28

    const/4 v1, 0x3

    aget v1, p1, v1

    if-nez v1, :cond_28

    .line 676
    const/4 v1, 0x1

    aget v1, p1, v1

    if-lez v1, :cond_26

    const/4 v1, 0x2

    aget v1, p1, v1

    if-lez v1, :cond_26

    .line 677
    const/4 v8, 0x1

    .line 693
    :goto_a
    new-instance v1, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;

    float-to-int v2, v11

    float-to-int v3, v13

    float-to-int v4, v10

    float-to-int v5, v9

    invoke-direct/range {v1 .. v8}, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;-><init>(IIIIFFI)V

    goto/16 :goto_0

    .line 678
    :cond_26
    const/4 v1, 0x1

    aget v1, p1, v1

    if-gez v1, :cond_27

    const/4 v1, 0x2

    aget v1, p1, v1

    if-gez v1, :cond_27

    .line 679
    const/4 v8, 0x2

    goto :goto_a

    .line 681
    :cond_27
    const/4 v8, 0x5

    .line 682
    goto :goto_a

    :cond_28
    const/4 v1, 0x1

    aget v1, p1, v1

    if-nez v1, :cond_2b

    const/4 v1, 0x2

    aget v1, p1, v1

    if-nez v1, :cond_2b

    .line 684
    const/4 v1, 0x0

    aget v1, p1, v1

    if-lez v1, :cond_29

    const/4 v1, 0x3

    aget v1, p1, v1

    if-lez v1, :cond_29

    .line 685
    const/4 v8, 0x3

    goto :goto_a

    .line 686
    :cond_29
    const/4 v1, 0x0

    aget v1, p1, v1

    if-gez v1, :cond_2a

    const/4 v1, 0x3

    aget v1, p1, v1

    if-gez v1, :cond_2a

    .line 687
    const/4 v8, 0x4

    goto :goto_a

    .line 689
    :cond_2a
    const/4 v8, 0x5

    .line 690
    goto :goto_a

    .line 691
    :cond_2b
    const/4 v8, 0x5

    goto :goto_a
.end method

.method private getLastTextObj()Lcom/cerience/reader/render/TextObj;
    .locals 1

    .prologue
    .line 1840
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    return-object v0
.end method

.method private removeLastTextObj()V
    .locals 1

    .prologue
    .line 1844
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1845
    return-void
.end method


# virtual methods
.method public addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V
    .locals 3
    .param p1, "obj"    # Lcom/cerience/reader/render/RenderObj;

    .prologue
    .line 1817
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    .line 1818
    .local v0, "objsList":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iget v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->groupType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1819
    iget v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->groupNum:I

    invoke-virtual {p1, v1}, Lcom/cerience/reader/render/RenderObj;->setGroupNum(I)V

    .line 1821
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-boolean v1, v1, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->inTransparency:Z

    if-nez v1, :cond_1

    .line 1822
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->annotationObjs:Ljava/util/Vector;

    .line 1825
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    if-eqz v1, :cond_2

    .line 1826
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1828
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    if-eqz v1, :cond_3

    .line 1829
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->addSmallImages()V

    .line 1831
    :cond_3
    instance-of v1, p1, Lcom/cerience/reader/render/TextObj;

    if-eqz v1, :cond_4

    .line 1832
    check-cast p1, Lcom/cerience/reader/render/TextObj;

    .end local p1    # "obj":Lcom/cerience/reader/render/RenderObj;
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1837
    :goto_0
    return-void

    .line 1834
    .restart local p1    # "obj":Lcom/cerience/reader/render/RenderObj;
    :cond_4
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1835
    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method addSmallImages()V
    .locals 47

    .prologue
    .line 1867
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v38

    .line 1868
    .local v38, "numImages":I
    const/16 v31, 0x0

    .line 1870
    .local v31, "imagesProcessed":I
    :goto_0
    move/from16 v0, v31

    move/from16 v1, v38

    if-lt v0, v1, :cond_0

    .line 2019
    :goto_1
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    .line 2020
    return-void

    .line 1871
    :cond_0
    move/from16 v29, v31

    .line 1872
    .local v29, "firstImage":I
    move/from16 v36, v29

    .line 1873
    .local v36, "lastImage":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v29

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 1874
    .local v35, "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v35

    iget-object v0, v0, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v25, v0

    .line 1875
    .local v25, "clipBox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {v35 .. v35}, Lcom/cerience/reader/render/ImageObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v21

    .line 1877
    .local v21, "clipPaths":[Landroid/graphics/Path;
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v4

    int-to-float v4, v4

    move-object/from16 v0, v35

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v5, v5

    div-float v44, v4, v5

    .line 1878
    .local v44, "xScale":F
    new-instance v41, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v41

    invoke-direct {v0, v4}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 1880
    .local v41, "userBBox":Lcom/cerience/reader/render/XYRect;
    const/16 v23, 0x1

    .line 1881
    .local v23, "bSame":Z
    move-object/from16 v39, v35

    .line 1882
    .local v39, "prevImgObj":Lcom/cerience/reader/render/ImageObj;
    const/16 v27, 0x0

    .line 1883
    .local v27, "direction":I
    :cond_1
    :goto_2
    if-eqz v23, :cond_2

    add-int/lit8 v4, v38, -0x1

    move/from16 v0, v36

    if-lt v0, v4, :cond_5

    .line 1906
    :cond_2
    move/from16 v0, v36

    move/from16 v1, v29

    if-eq v0, v1, :cond_1a

    .line 1908
    sub-int v4, v36, v29

    add-int/lit8 v4, v4, 0x1

    new-array v0, v4, [I

    move-object/from16 v46, v0

    .line 1909
    .local v46, "yLocs":[I
    const/16 v33, 0x1

    .line 1910
    .local v33, "imgBitmapHeight":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v29

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v39

    .end local v39    # "prevImgObj":Lcom/cerience/reader/render/ImageObj;
    check-cast v39, Lcom/cerience/reader/render/ImageObj;

    .line 1911
    .restart local v39    # "prevImgObj":Lcom/cerience/reader/render/ImageObj;
    const/16 v33, 0x1

    .line 1912
    add-int/lit8 v30, v29, 0x1

    .local v30, "i":I
    :goto_3
    move/from16 v0, v30

    move/from16 v1, v36

    if-le v0, v1, :cond_d

    .line 1929
    const/4 v4, -0x1

    move/from16 v0, v27

    if-ne v0, v4, :cond_3

    .line 1930
    move/from16 v30, v29

    :goto_4
    move/from16 v0, v30

    move/from16 v1, v36

    if-le v0, v1, :cond_11

    .line 1935
    :cond_3
    move-object/from16 v0, v41

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v4, v4

    mul-float v4, v4, v44

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v0, v4

    move/from16 v34, v0

    .line 1936
    .local v34, "imgBitmapWidth":I
    move/from16 v0, v34

    new-array v0, v0, [I

    move-object/from16 v24, v0

    .line 1937
    .local v24, "buf":[I
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v34

    move/from16 v1, v33

    invoke-static {v0, v1, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v32

    .line 1938
    .local v32, "imgBitmap":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    move-object/from16 v0, v32

    invoke-virtual {v0, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 1940
    move/from16 v30, v29

    :goto_5
    move/from16 v0, v30

    move/from16 v1, v36

    if-le v0, v1, :cond_12

    .line 1970
    new-instance v8, Lcom/cerience/reader/render/EncodedImage;

    sget-object v10, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 1971
    const/16 v11, 0x64

    invoke-virtual/range {v32 .. v32}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    invoke-virtual/range {v32 .. v32}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    const/4 v14, 0x1

    const/4 v15, 0x1

    const/16 v16, 0x1

    move-object/from16 v9, v32

    .line 1970
    invoke-direct/range {v8 .. v16}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 1972
    .local v8, "encImg":Lcom/cerience/reader/render/EncodedImage;
    new-instance v26, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct/range {v26 .. v26}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    .line 1974
    .local v26, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    const/4 v4, 0x6

    new-array v0, v4, [I

    move-object/from16 v40, v0

    .line 1975
    .local v40, "transform":[I
    const/4 v4, 0x0

    move-object/from16 v0, v41

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->width:I

    aput v5, v40, v4

    .line 1976
    const/4 v4, 0x3

    move-object/from16 v0, v41

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    aput v5, v40, v4

    .line 1977
    const/4 v4, 0x4

    move-object/from16 v0, v41

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    aput v5, v40, v4

    .line 1978
    const/4 v4, 0x5

    move-object/from16 v0, v41

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    aput v5, v40, v4

    .line 1979
    new-instance v13, Lcom/cerience/reader/pdf/GfxImageColorMap;

    const/16 v4, 0x8

    const/4 v5, 0x0

    move-object/from16 v0, v26

    invoke-direct {v13, v4, v5, v0}, Lcom/cerience/reader/pdf/GfxImageColorMap;-><init>(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1980
    .local v13, "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    new-instance v2, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v10, 0x0

    move-object/from16 v0, v41

    iget v11, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v41

    iget v12, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 1981
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object v9, v2

    .line 1980
    invoke-direct/range {v9 .. v20}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 1982
    .local v2, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 1983
    new-instance v14, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v0, v41

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v0, v4

    move/from16 v16, v0

    move-object/from16 v0, v41

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v0, v4

    move/from16 v17, v0

    const/16 v22, 0x0

    move-object/from16 v15, v41

    move-object/from16 v18, v2

    move-object/from16 v19, v40

    move-object/from16 v20, v25

    invoke-direct/range {v14 .. v22}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 1985
    .local v14, "newImgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v4, :cond_4

    .line 1986
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-virtual {v4, v14, v5}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 1988
    :cond_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    invoke-virtual {v4, v14}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1990
    move/from16 v30, v29

    :goto_6
    move/from16 v0, v30

    move/from16 v1, v36

    if-le v0, v1, :cond_18

    .line 2006
    .end local v2    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v13    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .end local v14    # "newImgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v24    # "buf":[I
    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v30    # "i":I
    .end local v32    # "imgBitmap":Landroid/graphics/Bitmap;
    .end local v33    # "imgBitmapHeight":I
    .end local v34    # "imgBitmapWidth":I
    .end local v40    # "transform":[I
    .end local v46    # "yLocs":[I
    :goto_7
    add-int/lit8 v31, v36, 0x1

    goto/16 :goto_0

    .line 1884
    :cond_5
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    add-int/lit8 v5, v36, 0x1

    invoke-virtual {v4, v5}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 1885
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v39

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v4, v5, :cond_8

    const/16 v37, 0x1

    .line 1887
    .local v37, "newDirection":I
    :goto_8
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v25

    if-ne v0, v4, :cond_6

    invoke-virtual/range {v35 .. v35}, Lcom/cerience/reader/render/ImageObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v4

    move-object/from16 v0, v21

    if-eq v0, v4, :cond_a

    .line 1888
    :cond_6
    const/16 v23, 0x0

    .line 1898
    :cond_7
    :goto_9
    if-eqz v23, :cond_1

    .line 1899
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v4, v4

    move-object/from16 v0, v35

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    move/from16 v0, v44

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v44

    .line 1900
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v41

    invoke-virtual {v0, v4}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 1901
    add-int/lit8 v36, v36, 0x1

    .line 1902
    move-object/from16 v39, v35

    .line 1903
    if-eqz v37, :cond_1

    move/from16 v27, v37

    goto/16 :goto_2

    .line 1885
    .end local v37    # "newDirection":I
    :cond_8
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v39

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v4, v5, :cond_9

    const/16 v37, -0x1

    goto :goto_8

    :cond_9
    const/16 v37, 0x0

    goto :goto_8

    .line 1890
    .restart local v37    # "newDirection":I
    :cond_a
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v39

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v41

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v9

    if-le v4, v5, :cond_b

    .line 1891
    const/16 v23, 0x0

    .line 1892
    goto :goto_9

    :cond_b
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v35

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    move-object/from16 v0, v39

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v4, v5, :cond_c

    .line 1893
    const/16 v23, 0x0

    .line 1894
    goto :goto_9

    :cond_c
    move/from16 v0, v37

    move/from16 v1, v27

    if-eq v0, v1, :cond_7

    if-eqz v27, :cond_7

    if-eqz v37, :cond_7

    .line 1895
    const/16 v23, 0x0

    goto :goto_9

    .line 1913
    .end local v37    # "newDirection":I
    .restart local v30    # "i":I
    .restart local v33    # "imgBitmapHeight":I
    .restart local v46    # "yLocs":[I
    :cond_d
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v30

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 1914
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    if-ltz v27, :cond_f

    .line 1916
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v39

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v4, v5, :cond_e

    .line 1917
    add-int/lit8 v33, v33, 0x1

    .line 1919
    :cond_e
    sub-int v4, v30, v29

    add-int/lit8 v5, v33, -0x1

    aput v5, v46, v4

    .line 1927
    :goto_a
    move-object/from16 v39, v35

    .line 1912
    add-int/lit8 v30, v30, 0x1

    goto/16 :goto_3

    .line 1922
    :cond_f
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v39

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v4, v5, :cond_10

    .line 1923
    add-int/lit8 v33, v33, 0x1

    .line 1925
    :cond_10
    sub-int v4, v30, v29

    add-int/lit8 v5, v33, -0x1

    aput v5, v46, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_a

    .line 2008
    .end local v21    # "clipPaths":[Landroid/graphics/Path;
    .end local v23    # "bSame":Z
    .end local v25    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .end local v27    # "direction":I
    .end local v30    # "i":I
    .end local v33    # "imgBitmapHeight":I
    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v39    # "prevImgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v41    # "userBBox":Lcom/cerience/reader/render/XYRect;
    .end local v44    # "xScale":F
    .end local v46    # "yLocs":[I
    :catch_0
    move-exception v28

    .line 2010
    .local v28, "e":Ljava/lang/Exception;
    move/from16 v30, v31

    .restart local v30    # "i":I
    :goto_b
    move/from16 v0, v30

    move/from16 v1, v38

    if-lt v0, v1, :cond_1c

    .line 2017
    const/4 v4, 0x0

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    goto/16 :goto_1

    .line 1931
    .end local v28    # "e":Ljava/lang/Exception;
    .restart local v21    # "clipPaths":[Landroid/graphics/Path;
    .restart local v23    # "bSame":Z
    .restart local v25    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v27    # "direction":I
    .restart local v33    # "imgBitmapHeight":I
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v39    # "prevImgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v41    # "userBBox":Lcom/cerience/reader/render/XYRect;
    .restart local v44    # "xScale":F
    .restart local v46    # "yLocs":[I
    :cond_11
    sub-int v4, v30, v29

    sub-int v5, v30, v29

    :try_start_1
    aget v5, v46, v5

    sub-int v5, v33, v5

    add-int/lit8 v5, v5, -0x1

    aput v5, v46, v4

    .line 1930
    add-int/lit8 v30, v30, 0x1

    goto/16 :goto_4

    .line 1941
    .restart local v24    # "buf":[I
    .restart local v32    # "imgBitmap":Landroid/graphics/Bitmap;
    .restart local v34    # "imgBitmapWidth":I
    :cond_12
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v30

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 1942
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v35

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 1943
    .restart local v2    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v2, :cond_15

    .line 1944
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getEncodedImage()Lcom/cerience/reader/render/EncodedImage;

    move-result-object v8

    .line 1945
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    if-nez v8, :cond_15

    .line 1946
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v35

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-result-object v8

    .line 1947
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 1949
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    .local v3, "smallBitmap":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_15

    .line 1950
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v6

    .line 1951
    .local v6, "w":I
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v41

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    mul-float v4, v4, v44

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v0, v4

    move/from16 v43, v0

    .line 1952
    .local v43, "x":I
    sub-int v4, v30, v29

    aget v45, v46, v4

    .line 1953
    .local v45, "y":I
    move-object/from16 v0, v35

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v4, v4

    mul-float v4, v4, v44

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v0, v4

    move/from16 v42, v0

    .line 1954
    .local v42, "w2":I
    const/4 v4, 0x1

    move/from16 v0, v42

    if-ge v0, v4, :cond_13

    const/16 v42, 0x1

    .line 1955
    :cond_13
    move/from16 v0, v42

    if-ne v6, v0, :cond_16

    .line 1956
    add-int v4, v43, v6

    move/from16 v0, v34

    if-le v4, v0, :cond_14

    sub-int v6, v34, v43

    .line 1957
    :cond_14
    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x1

    move-object/from16 v4, v24

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1964
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :goto_c
    const/4 v10, 0x0

    const/4 v15, 0x1

    move-object/from16 v8, v32

    move-object/from16 v9, v24

    move/from16 v11, v34

    move/from16 v12, v43

    move/from16 v13, v45

    move v14, v6

    invoke-virtual/range {v8 .. v15}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1940
    .end local v3    # "smallBitmap":Landroid/graphics/Bitmap;
    .end local v6    # "w":I
    .end local v42    # "w2":I
    .end local v43    # "x":I
    .end local v45    # "y":I
    :cond_15
    add-int/lit8 v30, v30, 0x1

    goto/16 :goto_5

    .line 1959
    .restart local v3    # "smallBitmap":Landroid/graphics/Bitmap;
    .restart local v6    # "w":I
    .restart local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v42    # "w2":I
    .restart local v43    # "x":I
    .restart local v45    # "y":I
    :cond_16
    move/from16 v6, v42

    .line 1960
    add-int v4, v43, v6

    move/from16 v0, v34

    if-le v4, v0, :cond_17

    sub-int v6, v34, v43

    .line 1961
    :cond_17
    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v3, v6, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 1962
    .local v7, "tempBitmap":Landroid/graphics/Bitmap;
    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x1

    move-object/from16 v8, v24

    move v10, v6

    move v13, v6

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    goto :goto_c

    .line 1991
    .end local v3    # "smallBitmap":Landroid/graphics/Bitmap;
    .end local v6    # "w":I
    .end local v7    # "tempBitmap":Landroid/graphics/Bitmap;
    .end local v42    # "w2":I
    .end local v43    # "x":I
    .end local v45    # "y":I
    .restart local v13    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v14    # "newImgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v40    # "transform":[I
    :cond_18
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v30

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 1992
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v35

    iget-object v2, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 1993
    if-eqz v2, :cond_19

    .line 1994
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->clearEncodedImage()V

    .line 1995
    const/4 v4, 0x0

    move-object/from16 v0, v35

    iput-object v4, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 1990
    :cond_19
    add-int/lit8 v30, v30, 0x1

    goto/16 :goto_6

    .line 2000
    .end local v2    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v8    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v13    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .end local v14    # "newImgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v24    # "buf":[I
    .end local v26    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v30    # "i":I
    .end local v32    # "imgBitmap":Landroid/graphics/Bitmap;
    .end local v33    # "imgBitmapHeight":I
    .end local v34    # "imgBitmapWidth":I
    .end local v40    # "transform":[I
    .end local v46    # "yLocs":[I
    :cond_1a
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v29

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 2001
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v4, :cond_1b

    .line 2002
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    move-object/from16 v0, v35

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 2004
    :cond_1b
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    move-object/from16 v0, v35

    invoke-virtual {v4, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_7

    .line 2011
    .end local v21    # "clipPaths":[Landroid/graphics/Path;
    .end local v23    # "bSame":Z
    .end local v25    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .end local v27    # "direction":I
    .end local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v39    # "prevImgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v41    # "userBBox":Lcom/cerience/reader/render/XYRect;
    .end local v44    # "xScale":F
    .restart local v28    # "e":Ljava/lang/Exception;
    .restart local v30    # "i":I
    :cond_1c
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    move/from16 v0, v30

    invoke-virtual {v4, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v35

    check-cast v35, Lcom/cerience/reader/render/ImageObj;

    .line 2012
    .restart local v35    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v4, :cond_1d

    .line 2013
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    move-object/from16 v0, v35

    invoke-virtual {v4, v0, v5}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 2015
    :cond_1d
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    move-object/from16 v0, v35

    invoke-virtual {v4, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 2010
    add-int/lit8 v30, v30, 0x1

    goto/16 :goto_b
.end method

.method beginRenderGroup(II)V
    .locals 1
    .param p1, "type"    # I
    .param p2, "num"    # I

    .prologue
    .line 1741
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1746
    :goto_0
    return-void

    .line 1743
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 1744
    iput p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->groupType:I

    .line 1745
    iput p2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->groupNum:I

    goto :goto_0
.end method

.method beginString(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/String;)V
    .locals 1
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "s"    # Ljava/lang/String;

    .prologue
    .line 953
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 954
    return-void
.end method

.method beginTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;[FLcom/cerience/reader/pdf/GfxColorSpace;ZZZ)V
    .locals 9
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bbox"    # [F
    .param p3, "blendingColorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p4, "isolated"    # Z
    .param p5, "knockout"    # Z
    .param p6, "forSoftMask"    # Z

    .prologue
    .line 1545
    new-instance v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    invoke-direct {v8}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;-><init>()V

    .line 1546
    .local v8, "transparencyGroup":Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getLoadingObjs()Ljava/util/Vector;

    move-result-object v0

    iput-object v0, v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->originalObjs:Ljava/util/Vector;

    .line 1547
    new-instance v0, Ljava/util/Vector;

    const/4 v2, 0x5

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->objs:Ljava/util/Vector;

    .line 1548
    iget-object v0, v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->objs:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->setLoadingObjs(Ljava/util/Vector;)V

    .line 1549
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iput-object v0, v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    .line 1550
    iput-object v8, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    .line 1551
    const/4 v0, 0x1

    iput-boolean v0, v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->inTransparency:Z

    .line 1552
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 1553
    .local v1, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-nez p6, :cond_0

    .line 1554
    new-instance v0, Lcom/cerience/reader/render/GroupObj;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v6

    const/4 v7, 0x0

    move v3, p4

    move v4, p5

    move-object v5, v1

    invoke-direct/range {v0 .. v7}, Lcom/cerience/reader/render/GroupObj;-><init>(Lcom/cerience/reader/render/XYRect;IZZLcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    iput-object v0, v8, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->groupObj:Lcom/cerience/reader/render/GroupObj;

    .line 1557
    :cond_0
    return-void
.end method

.method public calcObjsSize(II)I
    .locals 4
    .param p1, "firstObj"    # I
    .param p2, "lastObj"    # I

    .prologue
    .line 120
    const/4 v2, 0x0

    .line 121
    .local v2, "size":I
    move v0, p1

    .local v0, "i":I
    :goto_0
    if-le v0, p2, :cond_0

    .line 125
    return v2

    .line 122
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/RenderObj;

    .line 123
    .local v1, "ro":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v1}, Lcom/cerience/reader/render/RenderObj;->getObjSize()I

    move-result v3

    add-int/2addr v2, v3

    .line 121
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public clearBitmaps(Ljava/util/Vector;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 144
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-eqz p1, :cond_0

    .line 145
    invoke-virtual {p1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_1

    .line 150
    .end local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_0
    return-void

    .line 146
    .restart local v0    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_1
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/RenderObj;

    .line 147
    .local v1, "ro":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v1}, Lcom/cerience/reader/render/RenderObj;->clearBitmaps()V

    goto :goto_0
.end method

.method public clearObjs()V
    .locals 2

    .prologue
    .line 86
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->recycleObjs(Ljava/util/Vector;)V

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    .line 88
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getLoadingPageNum()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->cleanImageCache(I)V

    .line 91
    :cond_0
    return-void
.end method

.method clearSoftMask(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1592
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    .line 1593
    return-void
.end method

.method clip(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 5
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 910
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v0

    .line 911
    .local v0, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/GfxPath;->finalize([F)V

    .line 912
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->isRect()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 913
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/XYRect;->intersect(Lcom/cerience/reader/render/XYRect;)V

    .line 919
    :cond_0
    :goto_0
    return-void

    .line 915
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 916
    new-instance v1, Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->getPath()Landroid/graphics/Path;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 917
    .local v1, "newClipPath":Landroid/graphics/Path;
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->addClipPath(Landroid/graphics/Path;S)V

    goto :goto_0
.end method

.method clipToStrokePath(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 4
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 941
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v0

    .line 942
    .local v0, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/GfxPath;->finalize([F)V

    .line 943
    new-instance v1, Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->getPath()Landroid/graphics/Path;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 944
    .local v1, "newClipPath":Landroid/graphics/Path;
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    const/4 v3, 0x2

    invoke-virtual {v2, v1, v3}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->addClipPath(Landroid/graphics/Path;S)V

    .line 945
    return-void
.end method

.method public close()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 153
    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 154
    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 155
    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 156
    return-void
.end method

.method drawChar(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC)V
    .locals 59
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
    .line 996
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getRender()I

    move-result v58

    .line 1002
    .local v58, "textRenderMode":I
    sub-float v43, p2, p6

    .line 1003
    .local v43, "baseX":F
    sub-float v44, p3, p7

    .line 1004
    .local v44, "baseY":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v54

    .line 1006
    .local v54, "mat":[F
    const/4 v4, 0x0

    aget v4, v54, v4

    mul-float v4, v4, v43

    const/4 v7, 0x2

    aget v7, v54, v7

    mul-float v7, v7, v44

    add-float/2addr v4, v7

    const/4 v7, 0x4

    aget v7, v54, v7

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v41, v0

    .line 1007
    .local v41, "basePtX":I
    const/4 v4, 0x1

    aget v4, v54, v4

    mul-float v4, v4, v43

    const/4 v7, 0x3

    aget v7, v54, v7

    mul-float v7, v7, v44

    add-float/2addr v4, v7

    const/4 v7, 0x5

    aget v7, v54, v7

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v42, v0

    .line 1010
    .local v42, "basePtY":I
    const/4 v4, 0x0

    aget v4, v54, v4

    mul-float v4, v4, p4

    const/4 v7, 0x2

    aget v7, v54, v7

    mul-float v7, v7, p5

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v47, v0

    .line 1011
    .local v47, "dirPtX":I
    const/4 v4, 0x1

    aget v4, v54, v4

    mul-float v4, v4, p4

    const/4 v7, 0x3

    aget v7, v54, v7

    mul-float v7, v7, p5

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v48, v0

    .line 1014
    .local v48, "dirPtY":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    if-nez v4, :cond_a

    .line 1016
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v6

    .line 1018
    .local v6, "color":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v18

    .line 1019
    .local v18, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v51

    .line 1020
    .local v51, "fontSize":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTransformedFontSize()I

    move-result v11

    .line 1021
    .local v11, "transformedFontSize":I
    const/4 v4, 0x1

    if-ge v11, v4, :cond_0

    const/4 v11, 0x1

    .line 1024
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFontTransMat()[I

    move-result-object v52

    .line 1025
    .local v52, "ftm":[I
    const/4 v4, 0x0

    aget v4, v52, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v12, v4, v11

    .line 1026
    .local v12, "A":I
    const/4 v4, 0x1

    aget v4, v52, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v13, v4, v11

    .line 1027
    .local v13, "B":I
    const/4 v4, 0x2

    aget v4, v52, v4

    neg-int v4, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v14, v4, v11

    .line 1028
    .local v14, "C":I
    const/4 v4, 0x3

    aget v4, v52, v4

    neg-int v4, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v15, v4, v11

    .line 1029
    .local v15, "D":I
    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v13, v14, v15}, Lcom/cerience/reader/pdf/RenderOutputDev;->getRotation(IIII)I

    move-result v16

    .line 1033
    .local v16, "rotation":I
    const/16 v17, 0x0

    .line 1034
    .local v17, "direction":C
    if-lez v47, :cond_d

    .line 1035
    if-nez v48, :cond_b

    .line 1036
    const/16 v17, 0x0

    .line 1064
    :cond_1
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getLastTextObj()Lcom/cerience/reader/render/TextObj;

    move-result-object v53

    .line 1065
    .local v53, "lastTextObj":Lcom/cerience/reader/render/TextObj;
    if-eqz v53, :cond_18

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v4

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastFontID:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v4, v7}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 1066
    invoke-virtual/range {v53 .. v53}, Lcom/cerience/reader/render/TextObj;->getFontSize()I

    move-result v4

    if-ne v11, v4, :cond_18

    .line 1067
    move-object/from16 v0, v53

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v4, v4, Lcom/cerience/reader/render/FontObj;->rotation:I

    move/from16 v0, v16

    if-ne v0, v4, :cond_18

    move-object/from16 v0, v53

    iget-char v4, v0, Lcom/cerience/reader/render/TextObj;->direction:C

    move/from16 v0, v17

    if-ne v0, v4, :cond_18

    .line 1068
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextA:I

    if-ne v12, v4, :cond_18

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextB:I

    if-ne v13, v4, :cond_18

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextC:I

    if-ne v14, v4, :cond_18

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextD:I

    if-ne v15, v4, :cond_18

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextRenderMode:I

    move/from16 v0, v58

    if-ne v0, v4, :cond_18

    .line 1069
    invoke-virtual/range {v53 .. v53}, Lcom/cerience/reader/render/TextObj;->getColor()I

    move-result v4

    if-ne v6, v4, :cond_18

    invoke-virtual/range {v53 .. v53}, Lcom/cerience/reader/render/TextObj;->getUserClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    if-nez v4, :cond_18

    invoke-virtual/range {v53 .. v53}, Lcom/cerience/reader/render/TextObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v4

    if-nez v4, :cond_18

    .line 1070
    const/16 v4, 0x5a

    move/from16 v0, v17

    if-lt v0, v4, :cond_2

    const/16 v4, 0x10e

    move/from16 v0, v17

    if-le v0, v4, :cond_12

    .line 1072
    :cond_2
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    move/from16 v0, v41

    if-le v0, v4, :cond_4

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    move/from16 v0, v42

    if-ne v0, v4, :cond_4

    .line 1073
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    if-eqz v4, :cond_3

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    move-object/from16 v0, v53

    iget-object v7, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/XYRect;->contains(Lcom/cerience/reader/render/XYRect;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1074
    :cond_3
    move-object/from16 v0, v53

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1075
    move/from16 v0, v41

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    .line 1108
    :cond_4
    :goto_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    if-nez v4, :cond_a

    .line 1113
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getAscent()I

    move-result v4

    int-to-float v4, v4

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    const/4 v8, 0x3

    aget v7, v7, v8

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    float-to-int v0, v4

    move/from16 v49, v0

    .line 1114
    .local v49, "fontAscent":I
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getDescent()I

    move-result v4

    int-to-float v4, v4

    move-object/from16 v0, v18

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    const/4 v8, 0x1

    aget v7, v7, v8

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    float-to-int v0, v4

    move/from16 v50, v0

    .line 1117
    .local v50, "fontDescent":I
    const/16 v4, 0x1f4

    move/from16 v0, v49

    if-ge v0, v4, :cond_5

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    const/high16 v7, 0x43fa0000    # 500.0f

    cmpg-float v4, v4, v7

    if-gez v4, :cond_5

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    const/high16 v7, 0x42c80000    # 100.0f

    cmpl-float v4, v4, v7

    if-lez v4, :cond_5

    .line 1118
    move/from16 v0, v49

    mul-int/lit16 v4, v0, 0x3e8

    int-to-float v4, v4

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    div-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v49, v0

    .line 1119
    move/from16 v0, v50

    mul-int/lit16 v4, v0, 0x3e8

    int-to-float v4, v4

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    div-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v50, v0

    .line 1121
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTextMat()[F

    move-result-object v57

    .line 1122
    .local v57, "textMat":[F
    move/from16 v0, v49

    int-to-float v4, v0

    mul-float v4, v4, v51

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float v56, v4, v7

    .line 1123
    .local v56, "temp":F
    const/4 v4, 0x2

    aget v4, v57, v4

    mul-float v37, v4, v56

    .line 1124
    .local v37, "ascentPtX":F
    const/4 v4, 0x3

    aget v4, v57, v4

    mul-float v38, v4, v56

    .line 1125
    .local v38, "ascentPtY":F
    move/from16 v0, v50

    int-to-float v4, v0

    mul-float v4, v4, v51

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float v56, v4, v7

    .line 1126
    const/4 v4, 0x2

    aget v4, v57, v4

    mul-float v45, v4, v56

    .line 1127
    .local v45, "descentPtX":F
    const/4 v4, 0x3

    aget v4, v57, v4

    mul-float v46, v4, v56

    .line 1128
    .local v46, "descentPtY":F
    const/4 v4, 0x0

    aget v4, v54, v4

    add-float v7, v43, v37

    mul-float/2addr v4, v7

    const/4 v7, 0x2

    aget v7, v54, v7

    add-float v8, v44, v38

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    const/4 v7, 0x4

    aget v7, v54, v7

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v35, v0

    .line 1129
    .local v35, "aPtX":I
    const/4 v4, 0x1

    aget v4, v54, v4

    add-float v7, v43, v37

    mul-float/2addr v4, v7

    const/4 v7, 0x3

    aget v7, v54, v7

    add-float v8, v44, v38

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    const/4 v7, 0x5

    aget v7, v54, v7

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v36, v0

    .line 1130
    .local v36, "aPtY":I
    const/4 v4, 0x0

    aget v4, v54, v4

    add-float v7, v43, v45

    mul-float/2addr v4, v7

    const/4 v7, 0x2

    aget v7, v54, v7

    add-float v8, v44, v46

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    const/4 v7, 0x4

    aget v7, v54, v7

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v39, v0

    .line 1131
    .local v39, "bPtX":I
    const/4 v4, 0x1

    aget v4, v54, v4

    add-float v7, v43, v45

    mul-float/2addr v4, v7

    const/4 v7, 0x3

    aget v7, v54, v7

    add-float v8, v44, v46

    mul-float/2addr v7, v8

    add-float/2addr v4, v7

    const/4 v7, 0x5

    aget v7, v54, v7

    add-float/2addr v4, v7

    float-to-int v0, v4

    move/from16 v40, v0

    .line 1132
    .local v40, "bPtY":I
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    move/from16 v0, v35

    move/from16 v1, v39

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    move/from16 v0, v36

    move/from16 v1, v40

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v7

    sub-int v8, v35, v39

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    sub-int v9, v36, v40

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    invoke-direct {v5, v4, v7, v8, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1135
    .local v5, "bbox":Lcom/cerience/reader/render/XYRect;
    if-nez v58, :cond_19

    .line 1137
    new-instance v4, Lcom/cerience/reader/render/TextObj;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v19, v0

    invoke-direct/range {v4 .. v19}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;IZZIFIIIIIICLcom/cerience/reader/pdf/GfxFont;Lcom/cerience/reader/pdf/CpdfRender;)V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1138
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 1139
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    const/4 v7, 0x4

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/TextObj;->setFlag(C)V

    .line 1141
    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v7, v9

    if-gez v4, :cond_7

    .line 1142
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lcom/cerience/reader/render/TextObj;->setFillOpacity(D)V

    .line 1144
    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v7, v9

    if-gez v4, :cond_8

    .line 1145
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lcom/cerience/reader/render/TextObj;->setStrokeOpacity(D)V

    .line 1175
    :cond_8
    :goto_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 1177
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v4

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 1178
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextA:I

    .line 1179
    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextB:I

    .line 1180
    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextC:I

    .line 1181
    move-object/from16 v0, p0

    iput v15, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextD:I

    .line 1182
    move/from16 v0, v58

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextRenderMode:I

    .line 1183
    if-eqz v16, :cond_9

    const/16 v4, 0xb4

    move/from16 v0, v16

    if-ne v0, v4, :cond_21

    .line 1184
    :cond_9
    move/from16 v0, v42

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    .line 1185
    move/from16 v0, v41

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    .line 1194
    .end local v5    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "color":I
    .end local v11    # "transformedFontSize":I
    .end local v12    # "A":I
    .end local v13    # "B":I
    .end local v14    # "C":I
    .end local v15    # "D":I
    .end local v16    # "rotation":I
    .end local v17    # "direction":C
    .end local v18    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v35    # "aPtX":I
    .end local v36    # "aPtY":I
    .end local v37    # "ascentPtX":F
    .end local v38    # "ascentPtY":F
    .end local v39    # "bPtX":I
    .end local v40    # "bPtY":I
    .end local v45    # "descentPtX":F
    .end local v46    # "descentPtY":F
    .end local v49    # "fontAscent":I
    .end local v50    # "fontDescent":I
    .end local v51    # "fontSize":F
    .end local v52    # "ftm":[I
    .end local v53    # "lastTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v56    # "temp":F
    .end local v57    # "textMat":[F
    :cond_a
    :goto_3
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    move/from16 v0, p10

    move/from16 v1, p8

    move/from16 v2, v41

    move/from16 v3, v42

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    .line 1195
    :goto_4
    return-void

    .line 1038
    .restart local v6    # "color":I
    .restart local v11    # "transformedFontSize":I
    .restart local v12    # "A":I
    .restart local v13    # "B":I
    .restart local v14    # "C":I
    .restart local v15    # "D":I
    .restart local v16    # "rotation":I
    .restart local v17    # "direction":C
    .restart local v18    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v51    # "fontSize":F
    .restart local v52    # "ftm":[I
    :cond_b
    if-lez v48, :cond_c

    .line 1039
    const/16 v17, 0x13b

    .line 1040
    goto/16 :goto_0

    .line 1041
    :cond_c
    const/16 v17, 0x2d

    .line 1044
    goto/16 :goto_0

    :cond_d
    if-nez v47, :cond_f

    .line 1045
    if-lez v48, :cond_e

    .line 1046
    const/16 v17, 0x5a

    .line 1047
    goto/16 :goto_0

    :cond_e
    if-gez v48, :cond_1

    .line 1048
    const/16 v17, 0x10e

    .line 1050
    goto/16 :goto_0

    .line 1051
    :cond_f
    if-nez v48, :cond_10

    .line 1052
    const/16 v17, 0xb4

    .line 1053
    goto/16 :goto_0

    .line 1054
    :cond_10
    if-lez v48, :cond_11

    .line 1055
    const/16 v17, 0xe1

    .line 1056
    goto/16 :goto_0

    .line 1057
    :cond_11
    const/16 v17, 0x87

    goto/16 :goto_0

    .line 1078
    .restart local v53    # "lastTextObj":Lcom/cerience/reader/render/TextObj;
    :cond_12
    const/16 v4, 0x5a

    move/from16 v0, v17

    if-ne v0, v4, :cond_14

    .line 1080
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    move/from16 v0, v42

    if-le v0, v4, :cond_4

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    move/from16 v0, v41

    if-ne v0, v4, :cond_4

    .line 1081
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    if-eqz v4, :cond_13

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    move-object/from16 v0, v53

    iget-object v7, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/XYRect;->contains(Lcom/cerience/reader/render/XYRect;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1082
    :cond_13
    move-object/from16 v0, v53

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1083
    move/from16 v0, v42

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    goto/16 :goto_1

    .line 1086
    :cond_14
    const/16 v4, 0x10e

    move/from16 v0, v17

    if-ne v0, v4, :cond_16

    .line 1088
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    move/from16 v0, v42

    if-ge v0, v4, :cond_4

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    move/from16 v0, v41

    if-ne v0, v4, :cond_4

    .line 1089
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    if-eqz v4, :cond_15

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    move-object/from16 v0, v53

    iget-object v7, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/XYRect;->contains(Lcom/cerience/reader/render/XYRect;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1090
    :cond_15
    move-object/from16 v0, v53

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1091
    move/from16 v0, v42

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    goto/16 :goto_1

    .line 1096
    :cond_16
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    move/from16 v0, v41

    if-ge v0, v4, :cond_4

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    move/from16 v0, v42

    if-ne v0, v4, :cond_4

    .line 1097
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    if-eqz v4, :cond_17

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v4

    move-object/from16 v0, v53

    iget-object v7, v0, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/XYRect;->contains(Lcom/cerience/reader/render/XYRect;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1098
    :cond_17
    move-object/from16 v0, v53

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1099
    move/from16 v0, v41

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    goto/16 :goto_1

    .line 1103
    :cond_18
    const/16 v4, 0x5a

    move/from16 v0, v17

    if-ne v0, v4, :cond_4

    if-eqz v53, :cond_4

    move-object/from16 v0, v53

    iget-char v4, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    const/4 v7, 0x1

    if-ne v4, v7, :cond_4

    const/16 v4, 0xa0

    move/from16 v0, p10

    if-ne v0, v4, :cond_4

    goto/16 :goto_4

    .line 1148
    .restart local v5    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v35    # "aPtX":I
    .restart local v36    # "aPtY":I
    .restart local v37    # "ascentPtX":F
    .restart local v38    # "ascentPtY":F
    .restart local v39    # "bPtX":I
    .restart local v40    # "bPtY":I
    .restart local v45    # "descentPtX":F
    .restart local v46    # "descentPtY":F
    .restart local v49    # "fontAscent":I
    .restart local v50    # "fontDescent":I
    .restart local v56    # "temp":F
    .restart local v57    # "textMat":[F
    :cond_19
    and-int/lit8 v55, v58, 0x3

    .line 1149
    .local v55, "mode":I
    if-eqz v55, :cond_1f

    const/4 v4, 0x2

    move/from16 v0, v55

    if-eq v0, v4, :cond_1f

    const/16 v22, 0x0

    .line 1150
    .local v22, "bFilled":Z
    :goto_5
    const/4 v4, 0x1

    move/from16 v0, v55

    if-eq v0, v4, :cond_20

    const/4 v4, 0x2

    move/from16 v0, v55

    if-eq v0, v4, :cond_20

    const/16 v23, 0x0

    .line 1151
    .local v23, "bStroked":Z
    :goto_6
    move/from16 v21, v6

    .line 1152
    .local v21, "fillColor":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v24

    .line 1153
    .local v24, "strokeColor":I
    and-int/lit8 v4, v58, 0x4

    if-eqz v4, :cond_1a

    .line 1154
    const/16 v22, 0x1

    .line 1155
    const v21, 0x7f7f7f

    .line 1156
    move/from16 v24, v21

    .line 1158
    :cond_1a
    new-instance v19, Lcom/cerience/reader/render/TextObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTransformedLineWidth()F

    move-result v25

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v34, v0

    move-object/from16 v20, v5

    move/from16 v26, v11

    move/from16 v27, v12

    move/from16 v28, v13

    move/from16 v29, v14

    move/from16 v30, v15

    move/from16 v31, v16

    move/from16 v32, v17

    move-object/from16 v33, v18

    invoke-direct/range {v19 .. v34}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;IZZIFIIIIIICLcom/cerience/reader/pdf/GfxFont;Lcom/cerience/reader/pdf/CpdfRender;)V

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1159
    and-int/lit8 v4, v58, 0x4

    if-eqz v4, :cond_1b

    .line 1160
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    const/4 v7, 0x2

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/TextObj;->setFlag(C)V

    .line 1162
    :cond_1b
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 1163
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    const/4 v7, 0x4

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/TextObj;->setFlag(C)V

    .line 1165
    :cond_1c
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 1166
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    const/16 v7, 0x8

    invoke-virtual {v4, v7}, Lcom/cerience/reader/render/TextObj;->setFlag(C)V

    .line 1168
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v7, v9

    if-gez v4, :cond_1e

    .line 1169
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lcom/cerience/reader/render/TextObj;->setFillOpacity(D)V

    .line 1171
    :cond_1e
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpg-double v4, v7, v9

    if-gez v4, :cond_8

    .line 1172
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Lcom/cerience/reader/render/TextObj;->setStrokeOpacity(D)V

    goto/16 :goto_2

    .line 1149
    .end local v21    # "fillColor":I
    .end local v22    # "bFilled":Z
    .end local v23    # "bStroked":Z
    .end local v24    # "strokeColor":I
    :cond_1f
    const/16 v22, 0x1

    goto/16 :goto_5

    .line 1150
    .restart local v22    # "bFilled":Z
    :cond_20
    const/16 v23, 0x1

    goto/16 :goto_6

    .line 1187
    .end local v22    # "bFilled":Z
    .end local v55    # "mode":I
    :cond_21
    move/from16 v0, v41

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    .line 1188
    move/from16 v0, v42

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    goto/16 :goto_3
.end method

.method drawCharFast(Lcom/cerience/reader/pdf/GfxState;FFFCC)V
    .locals 11
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "dx"    # F
    .param p5, "text"    # C
    .param p6, "glyph"    # C

    .prologue
    .line 1316
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move/from16 v8, p6

    move/from16 v10, p5

    invoke-virtual/range {v0 .. v10}, Lcom/cerience/reader/pdf/RenderOutputDev;->drawChar(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC)V

    .line 1317
    return-void
.end method

.method drawCharType3(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC[F)V
    .locals 23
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
    .line 1204
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getRender()I

    move-result v3

    const/4 v6, 0x3

    if-ne v3, v6, :cond_0

    .line 1312
    :goto_0
    return-void

    .line 1209
    :cond_0
    invoke-virtual/range {p1 .. p3}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v19

    .line 1210
    .local v19, "basePt":Lcom/cerience/reader/pdf/IPoint;
    move-object/from16 v0, p1

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->transformDelta(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v20

    .line 1213
    .local v20, "dirPt":Lcom/cerience/reader/pdf/IPoint;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    if-nez v3, :cond_3

    .line 1216
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getRender()I

    move-result v3

    and-int/lit8 v3, v3, 0x3

    const/4 v6, 0x1

    if-ne v3, v6, :cond_4

    .line 1217
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v5

    .line 1221
    .local v5, "color":I
    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v17

    .line 1222
    .local v17, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    const/4 v6, 0x3

    aget v3, v3, v6

    move-object/from16 v0, v17

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    const/4 v7, 0x1

    aget v6, v6, v7

    sub-float v22, v3, v6

    .line 1227
    .local v22, "size":F
    const/4 v3, 0x3

    aget v3, p11, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/4 v6, 0x2

    aget v6, p11, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v3, v3, v6

    if-lez v3, :cond_6

    .line 1228
    const/4 v3, 0x3

    aget v3, p11, v3

    mul-float v3, v3, v22

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    float-to-double v6, v3

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    double-to-int v3, v6

    const/4 v6, 0x1

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 1229
    .local v10, "transformedFontSize":I
    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v6, 0x0

    aget v6, p11, v6

    mul-float/2addr v3, v6

    const/4 v6, 0x3

    aget v6, p11, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v3, v6

    float-to-int v11, v3

    .line 1230
    .local v11, "A":I
    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v6, 0x1

    aget v6, p11, v6

    mul-float/2addr v3, v6

    const/4 v6, 0x3

    aget v6, p11, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v3, v6

    float-to-int v12, v3

    .line 1231
    .local v12, "B":I
    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v6, 0x2

    aget v6, p11, v6

    mul-float/2addr v3, v6

    const/4 v6, 0x3

    aget v6, p11, v6

    div-float/2addr v3, v6

    float-to-int v13, v3

    .line 1232
    .local v13, "C":I
    const/4 v3, 0x3

    aget v3, p11, v3

    const/4 v6, 0x0

    cmpg-float v3, v3, v6

    if-gez v3, :cond_5

    const/16 v14, 0x64

    .line 1240
    .local v14, "D":I
    :goto_2
    move-object/from16 v0, p0

    invoke-virtual {v0, v11, v12, v13, v14}, Lcom/cerience/reader/pdf/RenderOutputDev;->getRotation(IIII)I

    move-result v15

    .line 1244
    .local v15, "rotation":I
    const/16 v16, 0x0

    .line 1245
    .local v16, "direction":C
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    if-lez v3, :cond_a

    .line 1246
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    if-nez v3, :cond_8

    .line 1247
    const/16 v16, 0x0

    .line 1275
    :cond_1
    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getLastTextObj()Lcom/cerience/reader/render/TextObj;

    move-result-object v21

    .line 1276
    .local v21, "lastTextObj":Lcom/cerience/reader/render/TextObj;
    if-eqz v21, :cond_2

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastFontID:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v3, v6}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1277
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/render/TextObj;->getFontSize()I

    move-result v3

    if-ne v10, v3, :cond_2

    .line 1278
    move-object/from16 v0, v21

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->rotation:I

    if-ne v15, v3, :cond_2

    move-object/from16 v0, v21

    iget-char v3, v0, Lcom/cerience/reader/render/TextObj;->direction:C

    move/from16 v0, v16

    if-ne v0, v3, :cond_2

    .line 1279
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextA:I

    if-ne v11, v3, :cond_2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextB:I

    if-ne v12, v3, :cond_2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextC:I

    if-ne v13, v3, :cond_2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextD:I

    if-ne v14, v3, :cond_2

    .line 1280
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/render/TextObj;->getColor()I

    move-result v3

    if-ne v5, v3, :cond_2

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/render/TextObj;->getUserClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    if-nez v3, :cond_2

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/render/TextObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v3

    if-nez v3, :cond_2

    .line 1282
    move-object/from16 v0, v19

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    if-le v3, v6, :cond_2

    move-object/from16 v0, v19

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    if-ne v3, v6, :cond_2

    .line 1283
    move-object/from16 v0, v21

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1284
    move-object/from16 v0, v19

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    .line 1288
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    if-nez v3, :cond_3

    .line 1292
    new-instance v4, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v19

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    sub-int/2addr v3, v10

    move-object/from16 v0, v19

    iget v6, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    sub-int/2addr v6, v10

    mul-int/lit8 v7, v10, 0x2

    mul-int/lit8 v8, v10, 0x2

    invoke-direct {v4, v3, v6, v7, v8}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1296
    .local v4, "bbox":Lcom/cerience/reader/render/XYRect;
    new-instance v3, Lcom/cerience/reader/render/TextObj;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v18, v0

    invoke-direct/range {v3 .. v18}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;IZZIFIIIIIICLcom/cerience/reader/pdf/GfxFont;Lcom/cerience/reader/pdf/CpdfRender;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1297
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 1300
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 1301
    move-object/from16 v0, p0

    iput v11, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextA:I

    .line 1302
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextB:I

    .line 1303
    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextC:I

    .line 1304
    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextD:I

    .line 1305
    move-object/from16 v0, v19

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    .line 1306
    move-object/from16 v0, v19

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    .line 1311
    .end local v4    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v5    # "color":I
    .end local v10    # "transformedFontSize":I
    .end local v11    # "A":I
    .end local v12    # "B":I
    .end local v13    # "C":I
    .end local v14    # "D":I
    .end local v15    # "rotation":I
    .end local v16    # "direction":C
    .end local v17    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v21    # "lastTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v22    # "size":F
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, v19

    iget v6, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, v19

    iget v7, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    move/from16 v0, p10

    move/from16 v1, p8

    invoke-virtual {v3, v0, v1, v6, v7}, Lcom/cerience/reader/render/TextObj;->addChar(CCII)V

    goto/16 :goto_0

    .line 1219
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v5

    .restart local v5    # "color":I
    goto/16 :goto_1

    .line 1232
    .restart local v10    # "transformedFontSize":I
    .restart local v11    # "A":I
    .restart local v12    # "B":I
    .restart local v13    # "C":I
    .restart local v17    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v22    # "size":F
    :cond_5
    const/16 v14, -0x64

    goto/16 :goto_2

    .line 1234
    .end local v10    # "transformedFontSize":I
    .end local v11    # "A":I
    .end local v12    # "B":I
    .end local v13    # "C":I
    :cond_6
    const/4 v3, 0x2

    aget v3, p11, v3

    mul-float v3, v3, v22

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    float-to-double v6, v3

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v8

    double-to-int v3, v6

    const/4 v6, 0x1

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 1235
    .restart local v10    # "transformedFontSize":I
    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v6, 0x0

    aget v6, p11, v6

    mul-float/2addr v3, v6

    const/4 v6, 0x2

    aget v6, p11, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v3, v6

    float-to-int v11, v3

    .line 1236
    .restart local v11    # "A":I
    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v6, 0x1

    aget v6, p11, v6

    mul-float/2addr v3, v6

    const/4 v6, 0x2

    aget v6, p11, v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    div-float/2addr v3, v6

    float-to-int v12, v3

    .line 1237
    .restart local v12    # "B":I
    const/4 v3, 0x2

    aget v3, p11, v3

    const/4 v6, 0x0

    cmpg-float v3, v3, v6

    if-gez v3, :cond_7

    const/16 v13, 0x64

    .line 1238
    .restart local v13    # "C":I
    :goto_4
    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v6, 0x3

    aget v6, p11, v6

    mul-float/2addr v3, v6

    const/4 v6, 0x2

    aget v6, p11, v6

    div-float/2addr v3, v6

    float-to-int v14, v3

    .restart local v14    # "D":I
    goto/16 :goto_2

    .line 1237
    .end local v13    # "C":I
    .end local v14    # "D":I
    :cond_7
    const/16 v13, -0x64

    goto :goto_4

    .line 1249
    .restart local v13    # "C":I
    .restart local v14    # "D":I
    .restart local v15    # "rotation":I
    .restart local v16    # "direction":C
    :cond_8
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    if-lez v3, :cond_9

    .line 1250
    const/16 v16, 0x13b

    .line 1251
    goto/16 :goto_3

    .line 1252
    :cond_9
    const/16 v16, 0x2d

    .line 1255
    goto/16 :goto_3

    :cond_a
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    if-nez v3, :cond_c

    .line 1256
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    if-lez v3, :cond_b

    .line 1257
    const/16 v16, 0x5a

    .line 1258
    goto/16 :goto_3

    :cond_b
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    if-gez v3, :cond_1

    .line 1259
    const/16 v16, 0x10e

    .line 1261
    goto/16 :goto_3

    .line 1262
    :cond_c
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    if-nez v3, :cond_d

    .line 1263
    const/16 v16, 0xb4

    .line 1264
    goto/16 :goto_3

    .line 1265
    :cond_d
    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    if-lez v3, :cond_e

    .line 1266
    const/16 v16, 0xe1

    .line 1267
    goto/16 :goto_3

    .line 1268
    :cond_e
    const/16 v16, 0x87

    goto/16 :goto_3
.end method

.method drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 16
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
    .line 394
    const/4 v2, 0x0

    .line 396
    .local v2, "imgObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v14

    .line 397
    .local v14, "ctm":[I
    move-object/from16 v0, p0

    invoke-direct {v0, v14}, Lcom/cerience/reader/pdf/RenderOutputDev;->getImageInfo([I)Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;

    move-result-object v15

    .line 398
    .local v15, "imgInfo":Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;
    if-nez v15, :cond_0

    .line 399
    invoke-super/range {p0 .. p9}, Lcom/cerience/reader/pdf/OutputDev;->drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;

    .line 400
    const/4 v3, 0x0

    .line 433
    :goto_0
    return-object v3

    .line 404
    :cond_0
    iget-object v3, v15, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v13

    .line 406
    .local v13, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v13, :cond_1

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v3, :cond_4

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->height:I

    if-lez v3, :cond_4

    .line 409
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget v9, v15, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    invoke-direct/range {v1 .. v12}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 411
    .end local v2    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .local v1, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    new-instance v2, Lcom/cerience/reader/render/ImageObj;

    iget-object v3, v15, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    iget v4, v15, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    iget v5, v15, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v9

    const/4 v10, 0x0

    move-object v6, v1

    move-object v7, v14

    move-object v8, v13

    invoke-direct/range {v2 .. v10}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 412
    .restart local v2    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/render/ImageObj;->setFillOpacity(D)V

    .line 413
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/ImageObj;->setBlendMode(I)V

    .line 414
    if-eqz p9, :cond_4

    .line 415
    const/4 v3, 0x1

    move/from16 v0, p5

    if-gt v0, v3, :cond_2

    iget-object v3, v2, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    const/16 v4, 0xa

    if-le v3, v4, :cond_5

    .line 416
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v3, :cond_3

    .line 417
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-virtual {v3, v2, v4}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 419
    :cond_3
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .end local v1    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    :cond_4
    :goto_1
    move-object v3, v2

    .line 433
    goto :goto_0

    .line 422
    .restart local v1    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    :cond_5
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    if-nez v3, :cond_6

    .line 423
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    .line 425
    :cond_6
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 426
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    const/16 v4, 0xfa

    if-lt v3, v4, :cond_4

    .line 427
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->addSmallImages()V

    .line 428
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    goto :goto_1
.end method

.method drawImageMask(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IIZZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 31
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "ref"    # Ljava/lang/Object;
    .param p3, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "invert"    # Z
    .param p7, "inlineImg"    # Z
    .param p8, "bAddToList"    # Z

    .prologue
    .line 295
    const/16 v23, 0x0

    .line 296
    .local v23, "imgObj":Lcom/cerience/reader/render/ImageObj;
    const/16 v21, 0x0

    .line 299
    .local v21, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v19

    .line 300
    .local v19, "ctm":[I
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->getImageInfo([I)Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;

    move-result-object v22

    .line 301
    .local v22, "imgInfo":Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;
    if-nez v22, :cond_0

    .line 302
    invoke-super/range {p0 .. p8}, Lcom/cerience/reader/pdf/OutputDev;->drawImageMask(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IIZZZ)Lcom/cerience/reader/render/ImageObj;

    .line 303
    const/4 v9, 0x0

    move-object/from16 v3, v21

    .end local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .local v3, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    move-object v4, v9

    move-object/from16 v9, v23

    .line 385
    .end local v23    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .local v9, "imgObj":Lcom/cerience/reader/render/ImageObj;
    :goto_0
    return-object v4

    .line 307
    .end local v3    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v9    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v23    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    :cond_0
    move-object/from16 v0, v22

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v15

    .line 310
    .local v15, "clipBox":Lcom/cerience/reader/render/XYRect;
    const/4 v4, 0x3

    new-array v0, v4, [B

    move-object/from16 v18, v0

    .line 311
    .local v18, "color":[B
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v29

    .line 312
    .local v29, "rgb":Lcom/cerience/reader/pdf/GfxRGB;
    const/4 v4, 0x0

    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v18, v4

    .line 313
    const/4 v4, 0x1

    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v18, v4

    .line 314
    const/4 v4, 0x2

    move-object/from16 v0, v29

    iget v5, v0, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v5}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v5

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v18, v4

    .line 318
    const/4 v4, 0x3

    new-array v8, v4, [I

    .line 319
    .local v8, "maskColors":[I
    const/4 v4, 0x0

    const/4 v5, 0x0

    aget-byte v5, v18, v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v8, v4

    .line 320
    const/4 v4, 0x1

    const/4 v5, 0x1

    aget-byte v5, v18, v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v8, v4

    .line 321
    const/4 v4, 0x2

    const/4 v5, 0x2

    aget-byte v5, v18, v5

    and-int/lit16 v5, v5, 0xff

    aput v5, v8, v4

    .line 324
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/pdf/RenderOutputDev;->isSmallTransform(Lcom/cerience/reader/pdf/GfxState;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 325
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    if-eqz v4, :cond_5

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    if-lez v4, :cond_5

    .line 326
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Lcom/cerience/reader/render/RenderObj;

    .line 327
    .local v26, "lastRenderObj":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v26

    instance-of v4, v0, Lcom/cerience/reader/render/ImageObj;

    if-eqz v4, :cond_5

    move-object/from16 v25, v26

    .line 328
    check-cast v25, Lcom/cerience/reader/render/ImageObj;

    .line 329
    .local v25, "lastImageObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/render/ImageObj;->getTileSize()Lcom/cerience/reader/render/XYDimension;

    move-result-object v30

    .line 330
    .local v30, "tileSize":Lcom/cerience/reader/render/XYDimension;
    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v4, :cond_5

    .line 331
    if-nez v30, :cond_1

    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v0, p4

    if-ne v4, v0, :cond_1

    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v0, p5

    if-eq v4, v0, :cond_2

    .line 332
    :cond_1
    if-eqz v30, :cond_5

    move-object/from16 v0, v30

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/XYDimension;->equals(II)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 333
    :cond_2
    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v22

    iget-object v5, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/render/XYRect;->adjoins(Lcom/cerience/reader/render/XYRect;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 334
    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object/from16 v0, v22

    iget v11, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v10, p6

    invoke-virtual/range {v3 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;->equals(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 336
    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/render/ImageObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v27

    .line 337
    .local v27, "paths1":[Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v28

    .line 338
    .local v28, "paths2":[Landroid/graphics/Path;
    move-object/from16 v0, v27

    move-object/from16 v1, v28

    if-ne v0, v1, :cond_5

    .line 339
    if-eqz v15, :cond_3

    .line 341
    invoke-virtual/range {v25 .. v25}, Lcom/cerience/reader/render/ImageObj;->getUserClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v24

    .line 342
    .local v24, "lastClipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v24, :cond_3

    .line 343
    move-object/from16 v0, v24

    invoke-virtual {v0, v15}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 346
    .end local v24    # "lastClipBox":Lcom/cerience/reader/render/XYRect;
    :cond_3
    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v22

    iget-object v5, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    .line 347
    move-object/from16 v0, v25

    iget-byte v4, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    or-int/lit8 v4, v4, 0x6

    int-to-byte v4, v4

    move-object/from16 v0, v25

    iput-byte v4, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    .line 348
    if-nez v30, :cond_4

    .line 349
    move-object/from16 v0, v25

    move/from16 v1, p4

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/ImageObj;->setTileSize(II)V

    .line 353
    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_4

    .line 355
    :try_start_0
    move-object/from16 v0, v25

    iget-object v9, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    move/from16 v11, p4

    move/from16 v12, p5

    invoke-virtual/range {v9 .. v16}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    .end local v15    # "clipBox":Lcom/cerience/reader/render/XYRect;
    move-result-object v20

    .line 356
    .local v20, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, v25

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, v20

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 357
    if-nez v20, :cond_4

    .line 358
    move-object/from16 v0, v25

    iget-byte v4, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    or-int/lit8 v4, v4, 0x1

    int-to-byte v4, v4

    move-object/from16 v0, v25

    iput-byte v4, v0, Lcom/cerience/reader/render/ImageObj;->flags:B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 364
    .end local v20    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    :cond_4
    :goto_1
    const/4 v9, 0x0

    move-object/from16 v3, v21

    .end local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v3    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    move-object v4, v9

    move-object/from16 v9, v23

    .end local v23    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v9    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    goto/16 :goto_0

    .line 371
    .end local v3    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v9    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v25    # "lastImageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v26    # "lastRenderObj":Lcom/cerience/reader/render/RenderObj;
    .end local v27    # "paths1":[Landroid/graphics/Path;
    .end local v28    # "paths2":[Landroid/graphics/Path;
    .end local v30    # "tileSize":Lcom/cerience/reader/render/XYDimension;
    .restart local v15    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v23    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    :cond_5
    if-nez v21, :cond_9

    .line 372
    new-instance v3, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object/from16 v0, v22

    iget v11, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v10, p6

    invoke-direct/range {v3 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 374
    .end local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v3    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    :goto_2
    new-instance v9, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v0, v22

    iget-object v10, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v22

    iget v11, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    move-object/from16 v0, v22

    iget v12, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v16

    const/16 v17, 0x0

    move-object v13, v3

    move-object/from16 v14, v19

    invoke-direct/range {v9 .. v17}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 375
    .end local v23    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v9    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v4, :cond_6

    if-eqz p8, :cond_6

    .line 376
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-virtual {v4, v9, v5}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 379
    :cond_6
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v4

    invoke-virtual {v9, v4, v5}, Lcom/cerience/reader/render/ImageObj;->setFillOpacity(D)V

    .line 380
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v4

    invoke-virtual {v9, v4}, Lcom/cerience/reader/render/ImageObj;->setBlendMode(I)V

    .line 381
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 382
    const/4 v4, 0x4

    invoke-virtual {v9, v4}, Lcom/cerience/reader/render/ImageObj;->setFlag(C)V

    .line 384
    :cond_7
    if-eqz p8, :cond_8

    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    :cond_8
    move-object v4, v9

    .line 385
    goto/16 :goto_0

    .line 360
    .end local v3    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v9    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v15    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v23    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v25    # "lastImageObj":Lcom/cerience/reader/render/ImageObj;
    .restart local v26    # "lastRenderObj":Lcom/cerience/reader/render/RenderObj;
    .restart local v27    # "paths1":[Landroid/graphics/Path;
    .restart local v28    # "paths2":[Landroid/graphics/Path;
    .restart local v30    # "tileSize":Lcom/cerience/reader/render/XYDimension;
    :catch_0
    move-exception v4

    goto :goto_1

    .end local v25    # "lastImageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v26    # "lastRenderObj":Lcom/cerience/reader/render/RenderObj;
    .end local v27    # "paths1":[Landroid/graphics/Path;
    .end local v28    # "paths2":[Landroid/graphics/Path;
    .end local v30    # "tileSize":Lcom/cerience/reader/render/XYDimension;
    .restart local v15    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_9
    move-object/from16 v3, v21

    .end local v21    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .restart local v3    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    goto :goto_2
.end method

.method drawMaskedImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IIZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 15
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
    .line 533
    const/4 v1, 0x0

    .line 535
    .local v1, "imgObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v13

    .line 536
    .local v13, "ctm":[I
    invoke-direct {p0, v13}, Lcom/cerience/reader/pdf/RenderOutputDev;->getImageInfo([I)Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;

    move-result-object v14

    .line 537
    .local v14, "imgInfo":Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;
    if-nez v14, :cond_0

    .line 538
    const/4 v2, 0x0

    .line 556
    :goto_0
    return-object v2

    .line 542
    :cond_0
    iget-object v2, v14, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v12

    .line 546
    .local v12, "clipBox":Lcom/cerience/reader/render/XYRect;
    new-instance v0, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget v8, v14, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    move-object/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v7, p10

    move-object/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 548
    .end local v1    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .local v0, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    new-instance v1, Lcom/cerience/reader/render/ImageObj;

    iget-object v2, v14, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    iget v3, v14, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    iget v4, v14, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    iget-object v5, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v8

    const/4 v9, 0x0

    move-object v5, v0

    move-object v6, v13

    move-object v7, v12

    invoke-direct/range {v1 .. v9}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 549
    .restart local v1    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v2, :cond_1

    if-eqz p11, :cond_1

    .line 550
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-virtual {v2, v1, v3}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 552
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/render/ImageObj;->setFillOpacity(D)V

    .line 553
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/render/ImageObj;->setBlendMode(I)V

    .line 554
    if-eqz p11, :cond_2

    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    :cond_2
    move-object v2, v1

    .line 556
    goto :goto_0
.end method

.method drawSoftMaskedImage(Lcom/cerience/reader/render/PDFObserver;Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Z)Lcom/cerience/reader/render/ImageObj;
    .locals 55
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
    .line 446
    const/16 v20, 0x0

    .line 448
    .local v20, "imgObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v25

    .line 449
    .local v25, "ctm":[I
    move-object/from16 v0, p0

    move-object/from16 v1, v25

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->getImageInfo([I)Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;

    move-result-object v52

    .line 450
    .local v52, "imgInfo":Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;
    if-nez v52, :cond_0

    .line 451
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v11, p12

    invoke-super/range {v2 .. v11}, Lcom/cerience/reader/pdf/OutputDev;->drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;

    .line 452
    const/4 v6, 0x0

    .line 524
    :goto_0
    return-object v6

    .line 456
    :cond_0
    move-object/from16 v0, v52

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v26

    .line 459
    .local v26, "clipBox":Lcom/cerience/reader/render/XYRect;
    new-instance v2, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v0, v52

    iget v10, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    move-object/from16 v6, p7

    invoke-direct/range {v2 .. v13}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 462
    .local v2, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    new-instance v3, Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, v52

    iget v11, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->rotationMirror:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move-object/from16 v7, p11

    invoke-direct/range {v3 .. v14}, Lcom/cerience/reader/pdf/EncImageObj;-><init>(Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZILcom/cerience/reader/pdf/PDFStream;II)V

    .line 464
    .local v3, "encMaskImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    .line 468
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v13

    .line 469
    .local v13, "imgWidth":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v19

    .line 470
    .local v19, "imgHeight":I
    mul-int v6, v13, v19

    const v7, 0x186a0

    if-ge v6, v7, :cond_8

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v6

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getWidth()I

    move-result v7

    if-ne v6, v7, :cond_8

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v6

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getHeight()I

    move-result v7

    if-ne v6, v7, :cond_8

    .line 471
    move-object/from16 v0, v52

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v52

    iget-object v7, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v4, v2

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v11}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v48

    .line 472
    .local v48, "encImg":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v48, :cond_1

    .line 473
    move-object/from16 v0, v52

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    iget v5, v6, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v52

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v4, p1

    invoke-virtual/range {v3 .. v10}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v51

    .line 474
    .local v51, "encMaskImg":Lcom/cerience/reader/render/EncodedImage;
    if-eqz v51, :cond_1

    .line 475
    invoke-virtual/range {v48 .. v48}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v49

    .line 476
    .local v49, "encImgBitmap":Landroid/graphics/Bitmap;
    invoke-virtual/range {v51 .. v51}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 477
    .local v4, "encMaskImgBitmap":Landroid/graphics/Bitmap;
    new-array v0, v13, [I

    move-object/from16 v50, v0

    .line 478
    .local v50, "encImgLine":[I
    new-array v5, v13, [I

    .line 479
    .local v5, "encMaskImgLine":[I
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move/from16 v0, v19

    invoke-static {v13, v0, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v54

    .line 480
    .local v54, "outputBitmap":Landroid/graphics/Bitmap;
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    move/from16 v0, v19

    if-lt v9, v0, :cond_5

    .line 491
    new-instance v14, Lcom/cerience/reader/render/EncodedImage;

    sget-object v16, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v17, 0x64

    const/16 v20, 0x1

    const/16 v21, 0x1

    const/16 v22, 0x1

    move-object/from16 v15, v54

    move/from16 v18, v13

    invoke-direct/range {v14 .. v22}, Lcom/cerience/reader/render/EncodedImage;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;IIIIIZ)V

    .line 492
    .end local v20    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .local v14, "outputEncImg":Lcom/cerience/reader/render/EncodedImage;
    invoke-virtual {v2, v14}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 493
    new-instance v20, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v0, v52

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v21, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    move/from16 v22, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    move/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v27

    const/16 v28, 0x0

    move-object/from16 v24, v2

    invoke-direct/range {v20 .. v28}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 495
    .restart local v20    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->clearEncodedImage()V

    .line 511
    .end local v4    # "encMaskImgBitmap":Landroid/graphics/Bitmap;
    .end local v5    # "encMaskImgLine":[I
    .end local v9    # "i":I
    .end local v13    # "imgWidth":I
    .end local v14    # "outputEncImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v19    # "imgHeight":I
    .end local v48    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v49    # "encImgBitmap":Landroid/graphics/Bitmap;
    .end local v50    # "encImgLine":[I
    .end local v51    # "encMaskImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v54    # "outputBitmap":Landroid/graphics/Bitmap;
    :cond_1
    :goto_2
    if-nez v20, :cond_3

    .line 513
    new-instance v20, Lcom/cerience/reader/render/ImageObj;

    .end local v20    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v52

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v38, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    move/from16 v39, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    move/from16 v40, v0

    const/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    move-object/from16 v37, v20

    move-object/from16 v42, v25

    invoke-direct/range {v37 .. v45}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 514
    .restart local v20    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v6, :cond_2

    if-eqz p12, :cond_2

    .line 515
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, v20

    move-object/from16 v1, p1

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 517
    :cond_2
    const/16 v44, 0x0

    const/16 v45, 0x0

    move-object/from16 v37, p0

    move-object/from16 v38, p2

    move-object/from16 v39, p3

    move-object/from16 v40, p4

    move/from16 v41, p5

    move/from16 v42, p6

    move-object/from16 v43, p7

    move/from16 v46, p12

    invoke-super/range {v37 .. v46}, Lcom/cerience/reader/pdf/OutputDev;->drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;

    .line 520
    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v6

    move-object/from16 v0, v20

    invoke-virtual {v0, v6, v7}, Lcom/cerience/reader/render/ImageObj;->setFillOpacity(D)V

    .line 521
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v6

    move-object/from16 v0, v20

    invoke-virtual {v0, v6}, Lcom/cerience/reader/render/ImageObj;->setBlendMode(I)V

    .line 522
    if-eqz p12, :cond_4

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    :cond_4
    move-object/from16 v6, v20

    .line 524
    goto/16 :goto_0

    .line 481
    .restart local v4    # "encMaskImgBitmap":Landroid/graphics/Bitmap;
    .restart local v5    # "encMaskImgLine":[I
    .restart local v9    # "i":I
    .restart local v13    # "imgWidth":I
    .restart local v19    # "imgHeight":I
    .restart local v48    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v49    # "encImgBitmap":Landroid/graphics/Bitmap;
    .restart local v50    # "encImgLine":[I
    .restart local v51    # "encMaskImg":Lcom/cerience/reader/render/EncodedImage;
    .restart local v54    # "outputBitmap":Landroid/graphics/Bitmap;
    :cond_5
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x1

    move v7, v13

    move v10, v13

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 482
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x1

    move-object/from16 v10, v49

    move-object/from16 v11, v50

    move v15, v9

    move/from16 v16, v13

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 483
    const/16 v53, 0x0

    .local v53, "j":I
    :goto_3
    move/from16 v0, v53

    if-lt v0, v13, :cond_6

    .line 489
    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x1

    move-object/from16 v10, v54

    move-object/from16 v11, v50

    move v15, v9

    move/from16 v16, v13

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 480
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 484
    :cond_6
    aget v6, v5, v53

    const v7, 0xff00

    and-int v47, v6, v7

    .line 485
    .local v47, "b":I
    const v6, 0xff00

    move/from16 v0, v47

    if-eq v0, v6, :cond_7

    .line 486
    aget v6, v50, v53

    const v7, 0xffffff

    and-int/2addr v6, v7

    shl-int/lit8 v7, v47, 0x10

    or-int/2addr v6, v7

    aput v6, v50, v53

    .line 483
    :cond_7
    add-int/lit8 v53, v53, 0x1

    goto :goto_3

    .line 499
    .end local v4    # "encMaskImgBitmap":Landroid/graphics/Bitmap;
    .end local v5    # "encMaskImgLine":[I
    .end local v9    # "i":I
    .end local v47    # "b":I
    .end local v48    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v49    # "encImgBitmap":Landroid/graphics/Bitmap;
    .end local v50    # "encImgLine":[I
    .end local v51    # "encMaskImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v53    # "j":I
    .end local v54    # "outputBitmap":Landroid/graphics/Bitmap;
    :cond_8
    new-instance v27, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v0, v52

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v28, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    move/from16 v29, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    move/from16 v30, v0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v31, v3

    move-object/from16 v32, v25

    invoke-direct/range {v27 .. v35}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 500
    .local v27, "maskImgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v6, :cond_9

    if-eqz p12, :cond_9

    .line 501
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, v27

    move-object/from16 v1, p1

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    .line 503
    :cond_9
    new-instance v36, Ljava/util/Vector;

    invoke-direct/range {v36 .. v36}, Ljava/util/Vector;-><init>()V

    .line 504
    .local v36, "softMaskObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, v36

    move-object/from16 v1, v27

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 505
    new-instance v20, Lcom/cerience/reader/render/ImageObj;

    .end local v20    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v52

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->bbox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v29, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->ulx:F

    move/from16 v30, v0

    move-object/from16 v0, v52

    iget v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$ImageInfo;->uly:F

    move/from16 v31, v0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v35

    move-object/from16 v28, v20

    move-object/from16 v32, v2

    move-object/from16 v33, v25

    move-object/from16 v34, v26

    invoke-direct/range {v28 .. v36}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 506
    .restart local v20    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v6, :cond_1

    if-eqz p12, :cond_1

    .line 507
    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, v20

    move-object/from16 v1, p1

    invoke-virtual {v6, v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->addToCache(Lcom/cerience/reader/render/ImageObj;Lcom/cerience/reader/render/PDFObserver;)V

    goto/16 :goto_2
.end method

.method drawStringFast(Lcom/cerience/reader/pdf/GfxState;[C[C[FFI)V
    .locals 37
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "text"    # [C
    .param p3, "glyphs"    # [C
    .param p4, "xPts"    # [F
    .param p5, "yPt"    # F
    .param p6, "numChars"    # I

    .prologue
    .line 1324
    const/4 v4, 0x0

    aget v4, p4, v4

    move-object/from16 v0, p1

    move/from16 v1, p5

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v21

    .line 1327
    .local v21, "basePt":Lcom/cerience/reader/pdf/IPoint;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getRender()I

    move-result v4

    and-int/lit8 v4, v4, 0x3

    const/4 v7, 0x1

    if-ne v4, v7, :cond_3

    .line 1328
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v6

    .line 1334
    .local v6, "color":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v18

    .line 1335
    .local v18, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v26

    .line 1336
    .local v26, "fontSize":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTransformedFontSize()I

    move-result v11

    .line 1337
    .local v11, "transformedFontSize":I
    const/4 v4, 0x1

    if-ge v11, v4, :cond_0

    const/4 v11, 0x1

    .line 1340
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFontTransMat()[I

    move-result-object v27

    .line 1341
    .local v27, "ftm":[I
    const/4 v4, 0x0

    aget v4, v27, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v12, v4, v11

    .line 1342
    .local v12, "A":I
    const/4 v4, 0x1

    aget v4, v27, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v13, v4, v11

    .line 1343
    .local v13, "B":I
    const/4 v4, 0x2

    aget v4, v27, v4

    neg-int v4, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v14, v4, v11

    .line 1344
    .local v14, "C":I
    const/4 v4, 0x3

    aget v4, v27, v4

    neg-int v4, v4

    mul-int/lit8 v4, v4, 0x64

    div-int v15, v4, v11

    .line 1345
    .local v15, "D":I
    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v13, v14, v15}, Lcom/cerience/reader/pdf/RenderOutputDev;->getRotation(IIII)I

    move-result v16

    .line 1349
    .local v16, "rotation":I
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getAscent()I

    move-result v4

    int-to-float v0, v4

    move/from16 v24, v0

    .line 1350
    .local v24, "fontAscent":F
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getDescent()I

    move-result v4

    int-to-float v0, v4

    move/from16 v25, v0

    .line 1353
    .local v25, "fontDescent":F
    const/high16 v4, 0x43fa0000    # 500.0f

    cmpg-float v4, v24, v4

    if-gez v4, :cond_1

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    const/high16 v7, 0x43fa0000    # 500.0f

    cmpg-float v4, v4, v7

    if-gez v4, :cond_1

    move-object/from16 v0, v18

    iget v4, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    const/high16 v7, 0x42c80000    # 100.0f

    cmpl-float v4, v4, v7

    if-lez v4, :cond_1

    .line 1354
    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float v4, v4, v24

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    div-float v24, v4, v7

    .line 1355
    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float v4, v4, v25

    move-object/from16 v0, v18

    iget v7, v0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    div-float v25, v4, v7

    .line 1357
    :cond_1
    mul-float v4, v24, v26

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v4, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/GfxState;->textTransformDeltaY(F)F

    move-result v20

    .line 1358
    .local v20, "ascent":F
    mul-float v4, v25, v26

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v4, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/GfxState;->textTransformDeltaY(F)F

    move-result v23

    .line 1360
    .local v23, "descent":F
    if-nez v16, :cond_4

    .line 1361
    const/4 v4, 0x0

    aget v4, p4, v4

    add-float v7, p5, v20

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v7}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v34

    .line 1362
    .local v34, "topLeftPt":Lcom/cerience/reader/pdf/IPoint;
    aget v4, p4, p6

    add-float v7, p5, v23

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v7}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v22

    .line 1372
    .local v22, "btmRightPt":Lcom/cerience/reader/pdf/IPoint;
    :goto_1
    move-object/from16 v0, v34

    iget v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, v22

    iget v7, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    if-lt v4, v7, :cond_2

    .line 1373
    const/4 v4, 0x0

    aget v32, p4, v4

    .line 1374
    .local v32, "min":F
    const/4 v4, 0x0

    aget v31, p4, v4

    .line 1375
    .local v31, "max":F
    const/16 v28, 0x1

    .local v28, "i":I
    :goto_2
    move/from16 v0, v28

    move/from16 v1, p6

    if-le v0, v1, :cond_5

    .line 1379
    move-object/from16 v0, p1

    move/from16 v1, v32

    move/from16 v2, p5

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v33

    .line 1380
    .local v33, "tempPoint":Lcom/cerience/reader/pdf/IPoint;
    move-object/from16 v0, v33

    iget v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, v34

    iput v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    .line 1381
    int-to-float v4, v11

    add-float v4, v4, v31

    move-object/from16 v0, p1

    move/from16 v1, p5

    invoke-virtual {v0, v4, v1}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v33

    .line 1382
    move-object/from16 v0, v33

    iget v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, v22

    iput v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    .line 1384
    .end local v28    # "i":I
    .end local v31    # "max":F
    .end local v32    # "min":F
    .end local v33    # "tempPoint":Lcom/cerience/reader/pdf/IPoint;
    :cond_2
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v34

    iget v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, v34

    iget v7, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    move-object/from16 v0, v22

    iget v8, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, v34

    iget v9, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    sub-int/2addr v8, v9

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, v22

    iget v9, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    move-object/from16 v0, v34

    iget v10, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    sub-int/2addr v9, v10

    add-int/lit8 v9, v9, 0x1

    invoke-direct {v5, v4, v7, v8, v9}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1387
    .local v5, "bbox":Lcom/cerience/reader/render/XYRect;
    const/16 v17, 0x0

    .line 1388
    .local v17, "direction":C
    new-instance v4, Lcom/cerience/reader/render/TextObj;

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v19, v0

    invoke-direct/range {v4 .. v19}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;IZZIFIIIIIICLcom/cerience/reader/pdf/GfxFont;Lcom/cerience/reader/pdf/CpdfRender;)V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1389
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 1390
    mul-int/lit8 v4, p6, 0x2

    new-array v0, v4, [I

    move-object/from16 v35, v0

    .line 1391
    .local v35, "xyDevPts":[I
    move-object/from16 v0, p1

    move/from16 v1, p5

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->transformYLocRot0(F)I

    move-result v36

    .line 1392
    .local v36, "y":I
    const/16 v29, 0x0

    .line 1393
    .local v29, "j":I
    const/16 v28, 0x0

    .restart local v28    # "i":I
    move/from16 v30, v29

    .end local v29    # "j":I
    .local v30, "j":I
    :goto_3
    move/from16 v0, v28

    move/from16 v1, p6

    if-lt v0, v1, :cond_8

    .line 1397
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, v35

    move/from16 v3, p6

    invoke-virtual {v4, v0, v1, v2, v3}, Lcom/cerience/reader/render/TextObj;->addStringFast([C[C[II)V

    .line 1400
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v4

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 1401
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextA:I

    .line 1402
    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextB:I

    .line 1403
    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextC:I

    .line 1404
    move-object/from16 v0, p0

    iput v15, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextD:I

    .line 1405
    move-object/from16 v0, v21

    iget v4, v0, Lcom/cerience/reader/pdf/IPoint;->y:I

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    .line 1406
    move-object/from16 v0, v22

    iget v4, v0, Lcom/cerience/reader/pdf/IPoint;->x:I

    move-object/from16 v0, p0

    iput v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    .line 1407
    return-void

    .line 1330
    .end local v5    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "color":I
    .end local v11    # "transformedFontSize":I
    .end local v12    # "A":I
    .end local v13    # "B":I
    .end local v14    # "C":I
    .end local v15    # "D":I
    .end local v16    # "rotation":I
    .end local v17    # "direction":C
    .end local v18    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v20    # "ascent":F
    .end local v22    # "btmRightPt":Lcom/cerience/reader/pdf/IPoint;
    .end local v23    # "descent":F
    .end local v24    # "fontAscent":F
    .end local v25    # "fontDescent":F
    .end local v26    # "fontSize":F
    .end local v27    # "ftm":[I
    .end local v28    # "i":I
    .end local v30    # "j":I
    .end local v34    # "topLeftPt":Lcom/cerience/reader/pdf/IPoint;
    .end local v35    # "xyDevPts":[I
    .end local v36    # "y":I
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v6

    .restart local v6    # "color":I
    goto/16 :goto_0

    .line 1366
    .restart local v11    # "transformedFontSize":I
    .restart local v12    # "A":I
    .restart local v13    # "B":I
    .restart local v14    # "C":I
    .restart local v15    # "D":I
    .restart local v16    # "rotation":I
    .restart local v18    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v20    # "ascent":F
    .restart local v23    # "descent":F
    .restart local v24    # "fontAscent":F
    .restart local v25    # "fontDescent":F
    .restart local v26    # "fontSize":F
    .restart local v27    # "ftm":[I
    :cond_4
    aget v4, p4, p6

    add-float v7, p5, v23

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v7}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v34

    .line 1367
    .restart local v34    # "topLeftPt":Lcom/cerience/reader/pdf/IPoint;
    const/4 v4, 0x0

    aget v4, p4, v4

    add-float v7, p5, v20

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v7}, Lcom/cerience/reader/pdf/GfxState;->transform(FF)Lcom/cerience/reader/pdf/IPoint;

    move-result-object v22

    .restart local v22    # "btmRightPt":Lcom/cerience/reader/pdf/IPoint;
    goto/16 :goto_1

    .line 1376
    .restart local v28    # "i":I
    .restart local v31    # "max":F
    .restart local v32    # "min":F
    :cond_5
    aget v4, p4, v28

    cmpg-float v4, v4, v32

    if-gez v4, :cond_6

    aget v32, p4, v28

    .line 1377
    :cond_6
    aget v4, p4, v28

    cmpl-float v4, v4, v31

    if-lez v4, :cond_7

    aget v31, p4, v28

    .line 1375
    :cond_7
    add-int/lit8 v28, v28, 0x1

    goto/16 :goto_2

    .line 1394
    .end local v31    # "max":F
    .end local v32    # "min":F
    .restart local v5    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v17    # "direction":C
    .restart local v30    # "j":I
    .restart local v35    # "xyDevPts":[I
    .restart local v36    # "y":I
    :cond_8
    add-int/lit8 v29, v30, 0x1

    .end local v30    # "j":I
    .restart local v29    # "j":I
    aget v4, p4, v28

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/GfxState;->transformXLocRot0(F)I

    move-result v4

    aput v4, v35, v30

    .line 1395
    add-int/lit8 v30, v29, 0x1

    .end local v29    # "j":I
    .restart local v30    # "j":I
    aput v36, v35, v29

    .line 1393
    add-int/lit8 v28, v28, 0x1

    goto/16 :goto_3
.end method

.method dump()V
    .locals 8

    .prologue
    .line 254
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    if-eqz v0, :cond_2

    .line 255
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getLoadingPageNum()I

    move-result v7

    .line 256
    .local v7, "pageNum":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v4

    .line 257
    .local v4, "drawWithBitmap":Z
    if-nez v4, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/CpdfRender;->isFocusPage(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->isLoadingTextOnly()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getUseBitmapForProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 258
    :cond_0
    if-eqz v4, :cond_1

    .line 259
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsRendered:I

    .line 261
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v6

    .line 262
    .local v6, "numberObjs":I
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmapObj()Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    iget v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsRendered:I

    add-int/lit8 v3, v6, -0x1

    iget-object v5, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/render/PageBitmapObj;->render(Ljava/util/Vector;IIZLcom/cerience/reader/render/PDFObserver;)V

    .line 263
    iput v6, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsRendered:I

    .line 264
    if-eqz v4, :cond_2

    .line 265
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->recycleObjs(Ljava/util/Vector;)V

    .line 266
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->cleanObjCache()V

    .line 267
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getLoadingPageNum()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->cleanImageCache(I)V

    .line 271
    .end local v4    # "drawWithBitmap":Z
    .end local v6    # "numberObjs":I
    .end local v7    # "pageNum":I
    :cond_2
    return-void
.end method

.method endPage()V
    .locals 0

    .prologue
    .line 208
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 224
    return-void
.end method

.method endRenderGroup()V
    .locals 1

    .prologue
    .line 1749
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1753
    :goto_0
    return-void

    .line 1751
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 1752
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->groupType:I

    goto :goto_0
.end method

.method endString(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 9
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 961
    iget-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    if-eqz v7, :cond_3

    .line 963
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v1

    .line 964
    .local v1, "mat":[F
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getCurX()F

    move-result v5

    .line 965
    .local v5, "x":F
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getCurY()F

    move-result v6

    .line 966
    .local v6, "y":F
    const/4 v7, 0x0

    aget v7, v1, v7

    mul-float/2addr v7, v5

    const/4 v8, 0x2

    aget v8, v1, v8

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    const/4 v8, 0x4

    aget v8, v1, v8

    add-float/2addr v7, v8

    float-to-int v2, v7

    .line 967
    .local v2, "ptX":I
    const/4 v7, 0x1

    aget v7, v1, v7

    mul-float/2addr v7, v5

    const/4 v8, 0x3

    aget v8, v1, v8

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    const/4 v8, 0x5

    aget v8, v1, v8

    add-float/2addr v7, v8

    float-to-int v3, v7

    .line 968
    .local v3, "ptY":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v7, v2, v3}, Lcom/cerience/reader/render/TextObj;->finish(II)V

    .line 969
    iget-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    iget-object v7, v7, Lcom/cerience/reader/render/TextObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 970
    .local v0, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v0, :cond_1

    .line 971
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->width:I

    if-eqz v7, :cond_0

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->height:I

    if-nez v7, :cond_4

    .line 973
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->removeLastTextObj()V

    .line 979
    :cond_1
    :goto_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v4

    .line 980
    .local v4, "textClipPaths":[Landroid/graphics/Path;
    if-eqz v4, :cond_2

    .line 981
    iget-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v7, v4}, Lcom/cerience/reader/render/TextObj;->setUserClipPaths([Landroid/graphics/Path;)V

    .line 983
    :cond_2
    const/4 v7, 0x0

    iput-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 985
    .end local v0    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "mat":[F
    .end local v2    # "ptX":I
    .end local v3    # "ptY":I
    .end local v4    # "textClipPaths":[Landroid/graphics/Path;
    .end local v5    # "x":F
    .end local v6    # "y":F
    :cond_3
    return-void

    .line 975
    .restart local v0    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v1    # "mat":[F
    .restart local v2    # "ptX":I
    .restart local v3    # "ptY":I
    .restart local v5    # "x":F
    .restart local v6    # "y":F
    :cond_4
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 976
    iget-object v7, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v7, v0}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    goto :goto_0
.end method

.method endSubPage()V
    .locals 0

    .prologue
    .line 248
    return-void
.end method

.method endTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1560
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 1561
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->originalObjs:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->setLoadingObjs(Ljava/util/Vector;)V

    .line 1562
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->inTransparency:Z

    .line 1563
    return-void
.end method

.method eoClip(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 5
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 926
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v0

    .line 927
    .local v0, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/GfxPath;->finalize([F)V

    .line 928
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->isRect()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 929
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/render/XYRect;->intersect(Lcom/cerience/reader/render/XYRect;)V

    .line 935
    :cond_0
    :goto_0
    return-void

    .line 931
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 932
    new-instance v1, Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->getPath()Landroid/graphics/Path;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 933
    .local v1, "newClipPath":Landroid/graphics/Path;
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    const/4 v3, 0x5

    invoke-virtual {v2, v1, v3}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->addClipPath(Landroid/graphics/Path;S)V

    goto :goto_0
.end method

.method eoFill(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 12
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 702
    const/4 v5, 0x5

    .line 703
    .local v5, "pathType":I
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v10

    .line 704
    .local v10, "floatCTM":[F
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v11

    .line 705
    .local v11, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {v11, v10}, Lcom/cerience/reader/pdf/GfxPath;->getNativePath([F)Landroid/graphics/Path;

    move-result-object v4

    .line 706
    .local v4, "nativePath":Landroid/graphics/Path;
    if-eqz v4, :cond_3

    .line 707
    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v4, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 708
    const/4 v2, 0x0

    invoke-virtual {v11, v10, v2}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 709
    .local v1, "bbox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 710
    .local v7, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v7, :cond_0

    iget v2, v7, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v2, :cond_3

    iget v2, v7, Lcom/cerience/reader/render/XYRect;->height:I

    if-lez v2, :cond_3

    .line 711
    :cond_0
    new-instance v0, Lcom/cerience/reader/render/PathObj;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/GfxPath;->getNumSegments()I

    move-result v6

    iget-object v8, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v8

    iget-object v9, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v9, v9, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 712
    .local v0, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 713
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 714
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getMiterLimit()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setMiterLimit(F)V

    .line 715
    if-nez p2, :cond_1

    .line 716
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setNoAntialiasMode(Z)V

    .line 718
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 719
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setFlag(C)V

    .line 721
    :cond_2
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 724
    .end local v0    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v1    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_3
    return-void
.end method

.method eoFillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 16
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 866
    const/4 v6, 0x7

    .line 867
    .local v6, "pathType":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v11

    .line 868
    .local v11, "floatCTM":[F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v12

    .line 869
    .local v12, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {v12, v11}, Lcom/cerience/reader/pdf/GfxPath;->getNativePath([F)Landroid/graphics/Path;

    move-result-object v5

    .line 870
    .local v5, "nativePath":Landroid/graphics/Path;
    if-eqz v5, :cond_5

    .line 871
    sget-object v3, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v5, v3}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 872
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTransformedLineWidth()F

    move-result v4

    .line 873
    .local v4, "lineWidth":F
    invoke-virtual {v12, v11, v4}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 874
    .local v2, "bbox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 875
    .local v8, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v8, :cond_0

    iget v3, v8, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v3, :cond_5

    iget v3, v8, Lcom/cerience/reader/render/XYRect;->height:I

    if-lez v3, :cond_5

    .line 876
    :cond_0
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v3

    invoke-virtual {v12}, Lcom/cerience/reader/pdf/GfxPath;->getNumSegments()I

    move-result v7

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v10, v10, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 877
    .local v1, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 878
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/cerience/reader/render/PathObj;->setStrokeOpacity(D)V

    .line 879
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 880
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getMiterLimit()F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setMiterLimit(F)V

    .line 881
    if-nez p2, :cond_1

    .line 882
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setNoAntialiasMode(Z)V

    .line 884
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDash()[F

    move-result-object v3

    if-eqz v3, :cond_2

    .line 885
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDash()[F

    move-result-object v14

    .line 886
    .local v14, "lineDash":[F
    array-length v3, v14

    new-array v15, v3, [F

    .line 887
    .local v15, "transLineDash":[F
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    array-length v3, v14

    if-lt v13, v3, :cond_6

    .line 890
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDashStart()F

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v3

    invoke-virtual {v1, v15, v3}, Lcom/cerience/reader/render/PathObj;->setPathEffect([FF)V

    .line 892
    .end local v13    # "i":I
    .end local v14    # "lineDash":[F
    .end local v15    # "transLineDash":[F
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v3

    if-eqz v3, :cond_3

    .line 893
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setLineCap(I)V

    .line 895
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineJoin()I

    move-result v3

    if-eqz v3, :cond_4

    .line 896
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineJoin()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setLineJoin(I)V

    .line 898
    :cond_4
    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 901
    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v2    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v4    # "lineWidth":F
    .end local v8    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_5
    return-void

    .line 888
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .restart local v2    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v4    # "lineWidth":F
    .restart local v8    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v13    # "i":I
    .restart local v14    # "lineDash":[F
    .restart local v15    # "transLineDash":[F
    :cond_6
    aget v3, v14, v13

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v3

    aput v3, v15, v13

    .line 887
    add-int/lit8 v13, v13, 0x1

    goto :goto_0
.end method

.method fastText()Z
    .locals 1

    .prologue
    .line 1628
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method fill(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 12
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 730
    const/4 v5, 0x1

    .line 731
    .local v5, "pathType":I
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v10

    .line 732
    .local v10, "floatCTM":[F
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v11

    .line 733
    .local v11, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {v11, v10}, Lcom/cerience/reader/pdf/GfxPath;->getNativePath([F)Landroid/graphics/Path;

    move-result-object v4

    .line 734
    .local v4, "nativePath":Landroid/graphics/Path;
    if-eqz v4, :cond_3

    .line 735
    sget-object v2, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {v4, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 736
    const/4 v2, 0x0

    invoke-virtual {v11, v10, v2}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 737
    .local v1, "bbox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 738
    .local v7, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v7, :cond_0

    iget v2, v7, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v2, :cond_3

    iget v2, v7, Lcom/cerience/reader/render/XYRect;->height:I

    if-lez v2, :cond_3

    .line 739
    :cond_0
    new-instance v0, Lcom/cerience/reader/render/PathObj;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v11}, Lcom/cerience/reader/pdf/GfxPath;->getNumSegments()I

    move-result v6

    iget-object v8, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v8

    iget-object v9, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v9, v9, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 740
    .local v0, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 741
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 742
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getMiterLimit()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setMiterLimit(F)V

    .line 743
    if-nez p2, :cond_1

    .line 744
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setNoAntialiasMode(Z)V

    .line 746
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 747
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/PathObj;->setFlag(C)V

    .line 749
    :cond_2
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 752
    .end local v0    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v1    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_3
    return-void
.end method

.method fillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V
    .locals 16
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bAntiAlias"    # Z

    .prologue
    .line 819
    const/4 v6, 0x3

    .line 820
    .local v6, "pathType":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v11

    .line 821
    .local v11, "floatCTM":[F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v12

    .line 822
    .local v12, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {v12, v11}, Lcom/cerience/reader/pdf/GfxPath;->getNativePath([F)Landroid/graphics/Path;

    move-result-object v5

    .line 823
    .local v5, "nativePath":Landroid/graphics/Path;
    if-eqz v5, :cond_7

    .line 824
    sget-object v3, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {v5, v3}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 825
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTransformedLineWidth()F

    move-result v4

    .line 826
    .local v4, "lineWidth":F
    invoke-virtual {v12, v11, v4}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 827
    .local v2, "bbox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 828
    .local v8, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v8, :cond_0

    iget v3, v8, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v3, :cond_7

    iget v3, v8, Lcom/cerience/reader/render/XYRect;->height:I

    if-lez v3, :cond_7

    .line 829
    :cond_0
    new-instance v1, Lcom/cerience/reader/render/PathObj;

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v3

    invoke-virtual {v12}, Lcom/cerience/reader/pdf/GfxPath;->getNumSegments()I

    move-result v7

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v10, v10, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    invoke-direct/range {v1 .. v10}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 830
    .local v1, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/cerience/reader/render/PathObj;->setFillOpacity(D)V

    .line 831
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v9

    invoke-virtual {v1, v9, v10}, Lcom/cerience/reader/render/PathObj;->setStrokeOpacity(D)V

    .line 832
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 833
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getMiterLimit()F

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setMiterLimit(F)V

    .line 834
    if-nez p2, :cond_1

    .line 835
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setNoAntialiasMode(Z)V

    .line 837
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDash()[F

    move-result-object v3

    if-eqz v3, :cond_2

    .line 838
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDash()[F

    move-result-object v14

    .line 839
    .local v14, "lineDash":[F
    array-length v3, v14

    new-array v15, v3, [F

    .line 840
    .local v15, "transLineDash":[F
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    array-length v3, v14

    if-lt v13, v3, :cond_8

    .line 843
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDashStart()F

    move-result v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v3

    invoke-virtual {v1, v15, v3}, Lcom/cerience/reader/render/PathObj;->setPathEffect([FF)V

    .line 845
    .end local v13    # "i":I
    .end local v14    # "lineDash":[F
    .end local v15    # "transLineDash":[F
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v3

    if-eqz v3, :cond_3

    .line 846
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setLineCap(I)V

    .line 848
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineJoin()I

    move-result v3

    if-eqz v3, :cond_4

    .line 849
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineJoin()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setLineJoin(I)V

    .line 851
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 852
    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setFlag(C)V

    .line 854
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 855
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/cerience/reader/render/PathObj;->setFlag(C)V

    .line 857
    :cond_6
    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 860
    .end local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v2    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v4    # "lineWidth":F
    .end local v8    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_7
    return-void

    .line 841
    .restart local v1    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .restart local v2    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v4    # "lineWidth":F
    .restart local v8    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v13    # "i":I
    .restart local v14    # "lineDash":[F
    .restart local v15    # "transLineDash":[F
    :cond_8
    aget v3, v14, v13

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v3

    aput v3, v15, v13

    .line 840
    add-int/lit8 v13, v13, 0x1

    goto :goto_0
.end method

.method finalizeLoadingObjs()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 1848
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    if-eqz v2, :cond_0

    .line 1849
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-boolean v2, v2, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->inTransparency:Z

    if-eqz v2, :cond_2

    move v0, v1

    .line 1850
    .local v0, "inTransparency":Z
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->groupType:I

    if-ne v2, v1, :cond_3

    if-nez v0, :cond_3

    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1851
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->annotationObjs:Ljava/util/Vector;

    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1855
    :goto_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1857
    .end local v0    # "inTransparency":Z
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    if-eqz v1, :cond_1

    .line 1858
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->addSmallImages()V

    .line 1860
    :cond_1
    return-void

    .line 1849
    :cond_2
    const/4 v0, 0x0

    goto :goto_0

    .line 1853
    .restart local v0    # "inTransparency":Z
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public getAnnotRenderObjs()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 136
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->annotationObjs:Ljava/util/Vector;

    return-object v0
.end method

.method getClipBox()Lcom/cerience/reader/render/XYRect;
    .locals 2

    .prologue
    .line 1463
    const/4 v0, 0x0

    .line 1464
    .local v0, "clipBox":Lcom/cerience/reader/render/XYRect;
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1465
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    .end local v0    # "clipBox":Lcom/cerience/reader/render/XYRect;
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 1467
    .restart local v0    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_0
    return-object v0
.end method

.method getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;
    .locals 2
    .param p1, "objectBox"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1475
    const/4 v0, 0x0

    .line 1476
    .local v0, "clipBox":Lcom/cerience/reader/render/XYRect;
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1477
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/cerience/reader/render/XYRect;->contains(Lcom/cerience/reader/render/XYRect;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1478
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    .end local v0    # "clipBox":Lcom/cerience/reader/render/XYRect;
    invoke-direct {v0, p1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 1479
    .restart local v0    # "clipBox":Lcom/cerience/reader/render/XYRect;
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/XYRect;->intersect(Lcom/cerience/reader/render/XYRect;)V

    .line 1482
    :cond_0
    return-object v0
.end method

.method getClipPaths()[Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 1497
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$2(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)[Landroid/graphics/Path;

    move-result-object v0

    return-object v0
.end method

.method public getLoadingObjs()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1807
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    return-object v0
.end method

.method public getLoadingPageNum()I
    .locals 1

    .prologue
    .line 173
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getLoadingPageNum()I

    move-result v0

    .line 176
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getNumObjsRendered()I
    .locals 1

    .prologue
    .line 100
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsRendered:I

    return v0
.end method

.method public getObjs()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 93
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    return-object v0
.end method

.method public getObjsSize()I
    .locals 3

    .prologue
    .line 105
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    if-nez v0, :cond_1

    .line 106
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objsSize:I

    .line 111
    :cond_0
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objsSize:I

    return v0

    .line 107
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsSized:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 108
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objsSize:I

    iget v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsSized:I

    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->calcObjsSize(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objsSize:I

    .line 109
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsSized:I

    goto :goto_0
.end method

.method getPageHeight()I
    .locals 1

    .prologue
    .line 169
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageHeight:I

    return v0
.end method

.method getPageWidth()I
    .locals 1

    .prologue
    .line 162
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageWidth:I

    return v0
.end method

.method getRotation(IIII)I
    .locals 2
    .param p1, "A"    # I
    .param p2, "B"    # I
    .param p3, "C"    # I
    .param p4, "D"    # I

    .prologue
    .line 1413
    const/4 v0, -0x1

    .line 1414
    .local v0, "rotation":I
    if-nez p2, :cond_3

    if-nez p3, :cond_3

    .line 1415
    if-lez p1, :cond_2

    if-lez p4, :cond_2

    .line 1416
    const/4 v0, 0x0

    .line 1428
    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    .line 1429
    const/16 v0, 0x2d

    .line 1431
    :cond_1
    return v0

    .line 1417
    :cond_2
    if-gez p1, :cond_0

    if-gez p4, :cond_0

    .line 1418
    const/16 v0, 0xb4

    .line 1420
    goto :goto_0

    :cond_3
    if-nez p1, :cond_0

    if-nez p4, :cond_0

    .line 1421
    if-lez p2, :cond_4

    if-gez p3, :cond_4

    .line 1422
    const/16 v0, 0x5a

    .line 1423
    goto :goto_0

    :cond_4
    if-gez p2, :cond_0

    if-lez p3, :cond_0

    .line 1424
    const/16 v0, 0x10e

    goto :goto_0
.end method

.method interpretType3Chars()Z
    .locals 1

    .prologue
    .line 1439
    const/4 v0, 0x0

    return v0
.end method

.method makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I
    .locals 5
    .param p1, "rgb"    # Lcom/cerience/reader/pdf/GfxRGB;

    .prologue
    .line 1452
    iget v3, p1, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v2, v3, 0xff

    .line 1453
    .local v2, "red":I
    iget v3, p1, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v1, v3, 0xff

    .line 1454
    .local v1, "green":I
    iget v3, p1, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColor;->colToByte(I)I

    move-result v3

    and-int/lit16 v0, v3, 0xff

    .line 1455
    .local v0, "blue":I
    shl-int/lit8 v3, v2, 0x10

    shl-int/lit8 v4, v1, 0x8

    or-int/2addr v3, v4

    or-int/2addr v3, v0

    return v3
.end method

.method needNonText()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 274
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v1, :cond_0

    .line 275
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->isLoadingTextOnly()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    .line 277
    :cond_0
    return v0
.end method

.method paintTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;[F)V
    .locals 4
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bbox"    # [F

    .prologue
    .line 1566
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    .line 1567
    .local v1, "transparencyGroup":Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;
    iget-object v2, v1, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->objs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 1568
    iget-object v0, v1, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->groupObj:Lcom/cerience/reader/render/GroupObj;

    .line 1569
    .local v0, "go":Lcom/cerience/reader/render/GroupObj;
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v2, v2, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/GroupObj;->setSoftMaskObjs(Ljava/util/Vector;)V

    .line 1570
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/cerience/reader/render/GroupObj;->setFillOpacity(D)V

    .line 1571
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/cerience/reader/render/GroupObj;->setStrokeOpacity(D)V

    .line 1572
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/GroupObj;->setBlendMode(I)V

    .line 1573
    invoke-virtual {v0}, Lcom/cerience/reader/render/GroupObj;->hasTransparency()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/render/GroupObj;->getGroupNum()I

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/cerience/reader/cpdf/PdfAnnotList;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1576
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/GroupObj;->setBlendMode(I)V

    .line 1578
    :cond_0
    iget-object v2, v1, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->objs:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/GroupObj;->setObjs(Ljava/util/Vector;)V

    .line 1579
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 1581
    .end local v0    # "go":Lcom/cerience/reader/render/GroupObj;
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-object v2, v2, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iput-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    .line 1582
    return-void
.end method

.method public recycleObjs(Ljava/util/Vector;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 129
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-eqz p1, :cond_0

    .line 130
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/RenderOutputDev;->clearBitmaps(Ljava/util/Vector;)V

    .line 131
    invoke-virtual {p1}, Ljava/util/Vector;->clear()V

    .line 133
    :cond_0
    return-void
.end method

.method restoreState(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 3
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    const/4 v2, 0x0

    .line 1616
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    .line 1617
    .local v0, "tempRenderOutputState":Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$7(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    .line 1618
    invoke-static {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$6(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)V

    .line 1619
    invoke-static {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$0(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/render/XYRect;)V

    .line 1620
    invoke-static {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$3(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;[Landroid/graphics/Path;)V

    .line 1621
    iput-object v2, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    .line 1622
    return-void
.end method

.method saveState(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 3
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1602
    new-instance v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;-><init>()V

    .line 1603
    .local v0, "newRenderOutputState":Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget-object v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$1(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$0(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/render/XYRect;)V

    .line 1604
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$2(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)[Landroid/graphics/Path;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$3(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;[Landroid/graphics/Path;)V

    .line 1605
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v1, v1, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    iput-object v1, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    .line 1606
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1607
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$6(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)V

    .line 1608
    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    .line 1609
    return-void
.end method

.method public setAnnotRenderObjs(Ljava/util/Vector;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 140
    .local p1, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->annotationObjs:Ljava/util/Vector;

    .line 141
    return-void
.end method

.method setClipBox(Lcom/cerience/reader/render/XYRect;)V
    .locals 1
    .param p1, "clipBoxA"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1490
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0, p1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$0(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/render/XYRect;)V

    .line 1491
    return-void
.end method

.method setClipPaths([Landroid/graphics/Path;)V
    .locals 1
    .param p1, "clipPathsA"    # [Landroid/graphics/Path;

    .prologue
    .line 1505
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0, p1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$3(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;[Landroid/graphics/Path;)V

    .line 1506
    return-void
.end method

.method public setLoadingObjs(Ljava/util/Vector;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p1, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/4 v0, 0x0

    .line 1811
    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextObj:Lcom/cerience/reader/render/TextObj;

    .line 1812
    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->smallImageObjs:Ljava/util/Vector;

    .line 1813
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->loadingObjs:Ljava/util/Vector;

    .line 1814
    return-void
.end method

.method public setObjs(Ljava/util/Vector;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 96
    .local p1, "objsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iput-object p1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    .line 97
    return-void
.end method

.method setSoftMask(Lcom/cerience/reader/pdf/GfxState;[FZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "bbox"    # [F
    .param p3, "alpha"    # Z
    .param p4, "transferFunc"    # Lcom/cerience/reader/pdf/Function;
    .param p5, "backdropColor"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 1585
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->objs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1586
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-object v1, v1, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->objs:Ljava/util/Vector;

    iput-object v1, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->softMaskObjs:Ljava/util/Vector;

    .line 1588
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;->next:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->transparencyGroupStack:Lcom/cerience/reader/pdf/RenderOutputDev$RenderTransparencyGroup;

    .line 1589
    return-void
.end method

.method startPage(ILcom/cerience/reader/pdf/GfxState;)V
    .locals 5
    .param p1, "pageNum"    # I
    .param p2, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    const/16 v1, 0xfa

    const/4 v4, 0x0

    .line 184
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/pdf/OutputDev;->startPage(ILcom/cerience/reader/pdf/GfxState;)V

    .line 185
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    .line 186
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->setLoadingObjs(Ljava/util/Vector;)V

    .line 187
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->annotationObjs:Ljava/util/Vector;

    .line 188
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 189
    iput v4, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextPosition:I

    iput v4, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->lastTextBaseline:I

    .line 190
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/GfxState;->getPageWidth()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageWidth:I

    .line 191
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/GfxState;->getPageHeight()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageHeight:I

    .line 192
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageWidth:I

    div-int/lit8 v0, v0, 0x64

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->maxTextPositionX:I

    .line 193
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageHeight:I

    div-int/lit8 v0, v0, 0x64

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->maxTextPositionY:I

    .line 194
    new-instance v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    .line 197
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->maxTextPositionX:I

    iget v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->maxTextPositionY:I

    invoke-direct {v1, v4, v4, v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$0(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/render/XYRect;)V

    .line 198
    iput v4, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsRendered:I

    .line 199
    iput v4, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->numberObjsSized:I

    .line 200
    iput v4, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objsSize:I

    .line 201
    return-void
.end method

.method startSubPage(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 5
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    const/4 v1, 0x5

    const/4 v4, 0x0

    .line 230
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    .line 231
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->objs:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->setLoadingObjs(Ljava/util/Vector;)V

    .line 232
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->curTextObj:Lcom/cerience/reader/render/TextObj;

    .line 233
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPageWidth()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageWidth:I

    .line 234
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getPageHeight()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageHeight:I

    .line 235
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageWidth:I

    div-int/lit8 v0, v0, 0x64

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->maxTextPositionX:I

    .line 236
    iget v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageHeight:I

    div-int/lit8 v0, v0, 0x64

    iput v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->maxTextPositionY:I

    .line 237
    new-instance v0, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    .line 241
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget v2, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageWidth:I

    iget v3, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->pageHeight:I

    invoke-direct {v1, v4, v4, v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$0(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;Lcom/cerience/reader/render/XYRect;)V

    .line 242
    return-void
.end method

.method stroke(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 1
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 758
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxRGB;)V

    .line 759
    return-void
.end method

.method stroke(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxRGB;)V
    .locals 25
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "rgb"    # Lcom/cerience/reader/pdf/GfxRGB;

    .prologue
    .line 765
    const/4 v7, 0x2

    .line 766
    .local v7, "pathType":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v20

    .line 767
    .local v20, "floatCTM":[F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v21

    .line 768
    .local v21, "gfxPath":Lcom/cerience/reader/pdf/GfxPath;
    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxPath;->getNativePath([F)Landroid/graphics/Path;

    move-result-object v6

    .line 769
    .local v6, "nativePath":Landroid/graphics/Path;
    if-eqz v6, :cond_6

    .line 770
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getTransformedLineWidth()F

    move-result v5

    .line 771
    .local v5, "lineWidth":F
    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1, v5}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 772
    .local v3, "bbox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v9

    .line 773
    .local v9, "clipBox":Lcom/cerience/reader/render/XYRect;
    if-eqz v9, :cond_0

    iget v4, v9, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v4, :cond_6

    iget v4, v9, Lcom/cerience/reader/render/XYRect;->height:I

    if-lez v4, :cond_6

    .line 775
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v4

    const/4 v8, 0x1

    if-ne v4, v8, :cond_1

    move-object/from16 v0, v21

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    move-object/from16 v0, v21

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    cmpl-float v4, v4, v8

    if-nez v4, :cond_1

    move-object/from16 v0, v21

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    move-object/from16 v0, v21

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    cmpl-float v4, v4, v8

    if-eqz v4, :cond_8

    .line 776
    :cond_1
    new-instance v2, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v4

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/GfxPath;->getNumSegments()I

    move-result v8

    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v10}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v10

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 777
    .local v2, "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Lcom/cerience/reader/render/PathObj;->setStrokeOpacity(D)V

    .line 778
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 779
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getMiterLimit()F

    move-result v4

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setMiterLimit(F)V

    .line 780
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDash()[F

    move-result-object v4

    if-eqz v4, :cond_2

    .line 781
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDash()[F

    move-result-object v23

    .line 782
    .local v23, "lineDash":[F
    move-object/from16 v0, v23

    array-length v4, v0

    new-array v0, v4, [F

    move-object/from16 v24, v0

    .line 783
    .local v24, "transLineDash":[F
    const/16 v22, 0x0

    .local v22, "i":I
    :goto_0
    move-object/from16 v0, v23

    array-length v4, v0

    move/from16 v0, v22

    if-lt v0, v4, :cond_7

    .line 786
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineDashStart()F

    move-result v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v4

    move-object/from16 v0, v24

    invoke-virtual {v2, v0, v4}, Lcom/cerience/reader/render/PathObj;->setPathEffect([FF)V

    .line 788
    .end local v22    # "i":I
    .end local v23    # "lineDash":[F
    .end local v24    # "transLineDash":[F
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v4

    if-eqz v4, :cond_3

    .line 789
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineCap()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setLineCap(I)V

    .line 791
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineJoin()I

    move-result v4

    if-eqz v4, :cond_4

    .line 792
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getLineJoin()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setLineJoin(I)V

    .line 794
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 795
    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setFlag(C)V

    .line 797
    :cond_5
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 813
    .end local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v3    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v5    # "lineWidth":F
    .end local v9    # "clipBox":Lcom/cerience/reader/render/XYRect;
    :cond_6
    :goto_1
    return-void

    .line 784
    .restart local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .restart local v3    # "bbox":Lcom/cerience/reader/render/XYRect;
    .restart local v5    # "lineWidth":F
    .restart local v9    # "clipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v22    # "i":I
    .restart local v23    # "lineDash":[F
    .restart local v24    # "transLineDash":[F
    :cond_7
    aget v4, v23, v22

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v4

    aput v4, v24, v22

    .line 783
    add-int/lit8 v22, v22, 0x1

    goto :goto_0

    .line 799
    .end local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    .end local v22    # "i":I
    .end local v23    # "lineDash":[F
    .end local v24    # "transLineDash":[F
    :cond_8
    const/4 v7, 0x1

    .line 800
    invoke-virtual {v6}, Landroid/graphics/Path;->rewind()V

    .line 801
    move-object/from16 v0, v21

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    move-object/from16 v0, v21

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    const/high16 v10, 0x40000000    # 2.0f

    div-float v10, v5, v10

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v4, v8, v10, v11}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 802
    new-instance v2, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->makeColor(Lcom/cerience/reader/pdf/GfxRGB;)I

    move-result v12

    const/4 v13, 0x0

    const/16 v16, 0x1

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->getClipPathPaths()[Landroid/graphics/Path;

    move-result-object v18

    const/16 v19, 0x0

    move-object v10, v2

    move-object v11, v3

    move-object v14, v6

    move v15, v7

    move-object/from16 v17, v9

    invoke-direct/range {v10 .. v19}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 803
    .restart local v2    # "pathObj":Lcom/cerience/reader/render/PathObj;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Lcom/cerience/reader/render/PathObj;->setStrokeOpacity(D)V

    .line 804
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setBlendMode(I)V

    .line 805
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getMiterLimit()F

    move-result v4

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setMiterLimit(F)V

    .line 806
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 807
    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PathObj;->setFlag(C)V

    .line 809
    :cond_9
    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    goto :goto_1
.end method

.method updateCTM(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V
    .locals 3
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;
    .param p2, "m11"    # F
    .param p3, "m12"    # F
    .param p4, "m21"    # F
    .param p5, "m22"    # F
    .param p6, "m31"    # F
    .param p7, "m32"    # F

    .prologue
    .line 1636
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v0

    .line 1637
    .local v0, "ctm":[I
    const/4 v1, 0x1

    aget v1, v0, v1

    if-nez v1, :cond_0

    const/4 v1, 0x2

    aget v1, v0, v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getRotate()I

    move-result v1

    if-eqz v1, :cond_1

    .line 1638
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v2

    or-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1641
    :goto_0
    return-void

    .line 1640
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v2

    and-int/lit8 v2, v2, -0x2

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateCharSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1691
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getCharSpace()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 1692
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit8 v1, v1, 0x4

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1695
    :goto_0
    return-void

    .line 1694
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit8 v1, v1, -0x5

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1647
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1648
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit16 v1, v1, 0x100

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1651
    :goto_0
    return-void

    .line 1650
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit16 v1, v1, -0x101

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateFont(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 3
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1669
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v0

    .line 1670
    .local v0, "font":Lcom/cerience/reader/pdf/GfxFont;
    instance-of v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    .line 1671
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v2

    or-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1674
    :goto_0
    return-void

    .line 1673
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v2

    and-int/lit8 v2, v2, -0x3

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateHorizScaling(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 4
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1731
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getHorizScaling()F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_0

    .line 1732
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit16 v1, v1, 0x80

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1735
    :goto_0
    return-void

    .line 1734
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit16 v1, v1, -0x81

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateRender(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1701
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getRender()I

    move-result v0

    if-eqz v0, :cond_0

    .line 1702
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit8 v1, v1, 0x10

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1705
    :goto_0
    return-void

    .line 1704
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit8 v1, v1, -0x11

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateRise(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1711
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getRise()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 1712
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit8 v1, v1, 0x20

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1715
    :goto_0
    return-void

    .line 1714
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit8 v1, v1, -0x21

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1657
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->isNonMarking()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1658
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit16 v1, v1, 0x200

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1661
    :goto_0
    return-void

    .line 1660
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit16 v1, v1, -0x201

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateTextMat(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 3
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    const/4 v2, 0x0

    .line 1680
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getTextMat()[F

    move-result-object v0

    .line 1681
    .local v0, "tm":[F
    const/4 v1, 0x1

    aget v1, v0, v1

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    const/4 v1, 0x2

    aget v1, v0, v1

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    const/4 v1, 0x0

    aget v1, v0, v1

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_0

    const/4 v1, 0x3

    aget v1, v0, v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 1682
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v2

    or-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1685
    :goto_0
    return-void

    .line 1684
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v2

    and-int/lit8 v2, v2, -0x9

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method updateWordSpace(Lcom/cerience/reader/pdf/GfxState;)V
    .locals 2
    .param p1, "state"    # Lcom/cerience/reader/pdf/GfxState;

    .prologue
    .line 1721
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxState;->getWordSpace()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 1722
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    or-int/lit8 v1, v1, 0x40

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    .line 1725
    :goto_0
    return-void

    .line 1724
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RenderOutputDev;->renderOutputState:Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;

    invoke-static {v0}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$4(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;)I

    move-result v1

    and-int/lit8 v1, v1, -0x41

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;->access$5(Lcom/cerience/reader/pdf/RenderOutputDev$RenderOutputState;I)V

    goto :goto_0
.end method

.method upsideDown()Z
    .locals 1

    .prologue
    .line 285
    const/4 v0, 0x1

    return v0
.end method

.method useDrawChar()Z
    .locals 1

    .prologue
    .line 1446
    const/4 v0, 0x1

    return v0
.end method
