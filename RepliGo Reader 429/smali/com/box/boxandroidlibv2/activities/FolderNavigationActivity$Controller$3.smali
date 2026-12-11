.class Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;
.super Ljava/lang/Object;
.source "FolderNavigationActivity.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->downloadThumbnail(Ljava/lang/String;Ljava/io/File;Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;)Ljava/util/concurrent/FutureTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable",
        "<",
        "Landroid/content/Intent;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

.field private final synthetic val$downloadLocation:Ljava/io/File;

.field private final synthetic val$fileId:Ljava/lang/String;

.field private final synthetic val$holder:Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;


# direct methods
.method constructor <init>(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;Ljava/lang/String;Ljava/io/File;Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    iput-object p2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$fileId:Ljava/lang/String;

    iput-object p3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$downloadLocation:Ljava/io/File;

    iput-object p4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$holder:Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;

    .line 569
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Landroid/content/Intent;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 573
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 574
    .local v2, "intent":Landroid/content/Intent;
    const-string v4, "PickerActivity_DownloadedFileThumbnail"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 575
    const-string v4, "PickerActivity_FileId"

    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$fileId:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 576
    const-string v4, "PickerActivity_ArgSuccess"

    invoke-virtual {v2, v4, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 579
    :try_start_0
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$downloadLocation:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$downloadLocation:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    .line 580
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/BoxServerException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 613
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 616
    :goto_0
    return-object v2

    .line 584
    :cond_0
    :try_start_1
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$holder:Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;->getBoxListItem()Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$holder:Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;->getBoxListItem()Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;->getBoxItem()Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v4

    instance-of v4, v4, Lcom/box/boxandroidlibv2/dao/BoxAndroidFile;

    if-eqz v4, :cond_1

    .line 585
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$holder:Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter$ViewHolder;->getBoxListItem()Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;->getBoxItem()Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxjavalibv2/dao/BoxItem;->getId()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$fileId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 586
    :cond_1
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_1
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/BoxServerException; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 613
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto :goto_0

    .line 590
    :cond_2
    :try_start_2
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    iget-object v4, v4, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFilesManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;

    move-result-object v4

    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$fileId:Ljava/lang/String;

    const-string v6, "png"

    invoke-static {}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;->previewRequestObject()Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;

    move-result-object v7

    invoke-virtual {v4, v5, v6, v7}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFilesManager;->downloadThumbnail(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxImageRequestObject;)Ljava/io/InputStream;

    move-result-object v1

    .line 591
    .local v1, "input":Ljava/io/InputStream;
    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$downloadLocation:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/BoxServerException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 593
    .local v3, "output":Ljava/io/FileOutputStream;
    :try_start_3
    invoke-static {v1, v3}, Lorg/apache/commons/io/IOUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 596
    :try_start_4
    invoke-static {v1}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 597
    invoke-static {v3}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/OutputStream;)V

    .line 599
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->val$downloadLocation:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 600
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_4
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/BoxServerException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 613
    :cond_3
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 595
    :catchall_0
    move-exception v4

    .line 596
    :try_start_5
    invoke-static {v1}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/InputStream;)V

    .line 597
    invoke-static {v3}, Lorg/apache/commons/io/IOUtils;->closeQuietly(Ljava/io/OutputStream;)V

    .line 598
    throw v4
    :try_end_5
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/BoxServerException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 603
    .end local v1    # "input":Ljava/io/InputStream;
    .end local v3    # "output":Ljava/io/FileOutputStream;
    :catch_0
    move-exception v0

    .line 604
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :try_start_6
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->handleAuthenticationError()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 613
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 606
    .end local v0    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :catch_1
    move-exception v0

    .line 607
    .local v0, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    :try_start_7
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 613
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 609
    .end local v0    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    :catch_2
    move-exception v0

    .line 610
    .local v0, "e":Lcom/box/boxjavalibv2/exceptions/BoxServerException;
    :try_start_8
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 613
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto/16 :goto_0

    .line 612
    .end local v0    # "e":Lcom/box/boxjavalibv2/exceptions/BoxServerException;
    :catchall_1
    move-exception v4

    .line 613
    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v5}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 614
    throw v4
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$3;->call()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method
