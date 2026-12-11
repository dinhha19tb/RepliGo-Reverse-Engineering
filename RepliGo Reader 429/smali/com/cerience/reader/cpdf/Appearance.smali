.class public Lcom/cerience/reader/cpdf/Appearance;
.super Ljava/lang/Object;
.source "Appearance.java"


# instance fields
.field apDict:Lcom/cerience/reader/pdf/PDFDict;

.field down:Lcom/cerience/reader/cpdf/ParseObject;

.field normal:Lcom/cerience/reader/cpdf/ParseObject;

.field rollover:Lcom/cerience/reader/cpdf/ParseObject;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 2
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    if-eqz p1, :cond_0

    .line 29
    iput-object p1, p0, Lcom/cerience/reader/cpdf/Appearance;->apDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 30
    :cond_0
    const/4 v0, 0x0

    .line 31
    .local v0, "obj":Ljava/lang/Object;
    if-eqz p1, :cond_1

    const-string v1, "/N"

    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 32
    invoke-static {v0}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/Appearance;->normal:Lcom/cerience/reader/cpdf/ParseObject;

    .line 33
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_1
    if-eqz p1, :cond_2

    const-string v1, "/R"

    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    if-eqz v0, :cond_2

    .line 34
    invoke-static {v0}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/Appearance;->rollover:Lcom/cerience/reader/cpdf/ParseObject;

    .line 35
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_2
    if-eqz p1, :cond_3

    const-string v1, "/D"

    invoke-virtual {p1, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    if-eqz v0, :cond_3

    .line 36
    invoke-static {v0}, Lcom/cerience/reader/cpdf/ParseObject;->createObject(Ljava/lang/Object;)Lcom/cerience/reader/cpdf/ParseObject;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/cpdf/Appearance;->down:Lcom/cerience/reader/cpdf/ParseObject;

    .line 37
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_3
    return-void
.end method


# virtual methods
.method getAppearanceDictionary()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->apDict:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getDown()Lcom/cerience/reader/cpdf/ParseObject;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->down:Lcom/cerience/reader/cpdf/ParseObject;

    return-object v0
.end method

.method getNormal()Lcom/cerience/reader/cpdf/ParseObject;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->normal:Lcom/cerience/reader/cpdf/ParseObject;

    return-object v0
.end method

.method getRollover()Lcom/cerience/reader/cpdf/ParseObject;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->rollover:Lcom/cerience/reader/cpdf/ParseObject;

    return-object v0
.end method

.method writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 1
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 56
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->normal:Lcom/cerience/reader/cpdf/ParseObject;

    if-eqz v0, :cond_0

    .line 57
    const-string v0, "<</N "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->normal:Lcom/cerience/reader/cpdf/ParseObject;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->rollover:Lcom/cerience/reader/cpdf/ParseObject;

    if-eqz v0, :cond_1

    .line 61
    const-string v0, " /R "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 62
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->rollover:Lcom/cerience/reader/cpdf/ParseObject;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 64
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->down:Lcom/cerience/reader/cpdf/ParseObject;

    if-eqz v0, :cond_2

    .line 65
    const-string v0, " /D "

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/cerience/reader/cpdf/Appearance;->down:Lcom/cerience/reader/cpdf/ParseObject;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/cpdf/ParseObject;->writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V

    .line 68
    :cond_2
    const-string v0, " >>"

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 69
    return-void
.end method
