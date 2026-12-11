.class public Lcom/cerience/reader/cpdf/ParseObject$ParseArray;
.super Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseArray"
.end annotation


# instance fields
.field elements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/ParseObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 4
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 277
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;-><init>(Ljava/lang/Object;)V

    .line 278
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    .line 279
    instance-of v2, p1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_0

    move-object v0, p1

    .line 280
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 281
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 284
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    :cond_0
    return-void

    .line 282
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v1    # "i":I
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 281
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method constructor <init>([Lcom/cerience/reader/cpdf/ParseObject;)V
    .locals 4
    .param p1, "items"    # [Lcom/cerience/reader/cpdf/ParseObject;

    .prologue
    const/4 v3, 0x0

    .line 287
    invoke-direct {p0, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseContainer;-><init>(Ljava/lang/Object;)V

    .line 288
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    .line 289
    array-length v2, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v2, :cond_0

    .line 291
    return-void

    .line 289
    :cond_0
    aget-object v0, p1, v1

    .line 290
    .local v0, "item":Lcom/cerience/reader/cpdf/ParseObject;
    invoke-virtual {p0, v3, v0}, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V

    .line 289
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method


# virtual methods
.method addChild(Lcom/cerience/reader/cpdf/ParseObject$ParseName;Lcom/cerience/reader/cpdf/ParseObject;)V
    .locals 1
    .param p1, "key"    # Lcom/cerience/reader/cpdf/ParseObject$ParseName;
    .param p2, "obj"    # Lcom/cerience/reader/cpdf/ParseObject;

    .prologue
    .line 317
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    return-void
.end method

.method get(I)Lcom/cerience/reader/cpdf/ParseObject;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 294
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/ParseObject;

    return-object v0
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
    .line 322
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method remove(I)V
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 302
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 303
    return-void
.end method

.method set(ILcom/cerience/reader/cpdf/ParseObject;)V
    .locals 1
    .param p1, "i"    # I
    .param p2, "obj"    # Lcom/cerience/reader/cpdf/ParseObject;

    .prologue
    .line 298
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 299
    return-void
.end method

.method size()I
    .locals 1

    .prologue
    .line 311
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 306
    const-string v0, "["

    const-string v1, "]"

    iget-object v2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    const-string v3, ", "

    invoke-static {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/PdfUtils$Separator;->wrap(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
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
    .line 327
    const-string v2, "["

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 328
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 334
    const-string v2, "]"

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 335
    return-void

    .line 329
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseArray;->elements:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/ParseObject;

    .line 330
    .local v1, "obj":Lcom/cerience/reader/cpdf/ParseObject;
    if-lez v0, :cond_1

    .line 331
    const/16 v2, 0x20

    invoke-interface {p1, v2}, Ljava/io/DataOutput;->write(I)V

    .line 332
    :cond_1
    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 328
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
