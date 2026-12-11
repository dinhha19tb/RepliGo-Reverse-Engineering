.class public Lcom/cerience/reader/cpdf/ParseObject$ParseString;
.super Lcom/cerience/reader/cpdf/ParseObject;
.source "ParseObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/ParseObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParseString"
.end annotation


# instance fields
.field str:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 173
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/ParseObject;-><init>(Ljava/lang/Object;)V

    .line 174
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 175
    check-cast p1, Ljava/lang/String;

    .end local p1    # "obj":Ljava/lang/Object;
    iput-object p1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    .line 178
    :cond_0
    :goto_0
    return-void

    .line 176
    .restart local p1    # "obj":Ljava/lang/Object;
    :cond_1
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v0, :cond_0

    .line 177
    check-cast p1, Lcom/cerience/reader/pdf/PDFString;

    .end local p1    # "obj":Ljava/lang/Object;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    goto :goto_0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "o"    # Ljava/lang/Object;

    .prologue
    .line 194
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 197
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 181
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    return-object v0
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 185
    iput-object p1, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    .line 186
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .prologue
    .line 189
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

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
    .line 202
    if-eqz p2, :cond_0

    .line 203
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    invoke-virtual {p2, v0, p1}, Lcom/cerience/reader/cpdf/EncryptionContext;->writePdfString(Ljava/lang/String;Ljava/io/DataOutput;)V

    .line 206
    :goto_0
    return-void

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/ParseObject$ParseString;->str:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfUtils;->encodeText(Ljava/lang/String;Lcom/cerience/reader/render/FontObj;Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/io/DataOutput;->writeBytes(Ljava/lang/String;)V

    goto :goto_0
.end method
