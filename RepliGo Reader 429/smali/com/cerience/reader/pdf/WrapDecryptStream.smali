.class public Lcom/cerience/reader/pdf/WrapDecryptStream;
.super Lcom/cerience/reader/pdf/PDFStream;
.source "WrapDecryptStream.java"


# instance fields
.field s:Lcom/cerience/reader/pdf/DecryptStream;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/DecryptStream;)V
    .locals 1
    .param p1, "str"    # Lcom/cerience/reader/pdf/DecryptStream;

    .prologue
    .line 20
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PDFStream;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    .line 22
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->reset()V

    .line 23
    return-void
.end method


# virtual methods
.method getBaseStream()Lcom/cerience/reader/pdf/BaseStream;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method getChar()I
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->getChar()I

    move-result v0

    return v0
.end method

.method public getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getLength()I
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->getLength()I

    move-result v0

    return v0
.end method

.method getPos()I
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->getPos()I

    move-result v0

    return v0
.end method

.method getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 46
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method isBinary(Z)Z
    .locals 1
    .param p1, "last"    # Z

    .prologue
    .line 49
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->isBinary()Z

    move-result v0

    return v0
.end method

.method lookChar()I
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->lookChar()I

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
    .line 30
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/pdf/DecryptStream;->read([BII)I

    move-result v0

    return v0
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/DecryptStream;->reset()V

    return-void
.end method

.method setPos(II)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 58
    iget-object v0, p0, Lcom/cerience/reader/pdf/WrapDecryptStream;->s:Lcom/cerience/reader/pdf/DecryptStream;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/pdf/DecryptStream;->setPos(II)V

    return-void
.end method
