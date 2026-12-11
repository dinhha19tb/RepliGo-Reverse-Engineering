.class Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;
.super Ljava/lang/Object;
.source "FolderNavigationActivity.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->fetchFolderItems(Ljava/lang/String;II)Ljava/util/concurrent/FutureTask;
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

.field private final synthetic val$folderId:Ljava/lang/String;

.field private final synthetic val$limit:I

.field private final synthetic val$offset:I


# direct methods
.method constructor <init>(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;IILjava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    iput p2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$offset:I

    iput p3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$limit:I

    iput-object p4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$folderId:Ljava/lang/String;

    .line 511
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
    .line 515
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 516
    .local v2, "intent":Landroid/content/Intent;
    const-string v4, "PickerActivity_FetchedFolderItems"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    const-string v4, "PickerActivity_ArgOffset"

    iget v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$offset:I

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 518
    const-string v4, "PickerActivity_Limit"

    iget v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$limit:I

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 519
    const-string v4, "PickerActivity_FolderId"

    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$folderId:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 524
    :try_start_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 525
    .local v3, "itemFields":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const-string v4, "name"

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 526
    const-string v4, "size"

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 527
    const-string v4, "owned_by"

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 528
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    iget-object v4, v4, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getFoldersManager()Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;

    move-result-object v5

    iget-object v6, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$folderId:Ljava/lang/String;

    .line 529
    iget v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$limit:I

    iget v7, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->val$offset:I

    invoke-static {v4, v7}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->getFolderItemsRequestObject(II)Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;->addFields(Ljava/util/List;)Lcom/box/boxjavalibv2/requests/requestobjects/BoxDefaultRequestObject;

    move-result-object v4

    check-cast v4, Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;

    .line 528
    invoke-virtual {v5, v6, v4}, Lcom/box/boxjavalibv2/resourcemanagers/BoxFoldersManager;->getFolderItems(Ljava/lang/String;Lcom/box/boxjavalibv2/requests/requestobjects/BoxFolderRequestObject;)Lcom/box/boxjavalibv2/dao/BoxCollection;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;

    .line 530
    .local v0, "bc":Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;
    if-eqz v0, :cond_0

    .line 531
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 532
    const-string v4, "PickerActivity_Collection"

    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/box/restclientv2/exceptions/BoxRestException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/box/boxjavalibv2/exceptions/BoxServerException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 552
    :cond_0
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 555
    .end local v0    # "bc":Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;
    .end local v3    # "itemFields":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_0
    return-object v2

    .line 537
    :catch_0
    move-exception v1

    .line 538
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :try_start_1
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;->printStackTrace()V

    .line 539
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->handleAuthenticationError()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 552
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto :goto_0

    .line 541
    .end local v1    # "e":Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException;
    :catch_1
    move-exception v1

    .line 542
    .local v1, "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    :try_start_2
    invoke-virtual {v1}, Lcom/box/restclientv2/exceptions/BoxRestException;->printStackTrace()V

    .line 544
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 552
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto :goto_0

    .line 546
    .end local v1    # "e":Lcom/box/restclientv2/exceptions/BoxRestException;
    :catch_2
    move-exception v1

    .line 547
    .local v1, "e":Lcom/box/boxjavalibv2/exceptions/BoxServerException;
    :try_start_3
    invoke-virtual {v1}, Lcom/box/boxjavalibv2/exceptions/BoxServerException;->printStackTrace()V

    .line 549
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 552
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    goto :goto_0

    .line 551
    .end local v1    # "e":Lcom/box/boxjavalibv2/exceptions/BoxServerException;
    :catchall_0
    move-exception v4

    .line 552
    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->this$1:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-static {v5}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 553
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
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller$2;->call()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method
