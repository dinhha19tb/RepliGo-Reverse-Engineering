.class public Lcom/cerience/reader/app/WidgetTabOrder;
.super Ljava/lang/Object;
.source "WidgetTabOrder.java"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator",
        "<",
        "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
        ">;",
        "Ljava/lang/Iterable",
        "<",
        "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
        ">;"
    }
.end annotation


# instance fields
.field private _iter:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation
.end field

.field private _list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation
.end field

.field private _page:Lcom/cerience/reader/pdf/Page;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/pdf/Page;Lcom/cerience/reader/cpdf/PdfAnnotList;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 7
    .param p1, "page"    # Lcom/cerience/reader/pdf/Page;
    .param p2, "annotList"    # Lcom/cerience/reader/cpdf/PdfAnnotList;
    .param p3, "start"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_page:Lcom/cerience/reader/pdf/Page;

    .line 33
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_list:Ljava/util/List;

    .line 34
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_page:Lcom/cerience/reader/pdf/Page;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Page;->getNum()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {p2, v5, v6}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v3

    .line 35
    .local v3, "pageAnnots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "e":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-nez v5, :cond_4

    .line 41
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_page:Lcom/cerience/reader/pdf/Page;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Page;->getTabs()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_5

    const-string v4, ""

    .line 42
    .local v4, "tabs":Ljava/lang/String;
    :goto_1
    const-string v5, "/R"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 43
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_list:Ljava/util/List;

    invoke-direct {p0, v5}, Lcom/cerience/reader/app/WidgetTabOrder;->sortByRows(Ljava/util/List;)V

    .line 53
    :cond_1
    :goto_2
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_list:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    iput-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_iter:Ljava/util/Iterator;

    .line 54
    if-eqz p3, :cond_3

    .line 55
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/WidgetTabOrder;->hasNext()Z

    move-result v5

    if-nez v5, :cond_8

    .line 61
    :cond_3
    :goto_3
    return-void

    .line 36
    .end local v4    # "tabs":Ljava/lang/String;
    :cond_4
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 37
    .local v0, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    instance-of v5, v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v5, :cond_0

    move-object v5, v0

    check-cast v5, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v5}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isSupported()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 38
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_list:Ljava/util/List;

    check-cast v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local v0    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 41
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_page:Lcom/cerience/reader/pdf/Page;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/Page;->getTabs()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 44
    .restart local v4    # "tabs":Ljava/lang/String;
    :cond_6
    const-string v5, "/C"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 45
    iget-object v5, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_list:Ljava/util/List;

    invoke-direct {p0, v5}, Lcom/cerience/reader/app/WidgetTabOrder;->sortByColumns(Ljava/util/List;)V

    goto :goto_2

    .line 46
    :cond_7
    const-string v5, "/W"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "/A"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 49
    const-string v5, "/S"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_2

    .line 56
    :cond_8
    invoke-virtual {p0}, Lcom/cerience/reader/app/WidgetTabOrder;->next()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v2

    .line 57
    .local v2, "match":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    if-ne v2, p3, :cond_2

    goto :goto_3
.end method

.method private sortByColumns(Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 144
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfWidgetAnnot;>;"
    invoke-static/range {p1 .. p1}, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->adaptList(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 146
    .local v12, "wlist":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    new-instance v13, Lcom/cerience/reader/app/WidgetTabOrder$2;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Lcom/cerience/reader/app/WidgetTabOrder$2;-><init>(Lcom/cerience/reader/app/WidgetTabOrder;)V

    invoke-static {v12, v13}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 154
    const/4 v8, 0x0

    .line 155
    .local v8, "refRect":Lcom/cerience/reader/render/XYRect;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 156
    .local v4, "columns":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;>;"
    :cond_0
    :goto_0
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-gtz v13, :cond_2

    .line 193
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->clear()V

    .line 194
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_9

    .line 199
    return-void

    .line 157
    :cond_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 158
    .local v3, "column":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .local v10, "weIter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_3

    .line 182
    :goto_2
    if-eqz v3, :cond_0

    .line 183
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 159
    :cond_3
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    .line 160
    .local v9, "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v13

    if-nez v13, :cond_4

    .line 161
    iget-object v13, v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 162
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    invoke-interface {v10}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 165
    :cond_4
    iget-object v13, v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 167
    .local v7, "rect":Lcom/cerience/reader/render/XYRect;
    iget v13, v7, Lcom/cerience/reader/render/XYRect;->x:I

    iget v14, v7, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v14, v14, 0x2

    add-int v5, v13, v14

    .line 168
    .local v5, "midptA":I
    iget v13, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget v14, v8, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v14, v14, 0x2

    add-int v6, v13, v14

    .line 169
    .local v6, "midptB":I
    iget v13, v8, Lcom/cerience/reader/render/XYRect;->x:I

    if-le v5, v13, :cond_6

    iget v13, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget v14, v8, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v13, v14

    if-ge v5, v13, :cond_6

    const/4 v1, 0x1

    .line 170
    .local v1, "a":Z
    :goto_3
    iget v13, v7, Lcom/cerience/reader/render/XYRect;->x:I

    if-le v6, v13, :cond_7

    iget v13, v7, Lcom/cerience/reader/render/XYRect;->x:I

    iget v14, v7, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v13, v14

    if-ge v6, v13, :cond_7

    const/4 v2, 0x1

    .line 171
    .local v2, "b":Z
    :goto_4
    if-nez v1, :cond_5

    if-eqz v2, :cond_8

    .line 172
    :cond_5
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    invoke-interface {v10}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 169
    .end local v1    # "a":Z
    .end local v2    # "b":Z
    :cond_6
    const/4 v1, 0x0

    goto :goto_3

    .line 170
    .restart local v1    # "a":Z
    :cond_7
    const/4 v2, 0x0

    goto :goto_4

    .line 176
    .restart local v2    # "b":Z
    :cond_8
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    const/4 v3, 0x0

    .line 178
    goto :goto_2

    .line 194
    .end local v1    # "a":Z
    .end local v2    # "b":Z
    .end local v3    # "column":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    .end local v5    # "midptA":I
    .end local v6    # "midptB":I
    .end local v7    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v9    # "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    .end local v10    # "weIter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    :cond_9
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 195
    .local v11, "weList":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    .line 196
    .restart local v9    # "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    iget-object v15, v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v0, p1

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5
.end method

.method private sortByRows(Ljava/util/List;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 86
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfWidgetAnnot;>;"
    invoke-static/range {p1 .. p1}, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->adaptList(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 88
    .local v12, "wlist":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    new-instance v13, Lcom/cerience/reader/app/WidgetTabOrder$1;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Lcom/cerience/reader/app/WidgetTabOrder$1;-><init>(Lcom/cerience/reader/app/WidgetTabOrder;)V

    invoke-static {v12, v13}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 96
    const/4 v6, 0x0

    .line 97
    .local v6, "refRect":Lcom/cerience/reader/render/XYRect;
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .local v8, "rows":Ljava/util/List;, "Ljava/util/List<Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;>;"
    :cond_0
    :goto_0
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-gtz v13, :cond_2

    .line 135
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->clear()V

    .line 136
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_9

    .line 141
    return-void

    .line 99
    :cond_2
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 100
    .local v7, "row":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .local v10, "weIter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_3

    .line 124
    :goto_2
    if-eqz v7, :cond_0

    .line 125
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 101
    :cond_3
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    .line 102
    .local v9, "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v13

    if-nez v13, :cond_4

    .line 103
    iget-object v13, v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 104
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    invoke-interface {v10}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 107
    :cond_4
    iget-object v13, v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 109
    .local v5, "rect":Lcom/cerience/reader/render/XYRect;
    iget v13, v5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v14, v5, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v14, v14, 0x2

    add-int v3, v13, v14

    .line 110
    .local v3, "midptA":I
    iget v13, v6, Lcom/cerience/reader/render/XYRect;->y:I

    iget v14, v6, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v14, v14, 0x2

    add-int v4, v13, v14

    .line 111
    .local v4, "midptB":I
    iget v13, v6, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v3, v13, :cond_6

    iget v13, v6, Lcom/cerience/reader/render/XYRect;->y:I

    iget v14, v6, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v13, v14

    if-ge v3, v13, :cond_6

    const/4 v1, 0x1

    .line 112
    .local v1, "a":Z
    :goto_3
    iget v13, v5, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v4, v13, :cond_7

    iget v13, v5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v14, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v13, v14

    if-ge v4, v13, :cond_7

    const/4 v2, 0x1

    .line 113
    .local v2, "b":Z
    :goto_4
    if-nez v1, :cond_5

    if-eqz v2, :cond_8

    .line 114
    :cond_5
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    invoke-interface {v10}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 111
    .end local v1    # "a":Z
    .end local v2    # "b":Z
    :cond_6
    const/4 v1, 0x0

    goto :goto_3

    .line 112
    .restart local v1    # "a":Z
    :cond_7
    const/4 v2, 0x0

    goto :goto_4

    .line 118
    .restart local v2    # "b":Z
    :cond_8
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    const/4 v7, 0x0

    .line 120
    goto :goto_2

    .line 136
    .end local v1    # "a":Z
    .end local v2    # "b":Z
    .end local v3    # "midptA":I
    .end local v4    # "midptB":I
    .end local v5    # "rect":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "row":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    .end local v9    # "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    .end local v10    # "weIter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    :cond_9
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .line 137
    .local v11, "weList":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_1

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    .line 138
    .restart local v9    # "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    iget-object v15, v9, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-object/from16 v0, p1

    invoke-interface {v0, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .prologue
    .line 65
    iget-object v1, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_iter:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    .line 66
    .local v0, "result":Z
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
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
    .line 82
    return-object p0
.end method

.method public next()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 2

    .prologue
    .line 71
    iget-object v1, p0, Lcom/cerience/reader/app/WidgetTabOrder;->_iter:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 72
    .local v0, "result":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/cerience/reader/app/WidgetTabOrder;->next()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 0

    .prologue
    .line 78
    return-void
.end method
