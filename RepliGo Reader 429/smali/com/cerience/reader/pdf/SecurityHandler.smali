.class abstract Lcom/cerience/reader/pdf/SecurityHandler;
.super Ljava/lang/Object;
.source "SecurityHandler.java"


# instance fields
.field doc:Lcom/cerience/reader/pdf/PDFDoc;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFDoc;)V
    .locals 0
    .param p1, "docA"    # Lcom/cerience/reader/pdf/PDFDoc;

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/cerience/reader/pdf/SecurityHandler;->doc:Lcom/cerience/reader/pdf/PDFDoc;

    .line 39
    return-void
.end method

.method static make(Lcom/cerience/reader/pdf/PDFDoc;Ljava/lang/Object;)Lcom/cerience/reader/pdf/SecurityHandler;
    .locals 5
    .param p0, "docA"    # Lcom/cerience/reader/pdf/PDFDoc;
    .param p1, "encryptDictA"    # Ljava/lang/Object;

    .prologue
    const/4 v4, -0x1

    .line 22
    move-object v2, p1

    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v3, "/Filter"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 23
    .local v0, "filterObj":Ljava/lang/Object;
    const-string v2, "/Standard"

    if-ne v0, v2, :cond_0

    .line 24
    new-instance v1, Lcom/cerience/reader/pdf/StandardSecurityHandler;

    invoke-direct {v1, p0, p1}, Lcom/cerience/reader/pdf/StandardSecurityHandler;-><init>(Lcom/cerience/reader/pdf/PDFDoc;Ljava/lang/Object;)V

    .line 34
    .local v1, "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    :goto_0
    return-object v1

    .line 25
    .end local v1    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    :cond_0
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_1

    move-object v2, v0

    .line 26
    check-cast v2, Ljava/lang/String;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 27
    const/4 v2, 0x1

    sput-boolean v2, Lcom/cerience/reader/pdf/PDFError;->nonStandardSecurityHandler:Z

    .line 28
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Couldn\'t find the "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " security handler"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 29
    const/4 v1, 0x0

    .line 30
    .restart local v1    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    goto :goto_0

    .line 31
    .end local v1    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    :cond_1
    const-string v2, "Missing or invalid \'Filter\' entry in encryption dictionary"

    invoke-static {v4, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 32
    const/4 v1, 0x0

    .restart local v1    # "secHdlr":Lcom/cerience/reader/pdf/SecurityHandler;
    goto :goto_0
.end method


# virtual methods
.method abstract authorize(Ljava/lang/Object;)Z
.end method

.method checkEncryption(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p1, "ownerPassword"    # Ljava/lang/String;
    .param p2, "userPassword"    # Ljava/lang/String;

    .prologue
    .line 61
    if-nez p1, :cond_0

    if-eqz p2, :cond_4

    .line 62
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/SecurityHandler;->makeAuthData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 66
    :goto_0
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/SecurityHandler;->authorize(Ljava/lang/Object;)Z

    move-result v2

    .line 67
    .local v2, "ok":Z
    if-eqz v0, :cond_1

    .line 68
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/SecurityHandler;->freeAuthData(Ljava/lang/Object;)V

    .line 70
    :cond_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-nez v2, :cond_2

    const/4 v3, 0x3

    if-lt v1, v3, :cond_5

    .line 79
    :cond_2
    if-nez v2, :cond_3

    .line 80
    const/4 v3, -0x1

    const-string v4, "Incorrect password"

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 82
    :cond_3
    return v2

    .line 64
    .end local v1    # "i":I
    .end local v2    # "ok":Z
    :cond_4
    const/4 v0, 0x0

    .local v0, "authData":Ljava/lang/Object;
    goto :goto_0

    .line 71
    .end local v0    # "authData":Ljava/lang/Object;
    .restart local v1    # "i":I
    .restart local v2    # "ok":Z
    :cond_5
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/SecurityHandler;->getAuthData()Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "authData":Ljava/lang/Object;
    if-eqz v0, :cond_2

    .line 74
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/SecurityHandler;->authorize(Ljava/lang/Object;)Z

    move-result v2

    .line 75
    if-eqz v0, :cond_6

    .line 76
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/SecurityHandler;->freeAuthData(Ljava/lang/Object;)V

    .line 70
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method abstract freeAuthData(Ljava/lang/Object;)V
.end method

.method abstract getAuthData()Ljava/lang/Object;
.end method

.method abstract getEncAlgorithm()I
.end method

.method abstract getEncVersion()I
.end method

.method abstract getFileKey()[B
.end method

.method abstract getFileKeyLength()I
.end method

.method abstract getOwnerPasswordOk()Z
.end method

.method abstract getPermissionFlags()I
.end method

.method isUnencrypted()Z
    .locals 1

    .prologue
    .line 43
    const/4 v0, 0x0

    return v0
.end method

.method abstract makeAuthData(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
.end method
