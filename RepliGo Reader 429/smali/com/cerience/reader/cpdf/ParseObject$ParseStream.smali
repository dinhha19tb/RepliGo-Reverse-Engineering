.class public Lcom/cerience/reader/cpdf/ParseObject$ParseStream;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseStream"
.end annotation


# instance fields
.field readLen:J

.field streamData:[B

.field streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 427
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 424
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->readLen:J

    .line 428
    if-nez p1, :cond_1

    .line 429
    new-instance v3, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .line 446
    :cond_0
    :goto_0
    return-void

    .line 430
    :cond_1
    instance-of v3, p1, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v3, :cond_0

    move-object v2, p1

    .line 431
    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    .line 432
    .local v2, "s":Lcom/cerience/reader/pdf/PDFStream;
    new-instance v3, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;-><init>(Ljava/lang/Object;)V

    iput-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    .line 433
    const/4 v0, 0x0

    .line 434
    .local v0, "len":I
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    const-string v4, "/Length"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 435
    .local v1, "lenObj":Ljava/lang/Object;
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_2

    .line 436
    check-cast v1, Ljava/lang/Integer;

    .end local v1    # "lenObj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 437
    :cond_2
    if-lez v0, :cond_0

    .line 438
    new-array v3, v0, [B

    iput-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    .line 440
    :try_start_0
    iget-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v0}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 441
    :catch_0
    move-exception v3

    goto :goto_0
.end method


# virtual methods
.method getData()[B
    .locals 1

    .prologue
    .line 453
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    return-object v0
.end method

.method getDictionary()Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
    .locals 1

    .prologue
    .line 449
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    return-object v0
.end method

.method setData([B)V
    .locals 0
    .param p1, "data"    # [B

    .prologue
    .line 457
    iput-object p1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    .line 458
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 461
    const/4 v0, 0x0

    .line 462
    .local v0, "result":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    array-length v1, v1

    if-lez v1, :cond_0

    .line 464
    :try_start_0
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 467
    :cond_0
    :goto_0
    return-object v0

    .line 465
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 5
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 472
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/EncryptionContext;->isEncrypting()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 473
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    invoke-virtual {p2, v0}, Lcom/cerience/reader/cpdf/EncryptionContext;->encryptData([B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    .line 475
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    const-string v1, "/Length"

    new-instance v2, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;

    iget-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    array-length v3, v3

    int-to-long v3, v3

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/cpdf/ParseObject$ParseInteger;-><init>(J)V

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 477
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamMap:Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 478
    const-string v0, "\nstream\n"

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 479
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseStream;->streamData:[B

    array-length v2, v2

    invoke-interface {p1, v0, v1, v2}, Ljava/io/DataOutput;->write([BII)V

    .line 480
    const-string v0, "\nendstream\n"

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 481
    return-void
.end method
