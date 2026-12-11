.class public Lcom/cerience/reader/pdf/Links;
.super Ljava/lang/Object;
.source "Links.java"


# instance fields
.field private links:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/Link;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 7
    .param p1, "annots"    # Ljava/lang/Object;
    .param p2, "baseURI"    # Ljava/lang/String;

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    iput-object v5, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    .line 33
    instance-of v5, p1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_0

    move-object v0, p1

    .line 34
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 35
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-lt v3, v5, :cond_1

    .line 48
    .end local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v3    # "i":I
    :cond_0
    return-void

    .line 36
    .restart local v0    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v3    # "i":I
    :cond_1
    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj":Ljava/lang/Object;
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_2

    move-object v1, v4

    .line 37
    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .line 38
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v5, "/Subtype"

    invoke-virtual {v1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "/Link"

    if-ne v4, v5, :cond_2

    .line 40
    :try_start_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    new-instance v6, Lcom/cerience/reader/pdf/Link;

    invoke-direct {v6, v1, p2}, Lcom/cerience/reader/pdf/Link;-><init>(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    .end local v1    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 41
    .restart local v1    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :catch_0
    move-exception v2

    .line 42
    .local v2, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    const/4 v5, -0x1

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method


# virtual methods
.method find(II)Lcom/cerience/reader/pdf/LinkAction;
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 73
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 79
    const/4 v2, 0x0

    :goto_1
    return-object v2

    .line 74
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/Link;

    .line 75
    .local v1, "link":Lcom/cerience/reader/pdf/Link;
    int-to-float v2, p1

    int-to-float v3, p2

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/Link;->inRect(FF)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 76
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Link;->getAction()Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v2

    goto :goto_1

    .line 73
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getLink(I)Lcom/cerience/reader/pdf/Link;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 61
    iget-object v0, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/Link;

    return-object v0
.end method

.method public getNumLinks()I
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method onLink(II)Z
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 90
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 96
    const/4 v2, 0x0

    :goto_1
    return v2

    .line 91
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Links;->links:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/Link;

    .line 92
    .local v1, "link":Lcom/cerience/reader/pdf/Link;
    int-to-float v2, p1

    int-to-float v3, p2

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/Link;->inRect(FF)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 93
    const/4 v2, 0x1

    goto :goto_1

    .line 90
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
