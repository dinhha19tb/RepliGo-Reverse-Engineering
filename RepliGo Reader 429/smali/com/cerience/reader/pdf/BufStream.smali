.class Lcom/cerience/reader/pdf/BufStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "BufStream.java"


# instance fields
.field buf:[B

.field bufEnd:I

.field bufPtr:I

.field length:I

.field start:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 2
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 39
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 40
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/BufStream;->start:I

    .line 41
    iget-object v0, p0, Lcom/cerience/reader/pdf/BufStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getLength()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/BufStream;->length:I

    .line 42
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->start:I

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->length:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufEnd:I

    .line 43
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    .line 74
    return-void
.end method

.method getChar()I
    .locals 3

    .prologue
    .line 86
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    .line 87
    const/4 v0, -0x1

    .line 89
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method getPos()I
    .locals 2

    .prologue
    .line 77
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->start:I

    sub-int/2addr v0, v1

    return v0
.end method

.method isBinary(Z)Z
    .locals 2
    .param p1, "last"    # Z

    .prologue
    .line 111
    iget-object v0, p0, Lcom/cerience/reader/pdf/BufStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 2

    .prologue
    .line 93
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    .line 94
    const/4 v0, -0x1

    .line 96
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method lookChar(I)I
    .locals 2
    .param p1, "idx"    # I

    .prologue
    .line 100
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->bufEnd:I

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_0

    .line 101
    const/4 v0, -0x1

    .line 103
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    add-int/2addr v1, p1

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method public reset()V
    .locals 7

    .prologue
    .line 46
    const/4 v5, 0x0

    iput v5, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    .line 47
    iget-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 49
    iget-object v4, p0, Lcom/cerience/reader/pdf/BufStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 50
    .local v4, "pdfStr":Lcom/cerience/reader/pdf/PDFStream;
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    .line 51
    instance-of v5, v4, Lcom/cerience/reader/pdf/FileStream;

    if-eqz v5, :cond_0

    move-object v2, v4

    .line 53
    check-cast v2, Lcom/cerience/reader/pdf/FileStream;

    .line 54
    .local v2, "fileStr":Lcom/cerience/reader/pdf/FileStream;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/FileStream;->readFully()[B

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    .line 67
    .end local v2    # "fileStr":Lcom/cerience/reader/pdf/FileStream;
    :goto_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 68
    iget-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    array-length v5, v5

    iput v5, p0, Lcom/cerience/reader/pdf/BufStream;->length:I

    .line 69
    iget v5, p0, Lcom/cerience/reader/pdf/BufStream;->start:I

    iget v6, p0, Lcom/cerience/reader/pdf/BufStream;->length:I

    add-int/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/pdf/BufStream;->bufEnd:I

    .line 70
    return-void

    .line 55
    :cond_0
    instance-of v5, v4, Lcom/cerience/reader/pdf/DecryptStream;

    if-eqz v5, :cond_1

    move-object v1, v4

    .line 57
    check-cast v1, Lcom/cerience/reader/pdf/DecryptStream;

    .line 58
    .local v1, "decryptStr":Lcom/cerience/reader/pdf/DecryptStream;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/DecryptStream;->readFully()[B

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    goto :goto_0

    .line 60
    .end local v1    # "decryptStr":Lcom/cerience/reader/pdf/DecryptStream;
    :cond_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/16 v5, 0x400

    invoke-direct {v3, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 62
    .local v3, "os":Ljava/io/ByteArrayOutputStream;
    :goto_1
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "ch":I
    const/4 v5, -0x1

    if-ne v0, v5, :cond_2

    .line 65
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/pdf/BufStream;->buf:[B

    goto :goto_0

    .line 63
    :cond_2
    int-to-byte v5, v0

    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1
.end method

.method setPos(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 82
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->start:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    .line 83
    return-void
.end method

.method skipChars(I)V
    .locals 1
    .param p1, "numChars"    # I

    .prologue
    .line 107
    iget v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/BufStream;->bufPtr:I

    .line 108
    return-void
.end method
