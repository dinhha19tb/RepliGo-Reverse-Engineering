.class public Lcom/cerience/reader/pdf/WrapFastFlateStream;
.super Lcom/cerience/reader/pdf/PDFStream;
.source "WrapFastFlateStream.java"


# instance fields
.field bais:Ljava/io/ByteArrayInputStream;

.field dict:Lcom/cerience/reader/pdf/PDFDict;

.field s:Lcom/cerience/reader/pdf/FastFlateStream;

.field streamData:[B


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/FastFlateStream;)V
    .locals 4
    .param p1, "str"    # Lcom/cerience/reader/pdf/FastFlateStream;

    .prologue
    .line 29
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PDFStream;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    .line 31
    new-instance v1, Lcom/cerience/reader/pdf/PDFDict;

    iget-object v2, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/FastFlateStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->dict:Lcom/cerience/reader/pdf/PDFDict;

    .line 32
    iget-object v1, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/FastFlateStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFDict;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 34
    return-void

    .line 32
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 33
    .local v0, "key":Ljava/lang/Object;
    iget-object v2, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->dict:Lcom/cerience/reader/pdf/PDFDict;

    iget-object v3, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/FastFlateStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFDict;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method private inflate()V
    .locals 8

    .prologue
    .line 38
    const/4 v2, 0x0

    .line 39
    .local v2, "len":I
    const/16 v3, 0x40

    :try_start_0
    new-array v1, v3, [B

    .line 40
    .local v1, "buf":[B
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 41
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    iget-object v3, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/FastFlateStream;->reset()V

    .line 42
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    const/4 v4, 0x0

    array-length v5, v1

    invoke-virtual {v3, v1, v4, v5}, Lcom/cerience/reader/pdf/FastFlateStream;->read([BII)I

    move-result v2

    if-gtz v2, :cond_0

    .line 44
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 45
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 46
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    new-array v3, v3, [B

    iput-object v3, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    .line 47
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    const/4 v6, 0x0

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    invoke-static {v3, v4, v5, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    new-instance v3, Ljava/io/ByteArrayInputStream;

    iget-object v4, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iput-object v3, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->bais:Ljava/io/ByteArrayInputStream;

    .line 49
    iget-object v3, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->dict:Lcom/cerience/reader/pdf/PDFDict;

    const-string v4, "/Length"

    iget-object v5, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    array-length v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buf":[B
    :goto_1
    return-void

    .line 43
    .restart local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .restart local v1    # "buf":[B
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 50
    .end local v0    # "baos":Ljava/io/ByteArrayOutputStream;
    .end local v1    # "buf":[B
    :catch_0
    move-exception v3

    goto :goto_1
.end method


# virtual methods
.method getBaseStream()Lcom/cerience/reader/pdf/BaseStream;
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method getChar()I
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->getChar()I

    move-result v0

    return v0
.end method

.method public getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    if-nez v0, :cond_0

    .line 77
    invoke-direct {p0}, Lcom/cerience/reader/pdf/WrapFastFlateStream;->inflate()V

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->dict:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    if-nez v0, :cond_0

    .line 57
    invoke-direct {p0}, Lcom/cerience/reader/pdf/WrapFastFlateStream;->inflate()V

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    if-nez v0, :cond_1

    .line 59
    const/4 v0, 0x0

    .line 61
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    array-length v0, v0

    goto :goto_0
.end method

.method getPos()I
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->getPos()I

    move-result v0

    return v0
.end method

.method getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 91
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method isBinary(Z)Z
    .locals 1
    .param p1, "last"    # Z

    .prologue
    .line 94
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->isBinary()Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 1

    .prologue
    .line 97
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->lookChar()I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 1
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 66
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    if-nez v0, :cond_0

    .line 67
    invoke-direct {p0}, Lcom/cerience/reader/pdf/WrapFastFlateStream;->inflate()V

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->streamData:[B

    if-nez v0, :cond_1

    .line 69
    const/4 v0, 0x0

    .line 71
    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->bais:Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayInputStream;->read([BII)I

    move-result v0

    goto :goto_0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/FastFlateStream;->reset()V

    return-void
.end method

.method setPos(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 103
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapFastFlateStream;->s:Lcom/cerience/reader/pdf/FastFlateStream;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/pdf/FastFlateStream;->setPos(II)V

    return-void
.end method
