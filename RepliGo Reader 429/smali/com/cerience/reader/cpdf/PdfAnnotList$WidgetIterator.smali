.class public Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;
.super Ljava/lang/Object;
.source "PdfAnnotList.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfAnnotList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WidgetIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator",
        "<",
        "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
        ">;"
    }
.end annotation


# instance fields
.field private _annots:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ">;"
        }
    .end annotation
.end field

.field private _count:I

.field private _index:I

.field private _next:Lcom/cerience/reader/cpdf/PdfAnnot;

.field final synthetic this$0:Lcom/cerience/reader/cpdf/PdfAnnotList;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/cpdf/PdfAnnotList;I)V
    .locals 2
    .param p2, "pageNum"    # I

    .prologue
    .line 407
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->this$0:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 408
    invoke-static {p1}, Lcom/cerience/reader/cpdf/PdfAnnotList;->access$0(Lcom/cerience/reader/cpdf/PdfAnnotList;)Ljava/util/Hashtable;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Vector;

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_annots:Ljava/util/Vector;

    .line 409
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_annots:Ljava/util/Vector;

    if-eqz v0, :cond_0

    .line 410
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_annots:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_count:I

    .line 411
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->next()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 413
    :cond_0
    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .prologue
    .line 417
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_next:Lcom/cerience/reader/cpdf/PdfAnnot;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public next()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 5

    .prologue
    .line 422
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_next:Lcom/cerience/reader/cpdf/PdfAnnot;

    check-cast v1, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 423
    .local v1, "result":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_next:Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 424
    :cond_0
    iget v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_index:I

    iget v3, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_count:I

    if-lt v2, v3, :cond_1

    .line 431
    :goto_0
    return-object v1

    .line 425
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_annots:Ljava/util/Vector;

    iget v3, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_index:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_index:I

    invoke-virtual {v2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 426
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v2

    const/16 v3, 0x15

    if-ne v2, v3, :cond_0

    .line 427
    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->_next:Lcom/cerience/reader/cpdf/PdfAnnot;

    goto :goto_0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfAnnotList$WidgetIterator;->next()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 0

    .prologue
    .line 437
    return-void
.end method
