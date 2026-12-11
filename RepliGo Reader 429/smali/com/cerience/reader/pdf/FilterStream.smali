.class abstract Lcom/cerience/reader/pdf/FilterStream;
.super Lcom/cerience/reader/pdf/PDFStream;
.source "FilterStream.java"


# instance fields
.field protected str:Lcom/cerience/reader/pdf/PDFStream;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 0
    .param p1, "strA"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 27
    invoke-direct {p0}, Lcom/cerience/reader/pdf/PDFStream;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    .line 29
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 37
    return-void
.end method

.method getBaseStream()Lcom/cerience/reader/pdf/BaseStream;
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getBaseStream()Lcom/cerience/reader/pdf/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method public getDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method public getNextStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    return-object v0
.end method

.method getPos()I
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getPos()I

    move-result v0

    return v0
.end method

.method getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lcom/cerience/reader/pdf/FilterStream;->str:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->getUndecodedStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method setPos(II)V
    .locals 2
    .param p1, "pos"    # I
    .param p2, "dir"    # I

    .prologue
    .line 52
    new-instance v0, Lcom/cerience/reader/pdf/InternalException;

    const-string v1, "called setPos() on FilterStream"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/InternalException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
