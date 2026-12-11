.class Lcom/cerience/reader/app/WidgetTabOrder$2;
.super Ljava/lang/Object;
.source "WidgetTabOrder.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/WidgetTabOrder;->sortByColumns(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/WidgetTabOrder;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/WidgetTabOrder;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/WidgetTabOrder$2;->this$0:Lcom/cerience/reader/app/WidgetTabOrder;

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;)I
    .locals 4
    .param p1, "e1"    # Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;
    .param p2, "e2"    # Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    .prologue
    .line 148
    iget-object v2, p1, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 149
    .local v0, "r1":Lcom/cerience/reader/render/XYRect;
    iget-object v2, p2, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;->widget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getUserRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 150
    .local v1, "r2":Lcom/cerience/reader/render/XYRect;
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v1, Lcom/cerience/reader/render/XYRect;->x:I

    if-ge v2, v3, :cond_0

    const/4 v2, -0x1

    :goto_0
    return v2

    :cond_0
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v1, Lcom/cerience/reader/render/XYRect;->x:I

    if-le v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    check-cast p2, Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;

    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/app/WidgetTabOrder$2;->compare(Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;Lcom/cerience/reader/app/WidgetTabOrder$widget_entry;)I

    move-result v0

    return v0
.end method
