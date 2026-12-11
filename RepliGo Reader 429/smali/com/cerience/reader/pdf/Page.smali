.class public Lcom/cerience/reader/pdf/Page;
.super Ljava/lang/Object;
.source "Page.java"


# static fields
.field static final PAGEOBJSIZE:I = 0x4b0


# instance fields
.field private annotList:Lcom/cerience/reader/pdf/Annots;

.field private annots:Ljava/lang/Object;

.field private attrs:Lcom/cerience/reader/pdf/PageAttrs;

.field private contents:Ljava/lang/Object;

.field private num:I

.field private ref:Lcom/cerience/reader/pdf/PDFRef;

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;ILcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PageAttrs;)V
    .locals 3
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "numA"    # I
    .param p3, "refA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p4, "pageDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p5, "attrsA"    # Lcom/cerience/reader/pdf/PageAttrs;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/pdf/SyntaxException;
        }
    .end annotation

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/cerience/reader/pdf/Page;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 47
    iput p2, p0, Lcom/cerience/reader/pdf/Page;->num:I

    .line 48
    iput-object p3, p0, Lcom/cerience/reader/pdf/Page;->ref:Lcom/cerience/reader/pdf/PDFRef;

    .line 51
    iput-object p5, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    .line 54
    const-string v0, "/Annots"

    invoke-virtual {p4, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    .line 55
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-nez v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v0, :cond_0

    .line 57
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 58
    new-instance v0, Lcom/cerience/reader/pdf/SyntaxException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Page annotations object (page "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/cerience/reader/pdf/Page;->num:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 59
    const-string v2, ") is wrong type"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_0
    const-string v0, "/Contents"

    invoke-virtual {p4, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    .line 64
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-nez v0, :cond_1

    .line 65
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v0, :cond_1

    .line 66
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 67
    new-instance v0, Lcom/cerience/reader/pdf/SyntaxException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Page contents object (page "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/cerience/reader/pdf/Page;->num:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 68
    const-string v2, ") is wrong type"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 67
    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/SyntaxException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_1
    return-void
.end method


# virtual methods
.method public clearAnnotsList()V
    .locals 1

    .prologue
    .line 219
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    .line 220
    return-void
.end method

.method display(Lcom/cerience/reader/pdf/OutputDev;IIIZZZLcom/cerience/reader/pdf/Catalog;)V
    .locals 13
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "hDPI"    # I
    .param p3, "vDPI"    # I
    .param p4, "rotate"    # I
    .param p5, "useMediaBox"    # Z
    .param p6, "crop"    # Z
    .param p7, "printing"    # Z
    .param p8, "catalog"    # Lcom/cerience/reader/pdf/Catalog;

    .prologue
    .line 250
    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v11, p7

    move-object/from16 v12, p8

    invoke-virtual/range {v0 .. v12}, Lcom/cerience/reader/pdf/Page;->displaySlice(Lcom/cerience/reader/pdf/OutputDev;IIIZZIIIIZLcom/cerience/reader/pdf/Catalog;)V

    .line 252
    return-void
.end method

.method displaySlice(Lcom/cerience/reader/pdf/OutputDev;IIIZZIIIIZLcom/cerience/reader/pdf/Catalog;)V
    .locals 18
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "hDPI"    # I
    .param p3, "vDPI"    # I
    .param p4, "rotate"    # I
    .param p5, "useMediaBox"    # Z
    .param p6, "crop"    # Z
    .param p7, "sliceX"    # I
    .param p8, "sliceY"    # I
    .param p9, "sliceW"    # I
    .param p10, "sliceH"    # I
    .param p11, "printing"    # Z
    .param p12, "catalog"    # Lcom/cerience/reader/pdf/Catalog;

    .prologue
    .line 271
    move-object/from16 v1, p1

    move-object/from16 v2, p0

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    invoke-virtual/range {v1 .. v13}, Lcom/cerience/reader/pdf/OutputDev;->checkPageSlice(Lcom/cerience/reader/pdf/Page;IIIZZIIIIZLcom/cerience/reader/pdf/Catalog;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 318
    :cond_0
    :goto_0
    return-void

    .line 275
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Page;->getRotate()I

    move-result v1

    add-int p4, p4, v1

    .line 276
    const/16 v1, 0x168

    move/from16 v0, p4

    if-lt v0, v1, :cond_7

    .line 277
    move/from16 v0, p4

    add-int/lit16 v0, v0, -0x168

    move/from16 p4, v0

    .line 282
    :cond_2
    :goto_1
    new-instance v11, Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-direct {v11}, Lcom/cerience/reader/pdf/PDFRectangle;-><init>()V

    .line 283
    .local v11, "box":Lcom/cerience/reader/pdf/PDFRectangle;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v6

    move-object/from16 v1, p0

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v12, p6

    invoke-virtual/range {v1 .. v12}, Lcom/cerience/reader/pdf/Page;->makeBox(IIIZZIIIILcom/cerience/reader/pdf/PDFRectangle;Z)Z

    move-result p6

    .line 284
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Page;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v15

    .line 286
    .local v15, "cropBox":Lcom/cerience/reader/pdf/PDFRectangle;
    new-instance v4, Lcom/cerience/reader/pdf/Gfx;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Page;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/pdf/Page;->num:I

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PageAttrs;->getResourceDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v8

    if-eqz p6, :cond_8

    move-object v12, v15

    :goto_2
    move-object/from16 v6, p1

    move/from16 v9, p2

    move/from16 v10, p3

    move/from16 v13, p4

    invoke-direct/range {v4 .. v13}, Lcom/cerience/reader/pdf/Gfx;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/OutputDev;ILcom/cerience/reader/pdf/PDFDict;IILcom/cerience/reader/pdf/PDFRectangle;Lcom/cerience/reader/pdf/PDFRectangle;I)V

    .line 287
    .local v4, "gfx":Lcom/cerience/reader/pdf/Gfx;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/OutputDev;->cancelled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 290
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    move-object/from16 v17, v0

    .local v17, "obj":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v1, :cond_3

    .line 291
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Page;->xref:Lcom/cerience/reader/pdf/XRef;

    check-cast v17, Lcom/cerience/reader/pdf/PDFRef;

    .end local v17    # "obj":Ljava/lang/Object;
    move-object/from16 v0, v17

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v17

    .line 293
    .restart local v17    # "obj":Ljava/lang/Object;
    :cond_3
    if-eqz v17, :cond_4

    .line 294
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/Gfx;->saveState()V

    .line 295
    move-object/from16 v0, v17

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/Gfx;->display(Ljava/lang/Object;)V

    .line 296
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 299
    :cond_4
    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/OutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v1, :cond_6

    move-object/from16 v0, p1

    iget-object v1, v0, Lcom/cerience/reader/pdf/OutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-boolean v1, v1, Lcom/cerience/reader/pdf/CpdfRender;->bLoadPageCancelled:Z

    if-nez v1, :cond_6

    .line 301
    new-instance v1, Lcom/cerience/reader/pdf/Annots;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Page;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Page;->getAnnots()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v0, p12

    invoke-direct {v1, v2, v0, v3}, Lcom/cerience/reader/pdf/Annots;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Catalog;Ljava/lang/Object;)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    .line 302
    invoke-virtual/range {p12 .. p12}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v1

    instance-of v1, v1, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v1, :cond_9

    invoke-virtual/range {p12 .. p12}, Lcom/cerience/reader/pdf/Catalog;->getAcroForm()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v14

    .line 303
    .local v14, "acroForm":Lcom/cerience/reader/pdf/PDFDict;
    :goto_3
    if-eqz v14, :cond_5

    .line 304
    const-string v1, "/NeedAppearances"

    invoke-virtual {v14, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .line 305
    move-object/from16 v0, v17

    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_5

    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 306
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    invoke-virtual {v1, v14}, Lcom/cerience/reader/pdf/Annots;->generateAppearances(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 309
    :cond_5
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Annots;->getNumAnnots()I

    move-result v1

    if-lez v1, :cond_6

    .line 310
    const/16 v16, 0x0

    .local v16, "i":I
    :goto_4
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Annots;->getNumAnnots()I

    move-result v1

    move/from16 v0, v16

    if-lt v0, v1, :cond_a

    .line 313
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/OutputDev;->dump()V

    .line 317
    .end local v14    # "acroForm":Lcom/cerience/reader/pdf/PDFDict;
    .end local v16    # "i":I
    :cond_6
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/Gfx;->done()V

    goto/16 :goto_0

    .line 278
    .end local v4    # "gfx":Lcom/cerience/reader/pdf/Gfx;
    .end local v11    # "box":Lcom/cerience/reader/pdf/PDFRectangle;
    .end local v15    # "cropBox":Lcom/cerience/reader/pdf/PDFRectangle;
    .end local v17    # "obj":Ljava/lang/Object;
    :cond_7
    if-gez p4, :cond_2

    .line 279
    move/from16 v0, p4

    add-int/lit16 v0, v0, 0x168

    move/from16 p4, v0

    goto/16 :goto_1

    .line 286
    .restart local v11    # "box":Lcom/cerience/reader/pdf/PDFRectangle;
    .restart local v15    # "cropBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :cond_8
    const/4 v12, 0x0

    goto/16 :goto_2

    .line 302
    .restart local v4    # "gfx":Lcom/cerience/reader/pdf/Gfx;
    .restart local v17    # "obj":Ljava/lang/Object;
    :cond_9
    const/4 v14, 0x0

    goto :goto_3

    .line 311
    .restart local v14    # "acroForm":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v16    # "i":I
    :cond_a
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    move/from16 v0, v16

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/Annots;->getAnnot(I)Lcom/cerience/reader/pdf/Annot;

    move-result-object v1

    move/from16 v0, p11

    invoke-virtual {v1, v4, v0}, Lcom/cerience/reader/pdf/Annot;->draw(Lcom/cerience/reader/pdf/Gfx;Z)V

    .line 310
    add-int/lit8 v16, v16, 0x1

    goto :goto_4
.end method

.method public getAnnots()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 202
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/Page;->xref:Lcom/cerience/reader/pdf/XRef;

    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    goto :goto_0
.end method

.method public getAnnotsList()Lcom/cerience/reader/pdf/Annots;
    .locals 1

    .prologue
    .line 215
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annotList:Lcom/cerience/reader/pdf/Annots;

    return-object v0
.end method

.method getAnnotsNF()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 206
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    return-object v0
.end method

.method getArtBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getArtBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    return-object v0
.end method

.method getBleedBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getBleedBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    return-object v0
.end method

.method getBoxColorInfo()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 144
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getBoxColorInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getContents()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 233
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    .line 234
    iget-object v1, p0, Lcom/cerience/reader/pdf/Page;->xref:Lcom/cerience/reader/pdf/XRef;

    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    .line 233
    :goto_0
    return-object v0

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    goto :goto_0
.end method

.method getContentsNF()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 238
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->contents:Ljava/lang/Object;

    return-object v0
.end method

.method getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 81
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    return-object v0
.end method

.method getCropHeight()I
    .locals 2

    .prologue
    .line 117
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PageAttrs;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    sub-int/2addr v0, v1

    return v0
.end method

.method getCropWidth()I
    .locals 2

    .prologue
    .line 109
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PageAttrs;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    sub-int/2addr v0, v1

    return v0
.end method

.method getDefaultCTM(IIIZZ)[I
    .locals 9
    .param p1, "hDPI"    # I
    .param p2, "vDPI"    # I
    .param p3, "rotate"    # I
    .param p4, "useMediaBox"    # Z
    .param p5, "upsideDown"    # Z

    .prologue
    const/4 v8, 0x6

    .line 456
    new-array v6, v8, [I

    .line 460
    .local v6, "ctm":[I
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Page;->getRotate()I

    move-result v1

    add-int/2addr p3, v1

    .line 461
    const/16 v1, 0x168

    if-lt p3, v1, :cond_1

    .line 462
    add-int/lit16 p3, p3, -0x168

    .line 466
    :cond_0
    :goto_0
    new-instance v0, Lcom/cerience/reader/pdf/GfxState;

    .line 467
    if-eqz p4, :cond_2

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Page;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v3

    :goto_1
    move v1, p1

    move v2, p2

    move v4, p3

    move v5, p5

    .line 466
    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/GfxState;-><init>(IILcom/cerience/reader/pdf/PDFRectangle;IZ)V

    .line 469
    .local v0, "state":Lcom/cerience/reader/pdf/GfxState;
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_2
    if-lt v7, v8, :cond_3

    .line 472
    return-object v6

    .line 463
    .end local v0    # "state":Lcom/cerience/reader/pdf/GfxState;
    .end local v7    # "i":I
    :cond_1
    if-gez p3, :cond_0

    .line 464
    add-int/lit16 p3, p3, 0x168

    goto :goto_0

    .line 467
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Page;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v3

    goto :goto_1

    .line 470
    .restart local v0    # "state":Lcom/cerience/reader/pdf/GfxState;
    .restart local v7    # "i":I
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v1

    aget v1, v1, v7

    aput v1, v6, v7

    .line 469
    add-int/lit8 v7, v7, 0x1

    goto :goto_2
.end method

.method getGroup()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 148
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getGroup()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getLastModified()Ljava/lang/String;
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getLastModified()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getLinks(Lcom/cerience/reader/pdf/Catalog;)Lcom/cerience/reader/pdf/Links;
    .locals 3
    .param p1, "catalog"    # Lcom/cerience/reader/pdf/Catalog;

    .prologue
    .line 226
    new-instance v0, Lcom/cerience/reader/pdf/Links;

    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Page;->getAnnots()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/Catalog;->getBaseURI()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/Links;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    return-object v0
.end method

.method getMediaHeight()I
    .locals 2

    .prologue
    .line 101
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PageAttrs;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    sub-int/2addr v0, v1

    return v0
.end method

.method getMediaWidth()I
    .locals 2

    .prologue
    .line 93
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    iget v0, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iget-object v1, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PageAttrs;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    sub-int/2addr v0, v1

    return v0
.end method

.method getMetadata()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 152
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getMetadata()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    return-object v0
.end method

.method public getNum()I
    .locals 1

    .prologue
    .line 73
    iget v0, p0, Lcom/cerience/reader/pdf/Page;->num:I

    return v0
.end method

.method getParentRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 183
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    iget-object v0, v0, Lcom/cerience/reader/pdf/PageAttrs;->parentRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method getPieceInfo()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 156
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getPieceInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 179
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->ref:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getResourceDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 167
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getResourceDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getResourceRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 171
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    iget-object v0, v0, Lcom/cerience/reader/pdf/PageAttrs;->resourceRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getRotate()I
    .locals 1

    .prologue
    .line 136
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getRotate()I

    move-result v0

    return v0
.end method

.method getSeparationInfo()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 160
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getSeparationInfo()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method getStructParents()I
    .locals 1

    .prologue
    .line 191
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    iget v0, v0, Lcom/cerience/reader/pdf/PageAttrs;->structParents:I

    return v0
.end method

.method public getTabs()Ljava/lang/String;
    .locals 1

    .prologue
    .line 195
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    iget-object v0, v0, Lcom/cerience/reader/pdf/PageAttrs;->tabs:Ljava/lang/String;

    return-object v0
.end method

.method getTrimBox()Lcom/cerience/reader/pdf/PDFRectangle;
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->getTrimBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v0

    return-object v0
.end method

.method hasStructParents()Z
    .locals 2

    .prologue
    .line 187
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    iget v0, v0, Lcom/cerience/reader/pdf/PageAttrs;->structParents:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method inheritedResources()Z
    .locals 1

    .prologue
    .line 175
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    iget-boolean v0, v0, Lcom/cerience/reader/pdf/PageAttrs;->inheritedResources:Z

    return v0
.end method

.method isCropped()Z
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/cerience/reader/pdf/Page;->attrs:Lcom/cerience/reader/pdf/PageAttrs;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PageAttrs;->isCropped()Z

    move-result v0

    return v0
.end method

.method makeBox(IIIZZIIIILcom/cerience/reader/pdf/PDFRectangle;Z)Z
    .locals 5
    .param p1, "hDPI"    # I
    .param p2, "vDPI"    # I
    .param p3, "rotate"    # I
    .param p4, "useMediaBox"    # Z
    .param p5, "upsideDown"    # Z
    .param p6, "sliceX"    # I
    .param p7, "sliceY"    # I
    .param p8, "sliceW"    # I
    .param p9, "sliceH"    # I
    .param p10, "box"    # Lcom/cerience/reader/pdf/PDFRectangle;
    .param p11, "crop"    # Z

    .prologue
    .line 331
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Page;->getMediaBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v2

    .line 332
    .local v2, "mediaBox":Lcom/cerience/reader/pdf/PDFRectangle;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Page;->getCropBox()Lcom/cerience/reader/pdf/PDFRectangle;

    move-result-object v1

    .line 333
    .local v1, "cropBox":Lcom/cerience/reader/pdf/PDFRectangle;
    if-ltz p8, :cond_8

    if-ltz p9, :cond_8

    .line 334
    if-eqz p4, :cond_0

    move-object v0, v2

    .line 335
    .local v0, "baseBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :goto_0
    const/16 v3, 0x5a

    if-ne p3, v3, :cond_2

    .line 336
    if-eqz p5, :cond_1

    .line 337
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p1

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 338
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 343
    :goto_1
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    mul-int/lit8 v4, p6, 0x48

    div-int/2addr v4, p1

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 344
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    add-int v4, p6, p8

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p1

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    .line 435
    .end local v0    # "baseBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :goto_2
    return p11

    :cond_0
    move-object v0, v1

    .line 334
    goto :goto_0

    .line 340
    .restart local v0    # "baseBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :cond_1
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 341
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    goto :goto_1

    .line 345
    :cond_2
    const/16 v3, 0xb4

    if-ne p3, v3, :cond_4

    .line 346
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    add-int v4, p6, p8

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p1

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 347
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    mul-int/lit8 v4, p6, 0x48

    div-int/2addr v4, p1

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 348
    if-eqz p5, :cond_3

    .line 349
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 350
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto :goto_2

    .line 352
    :cond_3
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 353
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto :goto_2

    .line 355
    :cond_4
    const/16 v3, 0x10e

    if-ne p3, v3, :cond_6

    .line 356
    if-eqz p5, :cond_5

    .line 357
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 358
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 363
    :goto_3
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    add-int v4, p6, p8

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p1

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 364
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    mul-int/lit8 v4, p6, 0x48

    div-int/2addr v4, p1

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto :goto_2

    .line 360
    :cond_5
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 361
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    goto :goto_3

    .line 366
    :cond_6
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    mul-int/lit8 v4, p6, 0x48

    div-int/2addr v4, p1

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 367
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    add-int v4, p6, p8

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p1

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 368
    if-eqz p5, :cond_7

    .line 369
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 370
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    sub-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto/16 :goto_2

    .line 372
    :cond_7
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    mul-int/lit8 v4, p7, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 373
    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    add-int v4, p7, p9

    mul-int/lit8 v4, v4, 0x48

    div-int/2addr v4, p2

    add-int/2addr v3, v4

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto/16 :goto_2

    .line 422
    .end local v0    # "baseBox":Lcom/cerience/reader/pdf/PDFRectangle;
    :cond_8
    if-eqz p4, :cond_9

    .line 423
    iget v3, v2, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 424
    iget v3, v2, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 425
    iget v3, v2, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 426
    iget v3, v2, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    goto/16 :goto_2

    .line 428
    :cond_9
    iget v3, v1, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    .line 429
    iget v3, v1, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    .line 430
    iget v3, v1, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    .line 431
    iget v3, v1, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iput v3, p10, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    .line 432
    const/16 p11, 0x0

    goto/16 :goto_2
.end method

.method processLinks(Lcom/cerience/reader/pdf/OutputDev;Lcom/cerience/reader/pdf/Catalog;)V
    .locals 3
    .param p1, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p2, "catalog"    # Lcom/cerience/reader/pdf/Catalog;

    .prologue
    .line 442
    invoke-virtual {p0, p2}, Lcom/cerience/reader/pdf/Page;->getLinks(Lcom/cerience/reader/pdf/Catalog;)Lcom/cerience/reader/pdf/Links;

    move-result-object v1

    .line 443
    .local v1, "links":Lcom/cerience/reader/pdf/Links;
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/Links;->getNumLinks()I

    move-result v2

    if-lt v0, v2, :cond_0

    .line 446
    return-void

    .line 444
    :cond_0
    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/Links;->getLink(I)Lcom/cerience/reader/pdf/Link;

    move-result-object v2

    invoke-virtual {p1, v2, p2}, Lcom/cerience/reader/pdf/OutputDev;->processLink(Lcom/cerience/reader/pdf/Link;Lcom/cerience/reader/pdf/Catalog;)V

    .line 443
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method setAnnotsRef(Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 211
    iput-object p1, p0, Lcom/cerience/reader/pdf/Page;->annots:Ljava/lang/Object;

    .line 212
    return-void
.end method
