.class Lcom/cerience/reader/pdf/Lexer;
.super Ljava/lang/Object;
.source "Lexer.java"


# static fields
.field private static final bufSize:I = 0x100

.field private static final specialChars:[I


# instance fields
.field private baseStr:Lcom/cerience/reader/pdf/BaseStream;

.field private buf:[B

.field private bufDataRead:I

.field private bufIndex:I

.field private bufMaxIndex:I

.field private curStr:Lcom/cerience/reader/pdf/PDFStream;

.field private curStrPos:I

.field private curStrRead:I

.field private numStrs:I

.field private prevProgPercent:I

.field private sbuf:[C

.field private sbufIndex:I

.field private sbufSize:I

.field private strLength:[I

.field private strPtr:I

.field private strTotalRead:I

.field private strTotalSize:I

.field private streams:Lcom/cerience/reader/pdf/PDFArray;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x2

    .line 24
    const/16 v0, 0x100

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 25
    aput v3, v0, v1

    const/16 v1, 0x9

    aput v3, v0, v1

    const/16 v1, 0xa

    aput v3, v0, v1

    const/16 v1, 0xc

    aput v3, v0, v1

    const/16 v1, 0xd

    aput v3, v0, v1

    const/16 v1, 0x20

    .line 27
    aput v3, v0, v1

    const/16 v1, 0x25

    aput v2, v0, v1

    const/16 v1, 0x28

    aput v2, v0, v1

    const/16 v1, 0x29

    aput v2, v0, v1

    const/16 v1, 0x2f

    aput v2, v0, v1

    const/16 v1, 0x3c

    .line 28
    aput v2, v0, v1

    const/16 v1, 0x3e

    aput v2, v0, v1

    const/16 v1, 0x5b

    .line 30
    aput v2, v0, v1

    const/16 v1, 0x5d

    aput v2, v0, v1

    const/16 v1, 0x7b

    .line 32
    aput v2, v0, v1

    const/16 v1, 0x7d

    aput v2, v0, v1

    .line 24
    sput-object v0, Lcom/cerience/reader/pdf/Lexer;->specialChars:[I

    .line 57
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V
    .locals 10
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v5, -0x1

    const/16 v9, 0x100

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-direct {v3, p1}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    .line 82
    instance-of v3, p2, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v3, :cond_2

    .line 83
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3, p2}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 84
    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    check-cast p2, Lcom/cerience/reader/pdf/PDFStream;

    .end local p2    # "obj":Ljava/lang/Object;
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I

    move-result v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    .line 85
    iput v8, p0, Lcom/cerience/reader/pdf/Lexer;->numStrs:I

    .line 86
    new-array v3, v8, [I

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    .line 87
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    iget v4, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    aput v4, v3, v7

    .line 105
    :cond_0
    :goto_0
    iput v7, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    .line 106
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 107
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-lez v3, :cond_1

    .line 108
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    iget v4, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 109
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->baseStr:Lcom/cerience/reader/pdf/BaseStream;

    .line 110
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 111
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStrPos:I

    .line 113
    new-array v3, v9, [B

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    .line 115
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    const/4 v5, 0x0

    const/16 v6, 0x100

    invoke-virtual {v3, v4, v5, v6}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    :goto_1
    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-nez v3, :cond_1

    .line 120
    invoke-direct {p0, v8}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    .line 123
    :cond_1
    iput v9, p0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    .line 124
    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    new-array v3, v3, [C

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    .line 125
    iput v7, p0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    .line 126
    return-void

    .line 88
    .restart local p2    # "obj":Ljava/lang/Object;
    :cond_2
    instance-of v3, p2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_4

    move-object v1, p2

    .line 90
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    .line 91
    .local v1, "inputStreamArray":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Lexer;->numStrs:I

    .line 92
    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->numStrs:I

    new-array v3, v3, [I

    iput-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    .line 93
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->numStrs:I

    if-ge v0, v3, :cond_0

    .line 94
    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj2":Ljava/lang/Object;
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v3, :cond_3

    .line 95
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 96
    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    .end local v2    # "obj2":Ljava/lang/Object;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I

    move-result v4

    aput v4, v3, v0

    .line 97
    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    iget-object v4, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    aget v4, v4, v0

    add-int/2addr v3, v4

    iput v3, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    .line 93
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 99
    .restart local v2    # "obj2":Ljava/lang/Object;
    :cond_3
    const-string v3, "Bad content object"

    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_3

    .line 103
    .end local v0    # "i":I
    .end local v1    # "inputStreamArray":Lcom/cerience/reader/pdf/PDFArray;
    .end local v2    # "obj2":Ljava/lang/Object;
    :cond_4
    const-string v3, "Bad content object"

    invoke-static {v5, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 116
    .end local p2    # "obj":Ljava/lang/Object;
    :catch_0
    move-exception v3

    goto :goto_1
.end method

.method private getChar()I
    .locals 3

    .prologue
    .line 144
    iget v0, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-ge v0, v1, :cond_0

    .line 145
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 150
    :goto_0
    return v0

    .line 147
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v0

    if-lez v0, :cond_1

    .line 148
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0

    .line 150
    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method private getNextBuf(Z)I
    .locals 7
    .param p1, "bGetNextStream"    # Z

    .prologue
    const/16 v3, 0x100

    const/4 v2, -0x1

    const/4 v6, 0x0

    .line 173
    iput v6, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 174
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v1, :cond_3

    .line 176
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-ne v1, v3, :cond_1

    .line 177
    iput v3, p0, Lcom/cerience/reader/pdf/Lexer;->curStrRead:I

    .line 179
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    const/4 v4, 0x0

    const/16 v5, 0x100

    invoke-virtual {v1, v3, v4, v5}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-lez v1, :cond_0

    .line 184
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    add-int/lit16 v1, v1, 0x100

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    .line 185
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    .line 214
    :goto_0
    return v1

    .line 180
    :catch_0
    move-exception v0

    .line 181
    .local v0, "exc":Ljava/io/IOException;
    new-instance v1, Lcom/cerience/reader/pdf/PDFIOException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/PDFIOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 186
    .end local v0    # "exc":Ljava/io/IOException;
    :cond_0
    if-nez p1, :cond_2

    move v1, v2

    .line 187
    goto :goto_0

    .line 189
    :cond_1
    if-nez p1, :cond_2

    move v1, v2

    .line 190
    goto :goto_0

    .line 192
    :cond_2
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalRead:I

    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    iget v4, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    aget v3, v3, v4

    add-int/2addr v1, v3

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalRead:I

    .line 193
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 194
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 195
    iput v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    .line 196
    iput v6, p0, Lcom/cerience/reader/pdf/Lexer;->curStrRead:I

    .line 197
    :goto_1
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-gtz v1, :cond_3

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-lt v1, v3, :cond_4

    .line 214
    :cond_3
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    goto :goto_0

    .line 198
    :cond_4
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    .line 199
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->streams:Lcom/cerience/reader/pdf/PDFArray;

    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    invoke-virtual {v1, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/PDFStream;

    iput-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 200
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->baseStr:Lcom/cerience/reader/pdf/BaseStream;

    .line 201
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 202
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStrPos:I

    .line 204
    iput v6, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    .line 205
    iput v6, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 206
    iput v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    .line 208
    :try_start_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    const/4 v4, 0x0

    const/16 v5, 0x100

    invoke-virtual {v1, v3, v4, v5}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 209
    :catch_1
    move-exception v0

    .line 210
    .restart local v0    # "exc":Ljava/io/IOException;
    new-instance v1, Lcom/cerience/reader/pdf/PDFIOException;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/PDFIOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static isSpace(I)Z
    .locals 2
    .param p0, "c"    # I

    .prologue
    const/4 v0, 0x1

    .line 742
    if-ltz p0, :cond_0

    const/16 v1, 0xff

    if-gt p0, v1, :cond_0

    sget-object v1, Lcom/cerience/reader/pdf/Lexer;->specialChars:[I

    aget v1, v1, p0

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private lookChar()I
    .locals 2

    .prologue
    .line 158
    iget v0, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-ge v0, v1, :cond_0

    .line 159
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 164
    :goto_0
    return v0

    .line 161
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v0

    if-lez v0, :cond_1

    .line 162
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0

    .line 164
    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method


# virtual methods
.method close()V
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 135
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    .line 136
    return-void
.end method

.method getObj(Lcom/cerience/reader/pdf/PDFObject;)V
    .locals 25
    .param p1, "pdfObj"    # Lcom/cerience/reader/pdf/PDFObject;

    .prologue
    .line 221
    const/16 v17, 0x0

    .line 231
    .local v17, "obj":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 233
    .local v6, "bufIndexLocal":I
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_2

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_1

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_2

    .line 234
    :cond_1
    const/16 v21, 0xc

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 657
    .end local v17    # "obj":Ljava/lang/Object;
    :goto_1
    return-void

    .line 237
    .restart local v17    # "obj":Ljava/lang/Object;
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .local v7, "bufIndexLocal":I
    aget-byte v5, v21, v6

    .line 238
    .local v5, "b":B
    sparse-switch v5, :sswitch_data_0

    .line 256
    sparse-switch v5, :sswitch_data_1

    .line 623
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    const/16 v22, 0x0

    and-int/lit16 v0, v5, 0xff

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-char v0, v0

    move/from16 v23, v0

    aput-char v23, v21, v22

    .line 624
    const/16 v21, 0x1

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move v6, v7

    .line 625
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_3
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_36

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_4

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_36

    .line 640
    :cond_4
    :goto_2
    :sswitch_0
    new-instance v21, Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v22, v0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v24, v0

    invoke-direct/range {v21 .. v24}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v17

    .line 641
    .local v17, "obj":Ljava/lang/String;
    const-string v21, "true"

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    if-ne v0, v1, :cond_37

    .line 642
    const/16 v21, 0xb

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 643
    sget-object v21, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 656
    .end local v17    # "obj":Ljava/lang/String;
    :goto_3
    move-object/from16 v0, p0

    iput v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    goto :goto_1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    .local v17, "obj":Ljava/lang/Object;
    :sswitch_1
    move v6, v7

    .line 241
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :goto_4
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_5

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_0

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-nez v6, :cond_0

    .line 242
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    aget-byte v5, v21, v6

    .line 243
    const/16 v21, 0xd

    move/from16 v0, v21

    if-eq v5, v0, :cond_43

    const/16 v21, 0xa

    move/from16 v0, v21

    if-ne v5, v0, :cond_42

    move v6, v7

    .line 244
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_0

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_2
    move v6, v7

    .line 249
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_0

    .line 261
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_3
    const/4 v13, 0x0

    .line 262
    .local v13, "isNeg":Z
    const/4 v14, 0x0

    .line 263
    .local v14, "isReal":Z
    packed-switch v5, :pswitch_data_0

    .line 273
    add-int/lit8 v20, v5, -0x30

    .local v20, "xi":I
    move v6, v7

    .line 276
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :goto_5
    if-eqz v14, :cond_9

    .line 295
    :goto_6
    if-eqz v14, :cond_d

    .line 297
    const/4 v10, 0x0

    .line 298
    .local v10, "dec":I
    const/4 v11, 0x1

    .line 300
    .local v11, "decScale":I
    :cond_6
    :goto_7
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_c

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_7

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_c

    .line 301
    :cond_7
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 322
    :goto_8
    int-to-float v0, v10

    move/from16 v21, v0

    int-to-float v0, v11

    move/from16 v22, v0

    div-float v21, v21, v22

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v22, v0

    add-float v19, v21, v22

    .line 323
    .local v19, "xf":F
    if-eqz v13, :cond_8

    .line 324
    move/from16 v0, v19

    neg-float v0, v0

    move/from16 v19, v0

    .line 326
    :cond_8
    const/16 v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 327
    move/from16 v0, v19

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    goto/16 :goto_3

    .line 265
    .end local v6    # "bufIndexLocal":I
    .end local v10    # "dec":I
    .end local v11    # "decScale":I
    .end local v19    # "xf":F
    .end local v20    # "xi":I
    .restart local v7    # "bufIndexLocal":I
    :pswitch_0
    const/16 v20, 0x0

    .line 266
    .restart local v20    # "xi":I
    const/4 v13, 0x1

    move v6, v7

    .line 267
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_5

    .line 269
    .end local v6    # "bufIndexLocal":I
    .end local v20    # "xi":I
    .restart local v7    # "bufIndexLocal":I
    :pswitch_1
    const/16 v20, 0x0

    .line 270
    .restart local v20    # "xi":I
    const/4 v14, 0x1

    move v6, v7

    .line 271
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_5

    .line 277
    :cond_9
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_b

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_a

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_b

    .line 278
    :cond_a
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 279
    goto :goto_6

    .line 281
    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v5, v21, v6

    .line 282
    packed-switch v5, :pswitch_data_1

    :pswitch_2
    goto :goto_6

    .line 288
    :pswitch_3
    add-int/lit8 v6, v6, 0x1

    .line 289
    const/4 v14, 0x1

    .line 290
    goto/16 :goto_6

    .line 284
    :pswitch_4
    add-int/lit8 v6, v6, 0x1

    .line 285
    mul-int/lit8 v21, v20, 0xa

    add-int/lit8 v22, v5, -0x30

    add-int v20, v21, v22

    .line 286
    goto/16 :goto_5

    .line 304
    .restart local v10    # "dec":I
    .restart local v11    # "decScale":I
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v5, v21, v6

    .line 305
    packed-switch v5, :pswitch_data_2

    :pswitch_5
    goto :goto_8

    .line 315
    :pswitch_6
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    const-string v22, "Badly formatted number"

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 316
    add-int/lit8 v6, v6, 0x1

    .line 317
    goto/16 :goto_7

    .line 307
    :pswitch_7
    add-int/lit8 v6, v6, 0x1

    .line 308
    const v21, 0xf4240

    move/from16 v0, v21

    if-ge v11, v0, :cond_6

    .line 309
    mul-int/lit8 v21, v10, 0xa

    add-int/lit8 v22, v5, -0x30

    add-int v10, v21, v22

    .line 310
    mul-int/lit8 v11, v11, 0xa

    .line 312
    goto/16 :goto_7

    .line 329
    .end local v10    # "dec":I
    .end local v11    # "decScale":I
    :cond_d
    if-eqz v13, :cond_e

    .line 330
    move/from16 v0, v20

    neg-int v0, v0

    move/from16 v20, v0

    .line 332
    :cond_e
    const/16 v21, 0x1

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 333
    move/from16 v0, v20

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    .line 334
    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v21, v0

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    goto/16 :goto_3

    .line 340
    .end local v6    # "bufIndexLocal":I
    .end local v13    # "isNeg":Z
    .end local v14    # "isReal":Z
    .end local v20    # "xi":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_4
    const/16 v21, 0x0

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    .line 341
    const/16 v16, 0x1

    .local v16, "numParen":I
    move v6, v7

    .line 343
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_f
    :goto_9
    const/4 v9, -0x1

    .line 344
    .local v9, "c2":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_11

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_10

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_11

    .line 345
    :cond_10
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 346
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    const-string v22, "Unterminated string"

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 436
    :goto_a
    const/16 v21, 0x6

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 437
    new-instance v21, Lcom/cerience/reader/pdf/PDFString;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v22, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v23, v0

    invoke-direct/range {v21 .. v23}, Lcom/cerience/reader/pdf/PDFString;-><init>([CI)V

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 349
    :cond_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v8, v0, 0xff

    .line 350
    .local v8, "c":I
    sparse-switch v8, :sswitch_data_2

    .line 421
    move v9, v8

    move v6, v7

    .line 424
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_12
    :goto_b
    const/16 v21, -0x1

    move/from16 v0, v21

    if-eq v9, v0, :cond_f

    .line 426
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_13

    .line 428
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [C

    move-object/from16 v18, v0

    .line 429
    .local v18, "tempBuf":[C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v24, v0

    move-object/from16 v0, v21

    move/from16 v1, v22

    move-object/from16 v2, v18

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 430
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    .line 431
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    .line 433
    .end local v18    # "tempBuf":[C
    :cond_13
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v22, v0

    add-int/lit8 v23, v22, 0x1

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    int-to-char v0, v9

    move/from16 v23, v0

    aput-char v23, v21, v22

    goto/16 :goto_9

    .line 352
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_5
    add-int/lit8 v16, v16, 0x1

    .line 353
    move v9, v8

    move v6, v7

    .line 354
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_b

    .line 356
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_6
    add-int/lit8 v16, v16, -0x1

    if-nez v16, :cond_14

    move v6, v7

    .line 357
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_a

    .line 359
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_14
    move v9, v8

    move v6, v7

    .line 360
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_b

    .line 362
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_7
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v7, v0, :cond_15

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_41

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    if-eqz v6, :cond_16

    .line 363
    :goto_c
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 364
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    const-string v22, "Unterminated string"

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_b

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_15
    move v6, v7

    .line 367
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_16
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v8, v0, 0xff

    .line 368
    sparse-switch v8, :sswitch_data_3

    .line 416
    move v9, v8

    move v6, v7

    .line 419
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 370
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_8
    const/16 v9, 0xa

    move v6, v7

    .line 371
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 373
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_9
    const/16 v9, 0xd

    move v6, v7

    .line 374
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 376
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_a
    const/16 v9, 0x9

    move v6, v7

    .line 377
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 379
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_b
    const/16 v9, 0x8

    move v6, v7

    .line 380
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 382
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_c
    const/16 v9, 0xc

    move v6, v7

    .line 383
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 387
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_d
    move v9, v8

    move v6, v7

    .line 388
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 391
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_e
    add-int/lit8 v9, v8, -0x30

    .line 392
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v7, v0, :cond_40

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_3e

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    if-nez v6, :cond_12

    .line 393
    :goto_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v5, v21, v6

    .line 394
    const/16 v21, 0x30

    move/from16 v0, v21

    if-lt v5, v0, :cond_12

    const/16 v21, 0x37

    move/from16 v0, v21

    if-gt v5, v0, :cond_12

    .line 395
    add-int/lit8 v6, v6, 0x1

    .line 396
    shl-int/lit8 v21, v9, 0x3

    add-int/lit8 v22, v5, -0x30

    add-int v9, v21, v22

    .line 397
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_17

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_12

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-nez v6, :cond_12

    .line 398
    :cond_17
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v5, v21, v6

    .line 399
    const/16 v21, 0x30

    move/from16 v0, v21

    if-lt v5, v0, :cond_12

    const/16 v21, 0x37

    move/from16 v0, v21

    if-gt v5, v0, :cond_12

    .line 400
    add-int/lit8 v6, v6, 0x1

    .line 401
    shl-int/lit8 v21, v9, 0x3

    add-int/lit8 v22, v5, -0x30

    add-int v9, v21, v22

    .line 406
    goto/16 :goto_b

    .line 408
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_f
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v7, v0, :cond_3f

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_3e

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    if-nez v6, :cond_12

    .line 409
    :goto_e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v21, v21, v6

    const/16 v22, 0xa

    move/from16 v0, v21

    move/from16 v1, v22

    if-ne v0, v1, :cond_12

    .line 410
    add-int/lit8 v6, v6, 0x1

    .line 412
    goto/16 :goto_b

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_10
    move v6, v7

    .line 414
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .line 443
    .end local v6    # "bufIndexLocal":I
    .end local v8    # "c":I
    .end local v9    # "c2":I
    .end local v16    # "numParen":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_11
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    const/16 v22, 0x0

    and-int/lit16 v0, v5, 0xff

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-char v0, v0

    move/from16 v23, v0

    aput-char v23, v21, v22

    .line 444
    const/16 v21, 0x1

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move v6, v7

    .line 446
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :goto_f
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_19

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_18

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_19

    .line 503
    :cond_18
    :goto_10
    const/16 v21, 0x4

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 504
    new-instance v21, Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v22, v0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v24, v0

    invoke-direct/range {v21 .. v24}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 447
    :cond_19
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    aget-byte v5, v21, v6

    .line 448
    sparse-switch v5, :sswitch_data_4

    move v6, v7

    .line 492
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :goto_11
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_1a

    .line 494
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [C

    move-object/from16 v18, v0

    .line 495
    .restart local v18    # "tempBuf":[C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v24, v0

    move-object/from16 v0, v21

    move/from16 v1, v22

    move-object/from16 v2, v18

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 496
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    .line 497
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    .line 499
    .end local v18    # "tempBuf":[C
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v22, v0

    add-int/lit8 v23, v22, 0x1

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    and-int/lit16 v0, v5, 0xff

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-char v0, v0

    move/from16 v23, v0

    aput-char v23, v21, v22

    goto/16 :goto_f

    .line 451
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_12
    add-int/lit8 v6, v7, -0x1

    .line 452
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_10

    .line 454
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_13
    move v8, v5

    .line 455
    .restart local v8    # "c":I
    const/4 v12, 0x1

    .line 456
    .local v12, "isEsc":Z
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v7, v0, :cond_1b

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_3d

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    if-eqz v6, :cond_1c

    .line 457
    :goto_12
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 458
    goto/16 :goto_f

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_1b
    move v6, v7

    .line 460
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_1c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v9, v0, 0xff

    .line 461
    .restart local v9    # "c2":I
    const/16 v21, 0x30

    move/from16 v0, v21

    if-lt v9, v0, :cond_1e

    const/16 v21, 0x39

    move/from16 v0, v21

    if-gt v9, v0, :cond_1e

    .line 462
    add-int/lit8 v8, v9, -0x30

    .line 470
    :goto_13
    if-eqz v12, :cond_22

    .line 471
    add-int/lit8 v6, v6, 0x1

    .line 472
    shl-int/lit8 v8, v8, 0x4

    .line 473
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_21

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_1d

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_21

    .line 474
    :cond_1d
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 475
    goto/16 :goto_f

    .line 463
    :cond_1e
    const/16 v21, 0x41

    move/from16 v0, v21

    if-lt v9, v0, :cond_1f

    const/16 v21, 0x46

    move/from16 v0, v21

    if-gt v9, v0, :cond_1f

    .line 464
    add-int/lit8 v21, v9, -0x41

    add-int/lit8 v8, v21, 0xa

    .line 465
    goto :goto_13

    :cond_1f
    const/16 v21, 0x61

    move/from16 v0, v21

    if-lt v9, v0, :cond_20

    const/16 v21, 0x66

    move/from16 v0, v21

    if-gt v9, v0, :cond_20

    .line 466
    add-int/lit8 v21, v9, -0x61

    add-int/lit8 v8, v21, 0xa

    .line 467
    goto :goto_13

    .line 468
    :cond_20
    const/4 v12, 0x0

    goto :goto_13

    .line 477
    :cond_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v9, v0, 0xff

    .line 478
    const/16 v21, 0x30

    move/from16 v0, v21

    if-lt v9, v0, :cond_23

    const/16 v21, 0x39

    move/from16 v0, v21

    if-gt v9, v0, :cond_23

    .line 479
    add-int/lit8 v21, v9, -0x30

    add-int v8, v8, v21

    move v6, v7

    .line 488
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_22
    :goto_14
    int-to-byte v5, v8

    goto/16 :goto_11

    .line 480
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_23
    const/16 v21, 0x41

    move/from16 v0, v21

    if-lt v9, v0, :cond_24

    const/16 v21, 0x46

    move/from16 v0, v21

    if-gt v9, v0, :cond_24

    .line 481
    add-int/lit8 v21, v9, -0x41

    add-int/lit8 v21, v21, 0xa

    add-int v8, v8, v21

    move v6, v7

    .line 482
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_14

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_24
    const/16 v21, 0x61

    move/from16 v0, v21

    if-lt v9, v0, :cond_25

    const/16 v21, 0x66

    move/from16 v0, v21

    if-gt v9, v0, :cond_25

    .line 483
    add-int/lit8 v21, v9, -0x61

    add-int/lit8 v21, v21, 0xa

    add-int v8, v8, v21

    move v6, v7

    .line 484
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_14

    .line 485
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_25
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    const-string v22, "Illegal digit in hex char in name"

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto :goto_14

    .line 509
    .end local v6    # "bufIndexLocal":I
    .end local v8    # "c":I
    .end local v9    # "c2":I
    .end local v12    # "isEsc":Z
    .restart local v7    # "bufIndexLocal":I
    :sswitch_14
    const/16 v21, 0x5

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 510
    const-string v21, "["

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move v6, v7

    .line 511
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_3

    .line 513
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_15
    const/16 v21, 0x5

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 514
    const-string v21, "]"

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move v6, v7

    .line 515
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_3

    .line 519
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_16
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v7, v0, :cond_26

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_3c

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    if-eqz v6, :cond_27

    .line 520
    :goto_15
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 521
    goto/16 :goto_3

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_26
    move v6, v7

    .line 523
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_27
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v8, v0, 0xff

    .line 527
    .restart local v8    # "c":I
    const/16 v21, 0x3c

    move/from16 v0, v21

    if-ne v8, v0, :cond_28

    .line 528
    add-int/lit8 v6, v6, 0x1

    .line 530
    const/16 v21, 0x5

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 531
    const-string v21, "<<"

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 534
    :cond_28
    const/16 v21, 0x0

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    .line 535
    const/4 v15, 0x0

    .line 536
    .local v15, "numDigits":I
    const/4 v9, 0x0

    .line 538
    .restart local v9    # "c2":I
    :goto_16
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v6, v0, :cond_2c

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_29

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    if-eqz v6, :cond_2c

    .line 539
    :cond_29
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 575
    :goto_17
    const/16 v21, 0x1

    move/from16 v0, v21

    if-ne v15, v0, :cond_2b

    .line 577
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_2a

    .line 579
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [C

    move-object/from16 v18, v0

    .line 580
    .restart local v18    # "tempBuf":[C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v24, v0

    move-object/from16 v0, v21

    move/from16 v1, v22

    move-object/from16 v2, v18

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 581
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    .line 582
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    .line 584
    .end local v18    # "tempBuf":[C
    :cond_2a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v22, v0

    add-int/lit8 v23, v22, 0x1

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    shl-int/lit8 v23, v9, 0x4

    move/from16 v0, v23

    int-to-char v0, v0

    move/from16 v23, v0

    aput-char v23, v21, v22

    .line 586
    :cond_2b
    const/16 v21, 0x6

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 587
    new-instance v21, Lcom/cerience/reader/pdf/PDFString;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v22, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v23, v0

    invoke-direct/range {v21 .. v23}, Lcom/cerience/reader/pdf/PDFString;-><init>([CI)V

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 542
    :cond_2c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    add-int/lit8 v7, v6, 0x1

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v8, v0, 0xff

    .line 544
    const/16 v21, 0x3e

    move/from16 v0, v21

    if-ne v8, v0, :cond_2d

    move v6, v7

    .line 545
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_17

    .line 546
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_2d
    const/16 v21, -0x1

    move/from16 v0, v21

    if-ne v8, v0, :cond_2e

    .line 547
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    const-string v22, "Unterminated hex string"

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move v6, v7

    .line 548
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_17

    .line 549
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_2e
    sget-object v21, Lcom/cerience/reader/pdf/Lexer;->specialChars:[I

    aget v21, v21, v8

    const/16 v22, 0x1

    move/from16 v0, v21

    move/from16 v1, v22

    if-eq v0, v1, :cond_3b

    .line 550
    shl-int/lit8 v9, v9, 0x4

    .line 551
    const/16 v21, 0x30

    move/from16 v0, v21

    if-lt v8, v0, :cond_30

    const/16 v21, 0x39

    move/from16 v0, v21

    if-gt v8, v0, :cond_30

    .line 552
    add-int/lit8 v21, v8, -0x30

    add-int v9, v9, v21

    .line 560
    :goto_18
    add-int/lit8 v15, v15, 0x1

    const/16 v21, 0x2

    move/from16 v0, v21

    if-ne v15, v0, :cond_3b

    .line 562
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_2f

    .line 564
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    new-array v0, v0, [C

    move-object/from16 v18, v0

    .line 565
    .restart local v18    # "tempBuf":[C
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v24, v0

    move-object/from16 v0, v21

    move/from16 v1, v22

    move-object/from16 v2, v18

    move/from16 v3, v23

    move/from16 v4, v24

    invoke-static {v0, v1, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 566
    move-object/from16 v0, v18

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    .line 567
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v21, v0

    mul-int/lit8 v21, v21, 0x2

    move/from16 v0, v21

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    .line 569
    .end local v18    # "tempBuf":[C
    :cond_2f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v22, v0

    add-int/lit8 v23, v22, 0x1

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    int-to-char v0, v9

    move/from16 v23, v0

    aput-char v23, v21, v22

    .line 570
    const/4 v15, 0x0

    .line 571
    const/4 v9, 0x0

    move v6, v7

    .line 537
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_16

    .line 553
    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_30
    const/16 v21, 0x41

    move/from16 v0, v21

    if-lt v8, v0, :cond_31

    const/16 v21, 0x46

    move/from16 v0, v21

    if-gt v8, v0, :cond_31

    .line 554
    add-int/lit8 v21, v8, -0x41

    add-int/lit8 v21, v21, 0xa

    add-int v9, v9, v21

    .line 555
    goto/16 :goto_18

    :cond_31
    const/16 v21, 0x61

    move/from16 v0, v21

    if-lt v8, v0, :cond_32

    const/16 v21, 0x66

    move/from16 v0, v21

    if-gt v8, v0, :cond_32

    .line 556
    add-int/lit8 v21, v8, -0x61

    add-int/lit8 v21, v21, 0xa

    add-int v9, v9, v21

    .line 557
    goto/16 :goto_18

    .line 558
    :cond_32
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    new-instance v22, Ljava/lang/StringBuilder;

    const-string v23, "Illegal character \'"

    invoke-direct/range {v22 .. v23}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v0, v8

    move/from16 v23, v0

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v22

    const-string v23, "\' in hex string"

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_18

    .line 593
    .end local v8    # "c":I
    .end local v9    # "c2":I
    .end local v15    # "numDigits":I
    :sswitch_17
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    move/from16 v21, v0

    move/from16 v0, v21

    if-lt v7, v0, :cond_33

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v21

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    move-result v21

    if-lez v21, :cond_3a

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    if-eqz v6, :cond_34

    .line 594
    :goto_19
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 595
    goto/16 :goto_3

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_33
    move v6, v7

    .line 597
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    :cond_34
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v21, v21, v6

    move/from16 v0, v21

    and-int/lit16 v8, v0, 0xff

    .line 599
    .restart local v8    # "c":I
    const/16 v21, 0x3e

    move/from16 v0, v21

    if-ne v8, v0, :cond_35

    .line 600
    add-int/lit8 v6, v6, 0x1

    .line 602
    const/16 v21, 0x5

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 603
    const-string v21, ">>"

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 605
    :cond_35
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    const-string v22, "Illegal character \'>\'"

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 606
    const/16 v21, 0xd

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 607
    sget-object v21, Lcom/cerience/reader/pdf/ErrorObj;->error:Lcom/cerience/reader/pdf/ErrorObj;

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 615
    .end local v6    # "bufIndexLocal":I
    .end local v8    # "c":I
    .restart local v7    # "bufIndexLocal":I
    :sswitch_18
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Lexer;->getPos()I

    move-result v21

    new-instance v22, Ljava/lang/StringBuilder;

    const-string v23, "Illegal character \'"

    invoke-direct/range {v22 .. v23}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v22

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v22

    const-string v23, "\'"

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v21 .. v22}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 616
    const/16 v21, 0xd

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 617
    sget-object v21, Lcom/cerience/reader/pdf/ErrorObj;->error:Lcom/cerience/reader/pdf/ErrorObj;

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move v6, v7

    .line 618
    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_3

    .line 626
    :cond_36
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->buf:[B

    move-object/from16 v21, v0

    aget-byte v5, v21, v6

    .line 627
    sparse-switch v5, :sswitch_data_5

    .line 632
    add-int/lit8 v6, v6, 0x1

    .line 633
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbuf:[C

    move-object/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v22, v0

    add-int/lit8 v23, v22, 0x1

    move/from16 v0, v23

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    and-int/lit16 v0, v5, 0xff

    move/from16 v23, v0

    move/from16 v0, v23

    int-to-char v0, v0

    move/from16 v23, v0

    aput-char v23, v21, v22

    .line 634
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufIndex:I

    move/from16 v21, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Lexer;->sbufSize:I

    move/from16 v22, v0

    move/from16 v0, v21

    move/from16 v1, v22

    if-lt v0, v1, :cond_3

    goto/16 :goto_2

    .line 644
    .local v17, "obj":Ljava/lang/String;
    :cond_37
    const-string v21, "false"

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    if-ne v0, v1, :cond_38

    .line 645
    const/16 v21, 0xb

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 646
    sget-object v21, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 647
    :cond_38
    const-string v21, "null"

    move-object/from16 v0, v17

    move-object/from16 v1, v21

    if-ne v0, v1, :cond_39

    .line 648
    const/16 v21, 0xe

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 649
    const/16 v21, 0x0

    move-object/from16 v0, v21

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .line 651
    :cond_39
    const/16 v21, 0x5

    move/from16 v0, v21

    move-object/from16 v1, p1

    iput v0, v1, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 652
    move-object/from16 v0, v17

    move-object/from16 v1, p1

    iput-object v0, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    goto/16 :goto_3

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    .local v17, "obj":Ljava/lang/Object;
    :cond_3a
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_19

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    .restart local v8    # "c":I
    .restart local v9    # "c2":I
    .restart local v15    # "numDigits":I
    :cond_3b
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_16

    .end local v6    # "bufIndexLocal":I
    .end local v8    # "c":I
    .end local v9    # "c2":I
    .end local v15    # "numDigits":I
    .restart local v7    # "bufIndexLocal":I
    :cond_3c
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_15

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    .restart local v8    # "c":I
    .restart local v12    # "isEsc":Z
    :cond_3d
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_12

    .end local v6    # "bufIndexLocal":I
    .end local v12    # "isEsc":Z
    .restart local v7    # "bufIndexLocal":I
    .restart local v9    # "c2":I
    .restart local v16    # "numParen":I
    :cond_3e
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_b

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_3f
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_e

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_40
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_d

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_41
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_c

    .end local v6    # "bufIndexLocal":I
    .end local v8    # "c":I
    .end local v9    # "c2":I
    .end local v16    # "numParen":I
    .restart local v7    # "bufIndexLocal":I
    :cond_42
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_4

    .end local v6    # "bufIndexLocal":I
    .restart local v7    # "bufIndexLocal":I
    :cond_43
    move v6, v7

    .end local v7    # "bufIndexLocal":I
    .restart local v6    # "bufIndexLocal":I
    goto/16 :goto_0

    .line 238
    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x9 -> :sswitch_2
        0xa -> :sswitch_2
        0xc -> :sswitch_2
        0xd -> :sswitch_2
        0x20 -> :sswitch_2
        0x25 -> :sswitch_1
    .end sparse-switch

    .line 256
    :sswitch_data_1
    .sparse-switch
        0x28 -> :sswitch_4
        0x29 -> :sswitch_18
        0x2d -> :sswitch_3
        0x2e -> :sswitch_3
        0x2f -> :sswitch_11
        0x30 -> :sswitch_3
        0x31 -> :sswitch_3
        0x32 -> :sswitch_3
        0x33 -> :sswitch_3
        0x34 -> :sswitch_3
        0x35 -> :sswitch_3
        0x36 -> :sswitch_3
        0x37 -> :sswitch_3
        0x38 -> :sswitch_3
        0x39 -> :sswitch_3
        0x3c -> :sswitch_16
        0x3e -> :sswitch_17
        0x5b -> :sswitch_14
        0x5d -> :sswitch_15
        0x7b -> :sswitch_18
        0x7d -> :sswitch_18
    .end sparse-switch

    .line 263
    :pswitch_data_0
    .packed-switch 0x2d
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 282
    :pswitch_data_1
    .packed-switch 0x2e
        :pswitch_3
        :pswitch_2
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch

    .line 305
    :pswitch_data_2
    .packed-switch 0x2d
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch

    .line 350
    :sswitch_data_2
    .sparse-switch
        0x28 -> :sswitch_5
        0x29 -> :sswitch_6
        0x5c -> :sswitch_7
    .end sparse-switch

    .line 368
    :sswitch_data_3
    .sparse-switch
        0xa -> :sswitch_10
        0xd -> :sswitch_f
        0x28 -> :sswitch_d
        0x29 -> :sswitch_d
        0x30 -> :sswitch_e
        0x31 -> :sswitch_e
        0x32 -> :sswitch_e
        0x33 -> :sswitch_e
        0x34 -> :sswitch_e
        0x35 -> :sswitch_e
        0x36 -> :sswitch_e
        0x37 -> :sswitch_e
        0x5c -> :sswitch_d
        0x62 -> :sswitch_b
        0x66 -> :sswitch_c
        0x6e -> :sswitch_8
        0x72 -> :sswitch_9
        0x74 -> :sswitch_a
    .end sparse-switch

    .line 448
    :sswitch_data_4
    .sparse-switch
        0x0 -> :sswitch_12
        0x9 -> :sswitch_12
        0xa -> :sswitch_12
        0xc -> :sswitch_12
        0xd -> :sswitch_12
        0x20 -> :sswitch_12
        0x23 -> :sswitch_13
        0x25 -> :sswitch_12
        0x28 -> :sswitch_12
        0x29 -> :sswitch_12
        0x2f -> :sswitch_12
        0x3c -> :sswitch_12
        0x3e -> :sswitch_12
        0x5b -> :sswitch_12
        0x5d -> :sswitch_12
        0x7b -> :sswitch_12
        0x7d -> :sswitch_12
    .end sparse-switch

    .line 627
    :sswitch_data_5
    .sparse-switch
        0x0 -> :sswitch_0
        0x9 -> :sswitch_0
        0xa -> :sswitch_0
        0xc -> :sswitch_0
        0xd -> :sswitch_0
        0x20 -> :sswitch_0
        0x25 -> :sswitch_0
        0x28 -> :sswitch_0
        0x29 -> :sswitch_0
        0x2f -> :sswitch_0
        0x3c -> :sswitch_0
        0x3e -> :sswitch_0
        0x5b -> :sswitch_0
        0x5d -> :sswitch_0
        0x7b -> :sswitch_0
        0x7d -> :sswitch_0
    .end sparse-switch
.end method

.method getPos()I
    .locals 3

    .prologue
    .line 700
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/cerience/reader/pdf/Lexer;->curStrPos:I

    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    iget v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method getProgress()I
    .locals 11

    .prologue
    const/16 v4, 0x64

    .line 748
    iget v7, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    iget v8, p0, Lcom/cerience/reader/pdf/Lexer;->numStrs:I

    if-ge v7, v8, :cond_2

    .line 749
    const/16 v0, 0x64

    .line 750
    .local v0, "basePercent":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v7, v7, Lcom/cerience/reader/pdf/FastFlateStream;

    if-eqz v7, :cond_3

    .line 752
    iget-object v2, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    check-cast v2, Lcom/cerience/reader/pdf/FastFlateStream;

    .line 753
    .local v2, "fastStr":Lcom/cerience/reader/pdf/FastFlateStream;
    iget-object v7, v2, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->getTotalIn()I

    move-result v5

    .line 754
    .local v5, "totalIn":I
    iget-object v7, v2, Lcom/cerience/reader/pdf/FastFlateStream;->inflater:Ljava/util/zip/Inflater;

    invoke-virtual {v7}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v7

    add-int v6, v5, v7

    .line 755
    .local v6, "totalSize":I
    if-lez v6, :cond_0

    .line 756
    mul-int/lit8 v7, v5, 0x64

    div-int/2addr v7, v6

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 764
    .end local v2    # "fastStr":Lcom/cerience/reader/pdf/FastFlateStream;
    .end local v5    # "totalIn":I
    .end local v6    # "totalSize":I
    :cond_0
    :goto_0
    const/16 v4, 0x64

    .line 765
    .local v4, "percent":I
    iget v7, p0, Lcom/cerience/reader/pdf/Lexer;->curStrRead:I

    iget v8, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    add-int/2addr v7, v8

    if-lez v7, :cond_1

    iget v7, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    if-lez v7, :cond_1

    .line 766
    iget v7, p0, Lcom/cerience/reader/pdf/Lexer;->curStrRead:I

    iget v8, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/2addr v7, v8

    mul-int/2addr v7, v0

    iget v8, p0, Lcom/cerience/reader/pdf/Lexer;->curStrRead:I

    iget v9, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    add-int/2addr v8, v9

    div-int v1, v7, v8

    .line 770
    .local v1, "curStrPercent":I
    iget v7, p0, Lcom/cerience/reader/pdf/Lexer;->prevProgPercent:I

    iget v8, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalRead:I

    mul-int/lit8 v8, v8, 0x64

    iget-object v9, p0, Lcom/cerience/reader/pdf/Lexer;->strLength:[I

    iget v10, p0, Lcom/cerience/reader/pdf/Lexer;->strPtr:I

    aget v9, v9, v10

    mul-int/2addr v9, v1

    add-int/2addr v8, v9

    iget v9, p0, Lcom/cerience/reader/pdf/Lexer;->strTotalSize:I

    div-int/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 772
    .end local v1    # "curStrPercent":I
    :cond_1
    iput v4, p0, Lcom/cerience/reader/pdf/Lexer;->prevProgPercent:I

    .line 776
    .end local v0    # "basePercent":I
    .end local v4    # "percent":I
    :cond_2
    return v4

    .line 759
    .restart local v0    # "basePercent":I
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/pdf/Lexer;->baseStr:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/BaseStream;->getLength()I

    move-result v3

    .line 760
    .local v3, "length":I
    if-lez v3, :cond_0

    .line 761
    iget-object v7, p0, Lcom/cerience/reader/pdf/Lexer;->baseStr:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/BaseStream;->getPos()I

    move-result v7

    iget-object v8, p0, Lcom/cerience/reader/pdf/Lexer;->baseStr:Lcom/cerience/reader/pdf/BaseStream;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/BaseStream;->getStart()I

    move-result v8

    sub-int/2addr v7, v8

    mul-int/lit8 v7, v7, 0x64

    div-int/2addr v7, v3

    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_0
.end method

.method getRawChar()I
    .locals 1

    .prologue
    .line 728
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Lexer;->getChar()I

    move-result v0

    return v0
.end method

.method getStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 692
    iget-object v0, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    return-object v0
.end method

.method lookRawChar()I
    .locals 1

    .prologue
    .line 735
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Lexer;->lookChar()I

    move-result v0

    return v0
.end method

.method setPos(I)V
    .locals 4
    .param p1, "pos"    # I

    .prologue
    .line 709
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v1, :cond_0

    .line 710
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStrPos:I

    sub-int v1, p1, v1

    iget v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    iget v3, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/2addr v2, v3

    sub-int v0, v1, v2

    .line 711
    .local v0, "bytesToSkip":I
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/2addr v1, v0

    iget v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    if-gt v1, v2, :cond_1

    .line 712
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 722
    .end local v0    # "bytesToSkip":I
    :cond_0
    :goto_0
    return-void

    .line 715
    .restart local v0    # "bytesToSkip":I
    :cond_1
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    iget v2, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    sub-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 716
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufMaxIndex:I

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufIndex:I

    .line 717
    iget-object v1, p0, Lcom/cerience/reader/pdf/Lexer;->curStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/pdf/PDFStream;->setPos(I)V

    .line 718
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/cerience/reader/pdf/Lexer;->getNextBuf(Z)I

    .line 719
    iget v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/cerience/reader/pdf/Lexer;->bufDataRead:I

    goto :goto_0
.end method

.method skipChar()V
    .locals 0

    .prologue
    .line 685
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Lexer;->getChar()I

    .line 686
    return-void
.end method

.method skipToNextLine()V
    .locals 3

    .prologue
    const/16 v2, 0xa

    .line 668
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Lexer;->getChar()I

    move-result v0

    .line 669
    .local v0, "c":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    if-ne v0, v2, :cond_2

    .line 676
    :cond_1
    :goto_0
    return-void

    .line 672
    :cond_2
    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    .line 673
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Lexer;->lookChar()I

    move-result v0

    if-ne v0, v2, :cond_1

    .line 674
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Lexer;->getChar()I

    goto :goto_0
.end method
