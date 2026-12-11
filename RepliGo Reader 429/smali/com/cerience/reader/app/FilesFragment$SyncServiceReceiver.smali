.class Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;
.super Landroid/content/BroadcastReceiver;
.source "FilesFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FilesFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SyncServiceReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FilesFragment;


# direct methods
.method private constructor <init>(Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 1299
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;)V
    .locals 0

    .prologue
    .line 1299
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;-><init>(Lcom/cerience/reader/app/FilesFragment;)V

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;)Lcom/cerience/reader/app/FilesFragment;
    .locals 1

    .prologue
    .line 1299
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    return-object v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/16 v7, 0x64

    .line 1302
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    const-string v6, "SyncService"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1303
    const-string v5, "sync_type"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1304
    .local v4, "type":Ljava/lang/String;
    const-string v5, "type_account_info"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1306
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FilesFragment;->isResumed()Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5}, Lcom/cerience/reader/app/FilesFragment;->access$9(Lcom/cerience/reader/app/FilesFragment;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1307
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    .line 1342
    .end local v4    # "type":Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 1309
    .restart local v4    # "type":Ljava/lang/String;
    :cond_1
    const-string v5, "type_files"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1310
    const-string v5, "upload_name"

    invoke-virtual {p2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1311
    .local v1, "name":Ljava/lang/String;
    const-string v5, "upload_progress"

    invoke-virtual {p2, v5, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 1313
    .local v2, "progress":I
    if-eqz v1, :cond_2

    if-gt v2, v7, :cond_2

    .line 1314
    if-ltz v2, :cond_3

    .line 1315
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    const v6, 0x7f0400ec

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/FilesFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1316
    .local v3, "status":Ljava/lang/String;
    const-string v5, "%1"

    invoke-static {v3, v5, v1}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1317
    const-string v5, "%2"

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v5, v6}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1322
    :goto_1
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5}, Lcom/cerience/reader/app/FilesFragment;->access$10(Lcom/cerience/reader/app/FilesFragment;)Landroid/widget/TextView;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 1325
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    invoke-static {v5}, Lcom/cerience/reader/app/FilesFragment;->access$10(Lcom/cerience/reader/app/FilesFragment;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1328
    .end local v3    # "status":Ljava/lang/String;
    :cond_2
    if-ne v2, v7, :cond_0

    .line 1332
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 1333
    .local v0, "handler":Landroid/os/Handler;
    new-instance v5, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver$1;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver$1;-><init>(Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;)V

    .line 1338
    const-wide/16 v6, 0x3e8

    .line 1333
    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1319
    .end local v0    # "handler":Landroid/os/Handler;
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;->this$0:Lcom/cerience/reader/app/FilesFragment;

    const v6, 0x7f0400eb

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/FilesFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1320
    .restart local v3    # "status":Ljava/lang/String;
    const-string v5, "%1"

    invoke-static {v3, v5, v1}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1
.end method
