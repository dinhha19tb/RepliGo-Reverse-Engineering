.class public Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseIndirect"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect$WriteBody;
    }
.end annotation


# instance fields
.field gen:I

.field num:I


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 494
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 495
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    move-object v0, p1

    .line 496
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->num:I

    .line 497
    check-cast p1, Lcom/cerience/reader/pdf/PDFRef;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v0

    iput v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->gen:I

    .line 499
    :cond_0
    return-void
.end method


# virtual methods
.method getGen()I
    .locals 1

    .prologue
    .line 511
    iget v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->gen:I

    return v0
.end method

.method getNum()I
    .locals 1

    .prologue
    .line 507
    iget v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->num:I

    return v0
.end method

.method set(II)V
    .locals 0
    .param p1, "n"    # I
    .param p2, "g"    # I

    .prologue
    .line 502
    iput p1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->num:I

    .line 503
    iput p2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->gen:I

    .line 504
    return-void
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 4
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 516
    const-string v0, "%d %d R"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->num:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->gen:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 517
    return-void
.end method

.method public writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect$WriteBody;)V
    .locals 4
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .param p3, "bodyWriter"    # Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect$WriteBody;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 528
    const-string v0, "%d %d obj\n"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->num:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->gen:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 529
    invoke-interface {p3, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect$WriteBody;->writeBody(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 530
    const-string v0, "\nendobj\n"

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 531
    return-void
.end method

.method public writePdfDefine(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;Lcom/cerience/reader/cpdf/ParseObject;)V
    .locals 4
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .param p3, "parseObj"    # Lcom/cerience/reader/cpdf/ParseObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 520
    const-string v0, "%d %d obj\n"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->num:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseIndirect;->gen:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 521
    invoke-virtual {p3, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 522
    instance-of v0, p3, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;

    if-nez v0, :cond_0

    .line 523
    const/16 v0, 0xa

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->write(I)V

    .line 524
    :cond_0
    const-string v0, "endobj\n"

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 525
    return-void
.end method
