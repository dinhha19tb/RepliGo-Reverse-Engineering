.class Lcom/cerience/reader/pdf/LinkGoToR;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkGoToR.java"


# instance fields
.field private dest:Lcom/cerience/reader/pdf/LinkDest;

.field private fileName:Ljava/lang/String;

.field private namedDest:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p1, "fileSpecObj"    # Ljava/lang/Object;
    .param p2, "destObj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 35
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 38
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->dest:Lcom/cerience/reader/pdf/LinkDest;

    .line 39
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->namedDest:Ljava/lang/String;

    .line 42
    invoke-static {p1}, Lcom/cerience/reader/pdf/LinkAction;->getFileSpecName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->fileName:Ljava/lang/String;

    .line 45
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    check-cast p2, Ljava/lang/String;

    .end local p2    # "destObj":Ljava/lang/Object;
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->namedDest:Ljava/lang/String;

    .line 58
    :goto_0
    return-void

    .line 47
    .restart local p2    # "destObj":Ljava/lang/Object;
    :cond_0
    instance-of v0, p2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v0, :cond_1

    .line 48
    check-cast p2, Lcom/cerience/reader/pdf/PDFString;

    .end local p2    # "destObj":Ljava/lang/Object;
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->namedDest:Ljava/lang/String;

    goto :goto_0

    .line 51
    .restart local p2    # "destObj":Ljava/lang/Object;
    :cond_1
    instance-of v0, p2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v0, :cond_2

    .line 52
    new-instance v0, Lcom/cerience/reader/pdf/LinkDest;

    check-cast p2, Lcom/cerience/reader/pdf/PDFArray;

    .end local p2    # "destObj":Ljava/lang/Object;
    invoke-direct {v0, p2}, Lcom/cerience/reader/pdf/LinkDest;-><init>(Lcom/cerience/reader/pdf/PDFArray;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->dest:Lcom/cerience/reader/pdf/LinkDest;

    goto :goto_0

    .line 56
    .restart local p2    # "destObj":Ljava/lang/Object;
    :cond_2
    new-instance v0, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v1, "Illegal annotation destination"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method getDest()Lcom/cerience/reader/pdf/LinkDest;
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->dest:Lcom/cerience/reader/pdf/LinkDest;

    return-object v0
.end method

.method getFileName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 71
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()I
    .locals 1

    .prologue
    .line 64
    const/4 v0, 0x2

    return v0
.end method

.method getNamedDest()Ljava/lang/String;
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkGoToR;->namedDest:Ljava/lang/String;

    return-object v0
.end method
