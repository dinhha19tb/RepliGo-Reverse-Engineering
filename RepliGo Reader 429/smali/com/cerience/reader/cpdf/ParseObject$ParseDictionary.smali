.class public Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;
.super Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseDictionary"
.end annotation


# instance fields
.field map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/ParseObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 343
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;-><init>(Ljava/lang/Object;)V

    .line 344
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    .line 345
    instance-of v4, p1, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    move-object v0, p1

    .line 346
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 347
    .local v0, "d":Lcom/cerience/reader/pdf/PDFDict;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_1

    .line 353
    .end local v0    # "d":Lcom/cerience/reader/pdf/PDFDict;
    :cond_0
    return-void

    .line 347
    .restart local v0    # "d":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 348
    .local v2, "dkey":Ljava/lang/String;
    new-instance v3, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v3, v2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    .line 349
    .local v3, "key":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v1

    .line 350
    .local v1, "dchild":Lcom/cerience/reader/cpdf/ParseObject;
    invoke-virtual {p0, v3, v1}, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V

    goto :goto_0
.end method


# virtual methods
.method addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V
    .locals 2
    .param p1, "key"    # Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    .param p2, "obj"    # Lcom/cerience/reader/cpdf/ParseObject;

    .prologue
    .line 398
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    iget-object v1, p1, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 399
    return-void
.end method

.method entries()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/util/Map$Entry",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/cpdf/ParseObject;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 375
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method getValue(Ljava/lang/String;)Lcom/cerience/reader/cpdf/ParseObject;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 356
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    .line 357
    .local v0, "n":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    iget-object v2, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/ParseObject;

    return-object v1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lcom/cerience/reader/cpdf/ParseObject;",
            ">;"
        }
    .end annotation

    .prologue
    .line 403
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method keys()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 371
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method removeValue(Ljava/lang/String;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 366
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    .line 367
    .local v0, "k":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    iget-object v2, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    return-void
.end method

.method setValue(Ljava/lang/String;Lcom/cerience/reader/cpdf/ParseObject;)V
    .locals 3
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Lcom/cerience/reader/cpdf/ParseObject;

    .prologue
    .line 361
    new-instance v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    .line 362
    .local v0, "k":Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    iget-object v2, v0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-interface {v1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    return-void
.end method

.method size()I
    .locals 1

    .prologue
    .line 393
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .prologue
    .line 379
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, "{"

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 380
    .local v0, "buf":Ljava/lang/StringBuffer;
    new-instance v2, Lcom/cerience/reader/cpdf/PdfUtils$Separator;

    const-string v3, ", "

    invoke-direct {v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;-><init>(Ljava/lang/String;)V

    .line 381
    .local v2, "s":Lcom/cerience/reader/cpdf/PdfUtils$Separator;
    iget-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 387
    const-string v3, "}"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 388
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 381
    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 382
    .local v1, "key":Ljava/lang/String;
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 383
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 384
    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 385
    iget-object v3, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/cpdf/ParseObject;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/ParseObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 3
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 408
    const-string v1, "<<"

    invoke-interface {p1, v1}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 409
    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 414
    const-string v1, " >>"

    invoke-interface {p1, v1}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 415
    return-void

    .line 409
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 410
    .local v0, "key":Ljava/lang/String;
    new-instance v1, Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    invoke-direct {v1, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 411
    const-string v1, " "

    invoke-interface {p1, v1}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 412
    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseDictionary;->map:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/ParseObject;

    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    goto :goto_0
.end method
