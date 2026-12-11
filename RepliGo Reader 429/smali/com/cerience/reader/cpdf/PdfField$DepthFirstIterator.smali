.class public Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;
.super Ljava/lang/Object;
.source "PdfField.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfField;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DepthFirstIterator"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator",
        "<",
        "Lcom/cerience/reader/cpdf/PdfField;",
        ">;",
        "Ljava/lang/Iterable",
        "<",
        "Lcom/cerience/reader/cpdf/PdfField;",
        ">;"
    }
.end annotation


# instance fields
.field private _filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

.field private _iter:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;"
        }
    .end annotation
.end field

.field private _list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/cerience/reader/cpdf/PdfField;Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;)V
    .locals 1
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;
    .param p2, "filter"    # Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    .prologue
    .line 1091
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1092
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_list:Ljava/util/List;

    .line 1093
    iput-object p2, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    .line 1094
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_list:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->depthFirst(Lcom/cerience/reader/cpdf/PdfField;Ljava/util/List;)V

    .line 1095
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_iter:Ljava/util/Iterator;

    .line 1096
    return-void
.end method

.method private depthFirst(Lcom/cerience/reader/cpdf/PdfField;Ljava/util/List;)V
    .locals 3
    .param p1, "field"    # Lcom/cerience/reader/cpdf/PdfField;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/cpdf/PdfField;",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1119
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfField;>;"
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_filter:Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;

    invoke-interface {v1, p1}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator$FieldFilter;->accept(Lcom/cerience/reader/cpdf/PdfField;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1120
    :cond_0
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1121
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfField;->kids()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1126
    return-void

    .line 1121
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    .line 1122
    .local v0, "fow":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->isField()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1123
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->depthFirst(Lcom/cerience/reader/cpdf/PdfField;Ljava/util/List;)V

    goto :goto_0
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .prologue
    .line 1100
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_iter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lcom/cerience/reader/cpdf/PdfField;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1115
    return-object p0
.end method

.method public next()Lcom/cerience/reader/cpdf/PdfField;
    .locals 1

    .prologue
    .line 1105
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->_iter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField;

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfField$DepthFirstIterator;->next()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 0

    .prologue
    .line 1111
    return-void
.end method
