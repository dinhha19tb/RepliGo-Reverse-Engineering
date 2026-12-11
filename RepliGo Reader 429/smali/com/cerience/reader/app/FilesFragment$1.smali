.class Lcom/cerience/reader/app/FilesFragment$1;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment;->promptRemoveRecent(Lcom/cerience/reader/app/FileItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FilesFragment;

.field private final synthetic val$fileItem:Lcom/cerience/reader/app/FileItem;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/FileItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$1;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iput-object p2, p0, Lcom/cerience/reader/app/FilesFragment$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    .line 139
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$1;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Bookmarks;->remove(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V

    .line 140
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$1;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment$1;->val$fileItem:Lcom/cerience/reader/app/FileItem;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/RecentDocuments;->remove(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V

    .line 141
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$1;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    .line 142
    return-void
.end method
