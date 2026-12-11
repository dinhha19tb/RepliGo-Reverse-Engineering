.class public Lcom/cerience/reader/pdf/Link;
.super Ljava/lang/Object;
.source "Link.java"


# instance fields
.field action:Lcom/cerience/reader/pdf/LinkAction;

.field private x1:F

.field private x2:F

.field private y1:F

.field private y2:F


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)V
    .locals 5
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "baseURI"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const-string v3, "/Rect"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj":Ljava/lang/Object;
    instance-of v3, v1, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v3, :cond_0

    .line 42
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v4, "Annotation rectangle is wrong type"

    invoke-direct {v3, v4}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_0
    move-object v0, v1

    .line 44
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 45
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Ljava/lang/Number;

    if-nez v3, :cond_1

    .line 46
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v4, "Bad annotation rectangle"

    invoke-direct {v3, v4}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 48
    :cond_1
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Link;->x1:F

    .line 49
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v3, v1, Ljava/lang/Number;

    if-nez v3, :cond_2

    .line 50
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v4, "Bad annotation rectangle"

    invoke-direct {v3, v4}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 52
    :cond_2
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Link;->y1:F

    .line 53
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v3, v1, Ljava/lang/Number;

    if-nez v3, :cond_3

    .line 54
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v4, "Bad annotation rectangle"

    invoke-direct {v3, v4}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 56
    :cond_3
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Link;->x2:F

    .line 57
    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    instance-of v3, v1, Ljava/lang/Number;

    if-nez v3, :cond_4

    .line 58
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v4, "Bad annotation rectangle"

    invoke-direct {v3, v4}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 60
    :cond_4
    check-cast v1, Ljava/lang/Number;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iput v3, p0, Lcom/cerience/reader/pdf/Link;->y2:F

    .line 61
    iget v3, p0, Lcom/cerience/reader/pdf/Link;->x1:F

    iget v4, p0, Lcom/cerience/reader/pdf/Link;->x2:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_5

    .line 62
    iget v2, p0, Lcom/cerience/reader/pdf/Link;->x1:F

    .line 63
    .local v2, "t":F
    iget v3, p0, Lcom/cerience/reader/pdf/Link;->x2:F

    iput v3, p0, Lcom/cerience/reader/pdf/Link;->x1:F

    .line 64
    iput v2, p0, Lcom/cerience/reader/pdf/Link;->x2:F

    .line 66
    .end local v2    # "t":F
    :cond_5
    iget v3, p0, Lcom/cerience/reader/pdf/Link;->y1:F

    iget v4, p0, Lcom/cerience/reader/pdf/Link;->y2:F

    cmpl-float v3, v3, v4

    if-lez v3, :cond_6

    .line 67
    iget v2, p0, Lcom/cerience/reader/pdf/Link;->y1:F

    .line 68
    .restart local v2    # "t":F
    iget v3, p0, Lcom/cerience/reader/pdf/Link;->y2:F

    iput v3, p0, Lcom/cerience/reader/pdf/Link;->y1:F

    .line 69
    iput v2, p0, Lcom/cerience/reader/pdf/Link;->y2:F

    .line 73
    .end local v2    # "t":F
    :cond_6
    const-string v3, "/Dest"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .restart local v1    # "obj":Ljava/lang/Object;
    if-eqz v1, :cond_7

    .line 74
    invoke-static {v1}, Lcom/cerience/reader/pdf/LinkAction;->parseDest(Ljava/lang/Object;)Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/pdf/Link;->action:Lcom/cerience/reader/pdf/LinkAction;

    .line 83
    :goto_0
    return-void

    .line 77
    :cond_7
    const-string v3, "/A"

    invoke-virtual {p1, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 78
    invoke-static {v1, p2}, Lcom/cerience/reader/pdf/LinkAction;->parseAction(Ljava/lang/Object;Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkAction;

    move-result-object v3

    iput-object v3, p0, Lcom/cerience/reader/pdf/Link;->action:Lcom/cerience/reader/pdf/LinkAction;

    goto :goto_0

    .line 81
    :cond_8
    new-instance v3, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v4, "Missing link action"

    invoke-direct {v3, v4}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v3
.end method


# virtual methods
.method public getAction()Lcom/cerience/reader/pdf/LinkAction;
    .locals 1

    .prologue
    .line 96
    iget-object v0, p0, Lcom/cerience/reader/pdf/Link;->action:Lcom/cerience/reader/pdf/LinkAction;

    return-object v0
.end method

.method public getX1()F
    .locals 1

    .prologue
    .line 100
    iget v0, p0, Lcom/cerience/reader/pdf/Link;->x1:F

    return v0
.end method

.method public getX2()F
    .locals 1

    .prologue
    .line 108
    iget v0, p0, Lcom/cerience/reader/pdf/Link;->x2:F

    return v0
.end method

.method public getY1()F
    .locals 1

    .prologue
    .line 104
    iget v0, p0, Lcom/cerience/reader/pdf/Link;->y1:F

    return v0
.end method

.method public getY2()F
    .locals 1

    .prologue
    .line 112
    iget v0, p0, Lcom/cerience/reader/pdf/Link;->y2:F

    return v0
.end method

.method inRect(FF)Z
    .locals 1
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 89
    iget v0, p0, Lcom/cerience/reader/pdf/Link;->x1:F

    cmpg-float v0, v0, p1

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/Link;->x2:F

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/Link;->y1:F

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/Link;->y2:F

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
