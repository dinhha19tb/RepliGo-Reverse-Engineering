.class Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;
.super Ljava/lang/Object;
.source "JBIG2Stream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/pdf/JBIG2Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JBIG2HuffmanDecoder"
.end annotation


# instance fields
.field buf:I

.field bufLen:I

.field str:Lcom/cerience/reader/pdf/PDFStream;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 315
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 316
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->reset()V

    .line 317
    return-void
.end method


# virtual methods
.method buildTable([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;I)V
    .locals 9
    .param p1, "table"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .param p2, "len"    # I

    .prologue
    .line 405
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p2, :cond_1

    .line 423
    :cond_0
    aget-object v7, p1, p2

    aput-object v7, p1, v0

    .line 426
    const/4 v0, 0x0

    .line 427
    const/4 v4, 0x0

    .line 428
    .local v4, "prefix":I
    add-int/lit8 v1, v0, 0x1

    .end local v0    # "i":I
    .local v1, "i":I
    aget-object v7, p1, v0

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "prefix":I
    .local v5, "prefix":I
    iput v4, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefix:I

    move v4, v5

    .end local v5    # "prefix":I
    .restart local v4    # "prefix":I
    move v0, v1

    .line 429
    .end local v1    # "i":I
    .restart local v0    # "i":I
    :goto_1
    aget-object v7, p1, v0

    iget v7, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_8

    .line 433
    return-void

    .line 406
    .end local v4    # "prefix":I
    :cond_1
    move v2, v0

    .local v2, "j":I
    :goto_2
    if-ge v2, p2, :cond_2

    aget-object v7, p1, v2

    iget v7, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    if-eqz v7, :cond_4

    .line 407
    :cond_2
    if-eq v2, p2, :cond_0

    .line 410
    add-int/lit8 v3, v2, 0x1

    .local v3, "k":I
    :goto_3
    if-lt v3, p2, :cond_5

    .line 415
    if-eq v2, v0, :cond_3

    .line 416
    aget-object v6, p1, v2

    .line 417
    .local v6, "tab":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    move v3, v2

    :goto_4
    if-gt v3, v0, :cond_7

    .line 420
    aput-object v6, p1, v0

    .line 405
    .end local v6    # "tab":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 406
    .end local v3    # "k":I
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 411
    .restart local v3    # "k":I
    :cond_5
    aget-object v7, p1, v3

    iget v7, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    if-lez v7, :cond_6

    aget-object v7, p1, v3

    iget v7, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    aget-object v8, p1, v2

    iget v8, v8, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    if-ge v7, v8, :cond_6

    .line 412
    move v2, v3

    .line 410
    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 418
    .restart local v6    # "tab":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    :cond_7
    add-int/lit8 v7, v3, -0x1

    aget-object v7, p1, v7

    aput-object v7, p1, v3

    .line 417
    add-int/lit8 v3, v3, -0x1

    goto :goto_4

    .line 430
    .end local v2    # "j":I
    .end local v3    # "k":I
    .end local v6    # "tab":Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;
    .restart local v4    # "prefix":I
    :cond_8
    aget-object v7, p1, v0

    iget v7, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    add-int/lit8 v8, v0, -0x1

    aget-object v8, p1, v8

    iget v8, v8, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    sub-int/2addr v7, v8

    shl-int/2addr v4, v7

    .line 431
    aget-object v7, p1, v0

    add-int/lit8 v5, v4, 0x1

    .end local v4    # "prefix":I
    .restart local v5    # "prefix":I
    iput v4, v7, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefix:I

    .line 429
    add-int/lit8 v0, v0, 0x1

    move v4, v5

    .end local v5    # "prefix":I
    .restart local v4    # "prefix":I
    goto :goto_1
.end method

.method decodeInt([Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;)I
    .locals 6
    .param p1, "table"    # [Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;

    .prologue
    const v3, 0x7fffffff

    .line 336
    const/4 v0, 0x0

    .line 337
    .local v0, "i":I
    const/4 v1, 0x0

    .line 338
    .local v1, "len":I
    const/4 v2, 0x0

    .line 339
    .local v2, "prefix":I
    :goto_0
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_2

    .line 359
    :cond_0
    :goto_1
    return v3

    .line 341
    :cond_1
    shl-int/lit8 v4, v2, 0x1

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBit()I

    move-result v5

    or-int v2, v4, v5

    .line 342
    add-int/lit8 v1, v1, 0x1

    .line 340
    :cond_2
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefixLen:I

    if-lt v1, v4, :cond_1

    .line 344
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->prefix:I

    if-ne v2, v4, :cond_5

    .line 345
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    const/4 v5, -0x2

    if-eq v4, v5, :cond_0

    .line 348
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    const/4 v5, -0x3

    if-ne v4, v5, :cond_3

    .line 349
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    const/16 v5, 0x20

    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v5

    sub-int v3, v4, v5

    .line 350
    .local v3, "x":I
    goto :goto_1

    .end local v3    # "x":I
    :cond_3
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    if-lez v4, :cond_4

    .line 351
    aget-object v4, p1, v0

    iget v4, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    aget-object v5, p1, v0

    iget v5, v5, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->rangeLen:I

    invoke-virtual {p0, v5}, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->readBits(I)I

    move-result v5

    add-int v3, v4, v5

    .line 352
    .restart local v3    # "x":I
    goto :goto_1

    .line 353
    .end local v3    # "x":I
    :cond_4
    aget-object v4, p1, v0

    iget v3, v4, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanTable;->val:I

    .restart local v3    # "x":I
    goto :goto_1

    .line 357
    .end local v3    # "x":I
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method readBit()I
    .locals 2

    .prologue
    .line 387
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    if-nez v0, :cond_0

    .line 388
    iget-object v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    .line 389
    const/16 v0, 0x8

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    .line 391
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    .line 392
    iget v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    iget v1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    shr-int/2addr v0, v1

    and-int/lit8 v0, v0, 0x1

    return v0
.end method

.method readBits(I)I
    .locals 7
    .param p1, "n"    # I

    .prologue
    const/4 v6, 0x1

    .line 365
    const/16 v3, 0x20

    if-ne p1, v3, :cond_1

    const/4 v0, -0x1

    .line 366
    .local v0, "mask":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    if-lt v3, p1, :cond_2

    .line 367
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    sub-int/2addr v4, p1

    shr-int/2addr v3, v4

    and-int v2, v3, v0

    .line 368
    .local v2, "x":I
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    sub-int/2addr v3, p1

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    .line 383
    :cond_0
    :goto_1
    return v2

    .line 365
    .end local v0    # "mask":I
    .end local v2    # "x":I
    :cond_1
    shl-int v3, v6, p1

    add-int/lit8 v0, v3, -0x1

    goto :goto_0

    .line 370
    .restart local v0    # "mask":I
    :cond_2
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    shl-int v4, v6, v4

    add-int/lit8 v4, v4, -0x1

    and-int v2, v3, v4

    .line 371
    .restart local v2    # "x":I
    iget v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    sub-int v1, p1, v3

    .line 372
    .local v1, "nLeft":I
    const/4 v3, 0x0

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    .line 373
    :goto_2
    const/16 v3, 0x8

    if-ge v1, v3, :cond_3

    .line 377
    if-lez v1, :cond_0

    .line 378
    iget-object v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    .line 379
    rsub-int/lit8 v3, v1, 0x8

    iput v3, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    .line 380
    shl-int v3, v2, v1

    iget v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    iget v5, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    shr-int/2addr v4, v5

    shl-int v5, v6, v1

    add-int/lit8 v5, v5, -0x1

    and-int/2addr v4, v5

    or-int v2, v3, v4

    goto :goto_1

    .line 374
    :cond_3
    shl-int/lit8 v3, v2, 0x8

    iget-object v4, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    or-int v2, v3, v4

    .line 375
    add-int/lit8 v1, v1, -0x8

    goto :goto_2
.end method

.method reset()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 324
    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->buf:I

    .line 325
    iput v0, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->bufLen:I

    .line 326
    return-void
.end method

.method setStream(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 0
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 320
    iput-object p1, p0, Lcom/cerience/reader/pdf/JBIG2Stream$JBIG2HuffmanDecoder;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 321
    return-void
.end method
