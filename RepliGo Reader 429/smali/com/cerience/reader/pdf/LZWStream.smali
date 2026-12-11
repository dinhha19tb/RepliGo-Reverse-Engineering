.class Lcom/cerience/reader/pdf/LZWStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "LZWStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;
    }
.end annotation


# instance fields
.field private early:I

.field private eof:Z

.field private first:Z

.field private inputBits:I

.field private inputBuf:I

.field private newChar:B

.field private nextBits:I

.field private nextCode:I

.field private pred:Lcom/cerience/reader/pdf/StreamPredictor;

.field private prevCode:I

.field private seqBuf:[B

.field private seqIndex:I

.field private seqLength:I

.field private table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;IIIII)V
    .locals 8
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "predictor"    # I
    .param p3, "columns"    # I
    .param p4, "colors"    # I
    .param p5, "bits"    # I
    .param p6, "earlyA"    # I

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 69
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 44
    new-instance v0, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    invoke-direct {v0, v6}, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;-><init>(Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    .line 57
    const/16 v0, 0x1001

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    .line 70
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    .line 71
    new-instance v0, Lcom/cerience/reader/pdf/StreamPredictor;

    move-object v1, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/StreamPredictor;-><init>(Lcom/cerience/reader/pdf/PDFStream;IIII)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    .line 72
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/StreamPredictor;->isOk()Z

    move-result v0

    if-nez v0, :cond_0

    .line 73
    iput-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    .line 78
    :cond_0
    :goto_0
    iput p6, p0, Lcom/cerience/reader/pdf/LZWStream;->early:I

    .line 79
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    .line 80
    iput v7, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    .line 81
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->clearTable()V

    .line 82
    return-void

    .line 76
    :cond_1
    iput-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    goto :goto_0
.end method

.method private clearTable()V
    .locals 1

    .prologue
    .line 219
    const/16 v0, 0x102

    iput v0, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    .line 220
    const/16 v0, 0x9

    iput v0, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    .line 221
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    iput v0, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    .line 222
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/LZWStream;->first:Z

    .line 223
    return-void
.end method

.method private getCode()I
    .locals 5

    .prologue
    const/4 v1, -0x1

    .line 232
    :goto_0
    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    iget v3, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    if-lt v2, v3, :cond_1

    .line 239
    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBuf:I

    iget v3, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    iget v4, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    sub-int/2addr v3, v4

    ushr-int/2addr v2, v3

    const/4 v3, 0x1

    iget v4, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    shl-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    and-int v1, v2, v3

    .line 240
    .local v1, "code":I
    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    iget v3, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    .line 241
    .end local v1    # "code":I
    :cond_0
    return v1

    .line 233
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/LZWStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-eq v0, v1, :cond_0

    .line 236
    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBuf:I

    shl-int/lit8 v2, v2, 0x8

    and-int/lit16 v3, v0, 0xff

    or-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBuf:I

    .line 237
    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    add-int/lit8 v2, v2, 0x8

    iput v2, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    goto :goto_0
.end method

.method private processNextCode()Z
    .locals 9

    .prologue
    const/16 v8, 0x100

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 155
    :goto_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->getCode()I

    move-result v0

    .line 156
    .local v0, "code":I
    const/4 v6, -0x1

    if-eq v0, v6, :cond_0

    const/16 v6, 0x101

    if-ne v0, v6, :cond_1

    .line 157
    :cond_0
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    .line 212
    :goto_1
    return v4

    .line 160
    :cond_1
    if-ne v0, v8, :cond_2

    .line 161
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->clearTable()V

    goto :goto_0

    .line 166
    :cond_2
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    const/16 v7, 0x1001

    if-lt v6, v7, :cond_3

    .line 167
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/LZWStream;->getPos()I

    move-result v6

    const-string v7, "Bad LZW stream - expected clear-table code"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 168
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->clearTable()V

    .line 172
    :cond_3
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    add-int/lit8 v3, v6, 0x1

    .line 173
    .local v3, "nextLength":I
    if-ge v0, v8, :cond_5

    .line 174
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    int-to-byte v7, v0

    aput-byte v7, v6, v4

    .line 175
    iput v5, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    .line 191
    :goto_2
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    aget-byte v6, v6, v4

    iput-byte v6, p0, Lcom/cerience/reader/pdf/LZWStream;->newChar:B

    .line 192
    iget-boolean v6, p0, Lcom/cerience/reader/pdf/LZWStream;->first:Z

    if-eqz v6, :cond_9

    .line 193
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/LZWStream;->first:Z

    .line 207
    :cond_4
    :goto_3
    iput v0, p0, Lcom/cerience/reader/pdf/LZWStream;->prevCode:I

    .line 210
    iput v4, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    move v4, v5

    .line 212
    goto :goto_1

    .line 176
    :cond_5
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    if-ge v0, v6, :cond_7

    .line 177
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    iget-object v6, v6, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->length:[I

    aget v6, v6, v0

    iput v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    .line 178
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    add-int/lit8 v1, v6, -0x1

    .local v1, "i":I
    move v2, v0

    .local v2, "j":I
    :goto_4
    if-gtz v1, :cond_6

    .line 182
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    int-to-byte v7, v2

    aput-byte v7, v6, v4

    goto :goto_2

    .line 179
    :cond_6
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    iget-object v7, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    iget-object v7, v7, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->tail:[B

    aget-byte v7, v7, v2

    aput-byte v7, v6, v1

    .line 180
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    iget-object v6, v6, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->head:[I

    aget v2, v6, v2

    .line 178
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 183
    .end local v1    # "i":I
    .end local v2    # "j":I
    :cond_7
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    if-ne v0, v6, :cond_8

    .line 184
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    iget-byte v8, p0, Lcom/cerience/reader/pdf/LZWStream;->newChar:B

    aput-byte v8, v6, v7

    .line 185
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    add-int/lit8 v6, v6, 0x1

    iput v6, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    goto :goto_2

    .line 187
    :cond_8
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/LZWStream;->getPos()I

    move-result v6

    const-string v7, "Bad LZW stream - unexpected code"

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 188
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    goto/16 :goto_1

    .line 195
    :cond_9
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    iget-object v6, v6, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->length:[I

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    aput v3, v6, v7

    .line 196
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    iget-object v6, v6, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->head:[I

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    iget v8, p0, Lcom/cerience/reader/pdf/LZWStream;->prevCode:I

    aput v8, v6, v7

    .line 197
    iget-object v6, p0, Lcom/cerience/reader/pdf/LZWStream;->table:Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;

    iget-object v6, v6, Lcom/cerience/reader/pdf/LZWStream$LZWDecodeTab;->tail:[B

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    iget-byte v8, p0, Lcom/cerience/reader/pdf/LZWStream;->newChar:B

    aput-byte v8, v6, v7

    .line 198
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    add-int/lit8 v6, v6, 0x1

    iput v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    .line 199
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->early:I

    add-int/2addr v6, v7

    const/16 v7, 0x200

    if-ne v6, v7, :cond_a

    .line 200
    const/16 v6, 0xa

    iput v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    goto/16 :goto_3

    .line 201
    :cond_a
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->early:I

    add-int/2addr v6, v7

    const/16 v7, 0x400

    if-ne v6, v7, :cond_b

    .line 202
    const/16 v6, 0xb

    iput v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    goto/16 :goto_3

    .line 203
    :cond_b
    iget v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextCode:I

    iget v7, p0, Lcom/cerience/reader/pdf/LZWStream;->early:I

    add-int/2addr v6, v7

    const/16 v7, 0x800

    if-ne v6, v7, :cond_4

    .line 204
    const/16 v6, 0xc

    iput v6, p0, Lcom/cerience/reader/pdf/LZWStream;->nextBits:I

    goto/16 :goto_3
.end method


# virtual methods
.method getChar()I
    .locals 3

    .prologue
    const/4 v0, -0x1

    .line 100
    iget-object v1, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v1, :cond_1

    .line 101
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/StreamPredictor;->getChar()I

    move-result v0

    .line 111
    :cond_0
    :goto_0
    return v0

    .line 103
    :cond_1
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    if-nez v1, :cond_0

    .line 106
    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    if-lt v1, v2, :cond_2

    .line 107
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->processNextCode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 250
    const/4 v2, 0x2

    if-lt p1, v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v2, :cond_1

    :cond_0
    move-object v0, v1

    .line 261
    :goto_0
    return-object v0

    .line 253
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/LZWStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-nez v0, :cond_2

    move-object v0, v1

    .line 254
    goto :goto_0

    .line 256
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "<< "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 257
    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->early:I

    if-nez v1, :cond_3

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "/EarlyChange 0 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 260
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, ">> /LZWDecode filter\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 261
    goto :goto_0
.end method

.method getRawChar()I
    .locals 3

    .prologue
    const/4 v0, -0x1

    .line 137
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    if-eqz v1, :cond_1

    .line 145
    :cond_0
    :goto_0
    return v0

    .line 140
    :cond_1
    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    if-lt v1, v2, :cond_2

    .line 141
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->processNextCode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 145
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 268
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 3

    .prologue
    const/4 v0, -0x1

    .line 118
    iget-object v1, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    if-eqz v1, :cond_1

    .line 119
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->pred:Lcom/cerience/reader/pdf/StreamPredictor;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/StreamPredictor;->lookChar()I

    move-result v0

    .line 129
    :cond_0
    :goto_0
    return v0

    .line 121
    :cond_1
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    if-nez v1, :cond_0

    .line 124
    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    iget v2, p0, Lcom/cerience/reader/pdf/LZWStream;->seqLength:I

    if-lt v1, v2, :cond_2

    .line 125
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->processNextCode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 129
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->seqBuf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/LZWStream;->seqIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method public reset()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 89
    iget-object v0, p0, Lcom/cerience/reader/pdf/LZWStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 90
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/LZWStream;->eof:Z

    .line 91
    iput v1, p0, Lcom/cerience/reader/pdf/LZWStream;->inputBits:I

    .line 92
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LZWStream;->clearTable()V

    .line 93
    return-void
.end method
