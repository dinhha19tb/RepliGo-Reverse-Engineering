.class public Lcom/cerience/reader/pdf/LinkGoTo;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkGoTo.java"


# instance fields
.field private dest:Lcom/cerience/reader/pdf/LinkDest;

.field private namedDest:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 2
    .param p1, "destObj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 32
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 35
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->dest:Lcom/cerience/reader/pdf/LinkDest;

    .line 36
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->namedDest:Ljava/lang/String;

    .line 39
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    check-cast p1, Ljava/lang/String;

    .end local p1    # "destObj":Ljava/lang/Object;
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->namedDest:Ljava/lang/String;

    .line 52
    :goto_0
    return-void

    .line 41
    .restart local p1    # "destObj":Ljava/lang/Object;
    :cond_0
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v0, :cond_1

    .line 42
    check-cast p1, Lcom/cerience/reader/pdf/PDFString;

    .end local p1    # "destObj":Ljava/lang/Object;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->namedDest:Ljava/lang/String;

    goto :goto_0

    .line 45
    .restart local p1    # "destObj":Ljava/lang/Object;
    :cond_1
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v0, :cond_2

    .line 46
    new-instance v0, Lcom/cerience/reader/pdf/LinkDest;

    check-cast p1, Lcom/cerience/reader/pdf/PDFArray;

    .end local p1    # "destObj":Ljava/lang/Object;
    invoke-direct {v0, p1}, Lcom/cerience/reader/pdf/LinkDest;-><init>(Lcom/cerience/reader/pdf/PDFArray;)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->dest:Lcom/cerience/reader/pdf/LinkDest;

    goto :goto_0

    .line 50
    .restart local p1    # "destObj":Ljava/lang/Object;
    :cond_2
    new-instance v0, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v1, "Illegal annotation destination"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getDest()Lcom/cerience/reader/pdf/LinkDest;
    .locals 1

    .prologue
    .line 65
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->dest:Lcom/cerience/reader/pdf/LinkDest;

    return-object v0
.end method

.method public getKind()I
    .locals 1

    .prologue
    .line 58
    const/4 v0, 0x1

    return v0
.end method

.method public getNamedDest()Ljava/lang/String;
    .locals 1

    .prologue
    .line 72
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkGoTo;->namedDest:Ljava/lang/String;

    return-object v0
.end method
