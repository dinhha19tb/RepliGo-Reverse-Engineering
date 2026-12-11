.class public Lcom/cerience/reader/pdf/Annots;
.super Ljava/lang/Object;
.source "Annots.java"


# instance fields
.field private annots:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/Annot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Catalog;Ljava/lang/Object;)V
    .locals 8
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "catalog"    # Lcom/cerience/reader/pdf/Catalog;
    .param p3, "annotsObj"    # Ljava/lang/Object;

    .prologue
    const/4 v7, -0x1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    iput-object v6, p0, Lcom/cerience/reader/pdf/Annots;->annots:Ljava/util/Vector;

    .line 33
    invoke-virtual {p2}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v6

    instance-of v6, v6, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v6, :cond_1

    invoke-virtual {p2}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 34
    .local v0, "acroForm":Lcom/cerience/reader/pdf/PDFDict;
    :goto_0
    instance-of v6, p3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v6, :cond_0

    .line 35
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    move-object v6, p3

    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v6

    if-lt v3, v6, :cond_2

    .line 53
    .end local v3    # "i":I
    :cond_0
    return-void

    .line 33
    .end local v0    # "acroForm":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    .restart local v0    # "acroForm":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v3    # "i":I
    :cond_2
    move-object v6, p3

    .line 36
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6, v3}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj1":Ljava/lang/Object;
    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v6, :cond_4

    move-object v5, v4

    .line 37
    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    .local v5, "ref":Lcom/cerience/reader/pdf/PDFRef;
    move-object v6, p3

    .line 38
    check-cast v6, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v6, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 42
    :goto_2
    instance-of v6, v4, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v6, :cond_3

    .line 45
    :try_start_0
    new-instance v1, Lcom/cerience/reader/pdf/Annot;

    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    .end local v4    # "obj1":Ljava/lang/Object;
    invoke-direct {v1, p1, v0, v4, v5}, Lcom/cerience/reader/pdf/Annot;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;)V

    .line 46
    .local v1, "annot":Lcom/cerience/reader/pdf/Annot;
    iget-object v6, p0, Lcom/cerience/reader/pdf/Annots;->annots:Ljava/util/Vector;

    invoke-virtual {v6, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 35
    .end local v1    # "annot":Lcom/cerience/reader/pdf/Annot;
    :cond_3
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 40
    .end local v5    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v4    # "obj1":Ljava/lang/Object;
    :cond_4
    new-instance v5, Lcom/cerience/reader/pdf/PDFRef;

    invoke-direct {v5, v7, v7}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    .restart local v5    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    goto :goto_2

    .line 47
    .end local v4    # "obj1":Ljava/lang/Object;
    :catch_0
    move-exception v2

    .line 48
    .local v2, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_3
.end method


# virtual methods
.method findAnnot(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/Annot;
    .locals 3
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 124
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annots;->annots:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 130
    const/4 v0, 0x0

    :cond_0
    return-object v0

    .line 125
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/Annots;->annots:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/Annot;

    .line 126
    .local v0, "annot":Lcom/cerience/reader/pdf/Annot;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/Annot;->match(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 124
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method generateAppearances(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "acroForm"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v5, -0x1

    .line 70
    const-string v4, "/Fields"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "obj1":Ljava/lang/Object;
    instance-of v4, v1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_0

    .line 71
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    move-object v4, v1

    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    if-lt v0, v4, :cond_1

    .line 83
    .end local v0    # "i":I
    :cond_0
    return-void

    .restart local v0    # "i":I
    :cond_1
    move-object v4, v1

    .line 72
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj2":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_3

    move-object v3, v2

    .line 73
    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .local v3, "ref":Lcom/cerience/reader/pdf/PDFRef;
    move-object v4, v1

    .line 74
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 78
    :goto_1
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_2

    .line 79
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj2":Ljava/lang/Object;
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4, p1}, Lcom/cerience/reader/pdf/Annots;->scanFieldAppearances(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 71
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 76
    .end local v3    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v2    # "obj2":Ljava/lang/Object;
    :cond_3
    new-instance v3, Lcom/cerience/reader/pdf/PDFRef;

    invoke-direct {v3, v5, v5}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    .restart local v3    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    goto :goto_1
.end method

.method public getAnnot(I)Lcom/cerience/reader/pdf/Annot;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 60
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annots;->annots:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/Annot;

    return-object v0
.end method

.method public getNumAnnots()I
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lcom/cerience/reader/pdf/Annots;->annots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method scanFieldAppearances(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 7
    .param p1, "node"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "parent"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p4, "acroForm"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v6, -0x1

    .line 93
    const-string v5, "/Kids"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v5, v2, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_4

    .line 94
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    move-object v5, v2

    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    if-lt v1, v5, :cond_1

    .line 118
    .end local v1    # "i":I
    :cond_0
    :goto_1
    return-void

    .restart local v1    # "i":I
    :cond_1
    move-object v5, v2

    .line 95
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5, v1}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v5, :cond_3

    move-object v4, v3

    .line 96
    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    .local v4, "ref2":Lcom/cerience/reader/pdf/PDFRef;
    move-object v5, v2

    .line 97
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v5, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 101
    :goto_2
    instance-of v5, v3, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_2

    .line 102
    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {p0, v3, v4, p1, p4}, Lcom/cerience/reader/pdf/Annots;->scanFieldAppearances(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 94
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 99
    .end local v4    # "ref2":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v3    # "obj2":Ljava/lang/Object;
    :cond_3
    new-instance v4, Lcom/cerience/reader/pdf/PDFRef;

    invoke-direct {v4, v6, v6}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    .restart local v4    # "ref2":Lcom/cerience/reader/pdf/PDFRef;
    goto :goto_2

    .line 110
    .end local v1    # "i":I
    .end local v3    # "obj2":Ljava/lang/Object;
    .end local v4    # "ref2":Lcom/cerience/reader/pdf/PDFRef;
    :cond_4
    invoke-virtual {p0, p2}, Lcom/cerience/reader/pdf/Annots;->findAnnot(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/Annot;

    move-result-object v0

    .local v0, "annot":Lcom/cerience/reader/pdf/Annot;
    if-eqz v0, :cond_0

    .line 111
    const-string v5, "/Parent"

    invoke-virtual {p1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 112
    if-eqz p3, :cond_5

    if-eqz v2, :cond_6

    .line 113
    :cond_5
    invoke-virtual {v0, p1, p1, p4}, Lcom/cerience/reader/pdf/Annot;->generateFieldAppearance(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;)V

    goto :goto_1

    .line 115
    :cond_6
    invoke-virtual {v0, p3, p1, p4}, Lcom/cerience/reader/pdf/Annot;->generateFieldAppearance(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFDict;)V

    goto :goto_1
.end method
