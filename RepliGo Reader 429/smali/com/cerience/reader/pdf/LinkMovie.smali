.class Lcom/cerience/reader/pdf/LinkMovie;
.super Lcom/cerience/reader/pdf/LinkAction;
.source "LinkMovie.java"


# instance fields
.field private annotRef:Lcom/cerience/reader/pdf/PDFRef;

.field private title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .param p1, "annotObj"    # Ljava/lang/Object;
    .param p2, "titleObj"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 27
    invoke-direct {p0}, Lcom/cerience/reader/pdf/LinkAction;-><init>()V

    .line 30
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkMovie;->annotRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 31
    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkMovie;->title:Ljava/lang/String;

    .line 32
    instance-of v0, p1, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    .line 33
    check-cast p1, Lcom/cerience/reader/pdf/PDFRef;

    .end local p1    # "annotObj":Ljava/lang/Object;
    iput-object p1, p0, Lcom/cerience/reader/pdf/LinkMovie;->annotRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 40
    .end local p2    # "titleObj":Ljava/lang/Object;
    :goto_0
    return-void

    .line 34
    .restart local p1    # "annotObj":Ljava/lang/Object;
    .restart local p2    # "titleObj":Ljava/lang/Object;
    :cond_0
    instance-of v0, p2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v0, :cond_1

    .line 35
    check-cast p2, Lcom/cerience/reader/pdf/PDFString;

    .end local p2    # "titleObj":Ljava/lang/Object;
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/LinkMovie;->title:Ljava/lang/String;

    goto :goto_0

    .line 37
    .restart local p2    # "titleObj":Ljava/lang/Object;
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v1, "Movie action is missing both the Annot and T keys"

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method getAnnotRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkMovie;->annotRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getKind()I
    .locals 1

    .prologue
    .line 46
    const/4 v0, 0x6

    return v0
.end method

.method getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkMovie;->title:Ljava/lang/String;

    return-object v0
.end method

.method hasAnnotRef()Z
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/cerience/reader/pdf/LinkMovie;->annotRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
