.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;
.super Ljava/lang/Object;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JBIG2MMRDecoder"
.end annotation


# instance fields
.field buf:I

.field bufLen:I

.field nBytesRead:I

.field str:Lcom/cerience/reader/pdf/PDFStream;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 450
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 451
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 452
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->reset()V

    .line 453
    return-void
.end method


# virtual methods
.method get24Bits()I
    .locals 2

    .prologue
    .line 588
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 593
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v1, v1, -0x18

    shr-int/2addr v0, v1

    const v1, 0xffffff

    and-int/2addr v0, v1

    return v0

    .line 589
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    shl-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 590
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 591
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    goto :goto_0
.end method

.method get2DCode()I
    .locals 5

    .prologue
    const/16 v3, 0x8

    const/4 v1, 0x0

    .line 469
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-nez v2, :cond_1

    .line 470
    iget-object v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 471
    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 472
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    .line 473
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    shr-int/lit8 v3, v3, 0x1

    and-int/lit8 v3, v3, 0x7f

    aget-object v0, v2, v3

    .line 485
    .local v0, "p":[S
    :cond_0
    :goto_0
    aget-short v2, v0, v1

    if-gez v2, :cond_4

    .line 490
    :goto_1
    return v1

    .line 474
    .end local v0    # "p":[S
    :cond_1
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-ne v2, v3, :cond_2

    .line 475
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    shr-int/lit8 v3, v3, 0x1

    and-int/lit8 v3, v3, 0x7f

    aget-object v0, v2, v3

    .line 476
    .restart local v0    # "p":[S
    goto :goto_0

    .line 477
    .end local v0    # "p":[S
    :cond_2
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    rsub-int/lit8 v4, v4, 0x7

    shl-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x7f

    aget-object v0, v2, v3

    .line 478
    .restart local v0    # "p":[S
    aget-short v2, v0, v1

    if-ltz v2, :cond_3

    aget-short v2, v0, v1

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-le v2, v3, :cond_0

    .line 479
    :cond_3
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    shl-int/lit8 v2, v2, 0x8

    iget-object v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 480
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 481
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    .line 482
    sget-object v2, Lcom/cerience/reader/pdf/CCITTFaxStream;->twoDimTab1:[[S

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x7

    shr-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x7f

    aget-object v0, v2, v3

    goto :goto_0

    .line 489
    :cond_4
    iget v2, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    aget-short v1, v0, v1

    sub-int v1, v2, v1

    iput v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 490
    const/4 v1, 0x1

    aget-short v1, v0, v1

    goto :goto_1
.end method

.method getBlackCode()I
    .locals 7

    .prologue
    const/16 v6, 0xd

    const/4 v2, 0x1

    const/4 v5, 0x0

    .line 540
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-nez v3, :cond_0

    .line 541
    iget-object v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 542
    const/16 v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 543
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    .line 546
    :cond_0
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/16 v4, 0xa

    if-lt v3, v4, :cond_2

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x6

    shr-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x3f

    if-nez v3, :cond_2

    .line 547
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-gt v3, v6, :cond_1

    .line 548
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    rsub-int/lit8 v4, v4, 0xd

    shl-int v0, v3, v4

    .line 552
    .local v0, "code":I
    :goto_1
    sget-object v3, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab1:[[S

    and-int/lit8 v4, v0, 0x7f

    aget-object v1, v3, v4

    .line 569
    .local v1, "p":[S
    :goto_2
    aget-short v3, v1, v5

    if-lez v3, :cond_6

    aget-short v3, v1, v5

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-gt v3, v4, :cond_6

    .line 570
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    aget-short v4, v1, v5

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 571
    aget-short v2, v1, v2

    .line 584
    :goto_3
    return v2

    .line 550
    .end local v0    # "code":I
    .end local v1    # "p":[S
    :cond_1
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0xd

    shr-int v0, v3, v4

    .restart local v0    # "code":I
    goto :goto_1

    .line 553
    .end local v0    # "code":I
    :cond_2
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/4 v4, 0x7

    if-lt v3, v4, :cond_4

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x4

    shr-int/2addr v3, v4

    and-int/lit8 v3, v3, 0xf

    if-nez v3, :cond_4

    .line 554
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x6

    shr-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x3

    if-eqz v3, :cond_4

    .line 555
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/16 v4, 0xc

    if-gt v3, v4, :cond_3

    .line 556
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    rsub-int/lit8 v4, v4, 0xc

    shl-int v0, v3, v4

    .line 560
    .restart local v0    # "code":I
    :goto_4
    sget-object v3, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab2:[[S

    and-int/lit16 v4, v0, 0xff

    add-int/lit8 v4, v4, -0x40

    aget-object v1, v3, v4

    .line 561
    .restart local v1    # "p":[S
    goto :goto_2

    .line 558
    .end local v0    # "code":I
    .end local v1    # "p":[S
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0xc

    shr-int v0, v3, v4

    .restart local v0    # "code":I
    goto :goto_4

    .line 562
    .end local v0    # "code":I
    :cond_4
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/4 v4, 0x6

    if-gt v3, v4, :cond_5

    .line 563
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    rsub-int/lit8 v4, v4, 0x6

    shl-int v0, v3, v4

    .line 567
    .restart local v0    # "code":I
    :goto_5
    sget-object v3, Lcom/cerience/reader/pdf/CCITTFaxStream;->blackTab3:[[S

    and-int/lit8 v4, v0, 0x3f

    aget-object v1, v3, v4

    .restart local v1    # "p":[S
    goto :goto_2

    .line 565
    .end local v0    # "code":I
    .end local v1    # "p":[S
    :cond_5
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x6

    shr-int v0, v3, v4

    .restart local v0    # "code":I
    goto :goto_5

    .line 573
    .restart local v1    # "p":[S
    :cond_6
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-lt v3, v6, :cond_7

    .line 583
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    goto :goto_3

    .line 576
    :cond_7
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    shl-int/lit8 v3, v3, 0x8

    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 577
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 578
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    goto/16 :goto_0
.end method

.method getWhiteCode()I
    .locals 7

    .prologue
    const/16 v6, 0xc

    const/4 v2, 0x1

    const/4 v5, 0x0

    .line 497
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-nez v3, :cond_0

    .line 498
    iget-object v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    and-int/lit16 v3, v3, 0xff

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 499
    const/16 v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 500
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    .line 503
    :cond_0
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/16 v4, 0xb

    if-lt v3, v4, :cond_2

    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x7

    shr-int/2addr v3, v4

    and-int/lit8 v3, v3, 0x7f

    if-nez v3, :cond_2

    .line 504
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-gt v3, v6, :cond_1

    .line 505
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    rsub-int/lit8 v4, v4, 0xc

    shl-int v0, v3, v4

    .line 509
    .local v0, "code":I
    :goto_1
    sget-object v3, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab1:[[S

    and-int/lit8 v4, v0, 0x1f

    aget-object v1, v3, v4

    .line 518
    .local v1, "p":[S
    :goto_2
    aget-short v3, v1, v5

    if-lez v3, :cond_4

    aget-short v3, v1, v5

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-gt v3, v4, :cond_4

    .line 519
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    aget-short v4, v1, v5

    sub-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 520
    aget-short v2, v1, v2

    .line 533
    :goto_3
    return v2

    .line 507
    .end local v0    # "code":I
    .end local v1    # "p":[S
    :cond_1
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0xc

    shr-int v0, v3, v4

    .restart local v0    # "code":I
    goto :goto_1

    .line 511
    .end local v0    # "code":I
    :cond_2
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    const/16 v4, 0x9

    if-gt v3, v4, :cond_3

    .line 512
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    rsub-int/lit8 v4, v4, 0x9

    shl-int v0, v3, v4

    .line 516
    .restart local v0    # "code":I
    :goto_4
    sget-object v3, Lcom/cerience/reader/pdf/CCITTFaxStream;->whiteTab2:[[S

    and-int/lit16 v4, v0, 0x1ff

    aget-object v1, v3, v4

    .restart local v1    # "p":[S
    goto :goto_2

    .line 514
    .end local v0    # "code":I
    .end local v1    # "p":[S
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v4, v4, -0x9

    shr-int v0, v3, v4

    .restart local v0    # "code":I
    goto :goto_4

    .line 522
    .restart local v1    # "p":[S
    :cond_4
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    if-lt v3, v6, :cond_5

    .line 532
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    goto :goto_3

    .line 525
    :cond_5
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    shl-int/lit8 v3, v3, 0x8

    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 526
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 527
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    goto/16 :goto_0
.end method

.method reset()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 460
    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->buf:I

    .line 461
    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->bufLen:I

    .line 462
    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    .line 463
    return-void
.end method

.method setStream(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 0
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 456
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 457
    return-void
.end method

.method skipTo(I)V
    .locals 1
    .param p1, "length"    # I

    .prologue
    .line 597
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    if-lt v0, p1, :cond_0

    .line 601
    return-void

    .line 598
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    .line 599
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2MMRDecoder;->nBytesRead:I

    goto :goto_0
.end method
