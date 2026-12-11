.class Lcom/cerience/reader/pdf/LinkLaunch;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkLaunch.java"


# instance fields
.field private fileName:Ljava/lang/String;

.field private params:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 4
    .param p1, "actionDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 28
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 34
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkLaunch;->params:Ljava/lang/String;

    .line 36
    const-string v2, "/F"

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj":Ljava/lang/Object;
    if-eqz v1, :cond_1

    .line 37
    invoke-static {v1}, Lcom/cerience/reader/pdf/LinkAction;->getFileSpecName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkLaunch;->fileName:Ljava/lang/String;

    .line 52
    :cond_0
    :goto_0
    return-void

    .line 40
    :cond_1
    const-string v2, "/Unix"

    invoke-virtual {p1, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_2

    move-object v0, v1

    .line 43
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 44
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v2, "/F"

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/pdf/LinkLaunch;->getFileSpecName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkLaunch;->fileName:Ljava/lang/String;

    .line 45
    const-string v2, "/P"

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v2, :cond_0

    move-object v2, v1

    .line 46
    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/pdf/LinkLaunch;->params:Ljava/lang/String;

    goto :goto_0

    .line 50
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_2
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v3, "Bad launch-type link action"

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method getFileName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 65
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkLaunch;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public getKind()I
    .locals 1

    .prologue
    .line 58
    const/4 v0, 0x3

    return v0
.end method

.method getParams()Ljava/lang/String;
    .locals 1

    .prologue
    .line 72
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkLaunch;->params:Ljava/lang/String;

    return-object v0
.end method
