.class public Lcom/cerience/reader/pdf/FileStream;
.super Lcom/cerience/reader/pdf/BaseStream;
.source "FileStream.java"


# static fields
.field private static final bufSize:I = 0x400


# instance fields
.field private buf:[B

.field private bufEnd:I

.field private bufPos:I

.field private bufPtr:I

.field private f:Ljava/io/RandomAccessFile;

.field private length:I

.field private limited:Z

.field private start:I


# direct methods
.method constructor <init>(Ljava/io/RandomAccessFile;IZILcom/cerience/reader/pdf/PDFDict;)V
    .locals 1
    .param p1, "fA"    # Ljava/io/RandomAccessFile;
    .param p2, "startA"    # I
    .param p3, "limitedA"    # Z
    .param p4, "lengthA"    # I
    .param p5, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 50
    invoke-direct {p0, p5}, Lcom/cerience/reader/pdf/BaseStream;-><init>(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 36
    const/16 v0, 0x400

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    .line 51
    iput-object p1, p0, Lcom/cerience/reader/pdf/FileStream;->f:Ljava/io/RandomAccessFile;

    .line 52
    iput p2, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    .line 53
    iput-boolean p3, p0, Lcom/cerience/reader/pdf/FileStream;->limited:Z

    .line 54
    iput p4, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    .line 55
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 56
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    .line 57
    return-void
.end method

.method private fillBuf()Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 182
    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    .line 183
    iput v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iput v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 184
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/FileStream;->limited:Z

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    add-int/2addr v3, v4

    if-lt v2, v3, :cond_1

    .line 200
    :cond_0
    :goto_0
    return v1

    .line 187
    :cond_1
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/FileStream;->limited:Z

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    add-int/lit16 v2, v2, 0x400

    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    add-int/2addr v3, v4

    if-lt v2, v3, :cond_2

    .line 188
    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    sub-int v0, v2, v3

    .line 192
    .local v0, "n":I
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    invoke-direct {p0, v2, v1, v0}, Lcom/cerience/reader/pdf/FileStream;->synchSeekRead([BII)I

    move-result v0

    .line 193
    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    .line 196
    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    .line 197
    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-ge v2, v3, :cond_0

    .line 200
    const/4 v1, 0x1

    goto :goto_0

    .line 190
    .end local v0    # "n":I
    :cond_2
    const/16 v0, 0x400

    .restart local v0    # "n":I
    goto :goto_1
.end method

.method private synchSeekRead([BII)I
    .locals 6
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    .line 277
    const/4 v1, -0x1

    .line 278
    .local v1, "n":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/FileStream;->f:Ljava/io/RandomAccessFile;

    monitor-enter v3

    .line 280
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/FileStream;->f:Ljava/io/RandomAccessFile;

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 281
    iget-object v2, p0, Lcom/cerience/reader/pdf/FileStream;->f:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, p1, p2, p3}, Ljava/io/RandomAccessFile;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    .line 278
    :try_start_1
    monitor-exit v3

    .line 286
    return v1

    .line 282
    :catch_0
    move-exception v0

    .line 283
    .local v0, "exc":Ljava/io/IOException;
    new-instance v2, Lcom/cerience/reader/pdf/PDFIOException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/cerience/reader/pdf/PDFIOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 278
    .end local v0    # "exc":Ljava/io/IOException;
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method


# virtual methods
.method public close()V
    .locals 0

    .prologue
    .line 83
    return-void
.end method

.method getChar()I
    .locals 3

    .prologue
    .line 89
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/cerience/reader/pdf/FileStream;->fillBuf()Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    const/4 v0, -0x1

    .line 92
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method public bridge synthetic getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 1
    invoke-super {p0}, Lcom/cerience/reader/pdf/BaseStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 252
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    return v0
.end method

.method getLine([C)I
    .locals 8
    .param p1, "outBuf"    # [C

    .prologue
    const/16 v7, 0xa

    const/4 v3, -0x1

    .line 139
    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v5, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-lt v4, v5, :cond_1

    invoke-direct {p0}, Lcom/cerience/reader/pdf/FileStream;->fillBuf()Z

    move-result v4

    if-nez v4, :cond_1

    move v1, v3

    .line 172
    :cond_0
    :goto_0
    return v1

    .line 142
    :cond_1
    const/4 v1, 0x0

    .line 143
    .local v1, "count":I
    array-length v2, p1

    .line 145
    .local v2, "size":I
    :goto_1
    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v5, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-lt v4, v5, :cond_3

    invoke-direct {p0}, Lcom/cerience/reader/pdf/FileStream;->fillBuf()Z

    move-result v4

    if-nez v4, :cond_3

    .line 146
    const/4 v0, -0x1

    .line 150
    .local v0, "c":I
    :goto_2
    if-eq v0, v3, :cond_2

    if-ne v0, v7, :cond_4

    .line 169
    :cond_2
    :goto_3
    if-lt v1, v2, :cond_0

    move v1, v2

    .line 172
    goto :goto_0

    .line 148
    .end local v0    # "c":I
    :cond_3
    iget-object v4, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    iget v5, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    aget-byte v4, v4, v5

    and-int/lit16 v0, v4, 0xff

    .restart local v0    # "c":I
    goto :goto_2

    .line 153
    :cond_4
    const/16 v4, 0xd

    if-ne v0, v4, :cond_6

    .line 154
    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-lt v3, v4, :cond_5

    invoke-direct {p0}, Lcom/cerience/reader/pdf/FileStream;->fillBuf()Z

    move-result v3

    if-nez v3, :cond_5

    .line 155
    const/4 v0, -0x1

    .line 159
    :goto_4
    if-ne v0, v7, :cond_2

    .line 160
    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    goto :goto_3

    .line 157
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    aget-byte v3, v3, v4

    and-int/lit16 v0, v3, 0xff

    goto :goto_4

    .line 164
    :cond_6
    if-ge v1, v2, :cond_7

    .line 165
    int-to-char v4, v0

    aput-char v4, p1, v1

    .line 167
    :cond_7
    add-int/lit8 v1, v1, 0x1

    .line 144
    goto :goto_1
.end method

.method getPos()I
    .locals 2

    .prologue
    .line 208
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    add-int/2addr v0, v1

    return v0
.end method

.method getStart()I
    .locals 1

    .prologue
    .line 245
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    return v0
.end method

.method lookChar()I
    .locals 2

    .prologue
    .line 99
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/cerience/reader/pdf/FileStream;->fillBuf()Z

    move-result v0

    if-nez v0, :cond_0

    .line 100
    const/4 v0, -0x1

    .line 102
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method makeSubStream(IZILcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;
    .locals 6
    .param p1, "startA"    # I
    .param p2, "limitedA"    # Z
    .param p3, "lengthA"    # I
    .param p4, "dictA"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 65
    new-instance v0, Lcom/cerience/reader/pdf/FileStream;

    iget-object v1, p0, Lcom/cerience/reader/pdf/FileStream;->f:Ljava/io/RandomAccessFile;

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/FileStream;-><init>(Ljava/io/RandomAccessFile;IZILcom/cerience/reader/pdf/PDFDict;)V

    return-object v0
.end method

.method moveStart(I)V
    .locals 2
    .param p1, "delta"    # I

    .prologue
    .line 259
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    .line 260
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/FileStream;->limited:Z

    if-nez v0, :cond_0

    .line 261
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    .line 263
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 264
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    .line 265
    return-void
.end method

.method public read([BII)I
    .locals 6
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    .line 109
    const/4 v2, 0x0

    .line 110
    .local v2, "size":I
    const/4 v1, 0x0

    .line 111
    .local v1, "eof":Z
    :cond_0
    :goto_0
    if-ge v2, p3, :cond_1

    if-eqz v1, :cond_3

    .line 124
    :cond_1
    if-gtz v2, :cond_2

    if-nez p3, :cond_6

    .line 128
    .end local v2    # "size":I
    :cond_2
    :goto_1
    return v2

    .line 112
    .restart local v2    # "size":I
    :cond_3
    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-lt v3, v4, :cond_4

    .line 113
    invoke-direct {p0}, Lcom/cerience/reader/pdf/FileStream;->fillBuf()Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v1, 0x0

    .line 115
    :cond_4
    :goto_2
    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    if-ge v3, v4, :cond_0

    .line 116
    sub-int v3, p3, v2

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iget v5, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    sub-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 118
    .local v0, "copySize":I
    iget-object v3, p0, Lcom/cerience/reader/pdf/FileStream;->buf:[B

    iget v4, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    invoke-static {v3, v4, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    add-int/2addr v2, v0

    .line 120
    iget v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 121
    add-int/2addr p2, v0

    goto :goto_0

    .line 113
    .end local v0    # "copySize":I
    :cond_5
    const/4 v1, 0x1

    goto :goto_2

    .line 128
    :cond_6
    const/4 v2, -0x1

    goto :goto_1
.end method

.method readFully()[B
    .locals 3

    .prologue
    .line 271
    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    new-array v0, v1, [B

    .line 272
    .local v0, "buf":[B
    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    invoke-direct {p0, v0, v1, v2}, Lcom/cerience/reader/pdf/FileStream;->synchSeekRead([BII)I

    .line 273
    return-object v0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 74
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 75
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    .line 76
    return-void
.end method

.method setPos(II)V
    .locals 2
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 216
    if-gez p2, :cond_0

    .line 217
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->length:I

    add-int/2addr v0, v1

    sub-int p1, v0, p1

    if-gez p1, :cond_0

    .line 218
    const/4 p1, 0x0

    .line 221
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    if-lt p1, v0, :cond_1

    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_1

    .line 222
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    sub-int v0, p1, v0

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 227
    :goto_0
    return-void

    .line 224
    :cond_1
    iput p1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    .line 225
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    goto :goto_0
.end method

.method public setRelPos(I)V
    .locals 3
    .param p1, "pos"    # I

    .prologue
    .line 233
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    iget v2, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_0

    .line 234
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    add-int/2addr v0, p1

    iget v1, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    .line 239
    :goto_0
    return-void

    .line 236
    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/FileStream;->start:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPos:I

    .line 237
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufEnd:I

    iput v0, p0, Lcom/cerience/reader/pdf/FileStream;->bufPtr:I

    goto :goto_0
.end method
