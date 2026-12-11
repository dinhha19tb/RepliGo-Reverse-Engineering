.class public Lcom/cerience/reader/pdf/PDFRef;
.super Ljava/lang/Object;
.source "PDFRef.java"


# instance fields
.field private gen:S

.field private num:I


# direct methods
.method constructor <init>(II)V
    .locals 1
    .param p1, "num"    # I
    .param p2, "gen"    # I

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    .line 28
    int-to-short v0, p2

    iput-short v0, p0, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    .line 29
    return-void
.end method


# virtual methods
.method equals(Lcom/cerience/reader/pdf/PDFRef;)Z
    .locals 2
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 49
    iget v0, p1, Lcom/cerience/reader/pdf/PDFRef;->num:I

    iget v1, p0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    if-ne v0, v1, :cond_0

    iget-short v0, p1, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    iget-short v1, p0, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 56
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 57
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    iget v0, v0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    iget v1, p0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    if-ne v0, v1, :cond_0

    check-cast p1, Lcom/cerience/reader/pdf/PDFRef;

    .end local p1    # "obj":Ljava/lang/Object;
    iget-short v0, p1, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    iget-short v1, p0, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    if-ne v0, v1, :cond_0

    .line 56
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getGen()S
    .locals 1

    .prologue
    .line 42
    iget-short v0, p0, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    return v0
.end method

.method public getNum()I
    .locals 1

    .prologue
    .line 35
    iget v0, p0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    return v0
.end method

.method setRef(IS)V
    .locals 0
    .param p1, "num"    # I
    .param p2, "gen"    # S

    .prologue
    .line 68
    iput p1, p0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    .line 69
    iput-short p2, p0, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    .line 70
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/cerience/reader/pdf/PDFRef;->num:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short v1, p0, Lcom/cerience/reader/pdf/PDFRef;->gen:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " R"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
