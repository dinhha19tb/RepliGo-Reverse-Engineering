.class public Lcom/cerience/reader/pdf/FastFlateStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "FastFlateStream.java"


# static fields
.field private static final bufSize:I = 0x400


# instance fields
.field bLookedChar:Z

.field bitsPerComponent:I

.field private buf:[B

.field private bufEnd:I

.field private bufPos:I

.field private bufPtr:I

.field bytesInInputBuffer:I

.field colors:I

.field columns:I

.field private curPos:I

.field inflater:Ljava/util/zip/Inflater;

.field inputBuffer:[B

.field inputBufferSize:I

.field inputFilePosition:I

.field inputFileSize:I

.field private length:I

.field private limited:Z

.field lookedChar:I

.field predictor:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V
    .locals 1
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "predictorA"    # I
    .param p3, "columnsA"    # I
    .param p4, "colorsA"    # I
    .param p5, "bitsPerComponentA"    # I

    .prologue
    const/4 v0, 0x0

    .line 55
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 27
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bLookedChar:Z

    .line 42
    iput-boolean v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->limited:Z

    .line 43
    iput v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->length:I

    .line 45
    const/16 v0, 0x400

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->buf:[B

    .line 56
    iput p2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->predictor:I

    .line 57
    iput p3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->columns:I

    .line 58
    iput p4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->colors:I

    .line 59
    iput p5, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bitsPerComponent:I

    .line 60
    return-void
.end method

.method private bufferedFillBuf()Z
    .locals 5

    .prologue
    const/4 v2, 0x0

    .line 258
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    add-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    .line 259
    iput v2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    iput v2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    .line 260
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->limited:Z

    if-eqz v3, :cond_1

    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->length:I

    if-lt v3, v4, :cond_1

    .line 280
    :cond_0
    :goto_0
    return v2

    .line 263
    :cond_1
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->limited:Z

    if-eqz v3, :cond_2

    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    add-int/lit16 v3, v3, 0x400

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->length:I

    if-lt v3, v4, :cond_2

    .line 264
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->length:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    sub-int v1, v3, v4

    .line 269
    .local v1, "n":I
    :goto_1
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->buf:[B

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4, v1}, Lcom/cerience/reader/pdf/FastFlateStream;->bufferedSeekRead([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 273
    const/4 v3, -0x1

    if-eq v1, v3, :cond_0

    .line 276
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    .line 277
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    if-ge v3, v4, :cond_0

    .line 280
    const/4 v2, 0x1

    goto :goto_0

    .line 266
    .end local v1    # "n":I
    :cond_2
    const/16 v1, 0x400

    .restart local v1    # "n":I
    goto :goto_1

    .line 270
    :catch_0
    move-exception v0

    .line 271
    .local v0, "e":Ljava/io/IOException;
    goto :goto_0
.end method


# virtual methods
.method public bufferedRead([BII)I
    .locals 6
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    .line 229
    const/4 v2, 0x0

    .line 230
    .local v2, "size":I
    const/4 v1, 0x0

    .line 231
    .local v1, "eof":Z
    :cond_0
    :goto_0
    if-ge v2, p3, :cond_1

    if-eqz v1, :cond_3

    .line 244
    :cond_1
    if-gtz v2, :cond_2

    if-nez p3, :cond_6

    .line 248
    .end local v2    # "size":I
    :cond_2
    :goto_1
    return v2

    .line 232
    .restart local v2    # "size":I
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    if-lt v3, v4, :cond_4

    .line 233
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FastFlateStream;->bufferedFillBuf()Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v1, 0x0

    .line 235
    :cond_4
    :goto_2
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    if-ge v3, v4, :cond_0

    .line 236
    sub-int v3, p3, v2

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    iget v5, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    sub-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 238
    .local v0, "copySize":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->buf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    invoke-static {v3, v4, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 239
    add-int/2addr v2, v0

    .line 240
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    .line 241
    add-int/2addr p2, v0

    goto :goto_0

    .line 233
    .end local v0    # "copySize":I
    :cond_5
    const/4 v1, 0x1

    goto :goto_2

    .line 248
    :cond_6
    const/4 v2, -0x1

    goto :goto_1
.end method

.method public bufferedReset(I)Z
    .locals 6
    .param p1, "outputLengthA"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 187
    iput v2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    .line 188
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->length:I

    if-lez v3, :cond_0

    .line 189
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/FastFlateStream;->limited:Z

    .line 190
    iput p1, p0, Lcom/cerience/reader/pdf/FastFlateStream;->length:I

    .line 193
    :cond_0
    const/16 v3, 0x2800

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBufferSize:I

    .line 194
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBufferSize:I

    new-array v3, v3, [B

    iput-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    .line 196
    iput v2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    .line 197
    iget-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 198
    iget-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getLength()I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    .line 199
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBufferSize:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    .line 200
    iget-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    iget v5, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v3, v4, v2, v5}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v0

    .line 201
    .local v0, "bytesRead":I
    if-lez v0, :cond_1

    .line 202
    iput v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    .line 203
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    .line 205
    new-instance v3, Ljava/util/zip/Inflater;

    invoke-direct {v3}, Ljava/util/zip/Inflater;-><init>()V

    iput-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    .line 206
    iget-object v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    iget v5, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v3, v4, v2, v5}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 210
    :goto_0
    return v1

    :cond_1
    move v1, v2

    .line 208
    goto :goto_0
.end method

.method public bufferedSeekRead([BII)I
    .locals 11
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    .line 291
    const/4 v4, 0x0

    .line 294
    .local v4, "size":I
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    if-le v7, v8, :cond_0

    .line 297
    iput v10, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    .line 298
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 299
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    sub-int/2addr v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBufferSize:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    .line 300
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    iget v9, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v7, v8, v10, v9}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v1

    .line 301
    .local v1, "bytesRead":I
    if-lez v1, :cond_5

    .line 302
    iput v1, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    .line 303
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    add-int/2addr v7, v1

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    .line 305
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->reset()V

    .line 306
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    iget v9, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v7, v8, v10, v9}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 307
    iput v10, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    .line 312
    .end local v1    # "bytesRead":I
    :cond_0
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    if-ge v7, v8, :cond_2

    .line 314
    const/16 v6, 0x400

    .line 315
    .local v6, "skipBufferSize":I
    const/16 v7, 0x400

    new-array v5, v7, [B

    .line 316
    .local v5, "skipBuffer":[B
    :cond_1
    :goto_0
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    if-lt v7, v8, :cond_6

    .line 343
    .end local v5    # "skipBuffer":[B
    .end local v6    # "skipBufferSize":I
    :cond_2
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    if-ne v7, v8, :cond_4

    .line 344
    :cond_3
    :goto_1
    if-lt v4, p3, :cond_8

    :cond_4
    move v7, v4

    .line 372
    :goto_2
    return v7

    .line 309
    .restart local v1    # "bytesRead":I
    :cond_5
    const/4 v7, -0x1

    goto :goto_2

    .line 317
    .end local v1    # "bytesRead":I
    .restart local v5    # "skipBuffer":[B
    .restart local v6    # "skipBufferSize":I
    :cond_6
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    sub-int/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 320
    .local v3, "n":I
    :try_start_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    const/4 v8, 0x0

    invoke-virtual {v7, v5, v8, v3}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v0

    .line 321
    .local v0, "bytesInflated":I
    if-nez v0, :cond_7

    .line 322
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->finished()Z

    move-result v7

    if-nez v7, :cond_2

    .line 326
    :cond_7
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    add-int/2addr v7, v0

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    .line 327
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    if-ge v7, v8, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 328
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    if-ge v7, v8, :cond_1

    .line 329
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    sub-int/2addr v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBufferSize:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    .line 330
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    const/4 v9, 0x0

    iget v10, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v7, v8, v9, v10}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v1

    .line 331
    .restart local v1    # "bytesRead":I
    if-lez v1, :cond_2

    .line 334
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    add-int/2addr v7, v1

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    .line 335
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    const/4 v9, 0x0

    iget v10, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v7, v8, v9, v10}, Ljava/util/zip/Inflater;->setInput([BII)V
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 338
    .end local v0    # "bytesInflated":I
    .end local v1    # "bytesRead":I
    :catch_0
    move-exception v2

    .line 339
    .local v2, "e":Ljava/util/zip/DataFormatException;
    new-instance v7, Ljava/io/IOException;

    const-string v8, "Invalid flate stream."

    invoke-direct {v7, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 346
    .end local v2    # "e":Ljava/util/zip/DataFormatException;
    .end local v3    # "n":I
    .end local v5    # "skipBuffer":[B
    .end local v6    # "skipBufferSize":I
    :cond_8
    :try_start_1
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    add-int v8, p2, v4

    sub-int v9, p3, v4

    invoke-virtual {v7, p1, v8, v9}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v0

    .line 347
    .restart local v0    # "bytesInflated":I
    if-nez v0, :cond_9

    .line 348
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->finished()Z

    move-result v7

    if-nez v7, :cond_4

    .line 352
    :cond_9
    add-int/2addr v4, v0

    .line 353
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    add-int/2addr v7, v0

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->curPos:I

    .line 354
    if-ge v4, p3, :cond_3

    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 355
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    if-ge v7, v8, :cond_4

    .line 356
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFileSize:I

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    sub-int/2addr v7, v8

    iget v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBufferSize:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    .line 357
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    const/4 v9, 0x0

    iget v10, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v7, v8, v9, v10}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v1

    .line 358
    .restart local v1    # "bytesRead":I
    if-lez v1, :cond_4

    .line 361
    iget v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    add-int/2addr v7, v1

    iput v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputFilePosition:I

    .line 362
    iget-object v7, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    iget-object v8, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inputBuffer:[B

    const/4 v9, 0x0

    iget v10, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bytesInInputBuffer:I

    invoke-virtual {v7, v8, v9, v10}, Ljava/util/zip/Inflater;->setInput([BII)V
    :try_end_1
    .catch Ljava/util/zip/DataFormatException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_1

    .line 367
    .end local v0    # "bytesInflated":I
    .end local v1    # "bytesRead":I
    :catch_1
    move-exception v2

    .line 368
    .restart local v2    # "e":Ljava/util/zip/DataFormatException;
    new-instance v7, Ljava/io/IOException;

    const-string v8, "Invalid flate stream."

    invoke-direct {v7, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v7
.end method

.method public close()V
    .locals 1

    .prologue
    .line 101
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->close()V

    .line 102
    iget-object v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 105
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    .line 106
    return-void
.end method

.method getChar()I
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v3, -0x1

    const/4 v5, 0x1

    .line 112
    const/4 v2, 0x0

    .line 113
    .local v2, "length":I
    iget-boolean v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bLookedChar:Z

    if-eqz v4, :cond_2

    .line 114
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bLookedChar:Z

    .line 115
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->lookedChar:I

    and-int/lit16 v3, v3, 0xff

    .line 129
    :cond_0
    :goto_0
    return v3

    .line 119
    :cond_1
    const/4 v4, 0x1

    :try_start_0
    new-array v0, v4, [B

    .line 120
    .local v0, "buf":[B
    iget-object v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v4, v0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 121
    if-ne v2, v5, :cond_2

    .line 122
    const/4 v4, 0x0

    aget-byte v3, v0, v4
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v3, v3, 0xff

    goto :goto_0

    .line 124
    .end local v0    # "buf":[B
    :catch_0
    move-exception v1

    .line 126
    .local v1, "e":Ljava/util/zip/DataFormatException;
    goto :goto_0

    .line 117
    .end local v1    # "e":Ljava/util/zip/DataFormatException;
    :cond_2
    if-ge v2, v5, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0
.end method

.method public bridge synthetic getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNextStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/FilterStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method isBinary(Z)Z
    .locals 1
    .param p1, "last"    # Z

    .prologue
    .line 377
    const/4 v0, 0x0

    return v0
.end method

.method lookChar()I
    .locals 6

    .prologue
    const/4 v3, -0x1

    const/4 v5, 0x1

    .line 137
    const/4 v2, 0x0

    .line 138
    .local v2, "length":I
    iget-boolean v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bLookedChar:Z

    if-eqz v4, :cond_2

    .line 139
    iget v3, p0, Lcom/cerience/reader/pdf/FastFlateStream;->lookedChar:I

    and-int/lit16 v3, v3, 0xff

    .line 155
    :cond_0
    :goto_0
    return v3

    .line 143
    :cond_1
    const/4 v4, 0x1

    :try_start_0
    new-array v0, v4, [B

    .line 144
    .local v0, "buf":[B
    iget-object v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v4, v0}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 145
    if-ne v2, v5, :cond_2

    .line 146
    const/4 v4, 0x0

    aget-byte v4, v0, v4

    iput v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->lookedChar:I

    .line 147
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bLookedChar:Z

    .line 148
    const/4 v4, 0x0

    aget-byte v3, v0, v4
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v3, v3, 0xff

    goto :goto_0

    .line 150
    .end local v0    # "buf":[B
    :catch_0
    move-exception v1

    .line 152
    .local v1, "e":Ljava/util/zip/DataFormatException;
    goto :goto_0

    .line 141
    .end local v1    # "e":Ljava/util/zip/DataFormatException;
    :cond_2
    if-ge v2, v5, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0
.end method

.method public read([BII)I
    .locals 4
    .param p1, "outBuf"    # [B
    .param p2, "offset"    # I
    .param p3, "outLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 165
    const/4 v1, 0x0

    .line 166
    .local v1, "len":I
    :cond_0
    if-ge v1, p3, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 176
    :cond_1
    :goto_0
    return v1

    .line 168
    :cond_2
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v2, p1, p2, p3}, Ljava/util/zip/Inflater;->inflate([BII)I
    :try_end_0
    .catch Ljava/util/zip/DataFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 169
    if-nez v1, :cond_0

    goto :goto_0

    .line 172
    :catch_0
    move-exception v0

    .line 173
    .local v0, "e":Ljava/util/zip/DataFormatException;
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Invalid flate stream."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public reset()V
    .locals 7

    .prologue
    .line 67
    const/4 v6, 0x0

    iput-boolean v6, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bLookedChar:Z

    .line 68
    iget-object v5, p0, Lcom/cerience/reader/pdf/FastFlateStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 69
    .local v5, "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    const/4 v3, 0x0

    .line 70
    .local v3, "inBuf":[B
    instance-of v6, v5, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v6, :cond_0

    move-object v2, v5

    .line 72
    check-cast v2, Lcom/cerience/reader/pdf/FileStream;

    .line 73
    .local v2, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/FileStream;->reset()V

    .line 74
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/FileStream;->readFully()[B

    move-result-object v3

    .line 75
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/FileStream;->close()V

    .line 92
    .end local v2    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    :goto_0
    new-instance v6, Ljava/util/zip/Inflater;

    invoke-direct {v6}, Ljava/util/zip/Inflater;-><init>()V

    iput-object v6, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    .line 93
    iget-object v6, p0, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v6, v3}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 94
    return-void

    .line 76
    :cond_0
    instance-of v6, v5, Lcom/cerience/reader/pdf/DecryptStream;

    if-eqz v6, :cond_1

    move-object v1, v5

    .line 78
    check-cast v1, Lcom/cerience/reader/pdf/DecryptStream;

    .line 79
    .local v1, "decryptStr":Lcom/cerience/reader/pdf/DecryptStream;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/DecryptStream;->reset()V

    .line 80
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/DecryptStream;->readFully()[B

    move-result-object v3

    .line 81
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/DecryptStream;->close()V

    goto :goto_0

    .line 83
    .end local v1    # "decryptStr":Lcom/cerience/reader/pdf/DecryptStream;
    :cond_1
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 84
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    const/16 v6, 0x400

    invoke-direct {v4, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 86
    .local v4, "os":Ljava/io/ByteArrayOutputStream;
    :goto_1
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "ch":I
    const/4 v6, -0x1

    if-ne v0, v6, :cond_2

    .line 89
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 90
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    goto :goto_0

    .line 87
    :cond_2
    int-to-byte v6, v0

    invoke-virtual {v4, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1
.end method

.method public setRelPos(I)V
    .locals 2
    .param p1, "pos"    # I

    .prologue
    .line 217
    iget v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    iget v1, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    .line 218
    iget v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    sub-int v0, p1, v0

    iput v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    .line 223
    :goto_0
    return-void

    .line 220
    :cond_0
    iput p1, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPos:I

    .line 221
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/FastFlateStream;->bufPtr:I

    goto :goto_0
.end method
