.class public Lcom/cerience/reader/pdf/PDFDict;
.super Ljava/util/Hashtable;
.source "PDFDict.java"


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/XRef;)V
    .locals 1
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;

    .prologue
    .line 37
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Ljava/util/Hashtable;-><init>(I)V

    .line 38
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFDict;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 39
    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V
    .locals 2
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "val"    # Lcom/cerience/reader/pdf/PDFObject;

    .prologue
    .line 46
    if-eqz p1, :cond_0

    iget v0, p2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_0

    .line 47
    iget v0, p2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 48
    new-instance v0, Ljava/lang/Float;

    iget v1, p2, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    invoke-direct {v0, v1}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    :cond_0
    :goto_0
    return-void

    .line 49
    :cond_1
    iget v0, p2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 50
    new-instance v0, Ljava/lang/Integer;

    iget v1, p2, Lcom/cerience/reader/pdf/PDFObject;->intNum:I

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 52
    :cond_2
    iget-object v0, p2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method add(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "val"    # Ljava/lang/Object;

    .prologue
    .line 62
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 63
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/PDFDict;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    :cond_0
    return-void
.end method

.method public getXRef()Lcom/cerience/reader/pdf/XRef;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/cerience/reader/pdf/PDFDict;->xref:Lcom/cerience/reader/pdf/XRef;

    return-object v0
.end method

.method is(Ljava/lang/String;)Z
    .locals 1
    .param p1, "type"    # Ljava/lang/String;

    .prologue
    .line 72
    const-string v0, "/Type"

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/PDFDict;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public lookup(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 81
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PDFDict;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 82
    .local v0, "obj":Ljava/lang/Object;
    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v1, :cond_0

    .line 83
    iget-object v1, p0, Lcom/cerience/reader/pdf/PDFDict;->xref:Lcom/cerience/reader/pdf/XRef;

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .end local v0    # "obj":Ljava/lang/Object;
    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    .line 85
    .restart local v0    # "obj":Ljava/lang/Object;
    :cond_0
    return-object v0
.end method

.method public lookupNF(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 92
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/PDFDict;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method setXRef(Lcom/cerience/reader/pdf/XRef;)V
    .locals 0
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;

    .prologue
    .line 101
    iput-object p1, p0, Lcom/cerience/reader/pdf/PDFDict;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 102
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 112
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 113
    .local v2, "sb":Ljava/lang/StringBuffer;
    const-string v3, "<<"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 114
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/PDFDict;->keys()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "keys":Ljava/util/Enumeration;
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_0

    .line 120
    const-string v3, ">>"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 121
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 115
    :cond_0
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 116
    .local v0, "key":Ljava/lang/String;
    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 117
    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 118
    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method
