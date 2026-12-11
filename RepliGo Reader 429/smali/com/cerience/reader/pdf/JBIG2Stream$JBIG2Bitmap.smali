.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
.super Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "JBIG2Bitmap"
.end annotation


# instance fields
.field data:[B

.field defPixel:I

.field h:I

.field line:I

.field refBitmaps:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;",
            ">;"
        }
    .end annotation
.end field

.field runs:[S

.field final synthetic this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

.field usedArea:Lcom/cerience/reader/render/XYRect;

.field w:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V
    .locals 5
    .param p2, "segNumA"    # I
    .param p3, "wA"    # I
    .param p4, "hA"    # I
    .param p5, "bAllocData"    # Z
    .param p6, "defPixelA"    # I

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 663
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    .line 664
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;I)V

    .line 665
    iput p3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    .line 666
    iput p4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    .line 667
    iput-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 668
    iput p6, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->defPixel:I

    .line 669
    add-int/lit8 v0, p3, 0x7

    shr-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    .line 670
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    const v1, 0x7ffffffe

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    div-int/2addr v1, v2

    if-lt v0, v1, :cond_1

    .line 671
    :cond_0
    iput-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 678
    :goto_0
    return-void

    .line 674
    :cond_1
    if-eqz p5, :cond_2

    .line 675
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->allocData()V

    .line 677
    :cond_2
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v3, v3, v3, v3}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    goto :goto_0
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/JBIG2Stream;ILcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;)V
    .locals 6
    .param p2, "segNumA"    # I
    .param p3, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    .prologue
    const/4 v5, 0x0

    .line 680
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    .line 681
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Segment;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;I)V

    .line 682
    iget v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    .line 683
    iget v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    .line 684
    iget v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    .line 685
    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    if-lez v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-lez v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    if-lez v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    const v2, 0x7ffffffe

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    div-int/2addr v2, v3

    if-lt v1, v2, :cond_2

    .line 686
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 699
    :cond_1
    :goto_0
    return-void

    .line 689
    :cond_2
    iget-object v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-eqz v1, :cond_3

    .line 691
    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 692
    iget-object v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v3, v4

    invoke-static {v1, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 693
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    aput-byte v5, v1, v2

    goto :goto_0

    .line 694
    :cond_3
    iget-object v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    if-eqz v1, :cond_1

    .line 695
    iget-object v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    array-length v0, v1

    .line 696
    .local v0, "numberRuns":I
    new-array v1, v0, [S

    iput-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    .line 697
    iget-object v1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    invoke-static {v1, v5, v2, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method


# virtual methods
.method allocData()V
    .locals 3

    .prologue
    .line 703
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 704
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, v2

    const/4 v2, 0x0

    aput-byte v2, v0, v1

    .line 705
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->defPixel:I

    if-eqz v0, :cond_0

    .line 707
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->clearToOne()V

    .line 709
    :cond_0
    return-void
.end method

.method clearPixel(II)V
    .locals 5
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 736
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, p2

    shr-int/lit8 v2, p1, 0x3

    add-int/2addr v1, v2

    aget-byte v2, v0, v1

    const/16 v3, 0x7f7f

    and-int/lit8 v4, p1, 0x7

    shr-int/2addr v3, v4

    and-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 737
    return-void
.end method

.method clearToOne()V
    .locals 4

    .prologue
    .line 785
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    const/4 v3, -0x1

    invoke-static {v0, v1, v2, v3}, Ljava/util/Arrays;->fill([BIIB)V

    .line 786
    return-void
.end method

.method clearToZero()V
    .locals 2

    .prologue
    .line 781
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 782
    return-void
.end method

.method combine(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;IIILcom/cerience/reader/render/PDFObserver;)V
    .locals 40
    .param p1, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "combOp"    # I
    .param p5, "pdfObserver"    # Lcom/cerience/reader/render/PDFObserver;

    .prologue
    .line 844
    if-gez p3, :cond_1

    .line 845
    move/from16 v0, p3

    neg-int v0, v0

    move/from16 v37, v0

    .line 849
    .local v37, "y0":I
    :goto_0
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    add-int v2, v2, p3

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-le v2, v3, :cond_2

    .line 850
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    sub-int v38, v2, p3

    .line 854
    .local v38, "y1":I
    :goto_1
    move/from16 v0, v37

    move/from16 v1, v38

    if-lt v0, v1, :cond_3

    .line 1110
    :cond_0
    :goto_2
    return-void

    .line 847
    .end local v37    # "y0":I
    .end local v38    # "y1":I
    :cond_1
    const/16 v37, 0x0

    .restart local v37    # "y0":I
    goto :goto_0

    .line 852
    :cond_2
    move-object/from16 v0, p1

    iget v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    move/from16 v38, v0

    .restart local v38    # "y1":I
    goto :goto_1

    .line 858
    :cond_3
    if-ltz p2, :cond_8

    .line 859
    and-int/lit8 v34, p2, -0x8

    .line 863
    .local v34, "x0":I
    :goto_3
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    add-int v35, p2, v2

    .line 864
    .local v35, "x1":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move/from16 v0, v35

    if-le v0, v2, :cond_4

    .line 865
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move/from16 v35, v0

    .line 867
    :cond_4
    move/from16 v0, v34

    move/from16 v1, v35

    if-ge v0, v1, :cond_0

    .line 872
    rem-int/lit8 v2, p2, 0x8

    if-nez v2, :cond_9

    if-ltz p2, :cond_9

    const/16 v22, 0x1

    .line 873
    .local v22, "pixelsAligned":Z
    :goto_4
    const/4 v15, 0x0

    .line 875
    .local v15, "inUnusedArea":Z
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    move/from16 v0, p2

    if-ge v0, v2, :cond_5

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    move/from16 v0, p3

    if-ge v0, v2, :cond_5

    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    add-int v2, v2, p2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    if-le v2, v3, :cond_5

    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    add-int v2, v2, p3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    if-gt v2, v3, :cond_6

    .line 876
    :cond_5
    const/4 v15, 0x1

    .line 878
    :cond_6
    if-eqz v22, :cond_a

    if-eqz v15, :cond_a

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    iget v2, v2, Lcom/cerience/reader/pdf/JBIG2Stream;->pageDefPixel:I

    if-nez v2, :cond_a

    if-eqz p4, :cond_7

    const/4 v2, 0x2

    move/from16 v0, p4

    if-eq v0, v2, :cond_7

    const/4 v2, 0x4

    move/from16 v0, p4

    if-ne v0, v2, :cond_a

    :cond_7
    const/4 v12, 0x1

    .line 879
    .local v12, "fastCopy":Z
    :goto_5
    if-eqz v22, :cond_b

    if-nez p4, :cond_b

    const/4 v13, 0x1

    .line 882
    .local v13, "fastOr":Z
    :goto_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    if-lez v2, :cond_c

    .line 883
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    move/from16 v0, p2

    move/from16 v1, p3

    invoke-virtual {v2, v0, v1, v3, v5}, Lcom/cerience/reader/render/XYRect;->union(IIII)V

    .line 888
    :goto_7
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    if-eqz v2, :cond_f

    .line 890
    const/16 v16, 0x0

    .local v16, "j":I
    :goto_8
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    move/from16 v0, v16

    if-lt v0, v2, :cond_d

    .line 904
    const/4 v2, 0x0

    move-object/from16 v0, p1

    iput-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    goto/16 :goto_2

    .line 861
    .end local v12    # "fastCopy":Z
    .end local v13    # "fastOr":Z
    .end local v15    # "inUnusedArea":Z
    .end local v16    # "j":I
    .end local v22    # "pixelsAligned":Z
    .end local v34    # "x0":I
    .end local v35    # "x1":I
    :cond_8
    const/16 v34, 0x0

    .restart local v34    # "x0":I
    goto/16 :goto_3

    .line 872
    .restart local v35    # "x1":I
    :cond_9
    const/16 v22, 0x0

    goto/16 :goto_4

    .line 878
    .restart local v15    # "inUnusedArea":Z
    .restart local v22    # "pixelsAligned":Z
    :cond_a
    const/4 v12, 0x0

    goto :goto_5

    .line 879
    .restart local v12    # "fastCopy":Z
    :cond_b
    const/4 v13, 0x0

    goto :goto_6

    .line 885
    .restart local v13    # "fastOr":Z
    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->usedArea:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, p1

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    move/from16 v0, p2

    move/from16 v1, p3

    invoke-virtual {v2, v0, v1, v3, v5}, Lcom/cerience/reader/render/XYRect;->set(IIII)V

    goto :goto_7

    .line 891
    .restart local v16    # "j":I
    :cond_d
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    move/from16 v0, v16

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;

    .line 892
    .local v24, "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->x:I

    add-int v36, p2, v2

    .line 893
    .local v36, "xx":I
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->y:I

    add-int v39, p3, v2

    .line 894
    .local v39, "yy":I
    const/4 v4, 0x0

    .line 895
    .local v4, "runPtr":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v2, v2, v39

    div-int/lit8 v3, v36, 0x8

    add-int v7, v2, v3

    .line 896
    .local v7, "bitmapPtr":I
    rem-int/lit8 v8, v36, 0x8

    .line 897
    .local v8, "pixOffset":I
    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;->bitmap:Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    move-object/from16 v25, v0

    .line 898
    .local v25, "runBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_9
    move-object/from16 v0, v25

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-lt v14, v2, :cond_e

    .line 890
    add-int/lit8 v16, v16, 0x1

    goto :goto_8

    .line 900
    :cond_e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    move-object/from16 v0, v25

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    move-object/from16 v0, v25

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeRunLine([SII[BII)I

    move-result v2

    add-int/2addr v4, v2

    .line 901
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    add-int/2addr v7, v2

    .line 898
    add-int/lit8 v14, v14, 0x1

    goto :goto_9

    .line 905
    .end local v4    # "runPtr":I
    .end local v7    # "bitmapPtr":I
    .end local v8    # "pixOffset":I
    .end local v14    # "i":I
    .end local v16    # "j":I
    .end local v24    # "refBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;
    .end local v25    # "runBitmap":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .end local v36    # "xx":I
    .end local v39    # "yy":I
    :cond_f
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    if-eqz v2, :cond_11

    .line 907
    const/4 v4, 0x0

    .line 908
    .restart local v4    # "runPtr":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v2, v2, p3

    div-int/lit8 v3, p2, 0x8

    add-int v7, v2, v3

    .line 909
    .restart local v7    # "bitmapPtr":I
    rem-int/lit8 v8, p2, 0x8

    .line 910
    .restart local v8    # "pixOffset":I
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_a
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-lt v14, v2, :cond_10

    .line 915
    const/4 v2, 0x0

    move-object/from16 v0, p1

    iput-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    goto/16 :goto_2

    .line 912
    :cond_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->runs:[S

    move-object/from16 v0, p1

    iget v5, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/pdf/JBIG2Stream;->rasterizeRunLine([SII[BII)I

    move-result v2

    add-int/2addr v4, v2

    .line 913
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    add-int/2addr v7, v2

    .line 910
    add-int/lit8 v14, v14, 0x1

    goto :goto_a

    .line 918
    .end local v4    # "runPtr":I
    .end local v7    # "bitmapPtr":I
    .end local v8    # "pixOffset":I
    .end local v14    # "i":I
    :cond_11
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    if-nez v2, :cond_12

    .line 919
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->allocData()V

    .line 922
    :cond_12
    and-int/lit8 v26, p2, 0x7

    .line 923
    .local v26, "s1":I
    rsub-int/lit8 v27, v26, 0x8

    .line 924
    .local v27, "s2":I
    const/16 v2, 0xff

    and-int/lit8 v3, v35, 0x7

    ushr-int v17, v2, v3

    .line 925
    .local v17, "m1":I
    const/16 v3, 0xff

    and-int/lit8 v2, v35, 0x7

    if-nez v2, :cond_15

    const/4 v2, 0x0

    :goto_b
    shl-int v18, v3, v2

    .line 926
    .local v18, "m2":I
    const/16 v2, 0xff

    ushr-int v2, v2, v26

    and-int v19, v2, v18

    .line 928
    .local v19, "m3":I
    add-int/lit8 v2, v35, -0x1

    and-int/lit8 v2, v2, -0x8

    move/from16 v0, v34

    if-ne v0, v2, :cond_16

    const/16 v21, 0x1

    .line 930
    .local v21, "oneByte":Z
    :goto_c
    const/16 v23, 0x0

    .line 931
    .local v23, "progressCount":I
    move/from16 v39, v37

    .restart local v39    # "yy":I
    :goto_d
    move/from16 v0, v39

    move/from16 v1, v38

    if-ge v0, v1, :cond_0

    .line 932
    add-int/lit8 v23, v23, 0x1

    .line 933
    const/16 v2, 0x32

    move/from16 v0, v23

    if-le v0, v2, :cond_14

    .line 934
    if-eqz p5, :cond_13

    invoke-interface/range {p5 .. p5}, Lcom/cerience/reader/render/PDFObserver;->pdfCancelled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 937
    :cond_13
    const/16 v23, 0x0

    .line 940
    :cond_14
    if-eqz v21, :cond_18

    .line 941
    if-ltz p2, :cond_17

    .line 942
    add-int v2, p3, v39

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    shr-int/lit8 v3, p2, 0x3

    add-int v10, v2, v3

    .line 943
    .local v10, "destPtr":I
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v32, v39, v2

    .line 944
    .local v32, "srcPtr":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v9, v2, v10

    .line 945
    .local v9, "dest":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v2, v2, v32

    and-int/lit16 v0, v2, 0xff

    move/from16 v30, v0

    .line 946
    .local v30, "src1":I
    packed-switch p4, :pswitch_data_0

    .line 963
    :goto_e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    int-to-byte v3, v9

    aput-byte v3, v2, v10

    .line 931
    .end local v9    # "dest":I
    .end local v30    # "src1":I
    :goto_f
    add-int/lit8 v39, v39, 0x1

    goto :goto_d

    .line 925
    .end local v10    # "destPtr":I
    .end local v18    # "m2":I
    .end local v19    # "m3":I
    .end local v21    # "oneByte":Z
    .end local v23    # "progressCount":I
    .end local v32    # "srcPtr":I
    .end local v39    # "yy":I
    :cond_15
    and-int/lit8 v2, v35, 0x7

    rsub-int/lit8 v2, v2, 0x8

    goto :goto_b

    .line 928
    .restart local v18    # "m2":I
    .restart local v19    # "m3":I
    :cond_16
    const/16 v21, 0x0

    goto :goto_c

    .line 948
    .restart local v9    # "dest":I
    .restart local v10    # "destPtr":I
    .restart local v21    # "oneByte":Z
    .restart local v23    # "progressCount":I
    .restart local v30    # "src1":I
    .restart local v32    # "srcPtr":I
    .restart local v39    # "yy":I
    :pswitch_0
    ushr-int v2, v30, v26

    and-int v2, v2, v18

    or-int/2addr v9, v2

    .line 949
    goto :goto_e

    .line 951
    :pswitch_1
    const v2, 0xff00

    or-int v2, v2, v30

    ushr-int v2, v2, v26

    or-int v2, v2, v17

    and-int/2addr v9, v2

    .line 952
    goto :goto_e

    .line 954
    :pswitch_2
    ushr-int v2, v30, v26

    and-int v2, v2, v18

    xor-int/2addr v9, v2

    .line 955
    goto :goto_e

    .line 957
    :pswitch_3
    move/from16 v0, v30

    xor-int/lit16 v2, v0, 0xff

    ushr-int v2, v2, v26

    and-int v2, v2, v18

    xor-int/2addr v9, v2

    .line 958
    goto :goto_e

    .line 960
    :pswitch_4
    xor-int/lit8 v2, v19, -0x1

    and-int/2addr v2, v9

    ushr-int v3, v30, v26

    and-int v3, v3, v19

    or-int v9, v2, v3

    goto :goto_e

    .line 965
    .end local v9    # "dest":I
    .end local v10    # "destPtr":I
    .end local v30    # "src1":I
    .end local v32    # "srcPtr":I
    :cond_17
    add-int v2, p3, v39

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v10, v2, v3

    .line 966
    .restart local v10    # "destPtr":I
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v2, v2, v39

    move/from16 v0, p2

    neg-int v3, v0

    shr-int/lit8 v3, v3, 0x3

    add-int v32, v2, v3

    .line 967
    .restart local v32    # "srcPtr":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v9, v2, v10

    .line 968
    .restart local v9    # "dest":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v2, v2, v32

    and-int/lit16 v0, v2, 0xff

    move/from16 v30, v0

    .line 969
    .restart local v30    # "src1":I
    packed-switch p4, :pswitch_data_1

    .line 986
    :goto_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    int-to-byte v3, v9

    aput-byte v3, v2, v10

    goto :goto_f

    .line 971
    :pswitch_5
    and-int v2, v30, v18

    or-int/2addr v9, v2

    .line 972
    goto :goto_10

    .line 974
    :pswitch_6
    or-int v2, v30, v17

    and-int/2addr v9, v2

    .line 975
    goto :goto_10

    .line 977
    :pswitch_7
    and-int v2, v30, v18

    xor-int/2addr v9, v2

    .line 978
    goto :goto_10

    .line 980
    :pswitch_8
    move/from16 v0, v30

    xor-int/lit16 v2, v0, 0xff

    and-int v2, v2, v18

    xor-int/2addr v9, v2

    .line 981
    goto :goto_10

    .line 983
    :pswitch_9
    and-int v2, v30, v18

    and-int v3, v9, v17

    or-int v9, v2, v3

    goto :goto_10

    .line 988
    .end local v9    # "dest":I
    .end local v10    # "destPtr":I
    .end local v30    # "src1":I
    .end local v32    # "srcPtr":I
    :cond_18
    if-eqz v12, :cond_19

    .line 991
    add-int v2, p3, v39

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    shr-int/lit8 v3, p2, 0x3

    add-int v10, v2, v3

    .line 992
    .restart local v10    # "destPtr":I
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v32, v39, v2

    .line 993
    .restart local v32    # "srcPtr":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    sub-int v5, v35, v34

    add-int/lit8 v5, v5, 0x7

    div-int/lit8 v5, v5, 0x8

    move/from16 v0, v32

    invoke-static {v2, v0, v3, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_f

    .line 994
    .end local v10    # "destPtr":I
    .end local v32    # "srcPtr":I
    :cond_19
    if-eqz v13, :cond_1c

    .line 996
    add-int v2, p3, v39

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    shr-int/lit8 v3, p2, 0x3

    add-int v10, v2, v3

    .line 997
    .restart local v10    # "destPtr":I
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v32, v39, v2

    .line 998
    .restart local v32    # "srcPtr":I
    move-object/from16 v0, p1

    iget-object v0, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    move-object/from16 v31, v0

    .line 999
    .local v31, "srcData":[B
    sub-int v2, v35, v34

    div-int/lit8 v20, v2, 0x40

    .line 1000
    .local v20, "num8Bytes":I
    move/from16 v16, v20

    .restart local v16    # "j":I
    move v11, v10

    .end local v10    # "destPtr":I
    .local v11, "destPtr":I
    move/from16 v33, v32

    .end local v32    # "srcPtr":I
    .local v33, "srcPtr":I
    :goto_11
    if-gtz v16, :cond_1a

    .line 1010
    mul-int/lit8 v2, v20, 0x40

    add-int v36, v34, v2

    .restart local v36    # "xx":I
    :goto_12
    move/from16 v0, v36

    move/from16 v1, v35

    if-lt v0, v1, :cond_1b

    move v10, v11

    .end local v11    # "destPtr":I
    .restart local v10    # "destPtr":I
    move/from16 v32, v33

    .line 1013
    .end local v33    # "srcPtr":I
    .restart local v32    # "srcPtr":I
    goto/16 :goto_f

    .line 1001
    .end local v10    # "destPtr":I
    .end local v32    # "srcPtr":I
    .end local v36    # "xx":I
    .restart local v11    # "destPtr":I
    .restart local v33    # "srcPtr":I
    :cond_1a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "destPtr":I
    .restart local v10    # "destPtr":I
    aget-byte v3, v2, v11

    add-int/lit8 v32, v33, 0x1

    .end local v33    # "srcPtr":I
    .restart local v32    # "srcPtr":I
    aget-byte v5, v31, v33

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v11

    .line 1002
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "destPtr":I
    .restart local v11    # "destPtr":I
    aget-byte v3, v2, v10

    add-int/lit8 v33, v32, 0x1

    .end local v32    # "srcPtr":I
    .restart local v33    # "srcPtr":I
    aget-byte v5, v31, v32

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v10

    .line 1003
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "destPtr":I
    .restart local v10    # "destPtr":I
    aget-byte v3, v2, v11

    add-int/lit8 v32, v33, 0x1

    .end local v33    # "srcPtr":I
    .restart local v32    # "srcPtr":I
    aget-byte v5, v31, v33

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v11

    .line 1004
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "destPtr":I
    .restart local v11    # "destPtr":I
    aget-byte v3, v2, v10

    add-int/lit8 v33, v32, 0x1

    .end local v32    # "srcPtr":I
    .restart local v33    # "srcPtr":I
    aget-byte v5, v31, v32

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v10

    .line 1005
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "destPtr":I
    .restart local v10    # "destPtr":I
    aget-byte v3, v2, v11

    add-int/lit8 v32, v33, 0x1

    .end local v33    # "srcPtr":I
    .restart local v32    # "srcPtr":I
    aget-byte v5, v31, v33

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v11

    .line 1006
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "destPtr":I
    .restart local v11    # "destPtr":I
    aget-byte v3, v2, v10

    add-int/lit8 v33, v32, 0x1

    .end local v32    # "srcPtr":I
    .restart local v33    # "srcPtr":I
    aget-byte v5, v31, v32

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v10

    .line 1007
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "destPtr":I
    .restart local v10    # "destPtr":I
    aget-byte v3, v2, v11

    add-int/lit8 v32, v33, 0x1

    .end local v33    # "srcPtr":I
    .restart local v32    # "srcPtr":I
    aget-byte v5, v31, v33

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v11

    .line 1008
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v11, v10, 0x1

    .end local v10    # "destPtr":I
    .restart local v11    # "destPtr":I
    aget-byte v3, v2, v10

    add-int/lit8 v33, v32, 0x1

    .end local v32    # "srcPtr":I
    .restart local v33    # "srcPtr":I
    aget-byte v5, v31, v32

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v10

    .line 1000
    add-int/lit8 v16, v16, -0x1

    goto/16 :goto_11

    .line 1011
    .restart local v36    # "xx":I
    :cond_1b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    add-int/lit8 v10, v11, 0x1

    .end local v11    # "destPtr":I
    .restart local v10    # "destPtr":I
    aget-byte v3, v2, v11

    add-int/lit8 v32, v33, 0x1

    .end local v33    # "srcPtr":I
    .restart local v32    # "srcPtr":I
    aget-byte v5, v31, v33

    or-int/2addr v3, v5

    int-to-byte v3, v3

    aput-byte v3, v2, v11

    .line 1010
    add-int/lit8 v36, v36, 0x8

    move v11, v10

    .end local v10    # "destPtr":I
    .restart local v11    # "destPtr":I
    move/from16 v33, v32

    .end local v32    # "srcPtr":I
    .restart local v33    # "srcPtr":I
    goto/16 :goto_12

    .line 1017
    .end local v11    # "destPtr":I
    .end local v16    # "j":I
    .end local v20    # "num8Bytes":I
    .end local v31    # "srcData":[B
    .end local v33    # "srcPtr":I
    .end local v36    # "xx":I
    :cond_1c
    if-ltz p2, :cond_1d

    .line 1018
    add-int v2, p3, v39

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    shr-int/lit8 v3, p2, 0x3

    add-int v10, v2, v3

    .line 1019
    .restart local v10    # "destPtr":I
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v32, v39, v2

    .line 1020
    .restart local v32    # "srcPtr":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v2, v2, v32

    and-int/lit16 v0, v2, 0xff

    move/from16 v30, v0

    .line 1021
    .restart local v30    # "src1":I
    add-int/lit8 v32, v32, 0x1

    .line 1022
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v9, v2, v10

    .line 1023
    .restart local v9    # "dest":I
    packed-switch p4, :pswitch_data_2

    .line 1040
    :goto_13
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    int-to-byte v3, v9

    aput-byte v3, v2, v10

    .line 1041
    add-int/lit8 v10, v10, 0x1

    .line 1042
    add-int/lit8 v36, v34, 0x8

    .line 1052
    .end local v9    # "dest":I
    .restart local v36    # "xx":I
    :goto_14
    add-int/lit8 v2, v35, -0x8

    move/from16 v0, v36

    if-lt v0, v2, :cond_1e

    .line 1084
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v9, v2, v10

    .line 1085
    .restart local v9    # "dest":I
    move/from16 v29, v30

    .line 1086
    .local v29, "src0":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v2, v2, v32

    and-int/lit16 v0, v2, 0xff

    move/from16 v30, v0

    .line 1087
    add-int/lit8 v32, v32, 0x1

    .line 1088
    shl-int/lit8 v2, v29, 0x8

    or-int v2, v2, v30

    ushr-int v2, v2, v26

    and-int/lit16 v0, v2, 0xff

    move/from16 v28, v0

    .line 1089
    .local v28, "src":I
    packed-switch p4, :pswitch_data_3

    .line 1106
    :goto_15
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    int-to-byte v3, v9

    aput-byte v3, v2, v10

    goto/16 :goto_f

    .line 1025
    .end local v28    # "src":I
    .end local v29    # "src0":I
    .end local v36    # "xx":I
    :pswitch_a
    ushr-int v2, v30, v26

    or-int/2addr v9, v2

    .line 1026
    goto :goto_13

    .line 1028
    :pswitch_b
    const v2, 0xff00

    or-int v2, v2, v30

    ushr-int v2, v2, v26

    and-int/2addr v9, v2

    .line 1029
    goto :goto_13

    .line 1031
    :pswitch_c
    ushr-int v2, v30, v26

    xor-int/2addr v9, v2

    .line 1032
    goto :goto_13

    .line 1034
    :pswitch_d
    move/from16 v0, v30

    xor-int/lit16 v2, v0, 0xff

    ushr-int v2, v2, v26

    xor-int/2addr v9, v2

    .line 1035
    goto :goto_13

    .line 1037
    :pswitch_e
    const/16 v2, 0xff

    shl-int v2, v2, v27

    and-int/2addr v2, v9

    ushr-int v3, v30, v26

    or-int v9, v2, v3

    goto :goto_13

    .line 1044
    .end local v9    # "dest":I
    .end local v10    # "destPtr":I
    .end local v30    # "src1":I
    .end local v32    # "srcPtr":I
    :cond_1d
    add-int v2, p3, v39

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v10, v2, v3

    .line 1045
    .restart local v10    # "destPtr":I
    move-object/from16 v0, p1

    iget v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int v2, v2, v39

    move/from16 v0, p2

    neg-int v3, v0

    shr-int/lit8 v3, v3, 0x3

    add-int v32, v2, v3

    .line 1046
    .restart local v32    # "srcPtr":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v2, v2, v32

    and-int/lit16 v0, v2, 0xff

    move/from16 v30, v0

    .line 1047
    .restart local v30    # "src1":I
    add-int/lit8 v32, v32, 0x1

    .line 1048
    move/from16 v36, v34

    .line 1052
    .restart local v36    # "xx":I
    goto :goto_14

    .line 1053
    :cond_1e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v9, v2, v10

    .line 1054
    .restart local v9    # "dest":I
    move/from16 v29, v30

    .line 1055
    .restart local v29    # "src0":I
    move-object/from16 v0, p1

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    aget-byte v2, v2, v32

    and-int/lit16 v0, v2, 0xff

    move/from16 v30, v0

    .line 1056
    add-int/lit8 v32, v32, 0x1

    .line 1057
    shl-int/lit8 v2, v29, 0x8

    or-int v2, v2, v30

    ushr-int v2, v2, v26

    and-int/lit16 v0, v2, 0xff

    move/from16 v28, v0

    .line 1058
    .restart local v28    # "src":I
    packed-switch p4, :pswitch_data_4

    .line 1075
    :goto_16
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    int-to-byte v3, v9

    aput-byte v3, v2, v10

    .line 1076
    add-int/lit8 v10, v10, 0x1

    .line 1052
    add-int/lit8 v36, v36, 0x8

    goto/16 :goto_14

    .line 1060
    :pswitch_f
    or-int v9, v9, v28

    .line 1061
    goto :goto_16

    .line 1063
    :pswitch_10
    and-int v9, v9, v28

    .line 1064
    goto :goto_16

    .line 1066
    :pswitch_11
    xor-int v9, v9, v28

    .line 1067
    goto :goto_16

    .line 1069
    :pswitch_12
    move/from16 v0, v28

    xor-int/lit16 v2, v0, 0xff

    xor-int/2addr v9, v2

    .line 1070
    goto :goto_16

    .line 1072
    :pswitch_13
    move/from16 v9, v28

    goto :goto_16

    .line 1091
    :pswitch_14
    and-int v2, v28, v18

    or-int/2addr v9, v2

    .line 1092
    goto/16 :goto_15

    .line 1094
    :pswitch_15
    or-int v2, v28, v17

    and-int/2addr v9, v2

    .line 1095
    goto/16 :goto_15

    .line 1097
    :pswitch_16
    and-int v2, v28, v18

    xor-int/2addr v9, v2

    .line 1098
    goto/16 :goto_15

    .line 1100
    :pswitch_17
    move/from16 v0, v28

    xor-int/lit16 v2, v0, 0xff

    and-int v2, v2, v18

    xor-int/2addr v9, v2

    .line 1101
    goto/16 :goto_15

    .line 1103
    :pswitch_18
    and-int v2, v28, v18

    and-int v3, v9, v17

    or-int v9, v2, v3

    goto/16 :goto_15

    .line 946
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch

    .line 969
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
    .end packed-switch

    .line 1023
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
    .end packed-switch

    .line 1089
    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_14
        :pswitch_15
        :pswitch_16
        :pswitch_17
        :pswitch_18
    .end packed-switch

    .line 1058
    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
    .end packed-switch
.end method

.method combineByRef(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V
    .locals 7
    .param p1, "bitmap"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "combOp"    # I

    .prologue
    .line 832
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    if-nez v0, :cond_0

    .line 833
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    .line 835
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->refBitmaps:Ljava/util/Vector;

    new-instance v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2ReferencedBitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;III)V

    invoke-virtual {v6, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 836
    return-void
.end method

.method copy()Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 3

    .prologue
    .line 716
    new-instance v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;ILcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;)V

    return-object v0
.end method

.method duplicateRow(II)V
    .locals 5
    .param p1, "yDest"    # I
    .param p2, "ySrc"    # I

    .prologue
    .line 827
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, p2

    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v3, p1

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 828
    return-void
.end method

.method expand(II)V
    .locals 6
    .param p1, "newH"    # I
    .param p2, "pixel"    # I

    .prologue
    const/4 v5, 0x0

    .line 764
    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-le p1, v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    if-lez v1, :cond_0

    const v1, 0x7ffffffe

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    div-int/2addr v1, v2

    if-lt p1, v1, :cond_1

    .line 778
    :cond_0
    :goto_0
    return-void

    .line 768
    :cond_1
    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x1

    new-array v0, v1, [B

    .line 769
    .local v0, "tempData":[B
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    array-length v2, v2

    invoke-static {v1, v5, v0, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 770
    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    .line 771
    const/4 v1, 0x1

    if-ne p2, v1, :cond_2

    .line 772
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v3, p1

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4}, Ljava/util/Arrays;->fill([BIIB)V

    .line 776
    :goto_1
    iput p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    .line 777
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    aput-byte v5, v1, v2

    goto :goto_0

    .line 774
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v3, p1

    invoke-static {v1, v2, v3, v5}, Ljava/util/Arrays;->fill([BIIB)V

    goto :goto_1
.end method

.method getDataPtr()[B
    .locals 1

    .prologue
    .line 740
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    return-object v0
.end method

.method getDataSize()I
    .locals 2

    .prologue
    .line 744
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v0, v1

    return v0
.end method

.method getHeight()I
    .locals 1

    .prologue
    .line 724
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    return v0
.end method

.method getPixel(II)I
    .locals 3
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 728
    if-ltz p1, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    if-ge p1, v0, :cond_0

    if-ltz p2, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-lt p2, v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, p2

    shr-int/lit8 v2, p1, 0x3

    add-int/2addr v1, v2

    aget-byte v0, v0, v1

    and-int/lit8 v1, p1, 0x7

    rsub-int/lit8 v1, v1, 0x7

    shr-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method getPixelPtr(IILcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)V
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "ptr"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    .prologue
    .line 789
    if-ltz p2, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->h:I

    if-ge p2, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    if-lt p1, v0, :cond_1

    .line 790
    :cond_0
    const/4 v0, -0x1

    iput v0, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    .line 800
    :goto_0
    return-void

    .line 791
    :cond_1
    if-gez p1, :cond_2

    .line 792
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v0, p2

    iput v0, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    .line 793
    const/4 v0, 0x7

    iput v0, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    .line 794
    iput p1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    goto :goto_0

    .line 796
    :cond_2
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v0, p2

    shr-int/lit8 v1, p1, 0x3

    add-int/2addr v0, v1

    iput v0, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    .line 797
    and-int/lit8 v0, p1, 0x7

    rsub-int/lit8 v0, v0, 0x7

    iput v0, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    .line 798
    iput p1, p3, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    goto :goto_0
.end method

.method getSlice(IIII)Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    .locals 9
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "wA"    # I
    .param p4, "hA"    # I

    .prologue
    const/4 v2, 0x0

    .line 752
    new-instance v0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->this$0:Lcom/cerience/reader/pdf/JBIG2Stream;

    const/4 v5, 0x1

    move v3, p3

    move v4, p4

    move v6, v2

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;-><init>(Lcom/cerience/reader/pdf/JBIG2Stream;IIIZI)V

    .line 753
    .local v0, "slice":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;
    const/4 v8, 0x0

    .local v8, "yy":I
    :goto_0
    if-lt v8, p4, :cond_0

    .line 760
    return-object v0

    .line 754
    :cond_0
    const/4 v7, 0x0

    .local v7, "xx":I
    :goto_1
    if-lt v7, p3, :cond_1

    .line 753
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 755
    :cond_1
    add-int v1, p1, v7

    add-int v2, p2, v8

    invoke-virtual {p0, v1, v2}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->getPixel(II)I

    move-result v1

    if-eqz v1, :cond_2

    .line 756
    invoke-virtual {v0, v7, v8}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->setPixel(II)V

    .line 754
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1
.end method

.method getType()I
    .locals 1

    .prologue
    .line 712
    const/4 v0, 0x0

    return v0
.end method

.method getWidth()I
    .locals 1

    .prologue
    .line 720
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    return v0
.end method

.method nextPixel(Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;)I
    .locals 5
    .param p1, "ptr"    # Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;

    .prologue
    const/4 v3, -0x1

    .line 805
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    if-ne v1, v3, :cond_0

    .line 806
    const/4 v0, 0x0

    .line 823
    .local v0, "pix":I
    :goto_0
    return v0

    .line 807
    .end local v0    # "pix":I
    :cond_0
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    if-gez v1, :cond_1

    .line 808
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    .line 809
    const/4 v0, 0x0

    .line 810
    .restart local v0    # "pix":I
    goto :goto_0

    .line 811
    .end local v0    # "pix":I
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v2, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    aget-byte v1, v1, v2

    iget v2, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    shr-int/2addr v1, v2

    and-int/lit8 v0, v1, 0x1

    .line 812
    .restart local v0    # "pix":I
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    .line 813
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->x:I

    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->w:I

    if-ne v1, v2, :cond_2

    .line 814
    iput v3, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    goto :goto_0

    .line 815
    :cond_2
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    if-nez v1, :cond_3

    .line 816
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    .line 817
    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v2, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    iget-object v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v4, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->p:I

    aget-byte v3, v3, v4

    aput-byte v3, v1, v2

    .line 818
    const/4 v1, 0x7

    iput v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    goto :goto_0

    .line 820
    :cond_3
    iget v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p1, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2BitmapPtr;->shift:I

    goto :goto_0
.end method

.method setPixel(II)V
    .locals 5
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 732
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->data:[B

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2Bitmap;->line:I

    mul-int/2addr v1, p2

    shr-int/lit8 v2, p1, 0x3

    add-int/2addr v1, v2

    aget-byte v2, v0, v1

    const/4 v3, 0x1

    and-int/lit8 v4, p1, 0x7

    rsub-int/lit8 v4, v4, 0x7

    shl-int/2addr v3, v4

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 733
    return-void
.end method
