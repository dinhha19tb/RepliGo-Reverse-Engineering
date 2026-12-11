.class Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
.super Ljava/lang/Object;
.source "WidgetTabOrder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/WidgetTabOrder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "widget_entry"
.end annotation


# instance fields
.field widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static adaptList(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;)",
            "Ljava/util/List",
            "<",
            "Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;",
            ">;"
        }
    .end annotation

    .prologue
    .line 206
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/cpdf/PdfWidgetAnnot;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 207
    .local v0, "entryList":Ljava/util/List;, "Ljava/util/List<Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;>;"
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 213
    return-object v0

    .line 207
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 208
    .local v2, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    new-instance v1, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    invoke-direct {v1}, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;-><init>()V

    .line 210
    .local v1, "we":Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    iput-object v2, v1, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 211
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method
