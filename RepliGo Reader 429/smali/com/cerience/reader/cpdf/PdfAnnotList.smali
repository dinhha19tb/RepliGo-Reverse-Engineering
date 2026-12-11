.class public Lcom/cerience/reader/cpdf/PdfAnnotList;
.super Ljava/lang/Object;
.source "PdfAnnotList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable",
        "<",
        "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
        ">;"
    }
.end annotation


# static fields
.field private static enabled:Z


# instance fields
.field private emptyVector:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;"
        }
    .end annotation
.end field

.field private hashtable:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;>;"
        }
    .end annotation
.end field

.field private modified:Z

.field private pageIteratorNum:I

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field private userGroupNum:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 36
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 1
    .param p1, "pdfRenderA"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 40
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    .line 41
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->emptyVector:Ljava/util/Vector;

    .line 42
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/cpdf/PdfAnnotList;)Ljava/util/Hashtable;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    return-object v0
.end method

.method private filterDisplayAnnots(Ljava/util/Vector;)Ljava/util/Vector;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;"
        }
    .end annotation

    .prologue
    .line 390
    .local p1, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    .line 391
    .local v2, "displayables":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v1

    .line 392
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v1, :cond_0

    .line 397
    return-object v2

    .line 393
    :cond_0
    invoke-virtual {p1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 394
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDisplayable()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 395
    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 392
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public static isEnabled()Z
    .locals 1

    .prologue
    .line 60
    sget-boolean v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    return v0
.end method

.method public static setEnabled(Z)V
    .locals 0
    .param p0, "enabledA"    # Z

    .prologue
    .line 56
    sput-boolean p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    .line 57
    return-void
.end method


# virtual methods
.method public addPageAnnotObjs(ILcom/cerience/reader/cpdf/PdfForm;)V
    .locals 25
    .param p1, "pageNum"    # I
    .param p2, "pdfForm"    # Lcom/cerience/reader/cpdf/PdfForm;

    .prologue
    .line 264
    sget-boolean v22, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v22, :cond_1

    .line 353
    :cond_0
    :goto_0
    return-void

    .line 273
    :cond_1
    :try_start_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v16

    .line 274
    .local v16, "page":Lcom/cerience/reader/pdf/Page;
    new-instance v17, Ljava/lang/Integer;

    move-object/from16 v0, v17

    move/from16 v1, p1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 276
    .local v17, "pageNumObj":Ljava/lang/Integer;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    if-nez v22, :cond_0

    .line 277
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/Page;->getAnnotsList()Lcom/cerience/reader/pdf/Annots;

    move-result-object v21

    .line 278
    .local v21, "xpdfAnnots":Lcom/cerience/reader/pdf/Annots;
    if-eqz v21, :cond_0

    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/Annots;->getNumAnnots()I

    move-result v22

    if-lez v22, :cond_0

    .line 279
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/pdf/Annots;->getNumAnnots()I

    move-result v12

    .line 280
    .local v12, "numAnnots":I
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6, v12}, Ljava/util/Vector;-><init>(I)V

    .line 281
    .local v6, "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    if-lt v9, v12, :cond_5

    .line 289
    if-eqz p2, :cond_2

    .line 290
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/cpdf/PdfForm;->finishPageRegistration()V

    .line 291
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    move-object/from16 v22, v0

    move-object/from16 v0, v22

    move-object/from16 v1, v17

    invoke-virtual {v0, v1, v6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v22, v0

    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/CpdfRender;->getRenderOutputDev()Lcom/cerience/reader/pdf/RenderOutputDev;

    move-result-object v15

    .line 296
    .local v15, "outputDev":Lcom/cerience/reader/pdf/RenderOutputDev;
    invoke-virtual {v15}, Lcom/cerience/reader/pdf/RenderOutputDev;->getAnnotRenderObjs()Ljava/util/Vector;

    move-result-object v18

    .line 297
    .local v18, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v18 .. v18}, Ljava/util/Vector;->size()I

    move-result v13

    .line 298
    .local v13, "numObjs":I
    const/4 v9, 0x0

    :goto_2
    if-lt v9, v12, :cond_7

    .line 324
    const/4 v9, 0x0

    :goto_3
    if-ge v9, v12, :cond_0

    .line 325
    invoke-virtual {v6, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 326
    .local v5, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->inReplyTo()I

    move-result v22

    if-eqz v22, :cond_f

    .line 327
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->inReplyTo()I

    move-result v22

    const/16 v23, 0x1

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_3

    .line 329
    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getInReplyToAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v10

    .line 330
    .local v10, "irtAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v19

    .line 331
    .local v19, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v19 .. v19}, Ljava/util/Vector;->size()I

    move-result v13

    .line 332
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_4
    if-lt v11, v13, :cond_e

    .line 337
    .end local v10    # "irtAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v11    # "j":I
    .end local v19    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_3
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->clearRenderObjs()V

    .line 324
    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 282
    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v13    # "numObjs":I
    .end local v15    # "outputDev":Lcom/cerience/reader/pdf/RenderOutputDev;
    .end local v18    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_5
    move-object/from16 v0, v21

    invoke-virtual {v0, v9}, Lcom/cerience/reader/pdf/Annots;->getAnnot(I)Lcom/cerience/reader/pdf/Annot;

    move-result-object v20

    .line 283
    .local v20, "xpdfAnnot":Lcom/cerience/reader/pdf/Annot;
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Annot;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v22

    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Annot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v23

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/pdf/Page;->getRotate()I

    move-result v24

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    move/from16 v2, v24

    move/from16 v3, p1

    move-object/from16 v4, p0

    invoke-static {v0, v1, v2, v3, v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->createInstance(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v5

    .line 284
    .restart local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v6, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 286
    if-eqz p2, :cond_6

    instance-of v0, v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move/from16 v22, v0

    if-eqz v22, :cond_6

    .line 287
    invoke-virtual/range {v20 .. v20}, Lcom/cerience/reader/pdf/Annot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v22

    check-cast v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    move-object/from16 v0, p2

    move-object/from16 v1, v22

    invoke-virtual {v0, v1, v5}, Lcom/cerience/reader/cpdf/PdfForm;->registerWidget(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 281
    :cond_6
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1

    .line 299
    .end local v20    # "xpdfAnnot":Lcom/cerience/reader/pdf/Annot;
    .restart local v13    # "numObjs":I
    .restart local v15    # "outputDev":Lcom/cerience/reader/pdf/RenderOutputDev;
    .restart local v18    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_7
    invoke-virtual {v6, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 300
    .restart local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->isMarkup()Z

    move-result v22

    if-nez v22, :cond_8

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v22

    if-eqz v22, :cond_b

    .line 301
    :cond_8
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getGroupNum()I

    move-result v8

    .line 302
    .local v8, "groupNum":I
    if-lez v8, :cond_b

    .line 303
    const/4 v7, 0x0

    .line 306
    .local v7, "found":Z
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v22

    const/16 v23, 0x1

    move/from16 v0, v22

    move/from16 v1, v23

    if-eq v0, v1, :cond_a

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v22

    if-eqz v22, :cond_9

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->isSupported()Z

    move-result v22

    if-nez v22, :cond_a

    .line 307
    :cond_9
    const/4 v11, 0x0

    .restart local v11    # "j":I
    :goto_5
    if-lt v11, v13, :cond_c

    .line 315
    .end local v11    # "j":I
    :cond_a
    if-nez v7, :cond_b

    .line 317
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 298
    .end local v7    # "found":Z
    .end local v8    # "groupNum":I
    :cond_b
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 308
    .restart local v7    # "found":Z
    .restart local v8    # "groupNum":I
    .restart local v11    # "j":I
    :cond_c
    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/render/RenderObj;

    .line 309
    .local v14, "obj":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v14}, Lcom/cerience/reader/render/RenderObj;->getGroupNum()I

    move-result v22

    move/from16 v0, v22

    if-ne v0, v8, :cond_d

    .line 310
    invoke-virtual {v5, v14}, Lcom/cerience/reader/cpdf/PdfAnnot;->addRenderObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 311
    const/4 v7, 0x1

    .line 307
    :cond_d
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 333
    .end local v7    # "found":Z
    .end local v8    # "groupNum":I
    .end local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    .restart local v10    # "irtAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .restart local v19    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_e
    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/render/RenderObj;

    .line 334
    .restart local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v10, v14}, Lcom/cerience/reader/cpdf/PdfAnnot;->addRenderObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 332
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_4

    .line 338
    .end local v10    # "irtAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v11    # "j":I
    .end local v14    # "obj":Lcom/cerience/reader/render/RenderObj;
    .end local v19    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_f
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v22

    const/16 v23, 0x12

    move/from16 v0, v22

    move/from16 v1, v23

    if-ne v0, v1, :cond_4

    .line 340
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v19

    .line 341
    .restart local v19    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v19 .. v19}, Ljava/util/Vector;->size()I

    move-result v13

    .line 342
    const/4 v11, 0x0

    .restart local v11    # "j":I
    :goto_6
    if-ge v11, v13, :cond_4

    .line 343
    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/render/PathObj;

    .line 344
    .local v14, "obj":Lcom/cerience/reader/render/PathObj;
    iget-short v0, v14, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    move/from16 v22, v0

    or-int/lit8 v22, v22, 0x8

    move/from16 v0, v22

    int-to-short v0, v0

    move/from16 v22, v0

    move/from16 v0, v22

    iput-short v0, v14, Lcom/cerience/reader/render/PathObj;->pathFlags:S
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 342
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 350
    .end local v5    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v6    # "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v9    # "i":I
    .end local v11    # "j":I
    .end local v12    # "numAnnots":I
    .end local v13    # "numObjs":I
    .end local v14    # "obj":Lcom/cerience/reader/render/PathObj;
    .end local v15    # "outputDev":Lcom/cerience/reader/pdf/RenderOutputDev;
    .end local v16    # "page":Lcom/cerience/reader/pdf/Page;
    .end local v17    # "pageNumObj":Ljava/lang/Integer;
    .end local v18    # "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v21    # "xpdfAnnots":Lcom/cerience/reader/pdf/Annots;
    :catch_0
    move-exception v22

    goto/16 :goto_0
.end method

.method public addUserAnnotObj(Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 3
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 214
    sget-boolean v2, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v2, :cond_0

    .line 229
    :goto_0
    return-void

    .line 217
    :cond_0
    new-instance v1, Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 218
    .local v1, "pageNumber":Ljava/lang/Integer;
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v2, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 219
    .local v0, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->emptyVector:Ljava/util/Vector;

    if-ne v0, v2, :cond_2

    .line 221
    :cond_1
    new-instance v0, Ljava/util/Vector;

    .end local v0    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 222
    .restart local v0    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v2, v1, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    :cond_2
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->userGroupNum:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->userGroupNum:I

    .line 225
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->userGroupNum:I

    invoke-virtual {p1, v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->setGroupNum(I)V

    .line 226
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->createRenderObjs()V

    .line 227
    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 228
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->modified:Z

    goto :goto_0
.end method

.method public clear()V
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 51
    invoke-static {}, Lcom/cerience/reader/cpdf/BaseFont;->clearFontCache()V

    .line 52
    invoke-static {}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->clearStickyNoteAppearances()V

    .line 53
    return-void
.end method

.method public clearNewObjectNums()V
    .locals 8

    .prologue
    .line 112
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_1

    .line 129
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :goto_0
    return-void

    .line 113
    .restart local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_1
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 114
    .local v5, "pageNumber":Ljava/lang/Integer;
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v6, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Vector;

    .line 115
    .local v1, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v4

    .line 116
    .local v4, "numAnnots":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v4, :cond_0

    .line 117
    invoke-virtual {v1, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 118
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isNew()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 119
    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0, v6, v7}, Lcom/cerience/reader/cpdf/PdfAnnot;->setRef(Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/XRef;)V

    .line 120
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->setAppearanceRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    .line 121
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->setFontRefs([Lcom/cerience/reader/pdf/PDFRef;)V

    .line 116
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 122
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDirty()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 124
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->setFontRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 128
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v1    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .end local v3    # "i":I
    .end local v4    # "numAnnots":I
    .end local v5    # "pageNumber":Ljava/lang/Integer;
    :catch_0
    move-exception v6

    goto :goto_0
.end method

.method public getAnnotObjs(IZ)Ljava/util/Vector;
    .locals 13
    .param p1, "pageNum"    # I
    .param p2, "displayOnly"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;"
        }
    .end annotation

    .prologue
    .line 148
    sget-boolean v11, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v11, :cond_1

    .line 149
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->emptyVector:Ljava/util/Vector;

    .line 186
    :cond_0
    :goto_0
    return-object v8

    .line 152
    :cond_1
    new-instance v9, Ljava/lang/Integer;

    invoke-direct {v9, p1}, Ljava/lang/Integer;-><init>(I)V

    .line 153
    .local v9, "pageNumber":Ljava/lang/Integer;
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v11, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Vector;

    .line 154
    .local v8, "pageAnnots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-nez v8, :cond_2

    .line 158
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v11, p1}, Lcom/cerience/reader/pdf/CpdfRender;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v7

    .line 159
    .local v7, "page":Lcom/cerience/reader/pdf/Page;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/Page;->getAnnots()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    .line 160
    .local v4, "annotRefs":Lcom/cerience/reader/pdf/PDFArray;
    if-nez v4, :cond_3

    .line 162
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->emptyVector:Ljava/util/Vector;

    .line 182
    :goto_1
    iget-object v11, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v11, v9, v8}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    .end local v4    # "annotRefs":Lcom/cerience/reader/pdf/PDFArray;
    .end local v7    # "page":Lcom/cerience/reader/pdf/Page;
    :cond_2
    if-eqz p2, :cond_0

    .line 185
    invoke-direct {p0, v8}, Lcom/cerience/reader/cpdf/PdfAnnotList;->filterDisplayAnnots(Ljava/util/Vector;)Ljava/util/Vector;

    move-result-object v8

    goto :goto_0

    .line 164
    .restart local v4    # "annotRefs":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v7    # "page":Lcom/cerience/reader/pdf/Page;
    :cond_3
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3}, Ljava/util/Vector;-><init>()V

    .line 165
    .local v3, "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v5

    .line 166
    .local v5, "numAnnots":I
    const/4 v1, 0x0

    .local v1, "a":I
    :goto_2
    if-lt v1, v5, :cond_4

    .line 180
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v11

    if-lez v11, :cond_6

    move-object v8, v3

    :goto_3
    goto :goto_1

    .line 167
    :cond_4
    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/PDFArray;->getNF(I)Ljava/lang/Object;

    move-result-object v6

    .line 168
    .local v6, "obj":Ljava/lang/Object;
    instance-of v11, v6, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v11, :cond_5

    move-object v10, v6

    .line 169
    check-cast v10, Lcom/cerience/reader/pdf/PDFRef;

    .line 170
    .local v10, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    .line 171
    instance-of v11, v6, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v11, :cond_5

    .line 173
    :try_start_0
    move-object v0, v6

    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    move-object v11, v0

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/Page;->getRotate()I

    move-result v12

    invoke-static {v11, v10, v12, p1, p0}, Lcom/cerience/reader/cpdf/PdfAnnot;->createInstance(Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRef;IILcom/cerience/reader/cpdf/PdfAnnotList;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v2

    .line 174
    .local v2, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v3, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    .end local v2    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v10    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    :cond_5
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 180
    .end local v6    # "obj":Ljava/lang/Object;
    :cond_6
    iget-object v8, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->emptyVector:Ljava/util/Vector;

    goto :goto_3

    .line 175
    .restart local v6    # "obj":Ljava/lang/Object;
    .restart local v10    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    :catch_0
    move-exception v11

    goto :goto_4
.end method

.method public getInReplyToAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 9
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 372
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getIRTRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v2

    .line 373
    .local v2, "irtRef":Lcom/cerience/reader/pdf/PDFRef;
    if-eqz v2, :cond_0

    .line 374
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    new-instance v7, Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v6, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 375
    .local v0, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-eqz v0, :cond_0

    .line 376
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v4

    .line 377
    .local v4, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v4, :cond_2

    .line 386
    .end local v0    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v1    # "i":I
    .end local v4    # "size":I
    :cond_0
    const/4 v5, 0x0

    :cond_1
    return-object v5

    .line 378
    .restart local v0    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .restart local v1    # "i":I
    .restart local v4    # "size":I
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 379
    .local v5, "temp":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    .line 380
    .local v3, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/PDFRef;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 377
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public getPdfRender()Lcom/cerience/reader/pdf/CpdfRender;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    return-object v0
.end method

.method public getRenderObjs(I)Ljava/util/Vector;
    .locals 11
    .param p1, "pageNum"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 190
    sget-boolean v9, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v9, :cond_1

    .line 191
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 210
    :cond_0
    return-object v7

    .line 194
    :cond_1
    new-instance v7, Ljava/util/Vector;

    invoke-direct {v7}, Ljava/util/Vector;-><init>()V

    .line 195
    .local v7, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iget-object v9, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    new-instance v10, Ljava/lang/Integer;

    invoke-direct {v10, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v9, v10}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Vector;

    .line 196
    .local v1, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-eqz v1, :cond_0

    .line 197
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v4

    .line 198
    .local v4, "numAnnots":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v4, :cond_0

    .line 199
    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 200
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDisplayable()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 201
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRenderObjs()Ljava/util/Vector;

    move-result-object v6

    .line 202
    .local v6, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v5

    .line 203
    .local v5, "numObjs":I
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_1
    if-lt v3, v5, :cond_3

    .line 198
    .end local v3    # "j":I
    .end local v5    # "numObjs":I
    .end local v6    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 204
    .restart local v3    # "j":I
    .restart local v5    # "numObjs":I
    .restart local v6    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_3
    invoke-virtual {v6, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/render/RenderObj;

    .line 205
    .local v8, "ro":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v7, v8}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 203
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method public getReplyAnnot(Lcom/cerience/reader/cpdf/PdfAnnot;)Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 9
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 356
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    new-instance v7, Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v8

    invoke-direct {v7, v8}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v6, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 357
    .local v0, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-eqz v0, :cond_0

    .line 358
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    .line 359
    .local v3, "ref":Lcom/cerience/reader/pdf/PDFRef;
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v4

    .line 360
    .local v4, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v4, :cond_2

    .line 368
    .end local v1    # "i":I
    .end local v3    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .end local v4    # "size":I
    :cond_0
    const/4 v5, 0x0

    :cond_1
    return-object v5

    .line 361
    .restart local v1    # "i":I
    .restart local v3    # "ref":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v4    # "size":I
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 362
    .local v5, "temp":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getIRTRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v2

    .line 363
    .local v2, "irtRef":Lcom/cerience/reader/pdf/PDFRef;
    if-eqz v2, :cond_3

    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/PDFRef;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 360
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public hasAnnotObjs(I)Z
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 142
    sget-boolean v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v0, :cond_0

    .line 143
    const/4 v0, 0x0

    .line 144
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public hasModifiedAnnots()Z
    .locals 1

    .prologue
    .line 81
    sget-boolean v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v0, :cond_0

    .line 82
    const/4 v0, 0x0

    .line 83
    :goto_0
    return v0

    :cond_0
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->modified:Z

    goto :goto_0
.end method

.method public hasModifiedAnnots(I)Z
    .locals 7
    .param p1, "pageNum"    # I

    .prologue
    const/4 v4, 0x0

    .line 64
    iget-boolean v5, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->modified:Z

    if-nez v5, :cond_1

    .line 77
    :cond_0
    :goto_0
    return v4

    .line 67
    :cond_1
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v5, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Vector;

    .line 68
    .local v1, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-eqz v1, :cond_0

    .line 69
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v3

    .line 70
    .local v3, "numAnnots":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v3, :cond_0

    .line 71
    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 72
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDirty()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDeleted()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 73
    :cond_2
    const/4 v4, 0x1

    goto :goto_0

    .line 70
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation

    .prologue
    .line 133
    new-instance v0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;

    iget v1, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pageIteratorNum:I

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;-><init>(Lcom/cerience/reader/cpdf/PdfAnnotList;I)V

    return-object v0
.end method

.method public markAnnotsModified()V
    .locals 1

    .prologue
    .line 87
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->modified:Z

    .line 88
    return-void
.end method

.method public markAnnotsSaved()V
    .locals 8

    .prologue
    .line 92
    :try_start_0
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v6}, Ljava/util/Hashtable;->keys()Ljava/util/Enumeration;

    move-result-object v2

    .local v2, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-nez v6, :cond_1

    .line 106
    const/4 v6, 0x0

    iput-boolean v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->modified:Z

    .line 108
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :goto_0
    return-void

    .line 93
    .restart local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    :cond_1
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 94
    .local v5, "pageNumber":Ljava/lang/Integer;
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v6, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Vector;

    .line 95
    .local v1, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    const/4 v6, 0x0

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v7

    invoke-virtual {v1, v6, v7}, Ljava/util/Vector;->subList(II)Ljava/util/List;

    move-result-object v4

    .line 96
    .local v4, "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 97
    .local v3, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 98
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 99
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDeleted()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 100
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 107
    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v1    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .end local v3    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v4    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .end local v5    # "pageNumber":Ljava/lang/Integer;
    :catch_0
    move-exception v6

    goto :goto_0

    .line 101
    .restart local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .restart local v1    # "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .restart local v2    # "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Integer;>;"
    .restart local v3    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .restart local v4    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    .restart local v5    # "pageNumber":Ljava/lang/Integer;
    :cond_3
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDirty()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 102
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDirty(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1
.end method

.method public pageIter(I)Lcom/cerience/reader/cpdf/PdfAnnotList;
    .locals 0
    .param p1, "pageNum"    # I

    .prologue
    .line 137
    iput p1, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->pageIteratorNum:I

    .line 138
    return-object p0
.end method

.method public removeAnnotObj(Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 7
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 232
    sget-boolean v6, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v6, :cond_0

    .line 255
    :goto_0
    return-void

    .line 237
    :cond_0
    new-instance v2, Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v6

    invoke-direct {v2, v6}, Ljava/lang/Integer;-><init>(I)V

    .line 238
    .local v2, "pageNumber":Ljava/lang/Integer;
    iget-object v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-virtual {v6, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    .line 239
    .local v0, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    if-eqz v0, :cond_1

    .line 240
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->markDeleted()V

    .line 242
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPopupRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v3

    .line 243
    .local v3, "popupRef":Lcom/cerience/reader/pdf/PDFRef;
    if-eqz v3, :cond_1

    .line 244
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v4

    .line 245
    .local v4, "size":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, v4, :cond_2

    .line 254
    .end local v1    # "i":I
    .end local v3    # "popupRef":Lcom/cerience/reader/pdf/PDFRef;
    .end local v4    # "size":I
    :cond_1
    :goto_2
    const/4 v6, 0x1

    iput-boolean v6, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->modified:Z

    goto :goto_0

    .line 246
    .restart local v1    # "i":I
    .restart local v3    # "popupRef":Lcom/cerience/reader/pdf/PDFRef;
    .restart local v4    # "size":I
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 247
    .local v5, "tempAnnot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->getRef()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v6

    invoke-virtual {v6, v3}, Lcom/cerience/reader/pdf/PDFRef;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 248
    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->markDeleted()V

    goto :goto_2

    .line 245
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public removePageAnnotObjs(I)V
    .locals 2
    .param p1, "pageNum"    # I

    .prologue
    .line 258
    sget-boolean v0, Lcom/cerience/reader/cpdf/PdfAnnotList;->enabled:Z

    if-nez v0, :cond_0

    .line 261
    :goto_0
    return-void

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList;->hashtable:Ljava/util/Hashtable;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method
