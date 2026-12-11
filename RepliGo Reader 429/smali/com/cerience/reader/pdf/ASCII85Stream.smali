.class Lcom/cerience/reader/pdf/ASCII85Stream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "ASCII85Stream.java"


# instance fields
.field private eof:Z

.field private inBuf:[I

.field private outBuf:[I

.field private outBufLen:I

.field private outBufPtr:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 2
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v1, 0x0

    .line 34
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 22
    const/4 v0, 0x5

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    .line 23
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    .line 35
    iput v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    .line 36
    iput v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufLen:I

    .line 37
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->eof:Z

    .line 38
    return-void
.end method


# virtual methods
.method getChar()I
    .locals 2

    .prologue
    .line 55
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/ASCII85Stream;->lookChar()I

    move-result v0

    .line 56
    .local v0, "c":I
    iget v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    .line 57
    return v0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 117
    const/4 v2, 0x2

    if-ge p1, v2, :cond_1

    .line 123
    :cond_0
    :goto_0
    return-object v1

    .line 120
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ASCII85Decode filter\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 130
    iget-object v0, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 10

    .prologue
    const/16 v6, 0x7e

    const/4 v9, 0x1

    const/4 v5, 0x5

    const/4 v2, -0x1

    const/4 v8, 0x0

    .line 67
    iget v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    iget v4, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufLen:I

    if-lt v3, v4, :cond_4

    .line 68
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->eof:Z

    if-eqz v3, :cond_0

    .line 108
    :goto_0
    return v2

    .line 71
    :cond_0
    iput v8, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    .line 73
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    iget-object v4, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    aput v4, v3, v8

    .line 74
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v8

    invoke-static {v3}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 75
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v8

    if-eq v3, v6, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v8

    if-ne v3, v2, :cond_3

    .line 76
    :cond_2
    iput-boolean v9, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->eof:Z

    .line 77
    iput v8, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufLen:I

    goto :goto_0

    .line 79
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v8

    const/16 v4, 0x7a

    if-ne v3, v4, :cond_5

    .line 80
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    iget-object v4, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    const/4 v5, 0x2

    iget-object v6, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    const/4 v7, 0x3

    aput v8, v6, v7

    aput v8, v4, v5

    aput v8, v3, v9

    aput v8, v2, v8

    .line 81
    const/4 v2, 0x4

    iput v2, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufLen:I

    .line 108
    :cond_4
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    iget v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    aget v2, v2, v3

    goto :goto_0

    .line 83
    :cond_5
    const/4 v0, 0x1

    .local v0, "k":I
    :goto_1
    if-lt v0, v5, :cond_9

    .line 91
    :cond_6
    add-int/lit8 v3, v0, -0x1

    iput v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufLen:I

    .line 92
    if-ge v0, v5, :cond_8

    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v0

    if-eq v3, v6, :cond_7

    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v0

    if-ne v3, v2, :cond_8

    .line 93
    :cond_7
    add-int/lit8 v0, v0, 0x1

    :goto_2
    if-lt v0, v5, :cond_a

    .line 96
    iput-boolean v9, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->eof:Z

    .line 98
    :cond_8
    const/4 v1, 0x0

    .line 99
    .local v1, "t":I
    const/4 v0, 0x0

    :goto_3
    if-lt v0, v5, :cond_b

    .line 102
    const/4 v0, 0x3

    :goto_4
    if-ltz v0, :cond_4

    .line 103
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBuf:[I

    and-int/lit16 v3, v1, 0xff

    aput v3, v2, v0

    .line 104
    ushr-int/lit8 v1, v1, 0x8

    .line 102
    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    .line 85
    .end local v1    # "t":I
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    iget-object v4, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v4

    aput v4, v3, v0

    .line 86
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v0

    invoke-static {v3}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v3

    if-nez v3, :cond_9

    .line 87
    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v0

    if-eq v3, v6, :cond_6

    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v0

    if-eq v3, v2, :cond_6

    .line 83
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 94
    :cond_a
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    const/16 v3, 0x21

    aput v3, v2, v0

    .line 93
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 100
    .restart local v1    # "t":I
    :cond_b
    mul-int/lit8 v2, v1, 0x55

    iget-object v3, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->inBuf:[I

    aget v3, v3, v0

    add-int/lit8 v3, v3, -0x21

    add-int v1, v2, v3

    .line 99
    add-int/lit8 v0, v0, 0x1

    goto :goto_3
.end method

.method public reset()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 45
    iget-object v0, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 46
    iput v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufPtr:I

    .line 47
    iput v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->outBufLen:I

    .line 48
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/ASCII85Stream;->eof:Z

    .line 49
    return-void
.end method
