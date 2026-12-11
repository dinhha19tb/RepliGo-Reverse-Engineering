.class public Lcom/cerience/reader/pdf/LinkURI;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkURI.java"


# instance fields
.field private uri:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 5
    .param p1, "uriObj"    # Ljava/lang/Object;
    .param p2, "baseURI"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/16 v4, 0x2f

    .line 28
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 34
    instance-of v2, p1, Lcom/cerience/reader/pdf/PDFString;

    if-nez v2, :cond_0

    .line 35
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Illegal URI-type link"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 37
    :cond_0
    check-cast p1, Lcom/cerience/reader/pdf/PDFString;

    .end local p1    # "uriObj":Ljava/lang/Object;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v1

    .line 38
    .local v1, "s":Ljava/lang/String;
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_9

    .line 39
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_4

    .line 44
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v0, v2, :cond_2

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v4, :cond_8

    .line 45
    :cond_2
    const-string v2, "/"

    invoke-virtual {p2, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "?"

    invoke-virtual {p2, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 46
    :cond_3
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    .line 64
    .end local v0    # "i":I
    :goto_1
    return-void

    .line 40
    .restart local v0    # "i":I
    :cond_4
    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3a

    if-eq v2, v3, :cond_1

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v2, v4, :cond_1

    .line 39
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 49
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    goto :goto_1

    .line 52
    :cond_6
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 53
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    goto :goto_1

    .line 55
    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    goto :goto_1

    .line 59
    :cond_8
    iput-object v1, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    goto :goto_1

    .line 62
    .end local v0    # "i":I
    :cond_9
    iput-object v1, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    goto :goto_1
.end method


# virtual methods
.method public getKind()I
    .locals 1

    .prologue
    .line 70
    const/4 v0, 0x4

    return v0
.end method

.method public getURI()Ljava/lang/String;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkURI;->uri:Ljava/lang/String;

    return-object v0
.end method
