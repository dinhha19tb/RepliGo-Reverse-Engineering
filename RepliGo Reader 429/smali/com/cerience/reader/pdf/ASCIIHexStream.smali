.class Lcom/cerience/reader/pdf/ASCIIHexStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "ASCIIHexStream.java"


# instance fields
.field private buf:I

.field private eof:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 1
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 31
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 32
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 33
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    .line 34
    return-void
.end method


# virtual methods
.method getChar()I
    .locals 2

    .prologue
    .line 50
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/ASCIIHexStream;->lookChar()I

    move-result v0

    .line 51
    .local v0, "c":I
    const/4 v1, -0x1

    iput v1, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 52
    return v0
.end method

.method getPSFilter(ILjava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "psLevel"    # I
    .param p2, "indent"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 120
    const/4 v2, 0x2

    if-ge p1, v2, :cond_1

    .line 126
    :cond_0
    :goto_0
    return-object v1

    .line 123
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ASCIIHexDecode filter\n"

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
    .line 133
    iget-object v0, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 10

    .prologue
    const/16 v9, 0x39

    const/16 v8, 0x30

    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, -0x1

    .line 61
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    if-eq v2, v5, :cond_0

    .line 62
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 111
    :goto_0
    return v2

    .line 64
    :cond_0
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    if-eqz v2, :cond_1

    .line 65
    iput v5, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 66
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_0

    .line 69
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 70
    .local v0, "c1":I
    invoke-static {v0}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 71
    const/16 v2, 0x3e

    if-ne v0, v2, :cond_2

    .line 72
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    .line 73
    iput v5, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 74
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_0

    .line 77
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v1

    .line 78
    .local v1, "c2":I
    invoke-static {v1}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 79
    const/16 v2, 0x3e

    if-ne v1, v2, :cond_3

    .line 80
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    .line 81
    const/16 v1, 0x30

    .line 83
    :cond_3
    if-lt v0, v8, :cond_4

    if-gt v0, v9, :cond_4

    .line 84
    add-int/lit8 v2, v0, -0x30

    shl-int/lit8 v2, v2, 0x4

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 97
    :goto_1
    if-lt v1, v8, :cond_8

    if-gt v1, v9, :cond_8

    .line 98
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    add-int/lit8 v3, v1, -0x30

    add-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 110
    :goto_2
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 111
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_0

    .line 85
    :cond_4
    const/16 v2, 0x41

    if-lt v0, v2, :cond_5

    const/16 v2, 0x46

    if-gt v0, v2, :cond_5

    .line 86
    add-int/lit8 v2, v0, -0x41

    add-int/lit8 v2, v2, 0xa

    shl-int/lit8 v2, v2, 0x4

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_1

    .line 87
    :cond_5
    const/16 v2, 0x61

    if-lt v0, v2, :cond_6

    const/16 v2, 0x66

    if-gt v0, v2, :cond_6

    .line 88
    add-int/lit8 v2, v0, -0x61

    add-int/lit8 v2, v2, 0xa

    shl-int/lit8 v2, v2, 0x4

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_1

    .line 89
    :cond_6
    if-ne v0, v5, :cond_7

    .line 90
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    .line 91
    iput v7, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_1

    .line 93
    :cond_7
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/ASCIIHexStream;->getPos()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Illegal character \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 94
    const-string v4, "\' in ASCIIHex stream"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 93
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 95
    iput v7, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_1

    .line 99
    :cond_8
    const/16 v2, 0x41

    if-lt v1, v2, :cond_9

    const/16 v2, 0x46

    if-gt v1, v2, :cond_9

    .line 100
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    add-int/lit8 v3, v1, -0x41

    add-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_2

    .line 101
    :cond_9
    const/16 v2, 0x61

    if-lt v1, v2, :cond_a

    const/16 v2, 0x66

    if-gt v1, v2, :cond_a

    .line 102
    iget v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    add-int/lit8 v3, v1, -0x61

    add-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    iput v2, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_2

    .line 103
    :cond_a
    if-ne v1, v5, :cond_b

    .line 104
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    .line 105
    iput v7, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    goto :goto_2

    .line 107
    :cond_b
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/ASCIIHexStream;->getPos()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Illegal character \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 108
    const-string v4, "\' in ASCIIHex stream"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 107
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 42
    const/4 v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->buf:I

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/ASCIIHexStream;->eof:Z

    .line 44
    return-void
.end method
