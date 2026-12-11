.class Lcom/cerience/reader/app/SearchPopup$2;
.super Ljava/lang/Object;
.source "SearchPopup.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/SearchPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/SearchPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/SearchPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/SearchPopup$2;->this$0:Lcom/cerience/reader/app/SearchPopup;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 102
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v1, p0, Lcom/cerience/reader/app/SearchPopup$2;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v0, p0, Lcom/cerience/reader/app/SearchPopup$2;->this$0:Lcom/cerience/reader/app/SearchPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/SearchPopup;->access$0(Lcom/cerience/reader/app/SearchPopup;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/SearchPopup$SearchResult;

    .line 103
    iget-object v2, p0, Lcom/cerience/reader/app/SearchPopup$2;->this$0:Lcom/cerience/reader/app/SearchPopup;

    iget-object v2, v2, Lcom/cerience/reader/app/SearchPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060011

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 102
    invoke-static {v1, v0, v2}, Lcom/cerience/reader/app/SearchPopup;->access$2(Lcom/cerience/reader/app/SearchPopup;Lcom/cerience/reader/app/SearchPopup$SearchResult;I)V

    .line 104
    return-void
.end method
