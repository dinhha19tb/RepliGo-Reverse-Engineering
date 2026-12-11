.class public abstract Lcom/cerience/reader/fofi/FoFiBase;
.super Ljava/lang/Object;
.source "FoFiBase.java"


# instance fields
.field public buffer:[B

.field protected bufferEnd:I

.field protected bufferSize:I

.field bufferStart:I

.field public charToGlyphTable:[I

.field public creationDate:I

.field protected embFontStr:Lcom/cerience/reader/pdf/PDFStream;

.field public glyphBoxHeight:F

.field public glyphNameTable:[Ljava/lang/String;

.field public glyphPathLoaded:[Z

.field public glyphPaths:[Landroid/graphics/Path;

.field public modifiedDate:I

.field public nGlyphs:I

.field protected uncompressedFontSize:I


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 0
    .param p1, "embFontStrA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/cerience/reader/fofi/FoFiBase;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 54
    return-void
.end method

.method constructor <init>([BI)V
    .locals 1
    .param p1, "bufferA"    # [B
    .param p2, "lenA"    # I

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 47
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 48
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    .line 49
    iput p2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 50
    return-void
.end method

.method public static readEmbFontFile(Lcom/cerience/reader/pdf/PDFStream;)[B
    .locals 9
    .param p0, "embFontStr"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 86
    if-nez p0, :cond_0

    .line 87
    const/4 v7, -0x1

    const-string v8, "Embedded font file is not a stream"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 88
    const/4 v2, 0x0

    .line 118
    :goto_0
    return-object v2

    .line 90
    :cond_0
    move-object v4, p0

    .line 91
    .local v4, "str":Lcom/cerience/reader/pdf/PDFStream;
    const/4 v2, 0x0

    .line 92
    .local v2, "newBuf":[B
    const/16 v1, 0x7530

    .line 94
    .local v1, "bufSize":I
    :try_start_0
    new-array v0, v1, [B

    .line 95
    .local v0, "buf":[B
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 96
    move v3, v1

    .line 97
    .local v3, "sizeToRead":I
    const/4 v6, 0x0

    .line 99
    .local v6, "totalSizeRead":I
    :goto_1
    invoke-virtual {v4, v0, v6, v3}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v5

    .line 100
    .local v5, "temp":I
    if-lez v5, :cond_1

    add-int/2addr v6, v5

    .line 101
    :cond_1
    if-ge v5, v3, :cond_2

    .line 102
    new-array v2, v6, [B

    .line 103
    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v0, v7, v2, v8, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 113
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto :goto_0

    .line 114
    .end local v0    # "buf":[B
    .end local v3    # "sizeToRead":I
    .end local v5    # "temp":I
    .end local v6    # "totalSizeRead":I
    :catch_0
    move-exception v7

    goto :goto_0

    .line 107
    .restart local v0    # "buf":[B
    .restart local v3    # "sizeToRead":I
    .restart local v5    # "temp":I
    .restart local v6    # "totalSizeRead":I
    :cond_2
    move v3, v1

    .line 108
    add-int/2addr v1, v3

    .line 109
    new-array v2, v1, [B

    .line 110
    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v0, v7, v2, v8, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    move-object v0, v2

    .line 98
    goto :goto_1
.end method

.method static readFile(Ljava/lang/String;)[B
    .locals 6
    .param p0, "fileName"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 61
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v2, p0, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    .local v2, "f":Ljava/io/RandomAccessFile;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    long-to-int v4, v4

    new-array v0, v4, [B

    .line 67
    .local v0, "buf":[B
    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 68
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 72
    .end local v0    # "buf":[B
    .end local v2    # "f":Ljava/io/RandomAccessFile;
    :goto_0
    return-object v0

    .line 62
    :catch_0
    move-exception v1

    .local v1, "exc":Ljava/io/FileNotFoundException;
    move-object v0, v3

    .line 63
    goto :goto_0

    .line 69
    .end local v1    # "exc":Ljava/io/FileNotFoundException;
    .restart local v2    # "f":Ljava/io/RandomAccessFile;
    :catch_1
    move-exception v1

    .local v1, "exc":Ljava/io/IOException;
    move-object v0, v3

    .line 70
    goto :goto_0
.end method


# virtual methods
.method bufferEmbFontFile(Lcom/cerience/reader/pdf/PDFStream;)Z
    .locals 16
    .param p1, "embFontStr"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 128
    if-nez p1, :cond_0

    .line 129
    const/4 v13, -0x1

    const-string v14, "Embedded font file is not a stream"

    invoke-static {v13, v14}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 130
    const/4 v13, 0x0

    .line 245
    :goto_0
    return v13

    .line 132
    :cond_0
    move-object/from16 v9, p1

    .line 133
    .local v9, "str":Lcom/cerience/reader/pdf/PDFStream;
    move-object/from16 v0, p0

    instance-of v13, v0, Lcom/cerience/reader/fofi/FoFiTrueType;

    if-eqz v13, :cond_4

    .line 134
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v13

    const-string v14, "/Length1"

    invoke-virtual {v13, v14}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 135
    .local v7, "obj2":Ljava/lang/Object;
    instance-of v13, v7, Ljava/lang/Integer;

    if-eqz v13, :cond_4

    .line 136
    check-cast v7, Ljava/lang/Integer;

    .end local v7    # "obj2":Ljava/lang/Object;
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 138
    .local v12, "trueTypeFontSize":I
    :try_start_0
    instance-of v13, v9, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v13, :cond_6

    .line 140
    const/16 v13, 0x2710

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 141
    const v13, 0x249f0

    if-ge v12, v13, :cond_1

    .line 142
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 144
    :cond_1
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    new-array v13, v13, [B

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 145
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 146
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    const/4 v14, 0x0

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    invoke-virtual {v9, v13, v14, v15}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v13

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    if-ne v13, v14, :cond_3

    .line 147
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 148
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    .line 149
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    .line 150
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    if-ne v13, v12, :cond_2

    .line 151
    const/4 v13, 0x1

    new-array v2, v13, [B

    .line 152
    .local v2, "buf2":[B
    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v9, v2, v13, v14}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v13

    if-gtz v13, :cond_3

    .line 154
    const/4 v13, 0x1

    goto :goto_0

    .line 157
    .end local v2    # "buf2":[B
    :cond_2
    const/4 v13, 0x1

    goto :goto_0

    .line 160
    :cond_3
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 161
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 213
    .end local v12    # "trueTypeFontSize":I
    :cond_4
    :goto_1
    const/4 v6, 0x0

    .line 214
    .local v6, "newBuf":[B
    const/16 v3, 0x7530

    .line 216
    .local v3, "bufSize":I
    :try_start_1
    new-array v1, v3, [B

    .line 217
    .local v1, "buf":[B
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 218
    move v8, v3

    .line 219
    .local v8, "sizeToRead":I
    const/4 v11, 0x0

    .line 221
    .local v11, "totalSizeRead":I
    :goto_2
    invoke-virtual {v9, v1, v11, v8}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v10

    .line 222
    .local v10, "temp":I
    if-lez v10, :cond_5

    add-int/2addr v11, v10

    .line 223
    :cond_5
    if-ge v10, v8, :cond_c

    .line 224
    new-array v6, v11, [B

    .line 225
    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static {v1, v13, v6, v14, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 235
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 240
    move-object/from16 v0, p0

    iput-object v6, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 241
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 242
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    .line 243
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 244
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    .line 245
    const/4 v13, 0x1

    goto/16 :goto_0

    .line 162
    .end local v1    # "buf":[B
    .end local v3    # "bufSize":I
    .end local v6    # "newBuf":[B
    .end local v8    # "sizeToRead":I
    .end local v10    # "temp":I
    .end local v11    # "totalSizeRead":I
    .restart local v12    # "trueTypeFontSize":I
    :cond_6
    :try_start_2
    instance-of v13, v9, Lcom/cerience/reader/pdf/FastFlateStream;

    if-eqz v13, :cond_a

    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v13

    instance-of v13, v13, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v13, :cond_a

    .line 164
    const/16 v13, 0x2710

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 165
    const v13, 0x7a120

    if-ge v12, v13, :cond_7

    .line 166
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 168
    :cond_7
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    new-array v13, v13, [B

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 169
    move-object v0, v9

    check-cast v0, Lcom/cerience/reader/pdf/FastFlateStream;

    move-object v5, v0

    .line 170
    .local v5, "flateStr":Lcom/cerience/reader/pdf/FastFlateStream;
    invoke-virtual {v5, v12}, Lcom/cerience/reader/pdf/FastFlateStream;->bufferedReset(I)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 171
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    const/4 v14, 0x0

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    invoke-virtual {v5, v13, v14, v15}, Lcom/cerience/reader/pdf/FastFlateStream;->bufferedRead([BII)I

    move-result v13

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    if-ne v13, v14, :cond_9

    .line 172
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 173
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    .line 174
    move-object/from16 v0, p0

    iput v12, v0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    .line 175
    move-object/from16 v0, p0

    iget v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    if-ne v13, v12, :cond_8

    .line 176
    const/4 v13, 0x1

    new-array v2, v13, [B

    .line 177
    .restart local v2    # "buf2":[B
    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v9, v2, v13, v14}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v13

    if-gtz v13, :cond_9

    .line 179
    const/4 v13, 0x1

    goto/16 :goto_0

    .line 182
    .end local v2    # "buf2":[B
    :cond_8
    const/4 v13, 0x1

    goto/16 :goto_0

    .line 186
    :cond_9
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 187
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    goto/16 :goto_1

    .line 207
    .end local v5    # "flateStr":Lcom/cerience/reader/pdf/FastFlateStream;
    :catch_0
    move-exception v13

    goto/16 :goto_1

    .line 189
    :cond_a
    new-array v13, v12, [B

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 190
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 191
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    const/4 v14, 0x0

    invoke-virtual {v9, v13, v14, v12}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v13

    if-ne v13, v12, :cond_b

    .line 193
    const/4 v13, 0x1

    new-array v2, v13, [B

    .line 194
    .restart local v2    # "buf2":[B
    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v9, v2, v13, v14}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v13

    if-gtz v13, :cond_b

    .line 196
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 197
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 198
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    .line 199
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    .line 200
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    array-length v13, v13

    move-object/from16 v0, p0

    iput v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    .line 201
    const/4 v13, 0x1

    goto/16 :goto_0

    .line 204
    .end local v2    # "buf2":[B
    :cond_b
    const/4 v13, 0x0

    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    .line 205
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/PDFStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_1

    .line 229
    .end local v12    # "trueTypeFontSize":I
    .restart local v1    # "buf":[B
    .restart local v3    # "bufSize":I
    .restart local v6    # "newBuf":[B
    .restart local v8    # "sizeToRead":I
    .restart local v10    # "temp":I
    .restart local v11    # "totalSizeRead":I
    :cond_c
    move v8, v3

    .line 230
    add-int/2addr v3, v8

    .line 231
    :try_start_3
    new-array v6, v3, [B

    .line 232
    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static {v1, v13, v6, v14, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 233
    move-object v1, v6

    .line 220
    goto/16 :goto_2

    .line 236
    .end local v1    # "buf":[B
    .end local v8    # "sizeToRead":I
    .end local v10    # "temp":I
    .end local v11    # "totalSizeRead":I
    :catch_1
    move-exception v4

    .line 237
    .local v4, "e":Ljava/io/IOException;
    const/4 v13, 0x0

    goto/16 :goto_0
.end method

.method checkRegion(II)V
    .locals 2
    .param p1, "pos"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 392
    if-ltz p1, :cond_0

    .line 393
    add-int v0, p1, p2

    if-lt v0, p1, :cond_0

    .line 394
    add-int v0, p1, p2

    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-le v0, v1, :cond_1

    .line 395
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 397
    :cond_1
    return-void
.end method

.method fillBuffer(II)V
    .locals 9
    .param p1, "pos"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    .line 403
    if-ltz p1, :cond_0

    add-int v5, p1, p2

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    if-le v5, v6, :cond_1

    .line 404
    :cond_0
    new-instance v5, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v5}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v5

    .line 406
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v5, v5, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v5, :cond_3

    .line 407
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v1, Lcom/cerience/reader/pdf/FileStream;

    .line 408
    .local v1, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    add-int/2addr v6, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 409
    .local v3, "newEnd":I
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    sub-int v5, v3, v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 410
    .local v4, "newStart":I
    const/4 v0, 0x0

    .line 411
    .local v0, "amountToCopy":I
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-le v4, v5, :cond_2

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-ge v4, v5, :cond_2

    .line 412
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    sub-int v0, v5, v4

    .line 413
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v6, v4, v6

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    invoke-static {v5, v6, v7, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 415
    :cond_2
    add-int v5, v4, v0

    invoke-virtual {v1, v5}, Lcom/cerience/reader/pdf/FileStream;->setRelPos(I)V

    .line 416
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    sub-int v6, v3, v4

    sub-int/2addr v6, v0

    invoke-virtual {v1, v5, v0, v6}, Lcom/cerience/reader/pdf/FileStream;->read([BII)I

    .line 417
    iput v4, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 418
    iput v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    .line 436
    .end local v1    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    :goto_0
    return-void

    .line 419
    .end local v0    # "amountToCopy":I
    .end local v3    # "newEnd":I
    .end local v4    # "newStart":I
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v5, v5, Lcom/cerience/reader/pdf/FastFlateStream;

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getNextStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v5

    instance-of v5, v5, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v5, :cond_5

    .line 420
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v2, Lcom/cerience/reader/pdf/FastFlateStream;

    .line 421
    .local v2, "flateStr":Lcom/cerience/reader/pdf/FastFlateStream;
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->uncompressedFontSize:I

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    add-int/2addr v6, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 422
    .restart local v3    # "newEnd":I
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferSize:I

    sub-int v5, v3, v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 423
    .restart local v4    # "newStart":I
    const/4 v0, 0x0

    .line 424
    .restart local v0    # "amountToCopy":I
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-le v4, v5, :cond_4

    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-ge v4, v5, :cond_4

    .line 425
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    sub-int v0, v5, v4

    .line 426
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v6, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v6, v4, v6

    iget-object v7, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    invoke-static {v5, v6, v7, v8, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 428
    :cond_4
    add-int v5, v4, v0

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/FastFlateStream;->setRelPos(I)V

    .line 429
    iget-object v5, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    sub-int v6, v3, v4

    sub-int/2addr v6, v0

    invoke-virtual {v2, v5, v0, v6}, Lcom/cerience/reader/pdf/FastFlateStream;->bufferedRead([BII)I

    .line 430
    iput v4, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    .line 431
    iput v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    goto :goto_0

    .line 434
    .end local v0    # "amountToCopy":I
    .end local v2    # "flateStr":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v3    # "newEnd":I
    .end local v4    # "newStart":I
    :cond_5
    new-instance v5, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v5}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v5
.end method

.method getChar(I)C
    .locals 2
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 287
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt p1, v0, :cond_1

    .line 288
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 290
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v1, p1, v1

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    int-to-char v0, v0

    return v0
.end method

.method getS16BE(I)I
    .locals 4
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 298
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v1, :cond_0

    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt v1, v2, :cond_1

    .line 299
    :cond_0
    const/4 v1, 0x2

    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 301
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v2, p1, v2

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 302
    .local v0, "x":I
    shl-int/lit8 v1, v0, 0x8

    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v3, p1, v3

    add-int/lit8 v3, v3, 0x1

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    add-int v0, v1, v2

    .line 303
    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_2

    .line 304
    const/high16 v1, -0x10000

    or-int/2addr v0, v1

    .line 306
    :cond_2
    return v0
.end method

.method getS32BE(I)I
    .locals 5
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 327
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v2, :cond_0

    add-int/lit8 v2, p1, 0x3

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt v2, v3, :cond_1

    .line 328
    :cond_0
    const/4 v2, 0x4

    invoke-virtual {p0, p1, v2}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 330
    :cond_1
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v0, p1, v2

    .line 331
    .local v0, "newPos":I
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    aget-byte v2, v2, v0

    and-int/lit16 v1, v2, 0xff

    .line 332
    .local v1, "x":I
    shl-int/lit8 v2, v1, 0x8

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int/lit8 v4, v0, 0x1

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    add-int v1, v2, v3

    .line 333
    shl-int/lit8 v2, v1, 0x8

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int/lit8 v4, v0, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    add-int v1, v2, v3

    .line 334
    shl-int/lit8 v2, v1, 0x8

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int/lit8 v4, v0, 0x3

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    add-int v1, v2, v3

    .line 335
    return v1
.end method

.method getS8(I)I
    .locals 3
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 263
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v1, :cond_0

    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt p1, v1, :cond_1

    .line 264
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 266
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v2, p1, v2

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 267
    .local v0, "x":I
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_2

    .line 268
    or-int/lit16 v0, v0, -0x100

    .line 270
    :cond_2
    return v0
.end method

.method public getSize()I
    .locals 2

    .prologue
    .line 255
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int/2addr v0, v1

    return v0
.end method

.method getString(II)Ljava/lang/String;
    .locals 5
    .param p1, "pos"    # I
    .param p2, "strLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 378
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v3, :cond_0

    add-int v3, p1, p2

    iget v4, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-le v3, v4, :cond_1

    .line 379
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 381
    :cond_1
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v2, p1, v3

    .line 382
    .local v2, "newPos":I
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 383
    .local v0, "buf":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, p2, :cond_2

    .line 386
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 384
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int v4, v2, v1

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 383
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method getU16BE(I)I
    .locals 4
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 314
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v1, :cond_0

    add-int/lit8 v1, p1, 0x1

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt v1, v2, :cond_1

    .line 315
    :cond_0
    const/4 v1, 0x2

    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 317
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v2, p1, v2

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 318
    .local v0, "x":I
    shl-int/lit8 v1, v0, 0x8

    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v3, p1, v3

    add-int/lit8 v3, v3, 0x1

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    add-int v0, v1, v2

    .line 319
    return v0
.end method

.method getU32BE(I)I
    .locals 5
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 344
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v2, :cond_0

    add-int/lit8 v2, p1, 0x3

    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt v2, v3, :cond_1

    .line 345
    :cond_0
    const/4 v2, 0x4

    invoke-virtual {p0, p1, v2}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 347
    :cond_1
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v0, p1, v2

    .line 348
    .local v0, "newPos":I
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    aget-byte v2, v2, v0

    and-int/lit16 v1, v2, 0xff

    .line 349
    .local v1, "x":I
    shl-int/lit8 v2, v1, 0x8

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int/lit8 v4, v0, 0x1

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    add-int v1, v2, v3

    .line 350
    shl-int/lit8 v2, v1, 0x8

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int/lit8 v4, v0, 0x2

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    add-int v1, v2, v3

    .line 351
    shl-int/lit8 v2, v1, 0x8

    iget-object v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int/lit8 v4, v0, 0x3

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    add-int v1, v2, v3

    .line 352
    return v1
.end method

.method getU8(I)I
    .locals 2
    .param p1, "pos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 276
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-lt p1, v0, :cond_1

    .line 277
    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 279
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    iget v1, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v1, p1, v1

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method getUVarBE(II)I
    .locals 6
    .param p1, "pos"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 361
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    if-lt p1, v3, :cond_0

    add-int v3, p1, p2

    iget v4, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferEnd:I

    if-le v3, v4, :cond_1

    .line 362
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiBase;->fillBuffer(II)V

    .line 364
    :cond_1
    iget v3, p0, Lcom/cerience/reader/fofi/FoFiBase;->bufferStart:I

    sub-int v1, p1, v3

    .line 365
    .local v1, "newPos":I
    const/4 v2, 0x0

    .line 366
    .local v2, "x":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p2, :cond_2

    .line 369
    return v2

    .line 367
    :cond_2
    shl-int/lit8 v3, v2, 0x8

    iget-object v4, p0, Lcom/cerience/reader/fofi/FoFiBase;->buffer:[B

    add-int v5, v1, v0

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    add-int v2, v3, v4

    .line 366
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public init()Z
    .locals 1

    .prologue
    .line 76
    const/4 v0, 0x0

    return v0
.end method

.method public loadGlyphPath(I)V
    .locals 0
    .param p1, "glyphIndex"    # I

    .prologue
    .line 250
    return-void
.end method
