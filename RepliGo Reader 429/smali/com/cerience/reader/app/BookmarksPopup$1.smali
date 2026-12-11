.class Lcom/cerience/reader/app/BookmarksPopup$1;
.super Ljava/lang/Object;
.source "BookmarksPopup.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/BookmarksPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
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
.field final synthetic this$0:Lcom/cerience/reader/app/BookmarksPopup;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/BookmarksPopup;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/BookmarksPopup$1;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 5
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
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const/4 v4, 0x0

    .line 56
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup$1;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-static {v2}, Lcom/cerience/reader/app/BookmarksPopup;->access$3(Lcom/cerience/reader/app/BookmarksPopup;)Landroid/widget/ListView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    .line 57
    .local v0, "ba":Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;
    invoke-virtual {v0, p3}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .line 58
    .local v1, "bi":Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;
    if-eqz p3, :cond_0

    iget-object v2, v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->outline:Ljava/util/Vector;

    if-eqz v2, :cond_2

    .line 60
    :cond_0
    iget-boolean v2, v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    if-eqz v2, :cond_1

    .line 61
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup$1;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-static {v2, v1}, Lcom/cerience/reader/app/BookmarksPopup;->access$2(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 72
    :goto_0
    return-void

    .line 62
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup$1;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-static {v2, v1}, Lcom/cerience/reader/app/BookmarksPopup;->access$1(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    goto :goto_0

    .line 63
    :cond_2
    iget-object v2, v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    if-nez v2, :cond_3

    iget v2, v1, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->pageNum:I

    if-eqz v2, :cond_4

    .line 64
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/BookmarksPopup$1;->this$0:Lcom/cerience/reader/app/BookmarksPopup;

    invoke-static {v2, v1}, Lcom/cerience/reader/app/BookmarksPopup;->access$4(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    goto :goto_0

    .line 65
    :cond_4
    const/4 v2, 0x1

    if-ne p3, v2, :cond_5

    .line 67
    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0400d8

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0

    .line 70
    :cond_5
    invoke-virtual {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0400d9

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method
