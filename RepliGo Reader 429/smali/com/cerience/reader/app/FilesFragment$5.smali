.class Lcom/cerience/reader/app/FilesFragment$5;
.super Ljava/lang/Object;
.source "FilesFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/FilesFragment;->delete([Lcom/cerience/reader/app/FileItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FilesFragment;

.field private final synthetic val$fileItems:[Lcom/cerience/reader/app/FileItem;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iput-object p2, p0, Lcom/cerience/reader/app/FilesFragment$5;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    .line 593
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 11
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "whichButton"    # I

    .prologue
    const/4 v5, 0x0

    .line 595
    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    aget-object v6, v6, v5

    invoke-virtual {v6}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 597
    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    array-length v7, v6

    :goto_0
    if-lt v5, v7, :cond_1

    .line 602
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    const-string v7, "cloud"

    invoke-static {v6, v7}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/FilesFragment;->setCurDir(Ljava/lang/String;)V

    .line 603
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FilesFragment;->saveCurDir()V

    .line 620
    :cond_0
    return-void

    .line 597
    :cond_1
    aget-object v3, v6, v5

    .line 598
    .local v3, "fileItem":Lcom/cerience/reader/app/FileItem;
    iget-object v8, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v8}, Lcom/cerience/reader/app/FilesFragment;->access$3(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v8

    invoke-virtual {v3}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v8, v9, v10}, Lcom/cerience/reader/app/AccountManager;->remove(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 597
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 606
    .end local v3    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_2
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Lcom/cerience/reader/app/FilesFragment;->access$14(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v2

    .line 607
    .local v2, "deviceItems":[Lcom/cerience/reader/app/FileItem;
    array-length v5, v2

    if-lez v5, :cond_3

    .line 608
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v5

    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5, v2, v6}, Lcom/cerience/reader/app/Device;->delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    .line 612
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5}, Lcom/cerience/reader/app/FilesFragment;->access$3(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/app/AccountManager;->getAccounts()Ljava/util/Vector;

    move-result-object v1

    .line 613
    .local v1, "accounts":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/app/Account;>;"
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/Account;

    .line 614
    .local v0, "account":Lcom/cerience/reader/app/Account;
    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    iget-object v7, p0, Lcom/cerience/reader/app/FilesFragment$5;->val$fileItems:[Lcom/cerience/reader/app/FileItem;

    invoke-static {v6, v7, v0}, Lcom/cerience/reader/app/FilesFragment;->access$14(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v4

    .line 615
    .local v4, "remoteItems":[Lcom/cerience/reader/app/FileItem;
    array-length v6, v4

    if-lez v6, :cond_4

    .line 616
    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v6}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    iget-object v7, p0, Lcom/cerience/reader/app/FilesFragment$5;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v0, v6, v4, v7}, Lcom/cerience/reader/app/Account;->delete(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/OperationListener;)V

    goto :goto_1
.end method
