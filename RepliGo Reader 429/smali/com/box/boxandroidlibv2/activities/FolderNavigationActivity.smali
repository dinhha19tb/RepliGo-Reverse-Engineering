.class public Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;
.super Landroid/app/Activity;
.source "FolderNavigationActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;,
        Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationBoxListItemAdapter;,
        Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/app/Activity;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# static fields
.field protected static final EXTRA_BOX_CLIENT_ID:Ljava/lang/String; = "extraClientId"

.field protected static final EXTRA_BOX_CLIENT_OAUTH:Ljava/lang/String; = "extraClient_oauth"

.field protected static final EXTRA_BOX_CLIENT_SECRET:Ljava/lang/String; = "extraClientSecret"

.field protected static final EXTRA_FOLDER_ID:Ljava/lang/String; = "extraFolderId"

.field protected static final EXTRA_NAV_NUMBER:Ljava/lang/String; = "nav"

.field protected static final EXTRA_SOURCE_TYPE:Ljava/lang/String; = "sdk_source"


# instance fields
.field private apiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field protected clientId:Ljava/lang/String;

.field protected clientSecret:Ljava/lang/String;

.field protected mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

.field private mController:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

.field private mControllerReceiver:Landroid/content/BroadcastReceiver;

.field protected mCurrentFolderId:Ljava/lang/String;

.field private mListView:Landroid/widget/ListView;

.field private mLocalBroadcastManager:Landroid/support/v4/content/LocalBroadcastManager;

.field protected mNavNumber:I

.field private mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

.field private thumbnailApiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 54
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 79
    const-string v0, "0"

    iput-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    .line 88
    const/4 v0, 0x0

    iput v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mNavNumber:I

    .line 54
    return-void
.end method

.method static synthetic access$0(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;)Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mController:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    return-object v0
.end method

.method static synthetic access$1(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;)Lcom/box/boxandroidlibv2/manager/ThumbnailManager;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    return-object v0
.end method

.method public static getLaunchIntent(Landroid/content/Context;Ljava/lang/String;Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "folderId"    # Ljava/lang/String;
    .param p2, "oauth"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    .param p3, "clientId"    # Ljava/lang/String;
    .param p4, "clientSecret"    # Ljava/lang/String;

    .prologue
    .line 244
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 245
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "extraFolderId"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 246
    const-string v1, "extraClient_oauth"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 247
    const-string v1, "extraClientId"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 248
    const-string v1, "extraClientSecret"

    invoke-virtual {v0, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    return-object v0
.end method


# virtual methods
.method protected getApiExecutor()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 7

    .prologue
    .line 340
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->apiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->apiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 341
    :cond_0
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x2

    const/16 v2, 0xa

    const-wide/16 v3, 0xe10

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->apiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 343
    :cond_1
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->apiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method protected getListView()Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 199
    sget v0, Lcom/box/boxandroidlibv2/R$id;->PickerListView:I

    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    return-object v0
.end method

.method public getLocalBroadcastManager()Landroid/support/v4/content/LocalBroadcastManager;
    .locals 1

    .prologue
    .line 363
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mLocalBroadcastManager:Landroid/support/v4/content/LocalBroadcastManager;

    return-object v0
.end method

.method protected getSourceType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 281
    const-string v0, "base_chooser"

    return-object v0
.end method

.method protected getThumbnailApiExecutor()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 7

    .prologue
    .line 352
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->thumbnailApiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->thumbnailApiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 353
    :cond_0
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    const/16 v2, 0xa

    const-wide/16 v3, 0xe10

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->thumbnailApiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 355
    :cond_1
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->thumbnailApiExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method protected handleAuthenticationError()V
    .locals 0

    .prologue
    .line 686
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->finish()V

    .line 687
    return-void
.end method

.method protected handleFileClick(Lcom/box/boxandroidlibv2/dao/BoxAndroidFile;)V
    .locals 0
    .param p1, "file"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidFile;

    .prologue
    .line 670
    return-void
.end method

.method protected handleFolderClick(Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;)V
    .locals 5
    .param p1, "folder"    # Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;

    .prologue
    .line 652
    :try_start_0
    invoke-virtual {p1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v1

    check-cast v1, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientId:Ljava/lang/String;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientSecret:Ljava/lang/String;

    invoke-static {p0, v2, v1, v3, v4}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getLaunchIntent(Landroid/content/Context;Ljava/lang/String;Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 653
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 654
    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0

    .line 660
    .end local v0    # "intent":Landroid/content/Intent;
    :goto_0
    return-void

    .line 656
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method protected handleOtherClick(Lcom/box/boxjavalibv2/dao/BoxItem;)V
    .locals 0
    .param p1, "item"    # Lcom/box/boxjavalibv2/dao/BoxItem;

    .prologue
    .line 680
    return-void
.end method

.method protected initializeBoxListItemAdapter(Lcom/box/boxandroidlibv2/manager/ThumbnailManager;)Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;
    .locals 2
    .param p1, "thumbNailManager"    # Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    .prologue
    .line 166
    new-instance v0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationBoxListItemAdapter;

    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    invoke-direct {v0, p0, p0, v1}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationBoxListItemAdapter;-><init>(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;Landroid/app/Activity;Lcom/box/boxandroidlibv2/manager/ThumbnailManager;)V

    return-object v0
.end method

.method protected initializeReceiver()Landroid/content/BroadcastReceiver;
    .locals 1

    .prologue
    .line 156
    new-instance v0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;

    invoke-direct {v0, p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$FolderNavigationReceiver;-><init>(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;)V

    return-object v0
.end method

.method protected initializeReceiverFilters()Landroid/content/IntentFilter;
    .locals 2

    .prologue
    .line 144
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 145
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "PickerActivity_FetchedFolder"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 146
    const-string v1, "PickerActivity_FetchedFolderItems"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 147
    const-string v1, "PickerActivity_DownloadedFileThumbnail"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 148
    return-object v0
.end method

.method protected initializeThumbnailManager()Lcom/box/boxandroidlibv2/manager/ThumbnailManager;
    .locals 3

    .prologue
    .line 175
    :try_start_0
    new-instance v1, Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/box/boxandroidlibv2/manager/ThumbnailManager;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 179
    :goto_0
    return-object v1

    .line 177
    :catch_0
    move-exception v0

    .line 178
    .local v0, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->finish()V

    .line 179
    const/4 v1, 0x0

    goto :goto_0
.end method

.method protected initializeViews()V
    .locals 2

    .prologue
    const/4 v1, -0x1

    .line 189
    sget v0, Lcom/box/boxandroidlibv2/R$layout;->boxandroidlibv2_layout_picker:I

    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->setContentView(I)V

    .line 191
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 192
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 93
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->initializeViews()V

    .line 94
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getListView()Landroid/widget/ListView;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    .line 96
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->initializeThumbnailManager()Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    .line 97
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    if-nez v2, :cond_0

    .line 137
    :goto_0
    return-void

    .line 101
    :cond_0
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    invoke-virtual {p0, v3}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->initializeBoxListItemAdapter(Lcom/box/boxandroidlibv2/manager/ThumbnailManager;)Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 102
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 103
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 104
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extraClientId"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientId:Ljava/lang/String;

    .line 105
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extraClientSecret"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientSecret:Ljava/lang/String;

    .line 106
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extraClient_oauth"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    .line 107
    .local v0, "authData":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    new-instance v2, Lcom/box/boxandroidlibv2/BoxAndroidClient;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientId:Ljava/lang/String;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientSecret:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5, v5}, Lcom/box/boxandroidlibv2/BoxAndroidClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    .line 108
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v2, v0}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 109
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "extraFolderId"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    .line 110
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "nav"

    invoke-virtual {v2, v3, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mNavNumber:I

    .line 112
    .end local v0    # "authData":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    :cond_1
    if-eqz p1, :cond_2

    .line 114
    const-string v2, "extraClientId"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientId:Ljava/lang/String;

    .line 115
    const-string v2, "extraClientSecret"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientSecret:Ljava/lang/String;

    .line 116
    const-string v2, "extraClient_oauth"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    .line 117
    .restart local v0    # "authData":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    new-instance v2, Lcom/box/boxandroidlibv2/BoxAndroidClient;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientId:Ljava/lang/String;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientSecret:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5, v5}, Lcom/box/boxandroidlibv2/BoxAndroidClient;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/box/boxjavalibv2/interfaces/IBoxResourceHub;Lcom/box/boxjavalibv2/interfaces/IBoxJSONParser;)V

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    .line 118
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v2, v0}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->authenticate(Lcom/box/boxjavalibv2/interfaces/IAuthData;)V

    .line 119
    const-string v2, "extraFolderId"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    .line 120
    const-string v2, "nav"

    invoke-virtual {p1, v2, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mNavNumber:I

    .line 122
    .end local v0    # "authData":Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;
    :cond_2
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    if-nez v2, :cond_3

    .line 123
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    if-nez v2, :cond_3

    .line 124
    const-string v2, "No client provided"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 125
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->finish()V

    goto/16 :goto_0

    .line 130
    :cond_3
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->initializeReceiverFilters()Landroid/content/IntentFilter;

    move-result-object v1

    .line 131
    .local v1, "filter":Landroid/content/IntentFilter;
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->initializeReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mControllerReceiver:Landroid/content/BroadcastReceiver;

    .line 132
    invoke-static {p0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v2

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mLocalBroadcastManager:Landroid/support/v4/content/LocalBroadcastManager;

    .line 133
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mLocalBroadcastManager:Landroid/support/v4/content/LocalBroadcastManager;

    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mControllerReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 134
    new-instance v2, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    invoke-direct {v2, p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;-><init>(Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;)V

    iput-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mController:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    .line 135
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    check-cast v2, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    new-instance v3, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mController:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->fetchFolder(Ljava/lang/String;)Ljava/util/concurrent/FutureTask;

    move-result-object v4

    const-string v5, "PickerActivity_FetchedFolder"

    invoke-direct {v3, v4, v5}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;-><init>(Ljava/util/concurrent/FutureTask;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->add(Lcom/box/boxandroidlibv2/viewdata/BoxListItem;)V

    .line 136
    iget-object v2, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mThumbnailManager:Lcom/box/boxandroidlibv2/manager/ThumbnailManager;

    invoke-virtual {v2}, Lcom/box/boxandroidlibv2/manager/ThumbnailManager;->deleteFilesInCacheDirectory()V

    goto/16 :goto_0
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 204
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 205
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mLocalBroadcastManager:Landroid/support/v4/content/LocalBroadcastManager;

    if-eqz v0, :cond_0

    .line 206
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mLocalBroadcastManager:Landroid/support/v4/content/LocalBroadcastManager;

    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mControllerReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 210
    :cond_0
    return-void
.end method

.method protected onDownloadedThumbnail(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 320
    const-string v0, "PickerActivity_ArgSuccess"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    const-string v1, "PickerActivity_FileId"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->update(Ljava/lang/String;)V

    .line 323
    :cond_0
    return-void
.end method

.method protected onFetchedFolder(Landroid/content/Intent;)V
    .locals 9
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v8, 0x0

    .line 259
    const-string v3, "PickerActivity_ArgSuccess"

    invoke-virtual {p1, v3, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    .line 260
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/box/boxandroidlibv2/R$string;->boxandroidlibv2_Problem_fetching_folder:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {p0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 278
    :cond_0
    :goto_0
    return-void

    .line 264
    :cond_1
    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    const-string v4, "PickerActivity_FolderId"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 266
    const-string v3, "PickerActivity_Folde"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;

    .line 267
    .local v1, "boxFolder":Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;
    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;->getItemCollection()Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;

    move-result-object v2

    .line 269
    .local v2, "collection":Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;
    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    .line 270
    .local v0, "adapter":Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->remove(Ljava/lang/String;)V

    .line 271
    invoke-virtual {v2}, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;->getTotalCount()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_0

    .line 273
    iget-object v3, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    check-cast v3, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    new-instance v4, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    iget-object v5, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mController:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    iget-object v6, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v7

    .line 274
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    .line 273
    invoke-virtual {v5, v6, v8, v7}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->fetchFolderItems(Ljava/lang/String;II)Ljava/util/concurrent/FutureTask;

    move-result-object v5

    .line 274
    const-string v6, "PickerActivity_FetchedFolderItems"

    invoke-direct {v4, v5, v6}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;-><init>(Ljava/util/concurrent/FutureTask;Ljava/lang/String;)V

    .line 273
    invoke-virtual {v3, v4}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->add(Lcom/box/boxandroidlibv2/viewdata/BoxListItem;)V

    goto :goto_0
.end method

.method protected onFetchedFolderItems(Landroid/content/Intent;)V
    .locals 9
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v6, -0x1

    .line 291
    const-string v4, "PickerActivity_ArgSuccess"

    const/4 v5, 0x0

    invoke-virtual {p1, v4, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_1

    .line 292
    invoke-virtual {p0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/box/boxandroidlibv2/R$string;->boxandroidlibv2_Problem_fetching_folder:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-static {p0, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 312
    :cond_0
    :goto_0
    return-void

    .line 296
    :cond_1
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    const-string v5, "PickerActivity_FolderId"

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 297
    const-string v4, "PickerActivity_Collection"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;

    .line 298
    .local v1, "collection":Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    .line 299
    .local v0, "adapter":Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;
    const-string v4, "PickerActivity_ArgOffset"

    invoke-virtual {p1, v4, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 300
    .local v3, "offset":I
    const-string v4, "PickerActivity_Limit"

    invoke-virtual {p1, v4, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 301
    .local v2, "limit":I
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->remove(Ljava/lang/String;)V

    .line 302
    invoke-virtual {v0, v1}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->add(Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;)V

    .line 303
    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;->getTotalCount()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 305
    iget-object v4, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mListView:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v4

    check-cast v4, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;

    new-instance v5, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    iget-object v6, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mController:Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;

    iget-object v7, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    .line 306
    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/dao/BoxAndroidCollection;->getEntries()Ljava/util/ArrayList;

    move-result-object v8

    .line 307
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/2addr v8, v3

    .line 305
    invoke-virtual {v6, v7, v8, v2}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity$Controller;->fetchFolderItems(Ljava/lang/String;II)Ljava/util/concurrent/FutureTask;

    move-result-object v6

    .line 308
    const-string v7, "PickerActivity_FetchedFolderItems"

    invoke-direct {v5, v6, v7}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;-><init>(Ljava/util/concurrent/FutureTask;Ljava/lang/String;)V

    .line 305
    invoke-virtual {v4, v5}, Lcom/box/boxandroidlibv2/adapters/BoxListItemAdapter;->add(Lcom/box/boxandroidlibv2/viewdata/BoxListItem;)V

    goto :goto_0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .param p2, "v"    # Landroid/view/View;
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
    .line 626
    .local p1, "listView":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;

    .line 627
    .local v1, "listItem":Lcom/box/boxandroidlibv2/viewdata/BoxListItem;
    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;->getType()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;->getType()I

    move-result v2

    if-nez v2, :cond_1

    .line 628
    :cond_0
    invoke-virtual {v1}, Lcom/box/boxandroidlibv2/viewdata/BoxListItem;->getBoxItem()Lcom/box/boxjavalibv2/dao/BoxItem;

    move-result-object v0

    .line 629
    .local v0, "item":Lcom/box/boxjavalibv2/dao/BoxItem;
    instance-of v2, v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;

    if-eqz v2, :cond_2

    .line 630
    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;

    .end local v0    # "item":Lcom/box/boxjavalibv2/dao/BoxItem;
    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->handleFolderClick(Lcom/box/boxandroidlibv2/dao/BoxAndroidFolder;)V

    .line 642
    :cond_1
    :goto_0
    return-void

    .line 633
    .restart local v0    # "item":Lcom/box/boxjavalibv2/dao/BoxItem;
    :cond_2
    instance-of v2, v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidFile;

    if-eqz v2, :cond_3

    .line 634
    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidFile;

    .end local v0    # "item":Lcom/box/boxjavalibv2/dao/BoxItem;
    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->handleFileClick(Lcom/box/boxandroidlibv2/dao/BoxAndroidFile;)V

    goto :goto_0

    .line 638
    .restart local v0    # "item":Lcom/box/boxjavalibv2/dao/BoxItem;
    :cond_3
    invoke-virtual {p0, v0}, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->handleOtherClick(Lcom/box/boxjavalibv2/dao/BoxItem;)V

    goto :goto_0
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "outState"    # Landroid/os/Bundle;

    .prologue
    .line 214
    const-string v0, "extraFolderId"

    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mCurrentFolderId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v0, "extraClientId"

    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    const-string v0, "extraClientSecret"

    iget-object v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->clientSecret:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    :try_start_0
    const-string v1, "extraClient_oauth"

    iget-object v0, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mClient:Lcom/box/boxandroidlibv2/BoxAndroidClient;

    invoke-virtual {v0}, Lcom/box/boxandroidlibv2/BoxAndroidClient;->getAuthData()Lcom/box/boxjavalibv2/dao/BoxOAuthToken;

    move-result-object v0

    check-cast v0, Lcom/box/boxandroidlibv2/dao/BoxAndroidOAuthData;

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V
    :try_end_0
    .catch Lcom/box/boxjavalibv2/exceptions/AuthFatalFailureException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    :goto_0
    const-string v0, "nav"

    iget v1, p0, Lcom/box/boxandroidlibv2/activities/FolderNavigationActivity;->mNavNumber:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 224
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 225
    return-void

    .line 220
    :catch_0
    move-exception v0

    goto :goto_0
.end method
