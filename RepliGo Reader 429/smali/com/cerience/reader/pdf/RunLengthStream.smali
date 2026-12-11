.class Lcom/cerience/reader/pdf/RunLengthStream;
.super Lcom/cerience/reader/pdf/FilterStream;
.source "RunLengthStream.java"


# static fields
.field private static final bufSize:I = 0x100


# instance fields
.field private buf:[B

.field private bufEnd:I

.field private bufPtr:I

.field private eof:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 2
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v1, 0x0

    .line 34
    invoke-direct {p0, p1}, Lcom/cerience/reader/pdf/FilterStream;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 23
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->buf:[B

    .line 35
    iput v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufEnd:I

    iput v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    .line 36
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->eof:Z

    .line 37
    return-void
.end method

.method private fillBuf()Z
    .locals 7

    .prologue
    const/16 v6, 0x80

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 76
    iget-boolean v5, p0, Lcom/cerience/reader/pdf/RunLengthStream;->eof:Z

    if-eqz v5, :cond_0

    .line 98
    :goto_0
    return v3

    .line 79
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/RunLengthStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 80
    .local v0, "c":I
    if-eq v0, v6, :cond_1

    const/4 v5, -0x1

    if-ne v0, v5, :cond_2

    .line 81
    :cond_1
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/RunLengthStream;->eof:Z

    goto :goto_0

    .line 84
    :cond_2
    if-ge v0, v6, :cond_5

    .line 85
    add-int/lit8 v2, v0, 0x1

    .line 86
    .local v2, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v2, :cond_4

    .line 96
    :cond_3
    iput v3, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    .line 97
    iput v2, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufEnd:I

    move v3, v4

    .line 98
    goto :goto_0

    .line 87
    :cond_4
    iget-object v5, p0, Lcom/cerience/reader/pdf/RunLengthStream;->buf:[B

    iget-object v6, p0, Lcom/cerience/reader/pdf/RunLengthStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v6

    int-to-byte v6, v6

    aput-byte v6, v5, v1

    .line 86
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 90
    .end local v1    # "i":I
    .end local v2    # "n":I
    :cond_5
    rsub-int v2, v0, 0x101

    .line 91
    .restart local v2    # "n":I
    iget-object v5, p0, Lcom/cerience/reader/pdf/RunLengthStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .line 92
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, v2, :cond_3

    .line 93
    iget-object v5, p0, Lcom/cerience/reader/pdf/RunLengthStream;->buf:[B

    int-to-byte v6, v0

    aput-byte v6, v5, v1

    .line 92
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method


# virtual methods
.method getChar()I
    .locals 3

    .prologue
    .line 53
    iget v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/cerience/reader/pdf/RunLengthStream;->fillBuf()Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    const/4 v0, -0x1

    .line 56
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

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

    .line 107
    const/4 v2, 0x2

    if-ge p1, v2, :cond_1

    .line 113
    :cond_0
    :goto_0
    return-object v1

    .line 110
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/RunLengthStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2, p1, p2}, Lcom/cerience/reader/pdf/PDFStream;->getPSFilter(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 113
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/RunLengthDecode filter\n"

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
    .line 120
    iget-object v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFStream;->isBinary(Z)Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 2

    .prologue
    .line 63
    iget v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    iget v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufEnd:I

    if-lt v0, v1, :cond_0

    invoke-direct {p0}, Lcom/cerience/reader/pdf/RunLengthStream;->fillBuf()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    const/4 v0, -0x1

    .line 66
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->buf:[B

    iget v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_0
.end method

.method public reset()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 44
    iget-object v0, p0, Lcom/cerience/reader/pdf/RunLengthStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 45
    iput v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufEnd:I

    iput v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->bufPtr:I

    .line 46
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/RunLengthStream;->eof:Z

    .line 47
    return-void
.end method
