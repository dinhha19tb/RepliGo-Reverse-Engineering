.class Lcom/cerience/reader/app/AddBookmarkDialog$1;
.super Ljava/lang/Object;
.source "AddBookmarkDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/AddBookmarkDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AddBookmarkDialog;

.field private final synthetic val$context:Landroid/content/Context;

.field private final synthetic val$rv:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AddBookmarkDialog;Lcom/cerience/reader/app/RenderView;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->this$0:Lcom/cerience/reader/app/AddBookmarkDialog;

    iput-object p2, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    iput-object p3, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->val$context:Landroid/content/Context;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 45
    iget-object v6, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->this$0:Lcom/cerience/reader/app/AddBookmarkDialog;

    invoke-static {v6}, Lcom/cerience/reader/app/AddBookmarkDialog;->access$0(Lcom/cerience/reader/app/AddBookmarkDialog;)Landroid/widget/EditText;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-interface {v6}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 46
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    .line 47
    iget-object v6, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    .line 48
    .local v5, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    if-nez v6, :cond_0

    .line 49
    new-instance v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v7, v5, Lcom/cerience/reader/app/RenderState;->fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->val$rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v8}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v8

    invoke-direct {v6, v7, v8}, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;-><init>(Ljava/lang/String;I)V

    iput-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    .line 52
    :cond_0
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v3

    .line 53
    .local v3, "pageNum":I
    const/4 v1, -0x1

    .line 54
    .local v1, "location":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v6, v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v6

    if-lt v0, v6, :cond_1

    .line 61
    :goto_1
    if-ltz v1, :cond_3

    .line 62
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v6, v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7, v1}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 63
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v6, v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->names:Ljava/util/Vector;

    invoke-virtual {v6, v2, v1}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    .line 68
    :goto_2
    iget-object v6, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->val$context:Landroid/content/Context;

    iget-object v7, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Bookmarks;->add(Landroid/content/Context;Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;)V

    .line 74
    .end local v0    # "i":I
    .end local v1    # "location":I
    .end local v3    # "pageNum":I
    .end local v5    # "rs":Lcom/cerience/reader/app/RenderState;
    :goto_3
    return-void

    .line 55
    .restart local v0    # "i":I
    .restart local v1    # "location":I
    .restart local v3    # "pageNum":I
    .restart local v5    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_1
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v6, v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-virtual {v6, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 56
    .local v4, "pageNum2":I
    if-ge v3, v4, :cond_2

    .line 57
    move v1, v0

    .line 58
    goto :goto_1

    .line 54
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 65
    .end local v4    # "pageNum2":I
    :cond_3
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v6, v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->pageNums:Ljava/util/Vector;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object v6, v5, Lcom/cerience/reader/app/RenderState;->bookmarkInfo:Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;

    iget-object v6, v6, Lcom/cerience/reader/app/Bookmarks$BookmarkInfo;->names:Ljava/util/Vector;

    invoke-virtual {v6, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 71
    .end local v0    # "i":I
    .end local v1    # "location":I
    .end local v3    # "pageNum":I
    .end local v5    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_4
    iget-object v6, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->this$0:Lcom/cerience/reader/app/AddBookmarkDialog;

    const/4 v7, 0x1

    invoke-static {v6, v7}, Lcom/cerience/reader/app/AddBookmarkDialog;->access$1(Lcom/cerience/reader/app/AddBookmarkDialog;Z)V

    .line 72
    iget-object v6, p0, Lcom/cerience/reader/app/AddBookmarkDialog$1;->val$context:Landroid/content/Context;

    const v7, 0x7f04003e

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_3
.end method
