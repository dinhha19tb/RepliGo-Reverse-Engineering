.class Lcom/cerience/reader/pdf/Catalog;
.super Ljava/lang/Object;
.source "Catalog.java"


# instance fields
.field private acroForm:Lcom/cerience/reader/pdf/PDFDict;

.field private baseURI:Ljava/lang/String;

.field private dests:Lcom/cerience/reader/pdf/PDFDict;

.field private metadata:Lcom/cerience/reader/pdf/PDFStream;

.field private nameTree:Lcom/cerience/reader/pdf/PDFDict;

.field private outline:Lcom/cerience/reader/pdf/PDFDict;

.field private pages:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/pdf/Page;",
            ">;"
        }
    .end annotation
.end field

.field pagesDict:Lcom/cerience/reader/pdf/PDFDict;

.field private structTreeRoot:Lcom/cerience/reader/pdf/PDFDict;

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;)V
    .locals 7
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/cerience/reader/pdf/Catalog;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 64
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/XRef;->getCatalog()Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v4, :cond_0

    .line 65
    new-instance v4, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Catalog object is wrong type"

    invoke-direct {v4, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_0
    move-object v0, v2

    .line 67
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 70
    .local v0, "catDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/Pages"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v4, :cond_1

    .line 71
    new-instance v4, Lcom/cerience/reader/pdf/SyntaxException;

    const-string v5, "Top-level pages object is wrong type"

    invoke-direct {v4, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 73
    :cond_1
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    iput-object v2, p0, Lcom/cerience/reader/pdf/Catalog;->pagesDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 75
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->pagesDict:Lcom/cerience/reader/pdf/PDFDict;

    const-string v5, "/Count"

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Ljava/lang/Number;

    if-nez v4, :cond_2

    .line 76
    new-instance v4, Lcom/cerience/reader/pdf/SyntaxException;

    .line 77
    const-string v5, "Page count in top-level pages object is wrong type"

    .line 76
    invoke-direct {v4, v5}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 79
    :cond_2
    check-cast v2, Ljava/lang/Number;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 82
    .local v1, "numPages0":I
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    .line 83
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    invoke-virtual {v4, v1}, Ljava/util/Vector;->setSize(I)V

    .line 85
    iput-object v6, p0, Lcom/cerience/reader/pdf/Catalog;->dests:Lcom/cerience/reader/pdf/PDFDict;

    .line 86
    const-string v4, "/Dests"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_3

    .line 87
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    iput-object v2, p0, Lcom/cerience/reader/pdf/Catalog;->dests:Lcom/cerience/reader/pdf/PDFDict;

    .line 91
    :cond_3
    iput-object v6, p0, Lcom/cerience/reader/pdf/Catalog;->nameTree:Lcom/cerience/reader/pdf/PDFDict;

    .line 92
    const-string v4, "/Names"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_4

    .line 93
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    const-string v4, "/Dests"

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_4

    move-object v4, v2

    .line 94
    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    iput-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->nameTree:Lcom/cerience/reader/pdf/PDFDict;

    .line 98
    :cond_4
    iput-object v6, p0, Lcom/cerience/reader/pdf/Catalog;->baseURI:Ljava/lang/String;

    .line 99
    const-string v4, "/URI"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_5

    .line 100
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    const-string v4, "/Base"

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v4, :cond_5

    move-object v4, v2

    .line 101
    check-cast v4, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->baseURI:Ljava/lang/String;

    .line 105
    :cond_5
    iput-object v6, p0, Lcom/cerience/reader/pdf/Catalog;->metadata:Lcom/cerience/reader/pdf/PDFStream;

    .line 106
    const-string v4, "/Metadata"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_6

    .line 107
    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    .end local v2    # "obj":Ljava/lang/Object;
    iput-object v2, p0, Lcom/cerience/reader/pdf/Catalog;->metadata:Lcom/cerience/reader/pdf/PDFStream;

    .line 111
    :cond_6
    iput-object v6, p0, Lcom/cerience/reader/pdf/Catalog;->outline:Lcom/cerience/reader/pdf/PDFDict;

    .line 112
    const-string v4, "/Outlines"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_7

    .line 113
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    iput-object v2, p0, Lcom/cerience/reader/pdf/Catalog;->outline:Lcom/cerience/reader/pdf/PDFDict;

    .line 117
    :cond_7
    iput-object v6, p0, Lcom/cerience/reader/pdf/Catalog;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    .line 118
    const-string v4, "/AcroForm"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_8

    .line 119
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj":Ljava/lang/Object;
    iput-object v2, p0, Lcom/cerience/reader/pdf/Catalog;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    .line 121
    new-instance v3, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 122
    .local v3, "pdfObj":Lcom/cerience/reader/pdf/PDFObject;
    const-string v4, "/AcroForm"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 123
    iget-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    instance-of v4, v4, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_8

    .line 124
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    const-string v5, "AcroFormRef"

    invoke-virtual {v4, v5, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 126
    .end local v3    # "pdfObj":Lcom/cerience/reader/pdf/PDFObject;
    :cond_8
    return-void
.end method

.method private findDestInTree(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;
    .locals 9
    .param p1, "tree"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    const/4 v8, 0x0

    .line 323
    const-string v7, "/Names"

    invoke-virtual {p1, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .local v6, "obj":Ljava/lang/Object;
    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v7, :cond_3

    move-object v5, v6

    .line 324
    check-cast v5, Lcom/cerience/reader/pdf/PDFArray;

    .line 325
    .local v5, "names":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v7

    if-lt v1, v7, :cond_0

    move-object v7, v8

    .line 358
    .end local v1    # "i":I
    .end local v5    # "names":Lcom/cerience/reader/pdf/PDFArray;
    :goto_1
    return-object v7

    .line 326
    .restart local v1    # "i":I
    .restart local v5    # "names":Lcom/cerience/reader/pdf/PDFArray;
    :cond_0
    invoke-virtual {v5, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v7, :cond_2

    move-object v7, v6

    .line 327
    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 328
    .local v0, "cmp":I
    if-nez v0, :cond_1

    .line 329
    add-int/lit8 v7, v1, 0x1

    invoke-virtual {v5, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    goto :goto_1

    .line 331
    :cond_1
    if-gez v0, :cond_2

    move-object v7, v8

    .line 332
    goto :goto_1

    .line 325
    .end local v0    # "cmp":I
    :cond_2
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 340
    .end local v1    # "i":I
    .end local v5    # "names":Lcom/cerience/reader/pdf/PDFArray;
    :cond_3
    const-string v7, "/Kids"

    invoke-virtual {p1, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v7, :cond_4

    move-object v3, v6

    .line 341
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    .line 342
    .local v3, "kids":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v7

    if-lt v1, v7, :cond_5

    .end local v1    # "i":I
    .end local v3    # "kids":Lcom/cerience/reader/pdf/PDFArray;
    :cond_4
    move-object v7, v8

    .line 358
    goto :goto_1

    .line 343
    .restart local v1    # "i":I
    .restart local v3    # "kids":Lcom/cerience/reader/pdf/PDFArray;
    :cond_5
    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v7, :cond_6

    move-object v2, v6

    .line 344
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .line 345
    .local v2, "kid":Lcom/cerience/reader/pdf/PDFDict;
    const-string v7, "/Limits"

    invoke-virtual {v2, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v7, :cond_6

    move-object v4, v6

    .line 346
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    .line 347
    .local v4, "limits":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v7, :cond_6

    move-object v7, v6

    .line 348
    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_6

    .line 349
    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v7, :cond_6

    move-object v7, v6

    .line 350
    check-cast v7, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v7

    if-gtz v7, :cond_6

    .line 351
    invoke-direct {p0, v2, p2}, Lcom/cerience/reader/pdf/Catalog;->findDestInTree(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    goto/16 :goto_1

    .line 342
    .end local v2    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    .end local v4    # "limits":Lcom/cerience/reader/pdf/PDFArray;
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private readPageInfo(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PageAttrs;II)V
    .locals 19
    .param p1, "pagesDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "attrs"    # Lcom/cerience/reader/pdf/PageAttrs;
    .param p3, "pageNumber"    # I
    .param p4, "offset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 401
    new-instance v8, Lcom/cerience/reader/pdf/PageAttrs;

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    invoke-direct {v8, v0, v1}, Lcom/cerience/reader/pdf/PageAttrs;-><init>(Lcom/cerience/reader/pdf/PageAttrs;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 404
    .local v8, "attrs1":Lcom/cerience/reader/pdf/PageAttrs;
    const-string v2, "/Kids"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .local v16, "obj":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v2, :cond_0

    .line 405
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Kids object (page "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v4, p4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") is wrong type"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_0
    move-object/from16 v12, v16

    .line 407
    check-cast v12, Lcom/cerience/reader/pdf/PDFArray;

    .line 408
    .local v12, "kids":Lcom/cerience/reader/pdf/PDFArray;
    const-string v2, "/Count"

    move-object/from16 v0, p1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v14

    .line 409
    .local v14, "numLeafNodes":I
    invoke-virtual {v12}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v13

    .line 410
    .local v13, "numKids":I
    if-ne v13, v14, :cond_3

    .line 412
    sub-int v2, p3, p4

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v12, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_1

    move-object/from16 v6, v16

    .line 413
    check-cast v6, Lcom/cerience/reader/pdf/PDFDict;

    .line 414
    .local v6, "kid":Lcom/cerience/reader/pdf/PDFDict;
    const-string v2, "/Page"

    invoke-virtual {v6, v2}, Lcom/cerience/reader/pdf/PDFDict;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 415
    new-instance v7, Lcom/cerience/reader/pdf/PageAttrs;

    invoke-direct {v7, v8, v6}, Lcom/cerience/reader/pdf/PageAttrs;-><init>(Lcom/cerience/reader/pdf/PageAttrs;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 416
    .local v7, "attrs2":Lcom/cerience/reader/pdf/PageAttrs;
    sub-int v2, p3, p4

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v12, v2}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v11

    .line 417
    .local v11, "kidRef":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    move-object/from16 v18, v0

    new-instance v2, Lcom/cerience/reader/pdf/Page;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Catalog;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object v5, v11

    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v4, p3

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/Page;-><init>(Lcom/cerience/reader/pdf/XRef;ILcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PageAttrs;)V

    add-int/lit8 v3, p3, -0x1

    move-object/from16 v0, v18

    invoke-virtual {v0, v2, v3}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    .line 471
    .end local v6    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    .end local v7    # "attrs2":Lcom/cerience/reader/pdf/PageAttrs;
    .end local v11    # "kidRef":Ljava/lang/Object;
    :cond_1
    :goto_0
    return-void

    .line 420
    .restart local v6    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    :cond_2
    add-int/lit8 v2, p3, -0x1

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-direct {v0, v6, v8, v1, v2}, Lcom/cerience/reader/pdf/Catalog;->readPageInfo(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PageAttrs;II)V

    goto :goto_0

    .line 426
    .end local v6    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    :cond_3
    const/16 v17, 0x0

    .line 429
    .local v17, "pageCount":I
    const/4 v9, 0x1

    .line 430
    .local v9, "doOuterLoop":Z
    :cond_4
    :goto_1
    if-eqz v9, :cond_1

    .line 432
    const/4 v9, 0x0

    .line 433
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_2
    invoke-virtual {v12}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v10, v2, :cond_4

    .line 434
    invoke-virtual {v12, v10}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_a

    move-object/from16 v6, v16

    .line 435
    check-cast v6, Lcom/cerience/reader/pdf/PDFDict;

    .line 436
    .restart local v6    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    const-string v2, "/Page"

    invoke-virtual {v6, v2}, Lcom/cerience/reader/pdf/PDFDict;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 437
    add-int/lit8 v17, v17, 0x1

    .line 438
    move/from16 v0, v17

    move/from16 v1, p3

    if-ne v0, v1, :cond_9

    .line 440
    new-instance v7, Lcom/cerience/reader/pdf/PageAttrs;

    invoke-direct {v7, v8, v6}, Lcom/cerience/reader/pdf/PageAttrs;-><init>(Lcom/cerience/reader/pdf/PageAttrs;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 441
    .restart local v7    # "attrs2":Lcom/cerience/reader/pdf/PageAttrs;
    invoke-virtual {v12, v10}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/cerience/reader/pdf/PDFRef;

    .line 442
    .local v11, "kidRef":Lcom/cerience/reader/pdf/PDFRef;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    move-object/from16 v18, v0

    new-instance v2, Lcom/cerience/reader/pdf/Page;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Catalog;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object v5, v11

    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    move/from16 v4, p3

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/pdf/Page;-><init>(Lcom/cerience/reader/pdf/XRef;ILcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PageAttrs;)V

    add-int/lit8 v3, p3, -0x1

    move-object/from16 v0, v18

    invoke-virtual {v0, v2, v3}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    goto :goto_1

    .line 447
    .end local v7    # "attrs2":Lcom/cerience/reader/pdf/PageAttrs;
    .end local v11    # "kidRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_5
    const-string v2, "/Count"

    invoke-virtual {v6, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v2, v0, Ljava/lang/Number;

    if-nez v2, :cond_6

    .line 448
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    .line 449
    const-string v3, "Page count in page kids object is wrong type"

    .line 448
    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_6
    move-object/from16 v2, v16

    .line 451
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v15

    .line 452
    .local v15, "numPages":I
    add-int v2, v17, v15

    move/from16 v0, p3

    if-lt v2, v0, :cond_8

    .line 453
    const-string v2, "/Kids"

    invoke-virtual {v6, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_7

    move-object/from16 v12, v16

    .line 454
    check-cast v12, Lcom/cerience/reader/pdf/PDFArray;

    .line 455
    const/4 v9, 0x1

    .line 456
    goto/16 :goto_1

    .line 458
    :cond_7
    new-instance v2, Lcom/cerience/reader/pdf/SyntaxException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Kids object (page "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v4, v17, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") is wrong type"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 462
    :cond_8
    add-int v17, v17, v15

    .line 433
    .end local v6    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    .end local v15    # "numPages":I
    :cond_9
    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_2

    .line 466
    :cond_a
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Kid object (page "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v4, v17, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") is wrong type"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_3
.end method


# virtual methods
.method calcPrevPages(Lcom/cerience/reader/pdf/PDFRef;)I
    .locals 11
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 213
    const/4 v8, 0x0

    .line 214
    .local v8, "pageCount":I
    iget-object v9, p0, Lcom/cerience/reader/pdf/Catalog;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v9, p1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v7

    .local v7, "obj":Ljava/lang/Object;
    instance-of v9, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v9, :cond_0

    .line 215
    const/4 v9, 0x0

    .line 260
    :goto_0
    return v9

    :cond_0
    move-object v0, v7

    .line 216
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 218
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v9, "/Parent"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v9, v7, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v9, :cond_1

    .line 219
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-virtual {p0, v7}, Lcom/cerience/reader/pdf/Catalog;->calcPrevPages(Lcom/cerience/reader/pdf/PDFRef;)I

    move-result v9

    add-int/2addr v8, v9

    .line 220
    const-string v9, "/Parent"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj":Ljava/lang/Object;
    instance-of v9, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v9, :cond_1

    move-object v0, v7

    .line 221
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 223
    const-string v9, "/Kids"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    .line 224
    .local v4, "kids":Lcom/cerience/reader/pdf/PDFArray;
    const-string v9, "/Count"

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 225
    .local v6, "numLeafNodes":I
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    .line 226
    .local v5, "numKids":I
    if-ne v5, v6, :cond_4

    .line 228
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v5, :cond_2

    .end local v1    # "i":I
    .end local v4    # "kids":Lcom/cerience/reader/pdf/PDFArray;
    .end local v5    # "numKids":I
    .end local v6    # "numLeafNodes":I
    :cond_1
    move v9, v8

    .line 260
    goto :goto_0

    .line 230
    .restart local v1    # "i":I
    .restart local v4    # "kids":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v5    # "numKids":I
    .restart local v6    # "numLeafNodes":I
    :cond_2
    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .line 231
    .local v3, "kidRef":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v9

    if-eqz v9, :cond_3

    move v9, v8

    .line 232
    goto :goto_0

    .line 233
    :cond_3
    add-int/lit8 v8, v8, 0x1

    .line 228
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 237
    .end local v1    # "i":I
    .end local v3    # "kidRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_4
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, v5, :cond_1

    .line 239
    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .line 240
    .restart local v3    # "kidRef":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/PDFRef;->equals(Lcom/cerience/reader/pdf/PDFRef;)Z

    move-result v9

    if-eqz v9, :cond_5

    move v9, v8

    .line 241
    goto :goto_0

    .line 243
    :cond_5
    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v9, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v9, :cond_6

    move-object v2, v7

    .line 244
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .line 245
    .local v2, "kid":Lcom/cerience/reader/pdf/PDFDict;
    const-string v9, "/Page"

    invoke-virtual {v2, v9}, Lcom/cerience/reader/pdf/PDFDict;->is(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 246
    add-int/lit8 v8, v8, 0x1

    .line 237
    .end local v2    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    :cond_6
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 249
    .restart local v2    # "kid":Lcom/cerience/reader/pdf/PDFDict;
    :cond_7
    const-string v9, "/Count"

    invoke-virtual {v2, v9}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v9, v7, Ljava/lang/Number;

    if-nez v9, :cond_8

    .line 250
    new-instance v9, Lcom/cerience/reader/pdf/SyntaxException;

    .line 251
    const-string v10, "Page count in page kids object is wrong type"

    .line 250
    invoke-direct {v9, v10}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v9

    :cond_8
    move-object v9, v7

    .line 253
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    add-int/2addr v8, v9

    goto :goto_3
.end method

.method findDest(Ljava/lang/String;)Lcom/cerience/reader/pdf/LinkDest;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v6, -0x1

    .line 273
    const/4 v3, 0x0

    .line 274
    .local v3, "obj":Ljava/lang/Object;
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->dests:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    .line 275
    const-string v4, "/"

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 276
    move-object v2, p1

    .line 280
    .local v2, "name1":Ljava/lang/String;
    :goto_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->dests:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v4, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 282
    .end local v2    # "name1":Ljava/lang/String;
    .end local v3    # "obj":Ljava/lang/Object;
    :cond_0
    if-nez v3, :cond_6

    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->nameTree:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_6

    .line 283
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->nameTree:Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {p0, v4, p1}, Lcom/cerience/reader/pdf/Catalog;->findDestInTree(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj":Ljava/lang/Object;
    move-object v4, v3

    .line 285
    .end local v3    # "obj":Ljava/lang/Object;
    :goto_1
    if-nez v4, :cond_2

    .line 286
    const/4 v0, 0x0

    .line 308
    :goto_2
    return-object v0

    .line 278
    .restart local v3    # "obj":Ljava/lang/Object;
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v2

    .restart local v2    # "name1":Ljava/lang/String;
    goto :goto_0

    .line 290
    .end local v2    # "name1":Ljava/lang/String;
    .end local v3    # "obj":Ljava/lang/Object;
    :cond_2
    const/4 v0, 0x0

    .line 292
    .local v0, "dest":Lcom/cerience/reader/pdf/LinkDest;
    :try_start_0
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v5, :cond_3

    .line 293
    new-instance v0, Lcom/cerience/reader/pdf/LinkDest;

    .end local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    invoke-direct {v0, v4}, Lcom/cerience/reader/pdf/LinkDest;-><init>(Lcom/cerience/reader/pdf/PDFArray;)V

    .line 294
    .restart local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    goto :goto_2

    :cond_3
    instance-of v5, v4, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_5

    .line 295
    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    const-string v5, "/D"

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_4

    .line 296
    new-instance v0, Lcom/cerience/reader/pdf/LinkDest;

    .end local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    .end local v3    # "obj":Ljava/lang/Object;
    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/LinkDest;-><init>(Lcom/cerience/reader/pdf/PDFArray;)V

    .line 297
    .restart local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    goto :goto_2

    .line 298
    .restart local v3    # "obj":Ljava/lang/Object;
    :cond_4
    const/4 v4, -0x1

    const-string v5, "Bad named destination value"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 303
    .end local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    .end local v3    # "obj":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 304
    .local v1, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 305
    const/4 v0, 0x0

    .restart local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    goto :goto_2

    .line 301
    .end local v1    # "exc":Lcom/cerience/reader/pdf/SyntaxException;
    :cond_5
    const/4 v4, -0x1

    :try_start_1
    const-string v5, "Bad named destination value"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V
    :try_end_1
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .end local v0    # "dest":Lcom/cerience/reader/pdf/LinkDest;
    :cond_6
    move-object v4, v3

    goto :goto_1
.end method

.method findPage(Lcom/cerience/reader/pdf/PDFRef;)I
    .locals 4
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 199
    const/4 v1, 0x0

    .line 201
    .local v1, "pageNumber":I
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/Catalog;->calcPrevPages(Lcom/cerience/reader/pdf/PDFRef;)I
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    add-int/lit8 v1, v2, 0x1

    .line 205
    :goto_0
    return v1

    .line 202
    :catch_0
    move-exception v0

    .line 203
    .local v0, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    const/4 v2, -0x1

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method getAcroForm()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 386
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->acroForm:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getBaseURI()Ljava/lang/String;
    .locals 1

    .prologue
    .line 154
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->baseURI:Ljava/lang/String;

    return-object v0
.end method

.method getDests()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 365
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->dests:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getNameTree()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 372
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->nameTree:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getNumPages()I
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method getOutline()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 379
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->outline:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getPage(I)Lcom/cerience/reader/pdf/Page;
    .locals 4
    .param p1, "i"    # I

    .prologue
    .line 139
    iget-object v1, p0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v1, p1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    add-int/lit8 v2, p1, -0x1

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 142
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/Catalog;->pagesDict:Lcom/cerience/reader/pdf/PDFDict;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, p1, v3}, Lcom/cerience/reader/pdf/Catalog;->readPageInfo(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PageAttrs;II)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/Catalog;->pages:Ljava/util/Vector;

    add-int/lit8 v2, p1, -0x1

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/pdf/Page;

    return-object v1

    .line 143
    :catch_0
    move-exception v0

    .line 144
    .local v0, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    const/4 v1, -0x1

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method getStructTreeRoot()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 190
    iget-object v0, p0, Lcom/cerience/reader/pdf/Catalog;->structTreeRoot:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method readMetadata()Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v7, -0x1

    .line 168
    iget-object v5, p0, Lcom/cerience/reader/pdf/Catalog;->metadata:Lcom/cerience/reader/pdf/PDFStream;

    instance-of v5, v5, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v5, :cond_0

    .line 169
    const/4 v5, 0x0

    .line 183
    :goto_0
    return-object v5

    .line 171
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/pdf/Catalog;->metadata:Lcom/cerience/reader/pdf/PDFStream;

    .line 172
    .local v4, "str":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v1

    .line 173
    .local v1, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v5, "/Subtype"

    invoke-virtual {v1, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj":Ljava/lang/Object;
    const-string v5, "/XML"

    if-eq v2, v5, :cond_1

    .line 174
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Unknown Metadata type: \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 175
    instance-of v6, v2, Ljava/lang/String;

    if-eqz v6, :cond_2

    check-cast v2, Ljava/lang/String;

    .end local v2    # "obj":Ljava/lang/Object;
    :goto_1
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 174
    invoke-static {v7, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 177
    :cond_1
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 178
    .local v3, "s":Ljava/lang/StringBuffer;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 179
    :goto_2
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getChar()I

    move-result v0

    .local v0, "c":I
    if-ne v0, v7, :cond_3

    .line 182
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 183
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 175
    .end local v0    # "c":I
    .end local v3    # "s":Ljava/lang/StringBuffer;
    .restart local v2    # "obj":Ljava/lang/Object;
    :cond_2
    const-string v2, "???"

    goto :goto_1

    .line 180
    .end local v2    # "obj":Ljava/lang/Object;
    .restart local v0    # "c":I
    .restart local v3    # "s":Ljava/lang/StringBuffer;
    :cond_3
    int-to-char v5, v0

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_2
.end method
