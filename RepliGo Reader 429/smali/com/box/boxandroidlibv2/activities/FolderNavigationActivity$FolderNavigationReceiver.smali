.class public Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "FolderNavigationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "FolderNavigationReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;


# direct methods
.method protected constructor <init>(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;)V
    .locals 0

    .prologue
    .line 371
    iput-object p1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;->this$0:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 375
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PickerActivity_FetchedFolder"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 376
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;->this$0:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    invoke-virtual {v0, p2}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->onFetchedFolder(Landroid/content/Intent;)V

    .line 384
    :cond_0
    :goto_0
    return-void

    .line 378
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PickerActivity_FetchedFolderItems"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 379
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;->this$0:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    invoke-virtual {v0, p2}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->onFetchedFolderItems(Landroid/content/Intent;)V

    goto :goto_0

    .line 381
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PickerActivity_DownloadedFileThumbnail"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 382
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;->this$0:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    invoke-virtual {v0, p2}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->onDownloadedThumbnail(Landroid/content/Intent;)V

    goto :goto_0
.end method
