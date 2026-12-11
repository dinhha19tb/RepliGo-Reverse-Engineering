.class Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;
.super Ljava/lang/Object;
.source "BookmarksPopup.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

.field private final synthetic val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->this$1:Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    iput-object p2, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 262
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    iget-boolean v0, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    if-nez v0, :cond_2

    .line 263
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    iget-object v0, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->name:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 264
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->this$1:Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    invoke-static {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->access$0(Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;)Lcom/cerience/reader/app/BookmarksPopup;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->access$1(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    .line 272
    :cond_0
    :goto_0
    return-void

    .line 266
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    iget-object v0, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->oi:Lcom/cerience/reader/pdf/OutlineItem;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/OutlineItem;->hasKids()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->this$1:Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    invoke-static {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->access$0(Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;)Lcom/cerience/reader/app/BookmarksPopup;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->access$1(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    goto :goto_0

    .line 269
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    iget-boolean v0, v0, Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;->expanded:Z

    if-eqz v0, :cond_0

    .line 270
    iget-object v0, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->this$1:Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;

    invoke-static {v0}, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;->access$0(Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter;)Lcom/cerience/reader/app/BookmarksPopup;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/BookmarksPopup$BookmarksAdapter$1;->val$bi:Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/BookmarksPopup;->access$2(Lcom/cerience/reader/app/BookmarksPopup;Lcom/cerience/reader/app/BookmarksPopup$BookmarkItem;)V

    goto :goto_0
.end method
