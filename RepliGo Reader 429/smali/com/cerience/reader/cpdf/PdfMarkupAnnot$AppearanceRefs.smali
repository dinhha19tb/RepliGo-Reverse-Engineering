.class public Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;
.super Ljava/lang/Object;
.source "PdfMarkupAnnot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfMarkupAnnot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "AppearanceRefs"
.end annotation


# instance fields
.field private refs:[Lcom/cerience/reader/pdf/PDFRef;

.field private rootRef:Lcom/cerience/reader/pdf/PDFRef;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfMarkupAnnot;


# direct methods
.method constructor <init>(Lcom/cerience/reader/cpdf/PdfMarkupAnnot;)V
    .locals 0

    .prologue
    .line 392
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->this$0:Lcom/cerience/reader/cpdf/PdfMarkupAnnot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;)Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 390
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method


# virtual methods
.method getNumRequired(I)I
    .locals 2
    .param p1, "type"    # I

    .prologue
    .line 396
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_0

    .line 397
    const/4 v0, 0x0

    .line 400
    :goto_0
    return v0

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->this$0:Lcom/cerience/reader/cpdf/PdfMarkupAnnot;

    iget v0, v0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->subtype:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    .line 399
    const/4 v0, 0x3

    goto :goto_0

    .line 400
    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method getRRFormRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 2

    .prologue
    .line 420
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-nez v0, :cond_0

    .line 421
    const/4 v0, 0x0

    .line 422
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method getRefs()[Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 404
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-nez v0, :cond_0

    .line 405
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->parseStreamRef()V

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method getRootRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 416
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method getStreamRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 2

    .prologue
    .line 410
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-nez v0, :cond_0

    .line 411
    const/4 v0, 0x0

    .line 412
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method isStreamRef(I)Z
    .locals 2
    .param p1, "index"    # I

    .prologue
    const/4 v0, 0x0

    .line 441
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-nez v1, :cond_1

    .line 443
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method parseRootRef(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 6
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 448
    const-string v4, "/AP"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "apObj":Ljava/lang/Object;
    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    .line 450
    const-string v4, "/AS"

    invoke-virtual {p1, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "asObj":Ljava/lang/Object;
    instance-of v4, v1, Ljava/lang/String;

    if-eqz v4, :cond_1

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 451
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "apObj":Ljava/lang/Object;
    const-string v4, "/N"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_0

    .line 452
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj1":Ljava/lang/Object;
    check-cast v1, Ljava/lang/String;

    .end local v1    # "asObj":Ljava/lang/Object;
    invoke-virtual {v2, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v4, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_0

    .line 453
    check-cast v3, Lcom/cerience/reader/pdf/PDFRef;

    .end local v3    # "obj2":Ljava/lang/Object;
    iput-object v3, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 462
    :cond_0
    :goto_0
    return-void

    .line 457
    .restart local v0    # "apObj":Ljava/lang/Object;
    .restart local v1    # "asObj":Ljava/lang/Object;
    :cond_1
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .end local v0    # "apObj":Ljava/lang/Object;
    const-string v4, "/N"

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj1":Ljava/lang/Object;
    instance-of v4, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_0

    .line 458
    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .end local v2    # "obj1":Ljava/lang/Object;
    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0
.end method

.method parseStreamRef()V
    .locals 7

    .prologue
    .line 465
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v5, :cond_2

    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-nez v5, :cond_2

    .line 466
    iget-object v4, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 467
    .local v4, "tempRef":Lcom/cerience/reader/pdf/PDFRef;
    const/4 v3, 0x0

    .line 470
    .local v3, "streamRef":Lcom/cerience/reader/pdf/PDFRef;
    :goto_0
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->this$0:Lcom/cerience/reader/cpdf/PdfMarkupAnnot;

    iget-object v5, v5, Lcom/cerience/reader/cpdf/PdfMarkupAnnot;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v5, v4}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v1

    .line 471
    .local v1, "obj1":Ljava/lang/Object;
    instance-of v5, v1, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v5, :cond_1

    move-object v5, v1

    .line 472
    check-cast v5, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 473
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v5, "/Resources"

    invoke-virtual {v0, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj2":Ljava/lang/Object;
    instance-of v5, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_1

    .line 474
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    .end local v2    # "obj2":Ljava/lang/Object;
    const-string v5, "/XObject"

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v5, v1, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v5, :cond_0

    move-object v5, v1

    .line 476
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFDict;->elements()Ljava/util/Enumeration;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    .restart local v2    # "obj2":Ljava/lang/Object;
    instance-of v5, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v5, :cond_1

    move-object v4, v2

    .line 477
    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    .line 479
    goto :goto_0

    .line 480
    .end local v2    # "obj2":Ljava/lang/Object;
    :cond_0
    move-object v3, v4

    .line 486
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1
    if-eqz v3, :cond_2

    .line 488
    const/4 v5, 0x1

    new-array v5, v5, [Lcom/cerience/reader/pdf/PDFRef;

    iput-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    .line 489
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    .line 492
    .end local v1    # "obj1":Ljava/lang/Object;
    .end local v3    # "streamRef":Lcom/cerience/reader/pdf/PDFRef;
    .end local v4    # "tempRef":Lcom/cerience/reader/pdf/PDFRef;
    :cond_2
    return-void
.end method

.method removeFormObjectRefs()V
    .locals 4

    .prologue
    const/4 v2, 0x1

    .line 496
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    array-length v1, v1

    if-le v1, v2, :cond_0

    .line 497
    new-array v0, v2, [Lcom/cerience/reader/pdf/PDFRef;

    .line 498
    .local v0, "temp":[Lcom/cerience/reader/pdf/PDFRef;
    const/4 v1, 0x0

    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    aput-object v2, v0, v1

    .line 499
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    .line 501
    .end local v0    # "temp":[Lcom/cerience/reader/pdf/PDFRef;
    :cond_0
    return-void
.end method

.method setRefs([Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p1, "refsA"    # [Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 431
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->refs:[Lcom/cerience/reader/pdf/PDFRef;

    .line 433
    if-eqz p1, :cond_0

    .line 434
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 438
    :goto_0
    return-void

    .line 436
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0
.end method

.method setRootRef(Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 0
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 427
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfMarkupAnnot$AppearanceRefs;->rootRef:Lcom/cerience/reader/pdf/PDFRef;

    .line 428
    return-void
.end method
