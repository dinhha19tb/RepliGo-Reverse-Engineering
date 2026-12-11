.class public Lcom/cerience/reader/pdf/PDFArray;
.super Ljava/lang/Object;
.source "PDFArray.java"


# instance fields
.field private v:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/XRef;)V
    .locals 2
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFArray;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 34
    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    .line 35
    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 1
    .param p1, "elem"    # Ljava/lang/Object;

    .prologue
    .line 48
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 49
    return-void
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2
    .param p1, "i"    # I

    .prologue
    .line 56
    if-ltz p1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt p1, v1, :cond_2

    .line 57
    :cond_0
    const/4 v0, 0x0

    .line 63
    :cond_1
    :goto_0
    return-object v0

    .line 59
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v1, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    .line 60
    .local v0, "obj":Ljava/lang/Object;
    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v1, :cond_1

    .line 61
    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFArray;->xref:Lcom/cerience/reader/pdf/XRef;

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    .restart local v0    # "obj":Ljava/lang/Object;
    goto :goto_0
.end method

.method getFast(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 80
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getLength()I
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getNF(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 70
    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    .line 71
    :cond_0
    const/4 v0, 0x0

    .line 73
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .prologue
    .line 87
    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    .line 88
    .local v4, "sb":Ljava/lang/StringBuffer;
    const/16 v5, 0x5b

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 89
    const/4 v2, 0x1

    .line 90
    .local v2, "firstItem":Z
    iget-object v5, p0, Lcom/cerience/reader/pdf/PDFArray;->v:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-nez v5, :cond_0

    .line 98
    const/16 v5, 0x5d

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 99
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 91
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    .line 92
    .local v0, "elem":Ljava/lang/Object;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 93
    .local v3, "s":Ljava/lang/String;
    if-nez v2, :cond_1

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "<"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 94
    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 95
    :cond_1
    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 96
    const/4 v2, 0x0

    goto :goto_0
.end method
