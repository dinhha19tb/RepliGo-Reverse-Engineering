.class Lcom/cerience/reader/app/CommentsPopup$1;
.super Ljava/lang/Object;
.source "CommentsPopup.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/CommentsPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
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
.field final synthetic this$0:Lcom/cerience/reader/app/CommentsPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/CommentsPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$1;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7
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
    .line 82
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup$1;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-static {v0}, Lcom/cerience/reader/app/CommentsPopup;->access$0(Lcom/cerience/reader/app/CommentsPopup;)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 83
    .local v6, "ao":Lcom/cerience/reader/cpdf/PdfAnnot;
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup$1;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v0, v0, Lcom/cerience/reader/app/CommentsPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v1

    const/16 v2, 0xa

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getUserPoint()Lcom/cerience/reader/render/XYPoint;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/RenderView;->gotoLocation(IILjava/lang/Object;IZ)V

    .line 85
    return-void
.end method
