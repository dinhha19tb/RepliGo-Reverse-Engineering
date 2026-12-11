.class public Lcom/cerience/reader/cpdf/ParseObject$ParseName;
.super Lcom/cerience/reader/cpdf/ParseObject$ParseString;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseName"
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 215
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject$ParseString;-><init>(Ljava/lang/Object;)V

    .line 216
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_0

    .line 217
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    .line 218
    :cond_0
    return-void
.end method


# virtual methods
.method equals(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)Z
    .locals 2
    .param p1, "n"    # Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    .prologue
    .line 233
    if-nez p1, :cond_0

    .line 234
    const/4 v0, 0x0

    .line 235
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    iget-object v1, p1, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method equals(Ljava/lang/String;)Z
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x0

    .line 225
    if-nez p1, :cond_0

    .line 229
    :goto_0
    return v0

    .line 227
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    if-ne v0, v1, :cond_1

    .line 228
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 229
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .prologue
    .line 245
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 239
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writePdf(Ljava/io/DataOutput;Lcom/cerience/reader/cpdf/EncryptionContext;)V
    .locals 2
    .param p1, "out"    # Ljava/io/DataOutput;
    .param p2, "ec"    # Lcom/cerience/reader/cpdf/EncryptionContext;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->str:Ljava/lang/String;

    invoke-static {v1}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    .line 251
    return-void
.end method
