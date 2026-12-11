.class public Lcom/cerience/reader/app/FilesFragment;
.super Landroid/support/v4/app/DialogFragment;
.source "FilesFragment.java"

# interfaces
.implements Lcom/cerience/reader/app/OperationListener;
.implements Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/FilesFragment$DirPosOffset;,
        Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;,
        Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;,
        Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v4/app/DialogFragment;",
        "Lcom/cerience/reader/app/OperationListener;",
        "Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;",
        "Landroid/widget/AdapterView$OnItemClickListener;",
        "Landroid/widget/AbsListView$OnScrollListener;"
    }
.end annotation


# static fields
.field public static final ARG_CUR_DIR:Ljava/lang/String; = "arg_cur_dir"

.field public static final ARG_FRAGMENT_ID:Ljava/lang/String; = "arg_fragment_id"

.field private static final DIR_BACKWARD:I = -0x1

.field private static final DIR_FORWARD:I = 0x1

.field public static final FRAGMENT_ID_CLOUD:I = 0x3

.field public static final FRAGMENT_ID_DEVICE:I = 0x2

.field public static final FRAGMENT_ID_NONE:I = 0x0

.field public static final FRAGMENT_ID_RECENT:I = 0x1

.field private static final INVALID_POS:I = -0x80000000

.field private static final RESERVE_CACHE_CAPACITY:I = 0x4e20

.field public static final TAG_OPEN_FILE_DIALOG:Ljava/lang/String; = "tag_open_file_dialog"

.field public static final TAG_SELECT_FOLDER_DIALOG:Ljava/lang/String; = "tag_select_folder_dialog"


# instance fields
.field private accountManager:Lcom/cerience/reader/app/AccountManager;

.field private actionMode:Landroid/view/ActionMode;

.field private clickListener:Landroid/content/DialogInterface$OnClickListener;

.field private curDir:Ljava/lang/String;

.field private curPos:I

.field private dirPosOffsets:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lcom/cerience/reader/app/FilesFragment$DirPosOffset;",
            ">;"
        }
    .end annotation
.end field

.field private emptyView:Landroid/widget/TextView;

.field private ext:Ljava/lang/String;

.field private fileAdapter:Lcom/cerience/reader/app/FileAdapter;

.field private firstVisiblePos:I

.field private gridView:Landroid/widget/GridView;

.field private itemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

.field private listView:Landroid/widget/ListView;

.field private paused:Z

.field private scrolling:Z

.field private statusLabel:Landroid/widget/TextView;

.field private syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

.field private thumbIncrement:I

.field private thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

.field private viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 55
    invoke-direct {p0}, Landroid/support/v4/app/DialogFragment;-><init>()V

    .line 79
    const-string v0, ".pdf"

    iput-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->ext:Ljava/lang/String;

    .line 92
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/cerience/reader/app/FilesFragment;->curPos:I

    .line 93
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbIncrement:I

    .line 94
    iput-boolean v1, p0, Lcom/cerience/reader/app/FilesFragment;->paused:Z

    .line 95
    iput-boolean v1, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    .line 96
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->dirPosOffsets:Ljava/util/HashMap;

    .line 55
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/FilesFragment;)[Lcom/cerience/reader/app/FileItem;
    .locals 1

    .prologue
    .line 691
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getCheckedItems()[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;)V
    .locals 0

    .prologue
    .line 585
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->delete([Lcom/cerience/reader/app/FileItem;)V

    return-void
.end method

.method static synthetic access$10(Lcom/cerience/reader/app/FilesFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 80
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$11(Lcom/cerience/reader/app/FilesFragment;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 819
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$12(Lcom/cerience/reader/app/FilesFragment;)Landroid/content/DialogInterface$OnClickListener;
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    return-object v0
.end method

.method static synthetic access$13(Lcom/cerience/reader/app/FilesFragment;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$14(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)[Lcom/cerience/reader/app/FileItem;
    .locals 1

    .prologue
    .line 704
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/FilesFragment;->getFilteredItems([Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/FileItem;
    .locals 1

    .prologue
    .line 680
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getCheckedItem()Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$3(Lcom/cerience/reader/app/FilesFragment;)Lcom/cerience/reader/app/AccountManager;
    .locals 1

    .prologue
    .line 97
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    return-object v0
.end method

.method static synthetic access$4(Lcom/cerience/reader/app/FilesFragment;)Landroid/content/Intent;
    .locals 1

    .prologue
    .line 538
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->createShareIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$5(Lcom/cerience/reader/app/FilesFragment;Landroid/view/ActionMode;)V
    .locals 0

    .prologue
    .line 88
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    return-void
.end method

.method static synthetic access$6(Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 773
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->selectAll()V

    return-void
.end method

.method static synthetic access$7(Lcom/cerience/reader/app/FilesFragment;)Landroid/widget/AbsListView;
    .locals 1

    .prologue
    .line 626
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$8(Lcom/cerience/reader/app/FilesFragment;)V
    .locals 0

    .prologue
    .line 785
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->updateActionMode()V

    return-void
.end method

.method static synthetic access$9(Lcom/cerience/reader/app/FilesFragment;)Z
    .locals 1

    .prologue
    .line 632
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v0

    return v0
.end method

.method private calcNextThumbnailPos(I)I
    .locals 13
    .param p1, "requestedPos"    # I

    .prologue
    .line 479
    iget-object v11, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    monitor-enter v11

    .line 480
    :try_start_0
    iget-object v10, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v10, :cond_4

    .line 481
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v2

    .line 482
    .local v2, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getCount()I

    move-result v0

    .line 483
    .local v0, "count":I
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v3

    .line 484
    .local v3, "firstPos":I
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getLastVisiblePosition()I

    move-result v4

    .line 490
    .local v4, "lastPos":I
    if-ge v4, v0, :cond_3

    .line 492
    if-lt p1, v3, :cond_0

    if-gt p1, v4, :cond_0

    .line 493
    move v7, p1

    .local v7, "pos":I
    :goto_0
    if-le v7, v4, :cond_5

    .line 500
    .end local v7    # "pos":I
    :cond_0
    iget-object v10, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v10}, Lcom/cerience/reader/app/ThumbnailManager;->cacheAvailable()I

    move-result v10

    const/16 v12, 0x4e20

    if-le v10, v12, :cond_3

    .line 502
    sub-int v10, v4, v3

    add-int/lit8 v8, v10, 0x1

    .line 503
    .local v8, "thumbsPerScreen":I
    mul-int/lit8 v9, v8, 0x7

    .line 504
    .local v9, "totalLoadedThumbs":I
    div-int/lit8 v10, v9, 0x2

    sub-int v10, v3, v10

    const/4 v12, 0x0

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 505
    .local v6, "minPos":I
    add-int v10, v6, v9

    add-int/lit8 v12, v0, -0x1

    invoke-static {v10, v12}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 506
    .local v5, "maxPos":I
    sub-int v10, v5, v9

    const/4 v12, 0x0

    invoke-static {v10, v12}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 509
    if-le p1, v4, :cond_1

    if-gt p1, v5, :cond_1

    .line 510
    move v7, p1

    .restart local v7    # "pos":I
    :goto_1
    if-le v7, v5, :cond_7

    .line 518
    .end local v7    # "pos":I
    :cond_1
    if-le p1, v5, :cond_2

    .line 519
    add-int/lit8 p1, v3, -0x1

    .line 520
    const/4 v10, -0x1

    iput v10, p0, Lcom/cerience/reader/app/FilesFragment;->thumbIncrement:I

    .line 522
    :cond_2
    if-lt p1, v6, :cond_3

    if-ge p1, v3, :cond_3

    .line 523
    move v7, p1

    .restart local v7    # "pos":I
    :goto_2
    if-ge v7, v6, :cond_9

    .line 532
    .end local v5    # "maxPos":I
    .end local v6    # "minPos":I
    .end local v7    # "pos":I
    .end local v8    # "thumbsPerScreen":I
    .end local v9    # "totalLoadedThumbs":I
    :cond_3
    const/4 v10, 0x1

    iput v10, p0, Lcom/cerience/reader/app/FilesFragment;->thumbIncrement:I

    .line 479
    .end local v0    # "count":I
    .end local v2    # "fileView":Landroid/widget/AbsListView;
    .end local v3    # "firstPos":I
    .end local v4    # "lastPos":I
    :cond_4
    monitor-exit v11

    .line 535
    const/high16 v7, -0x80000000

    :goto_3
    return v7

    .line 494
    .restart local v0    # "count":I
    .restart local v2    # "fileView":Landroid/widget/AbsListView;
    .restart local v3    # "firstPos":I
    .restart local v4    # "lastPos":I
    .restart local v7    # "pos":I
    :cond_5
    iget-object v10, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v10, v7}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 495
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 496
    monitor-exit v11

    goto :goto_3

    .line 479
    .end local v0    # "count":I
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v2    # "fileView":Landroid/widget/AbsListView;
    .end local v3    # "firstPos":I
    .end local v4    # "lastPos":I
    .end local v7    # "pos":I
    :catchall_0
    move-exception v10

    monitor-exit v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v10

    .line 493
    .restart local v0    # "count":I
    .restart local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .restart local v2    # "fileView":Landroid/widget/AbsListView;
    .restart local v3    # "firstPos":I
    .restart local v4    # "lastPos":I
    .restart local v7    # "pos":I
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 511
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .restart local v5    # "maxPos":I
    .restart local v6    # "minPos":I
    .restart local v8    # "thumbsPerScreen":I
    .restart local v9    # "totalLoadedThumbs":I
    :cond_7
    :try_start_1
    iget-object v10, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v10, v7}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 512
    .restart local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 513
    monitor-exit v11

    goto :goto_3

    .line 510
    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 524
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_9
    iget-object v10, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v10, v7}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 525
    .restart local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v10

    if-eqz v10, :cond_a

    .line 526
    monitor-exit v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 523
    :cond_a
    add-int/lit8 v7, v7, -0x1

    goto :goto_2
.end method

.method private createShareIntent()Landroid/content/Intent;
    .locals 13

    .prologue
    const/4 v12, 0x1

    .line 540
    const/4 v5, 0x0

    .line 541
    .local v5, "intent":Landroid/content/Intent;
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0xb

    if-lt v10, v11, :cond_1

    .line 542
    const/4 v1, 0x0

    .line 543
    .local v1, "docTitle":Ljava/lang/String;
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v3

    .line 544
    .local v3, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v3}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v0

    .line 545
    .local v0, "checkedCount":I
    invoke-virtual {v3}, Landroid/widget/AbsListView;->getCount()I

    move-result v8

    .line 546
    .local v8, "totalCount":I
    new-array v9, v0, [Landroid/net/Uri;

    .line 547
    .local v9, "uris":[Landroid/net/Uri;
    const/4 v6, 0x0

    .line 548
    .local v6, "j":I
    const/4 v4, 0x0

    .local v4, "i":I
    move v7, v6

    .end local v6    # "j":I
    .local v7, "j":I
    :goto_0
    if-ge v4, v8, :cond_0

    if-lt v7, v0, :cond_2

    .line 557
    :cond_0
    if-ne v0, v12, :cond_4

    .line 558
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v10

    const/4 v11, 0x0

    aget-object v11, v9, v11

    invoke-static {v10, v1, v11}, Lcom/cerience/reader/app/Utils;->createShareIntent(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v5

    .line 563
    .end local v0    # "checkedCount":I
    .end local v1    # "docTitle":Ljava/lang/String;
    .end local v3    # "fileView":Landroid/widget/AbsListView;
    .end local v4    # "i":I
    .end local v7    # "j":I
    .end local v8    # "totalCount":I
    .end local v9    # "uris":[Landroid/net/Uri;
    :cond_1
    :goto_1
    return-object v5

    .line 549
    .restart local v0    # "checkedCount":I
    .restart local v1    # "docTitle":Ljava/lang/String;
    .restart local v3    # "fileView":Landroid/widget/AbsListView;
    .restart local v4    # "i":I
    .restart local v7    # "j":I
    .restart local v8    # "totalCount":I
    .restart local v9    # "uris":[Landroid/net/Uri;
    :cond_2
    invoke-virtual {v3, v4}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 550
    invoke-virtual {v3, v4}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/app/FileItem;

    .line 551
    .local v2, "fileItem":Lcom/cerience/reader/app/FileItem;
    add-int/lit8 v6, v7, 0x1

    .end local v7    # "j":I
    .restart local v6    # "j":I
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v10

    invoke-static {v10}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v10

    aput-object v10, v9, v7

    .line 552
    if-ne v0, v12, :cond_3

    .line 553
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v10

    invoke-virtual {v2, v10}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 548
    .end local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    move v7, v6

    .end local v6    # "j":I
    .restart local v7    # "j":I
    goto :goto_0

    .line 560
    :cond_4
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v10

    invoke-static {v10, v9}, Lcom/cerience/reader/app/Utils;->createShareIntent(Landroid/content/Context;[Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v5

    goto :goto_1

    :cond_5
    move v6, v7

    .end local v7    # "j":I
    .restart local v6    # "j":I
    goto :goto_2
.end method

.method private createView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 4
    .param p1, "inflater"    # Landroid/view/LayoutInflater;

    .prologue
    .line 567
    const v2, 0x7f030018

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 569
    .local v1, "view":Landroid/view/View;
    const v2, 0x7f070032

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    .line 571
    const v2, 0x1020004

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->emptyView:Landroid/widget/TextView;

    .line 573
    const v2, 0x7f070033

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/GridView;

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    .line 574
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Utils;->getThumbSize(Landroid/app/Activity;)I

    move-result v0

    .line 575
    .local v0, "size":I
    mul-int/lit8 v2, v0, 0x78

    div-int/lit8 v0, v2, 0x64

    .line 576
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2, v0}, Landroid/widget/GridView;->setColumnWidth(I)V

    .line 577
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-direct {p0, v2, v1}, Lcom/cerience/reader/app/FilesFragment;->initFileView(Landroid/widget/AbsListView;Landroid/view/View;)V

    .line 579
    const v2, 0x7f070034

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    .line 580
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    invoke-direct {p0, v2, v1}, Lcom/cerience/reader/app/FilesFragment;->initFileView(Landroid/widget/AbsListView;Landroid/view/View;)V

    .line 582
    return-object v1
.end method

.method private delete([Lcom/cerience/reader/app/FileItem;)V
    .locals 8
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    const/4 v7, 0x0

    .line 586
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 587
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v2, 0x7f040025

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 589
    array-length v2, p1

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 590
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f040027

    const-string v4, "%1"

    aget-object v5, p1, v7

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 592
    .local v1, "msg":Ljava/lang/String;
    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 593
    const v2, 0x7f0400ed

    new-instance v3, Lcom/cerience/reader/app/FilesFragment$5;

    invoke-direct {v3, p0, p1}, Lcom/cerience/reader/app/FilesFragment$5;-><init>(Lcom/cerience/reader/app/FilesFragment;[Lcom/cerience/reader/app/FileItem;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 622
    const v2, 0x7f0400c8

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 623
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 624
    return-void

    .line 591
    .end local v1    # "msg":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f040029

    const-string v4, "%1"

    array-length v5, p1

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v3, v4, v5}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "msg":Ljava/lang/String;
    goto :goto_0
.end method

.method private getActiveView()Landroid/widget/AbsListView;
    .locals 2

    .prologue
    .line 627
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getFileViewLayout(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 628
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    .line 629
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    goto :goto_0
.end method

.method private getCheckedItem()Lcom/cerience/reader/app/FileItem;
    .locals 4

    .prologue
    .line 681
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 682
    .local v0, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getCount()I

    move-result v2

    .line 683
    .local v2, "totalCount":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v2, :cond_0

    .line 688
    const/4 v3, 0x0

    :goto_1
    return-object v3

    .line 684
    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 685
    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/app/FileItem;

    goto :goto_1

    .line 683
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private getCheckedItems()[Lcom/cerience/reader/app/FileItem;
    .locals 8

    .prologue
    .line 692
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v2

    .line 693
    .local v2, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v0

    .line 694
    .local v0, "checkedCount":I
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getCount()I

    move-result v6

    .line 695
    .local v6, "totalCount":I
    new-array v1, v0, [Lcom/cerience/reader/app/FileItem;

    .line 696
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v3, 0x0

    .local v3, "i":I
    const/4 v4, 0x0

    .local v4, "j":I
    move v5, v4

    .end local v4    # "j":I
    .local v5, "j":I
    :goto_0
    if-ge v3, v6, :cond_0

    if-lt v5, v0, :cond_1

    .line 701
    :cond_0
    return-object v1

    .line 697
    :cond_1
    invoke-virtual {v2, v3}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 698
    add-int/lit8 v4, v5, 0x1

    .end local v5    # "j":I
    .restart local v4    # "j":I
    invoke-virtual {v2, v3}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/cerience/reader/app/FileItem;

    aput-object v7, v1, v5

    .line 696
    :goto_1
    add-int/lit8 v3, v3, 0x1

    move v5, v4

    .end local v4    # "j":I
    .restart local v5    # "j":I
    goto :goto_0

    :cond_2
    move v4, v5

    .end local v5    # "j":I
    .restart local v4    # "j":I
    goto :goto_1
.end method

.method private getFilteredItems([Lcom/cerience/reader/app/FileItem;Lcom/cerience/reader/app/Account;)[Lcom/cerience/reader/app/FileItem;
    .locals 6
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p2, "account"    # Lcom/cerience/reader/app/Account;

    .prologue
    .line 705
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 706
    .local v2, "filteredItems":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/FileItem;>;"
    if-nez p2, :cond_3

    .line 708
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    const-string v5, "cloud"

    invoke-static {v4, v5}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 709
    .local v0, "cloudPath":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, p1

    if-lt v3, v4, :cond_1

    .line 724
    .end local v0    # "cloudPath":Ljava/lang/String;
    :cond_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Lcom/cerience/reader/app/FileItem;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcom/cerience/reader/app/FileItem;

    return-object v4

    .line 710
    .restart local v0    # "cloudPath":Ljava/lang/String;
    :cond_1
    aget-object v1, p1, v3

    .line 711
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 712
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 709
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 717
    .end local v0    # "cloudPath":Ljava/lang/String;
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v3    # "i":I
    :cond_3
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_1
    array-length v4, p1

    if-ge v3, v4, :cond_0

    .line 718
    aget-object v1, p1, v3

    .line 719
    .restart local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Lcom/cerience/reader/app/Account;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 720
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 717
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1
.end method

.method private initFileView(Landroid/widget/AbsListView;Landroid/view/View;)V
    .locals 2
    .param p1, "fileView"    # Landroid/widget/AbsListView;
    .param p2, "view"    # Landroid/view/View;

    .prologue
    .line 657
    invoke-virtual {p1, p0}, Landroid/widget/AbsListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 658
    invoke-virtual {p1, p0}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 661
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag_select_folder_dialog"

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag_open_file_dialog"

    if-eq v0, v1, :cond_2

    .line 662
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_1

    .line 666
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_0

    .line 667
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->setChoiceMode(I)V

    .line 668
    new-instance v0, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;-><init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/FilesFragment$MyMultiChoiceModeListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->setMultiChoiceModeListener(Landroid/widget/AbsListView$MultiChoiceModeListener;)V

    .line 678
    :cond_0
    :goto_0
    return-void

    .line 672
    :cond_1
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->registerForContextMenu(Landroid/view/View;)V

    goto :goto_0

    .line 674
    :cond_2
    invoke-static {}, Lcom/cerience/reader/app/Utils;->isNook()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 676
    const/high16 v0, -0x1000000

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0
.end method

.method private isCloudFragment()Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 633
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 634
    .local v0, "args":Landroid/os/Bundle;
    if-eqz v0, :cond_0

    .line 635
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    const/4 v1, 0x1

    .line 637
    :cond_0
    return v1
.end method

.method private isDeviceFragment()Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 641
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 642
    .local v0, "args":Landroid/os/Bundle;
    if-eqz v0, :cond_0

    .line 643
    const-string v2, "arg_fragment_id"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    const/4 v1, 0x1

    .line 645
    :cond_0
    return v1
.end method

.method private isRecentFragment()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 649
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 650
    .local v0, "args":Landroid/os/Bundle;
    if-eqz v0, :cond_1

    .line 651
    const-string v3, "arg_fragment_id"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v1, :cond_0

    .line 653
    :goto_0
    return v1

    :cond_0
    move v1, v2

    .line 651
    goto :goto_0

    :cond_1
    move v1, v2

    .line 653
    goto :goto_0
.end method

.method private nextThumbnail(I)I
    .locals 6
    .param p1, "pos"    # I

    .prologue
    const/high16 v3, -0x80000000

    .line 728
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    monitor-enter v4

    .line 729
    :try_start_0
    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v5, :cond_1

    .line 730
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->calcNextThumbnailPos(I)I

    move-result v2

    .line 731
    .local v2, "nextPos":I
    if-eq v2, v3, :cond_0

    .line 732
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v1

    .line 733
    .local v1, "fileView":Landroid/widget/AbsListView;
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/app/FileAdapter;->getItem(I)Lcom/cerience/reader/app/FileItem;

    move-result-object v0

    .line 734
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/app/FileAdapter;->setProgressPos(I)V

    .line 735
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v3, v0, v2, v1, p0}, Lcom/cerience/reader/app/ThumbnailManager;->loadThumbnail(Lcom/cerience/reader/app/FileItem;ILandroid/view/View;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V

    .line 737
    .end local v0    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v1    # "fileView":Landroid/widget/AbsListView;
    :cond_0
    iput v2, p0, Lcom/cerience/reader/app/FilesFragment;->curPos:I

    .line 738
    monitor-exit v4

    .line 740
    .end local v2    # "nextPos":I
    :goto_0
    return v2

    :cond_1
    monitor-exit v4

    move v2, v3

    goto :goto_0

    .line 728
    :catchall_0
    move-exception v3

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method private promptRemoveRecent(Lcom/cerience/reader/app/FileItem;)V
    .locals 3
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 134
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 135
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v1, 0x7f040025

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 136
    const v1, 0x7f04004c

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 137
    const v1, 0x7f0400ed

    new-instance v2, Lcom/cerience/reader/app/FilesFragment$1;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/FilesFragment$1;-><init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/FileItem;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 144
    const v1, 0x7f0400c8

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 145
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 146
    return-void
.end method

.method private saveDirPosOffset(Z)V
    .locals 7
    .param p1, "reset"    # Z

    .prologue
    const/4 v1, 0x0

    .line 759
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v4

    if-nez v4, :cond_0

    .line 760
    if-eqz p1, :cond_1

    .line 761
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->dirPosOffsets:Ljava/util/HashMap;

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    new-instance v6, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;

    invoke-direct {v6, v1, v1}, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 771
    :cond_0
    :goto_0
    return-void

    .line 764
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 765
    .local v0, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    .line 766
    .local v2, "pos":I
    invoke-virtual {v0, v1}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 767
    .local v3, "view":Landroid/view/View;
    if-nez v3, :cond_2

    .line 768
    .local v1, "offset":I
    :goto_1
    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->dirPosOffsets:Ljava/util/HashMap;

    iget-object v5, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    new-instance v6, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;

    invoke-direct {v6, v2, v1}, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 767
    .end local v1    # "offset":I
    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v1

    goto :goto_1
.end method

.method private selectAll()V
    .locals 5

    .prologue
    .line 774
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v2

    .line 775
    .local v2, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v2}, Landroid/widget/AbsListView;->getCount()I

    move-result v0

    .line 776
    .local v0, "count":I
    const/4 v3, 0x0

    .local v3, "pos":I
    :goto_0
    if-lt v3, v0, :cond_0

    .line 783
    return-void

    .line 777
    :cond_0
    if-nez v3, :cond_1

    .line 778
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/FileItem;

    .line 779
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isUp()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 776
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 781
    :cond_1
    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/widget/AbsListView;->setItemChecked(IZ)V

    goto :goto_1
.end method

.method private updateActionMode()V
    .locals 12

    .prologue
    .line 786
    iget-object v8, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    if-eqz v8, :cond_0

    .line 787
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v3

    .line 788
    .local v3, "fileView":Landroid/widget/AbsListView;
    invoke-virtual {v3}, Landroid/widget/AbsListView;->getCheckedItemCount()I

    move-result v1

    .line 789
    .local v1, "checkedCount":I
    const/4 v0, 0x0

    .line 790
    .local v0, "accountsChecked":I
    const/4 v4, 0x0

    .line 791
    .local v4, "folderChecked":Z
    invoke-virtual {v3}, Landroid/widget/AbsListView;->getCount()I

    move-result v7

    .line 792
    .local v7, "totalCount":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-lt v5, v7, :cond_1

    .line 803
    iget-object v8, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    invoke-virtual {v8}, Landroid/view/ActionMode;->getMenu()Landroid/view/Menu;

    move-result-object v8

    invoke-direct {p0, v8, v0, v1, v4}, Lcom/cerience/reader/app/FilesFragment;->updateMenu(Landroid/view/Menu;IIZ)V

    .line 805
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v8

    const v9, 0x7f0400ce

    const-string v10, "%1"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v9, v10, v11}, Lcom/cerience/reader/app/Utils;->replace(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 806
    .local v6, "title":Ljava/lang/String;
    iget-object v8, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    invoke-virtual {v8}, Landroid/view/ActionMode;->getCustomView()Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/Button;

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 807
    iget-object v8, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    invoke-virtual {v8}, Landroid/view/ActionMode;->invalidate()V

    .line 809
    .end local v0    # "accountsChecked":I
    .end local v1    # "checkedCount":I
    .end local v3    # "fileView":Landroid/widget/AbsListView;
    .end local v4    # "folderChecked":Z
    .end local v5    # "i":I
    .end local v6    # "title":Ljava/lang/String;
    .end local v7    # "totalCount":I
    :cond_0
    return-void

    .line 793
    .restart local v0    # "accountsChecked":I
    .restart local v1    # "checkedCount":I
    .restart local v3    # "fileView":Landroid/widget/AbsListView;
    .restart local v4    # "folderChecked":Z
    .restart local v5    # "i":I
    .restart local v7    # "totalCount":I
    :cond_1
    invoke-virtual {v3, v5}, Landroid/widget/AbsListView;->isItemChecked(I)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 794
    invoke-virtual {v3, v5}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/app/FileItem;

    .line 795
    .local v2, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v8

    if-eqz v8, :cond_3

    .line 796
    add-int/lit8 v0, v0, 0x1

    .line 792
    .end local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_2
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 797
    .restart local v2    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_3
    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 798
    const/4 v4, 0x1

    goto :goto_1
.end method

.method private updateMenu(Landroid/view/Menu;IIZ)V
    .locals 4
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "accountsChecked"    # I
    .param p3, "checkedCount"    # I
    .param p4, "folderChecked"    # Z

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 812
    const v0, 0x7f070071

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v0

    if-eqz v0, :cond_0

    if-lez p3, :cond_0

    move v0, v1

    :goto_0
    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 813
    const v0, 0x7f07006f

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    if-lez p3, :cond_1

    move v0, v1

    :goto_1
    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 814
    const v0, 0x7f070073

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    if-ne p3, v1, :cond_2

    move v0, v1

    :goto_2
    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 815
    const v0, 0x7f070072

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    if-ne p3, v1, :cond_3

    if-nez p2, :cond_3

    move v0, v1

    :goto_3
    invoke-interface {v3, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 816
    const v0, 0x7f070070

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-lez p3, :cond_4

    if-nez p4, :cond_4

    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v3

    if-nez v3, :cond_4

    :goto_4
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 817
    return-void

    :cond_0
    move v0, v2

    .line 812
    goto :goto_0

    :cond_1
    move v0, v2

    .line 813
    goto :goto_1

    :cond_2
    move v0, v2

    .line 814
    goto :goto_2

    :cond_3
    move v0, v2

    .line 815
    goto :goto_3

    :cond_4
    move v1, v2

    .line 816
    goto :goto_4
.end method

.method private updateStatusBar(Ljava/lang/String;)V
    .locals 5
    .param p1, "status"    # Ljava/lang/String;

    .prologue
    .line 821
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/cerience/reader/app/SyncService;->isUploading()Z

    move-result v3

    if-nez v3, :cond_0

    .line 822
    if-nez p1, :cond_6

    .line 823
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 824
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    const v4, 0x7f0400db

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 847
    :cond_0
    :goto_0
    return-void

    .line 825
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 826
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 827
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 828
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 829
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 830
    .local v0, "account":Lcom/cerience/reader/app/Account;
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getAccountName()Ljava/lang/String;

    move-result-object v2

    .line 831
    .local v2, "str":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getUserName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 832
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getUserName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 834
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/Account;->getRemotePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 835
    .local v1, "path":Ljava/lang/String;
    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 836
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 838
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 840
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "str":Ljava/lang/String;
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    const v4, 0x7f0400b8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 844
    :cond_6
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->statusLabel:Landroid/widget/TextView;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0
.end method


# virtual methods
.method public canNavigateUp()Z
    .locals 5

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 104
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 105
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-static {}, Lcom/cerience/reader/app/Device;->getStorageRoot()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 109
    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    .line 105
    goto :goto_0

    .line 106
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 107
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    const-string v4, "cloud"

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public finishActionMode()V
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    invoke-virtual {v0}, Landroid/view/ActionMode;->finish()V

    .line 116
    :cond_0
    return-void
.end method

.method public getCurDir()Ljava/lang/String;
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    return-object v0
.end method

.method public navigateUp()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 123
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 124
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->saveDirPosOffset(Z)V

    .line 125
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-static {v1}, Lcom/cerience/reader/app/FileItem;->getParent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->setCurDir(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->saveCurDir()V

    .line 129
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onAuthenticationFailed(Lcom/cerience/reader/app/Account;Landroid/content/Intent;I)V
    .locals 4
    .param p1, "account"    # Lcom/cerience/reader/app/Account;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "resId"    # I

    .prologue
    const/4 v3, 0x0

    .line 996
    const v1, 0x7f040033

    if-ne p3, v1, :cond_0

    .line 998
    const v1, 0x7f040039

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V

    .line 1001
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1002
    .local v0, "dlg":Landroid/app/AlertDialog$Builder;
    const v1, 0x7f040025

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 1003
    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 1004
    const v1, 0x7f0400cf

    new-instance v2, Lcom/cerience/reader/app/FilesFragment$6;

    invoke-direct {v2, p0, p1, p2}, Lcom/cerience/reader/app/FilesFragment$6;-><init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/Account;Landroid/content/Intent;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1011
    const v1, 0x7f0400b4

    new-instance v2, Lcom/cerience/reader/app/FilesFragment$7;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/FilesFragment$7;-><init>(Lcom/cerience/reader/app/FilesFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1016
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1017
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1022
    .end local v0    # "dlg":Landroid/app/AlertDialog$Builder;
    :goto_0
    return-void

    .line 1019
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/AccountManager;->finishAuthentication(Lcom/cerience/reader/app/Account;)V

    .line 1020
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, p3, v3}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    goto :goto_0
.end method

.method public onAuthenticationSucceeded(Lcom/cerience/reader/app/Account;)V
    .locals 2
    .param p1, "account"    # Lcom/cerience/reader/app/Account;

    .prologue
    .line 1027
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/AccountManager;->finishAuthentication(Lcom/cerience/reader/app/Account;)V

    .line 1030
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "cloud"

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Device;->getCachePath(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->setCurDir(Ljava/lang/String;)V

    .line 1031
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->saveCurDir()V

    .line 1032
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 11
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 209
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getUserVisibleHint()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 212
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v3

    check-cast v3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 213
    .local v3, "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    new-array v2, v7, [Lcom/cerience/reader/app/FileItem;

    .line 214
    .local v2, "fileItems":[Lcom/cerience/reader/app/FileItem;
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v6

    iget v9, v3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {v6, v9}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/app/FileItem;

    aput-object v6, v2, v8

    .line 216
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v6

    packed-switch v6, :pswitch_data_0

    :goto_0
    move v6, v7

    .line 245
    .end local v2    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .end local v3    # "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    :goto_1
    return v6

    .line 218
    .restart local v2    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .restart local v3    # "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    :pswitch_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/cerience/reader/app/RecentDocuments;->remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V

    .line 219
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0

    .line 222
    :pswitch_1
    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->delete([Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0

    .line 225
    :pswitch_2
    aget-object v1, v2, v8

    .line 226
    .local v1, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 227
    iget-object v6, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 228
    .local v0, "account":Lcom/cerience/reader/app/Account;
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6, v0}, Lcom/cerience/reader/app/Utils;->showAccountDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/Account;)V

    goto :goto_0

    .line 230
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6, v1}, Lcom/cerience/reader/app/Utils;->showFileDetailsDlg(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0

    .line 234
    .end local v1    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :pswitch_3
    new-instance v5, Lcom/cerience/reader/app/RenameDialog;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    aget-object v8, v2, v8

    invoke-direct {v5, v6, p0, v8}, Lcom/cerience/reader/app/RenameDialog;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/OperationListener;Lcom/cerience/reader/app/FileItem;)V

    .line 235
    .local v5, "renameDlg":Lcom/cerience/reader/app/RenameDialog;
    invoke-virtual {v5}, Lcom/cerience/reader/app/RenameDialog;->show()V

    goto :goto_0

    .line 238
    .end local v5    # "renameDlg":Lcom/cerience/reader/app/RenameDialog;
    :pswitch_4
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    aget-object v9, v2, v8

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    .line 239
    aget-object v8, v2, v8

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v8

    invoke-static {v8}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v8

    .line 238
    invoke-static {v6, v9, v8}, Lcom/cerience/reader/app/Utils;->createShareIntent(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v4

    .line 240
    .local v4, "intent":Landroid/content/Intent;
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    const/4 v8, 0x0

    invoke-static {v4, v8}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .end local v2    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    .end local v3    # "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    .end local v4    # "intent":Landroid/content/Intent;
    :cond_1
    move v6, v8

    .line 245
    goto :goto_1

    .line 216
    :pswitch_data_0
    .packed-switch 0x7f07006f
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 250
    invoke-super {p0, p1}, Landroid/support/v4/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 253
    if-eqz p1, :cond_2

    move-object v0, p1

    .line 254
    .local v0, "args":Landroid/os/Bundle;
    :goto_0
    if-eqz v0, :cond_0

    .line 255
    const-string v2, "arg_cur_dir"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 256
    .local v1, "str":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 257
    iput-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    .line 261
    .end local v1    # "str":Ljava/lang/String;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    if-nez v2, :cond_3

    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 262
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getCurrentDeviceDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    .line 267
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->restoreDeviceRoot()V
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->setHasOptionsMenu(Z)V

    .line 269
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/AccountManager;->getInstance(Landroid/content/Context;)Lcom/cerience/reader/app/AccountManager;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    .line 271
    new-instance v2, Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/app/ThumbnailManager;-><init>(Landroid/app/Activity;)V

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    .line 273
    new-instance v2, Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/app/FileAdapter;-><init>(Landroid/content/Context;Lcom/cerience/reader/app/ThumbnailManager;)V

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    .line 274
    return-void

    .line 253
    .end local v0    # "args":Landroid/os/Bundle;
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    goto :goto_0

    .line 263
    .restart local v0    # "args":Landroid/os/Bundle;
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    if-nez v2, :cond_1

    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 264
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getCurrentCloudDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    goto :goto_1
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 5
    .param p1, "menu"    # Landroid/view/ContextMenu;
    .param p2, "v"    # Landroid/view/View;
    .param p3, "menuInfo"    # Landroid/view/ContextMenu$ContextMenuInfo;

    .prologue
    const/4 v3, 0x1

    .line 341
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/DialogFragment;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 346
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v2

    if-nez v2, :cond_0

    move-object v1, p3

    .line 349
    check-cast v1, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 350
    .local v1, "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v2

    iget v4, v1, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-virtual {v2, v4}, Landroid/widget/AbsListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/FileItem;

    .line 351
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isUp()Z

    move-result v2

    if-nez v2, :cond_0

    .line 352
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v2

    const v4, 0x7f0a0001

    invoke-virtual {v2, v4, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 353
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v3

    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v4

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/cerience/reader/app/FilesFragment;->updateMenu(Landroid/view/Menu;IIZ)V

    .line 356
    .end local v0    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .end local v1    # "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    :cond_0
    return-void

    .line 353
    .restart local v0    # "fileItem":Lcom/cerience/reader/app/FileItem;
    .restart local v1    # "info":Landroid/widget/AdapterView$AdapterContextMenuInfo;, "Landroid/widget/AdapterView$AdapterContextMenuInfo;"
    :cond_1
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/16 v5, 0x2710

    .line 278
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    const-string v4, "tag_select_folder_dialog"

    if-ne v3, v4, :cond_0

    .line 280
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->ext:Ljava/lang/String;

    .line 284
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/cerience/reader/app/FilesFragment;->createView(Landroid/view/LayoutInflater;)Landroid/view/View;

    move-result-object v2

    .line 287
    .local v2, "view":Landroid/view/View;
    invoke-virtual {v2, v5}, Landroid/view/View;->setMinimumWidth(I)V

    .line 288
    invoke-virtual {v2, v5}, Landroid/view/View;->setMinimumHeight(I)V

    .line 290
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 291
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 292
    const v4, 0x7f0400b4

    .line 293
    new-instance v5, Lcom/cerience/reader/app/FilesFragment$2;

    invoke-direct {v5, p0}, Lcom/cerience/reader/app/FilesFragment$2;-><init>(Lcom/cerience/reader/app/FilesFragment;)V

    .line 292
    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 303
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    const-string v4, "tag_open_file_dialog"

    if-ne v3, v4, :cond_2

    .line 304
    const v3, 0x7f04006f

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 319
    :cond_1
    :goto_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 322
    .local v1, "dlg":Landroid/app/Dialog;
    new-instance v3, Lcom/cerience/reader/app/FilesFragment$4;

    invoke-direct {v3, p0}, Lcom/cerience/reader/app/FilesFragment$4;-><init>(Lcom/cerience/reader/app/FilesFragment;)V

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 336
    return-object v1

    .line 305
    .end local v1    # "dlg":Landroid/app/Dialog;
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    const-string v4, "tag_select_folder_dialog"

    if-ne v3, v4, :cond_1

    .line 306
    const v3, 0x7f0400e3

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 307
    const v3, 0x7f0400cf

    .line 308
    new-instance v4, Lcom/cerience/reader/app/FilesFragment$3;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/FilesFragment$3;-><init>(Lcom/cerience/reader/app/FilesFragment;)V

    .line 307
    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 4
    .param p1, "menu"    # Landroid/view/Menu;
    .param p2, "inflater"    # Landroid/view/MenuInflater;

    .prologue
    .line 360
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0a0002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z
    move-result v0
    if-eqz v0, :menu_done
    const/4 v0, 0x0
    const v1, 0x70000f0
    const/4 v2, 0x0
    const-string v3, "Bộ nhớ trong"
    invoke-interface {p1, v0, v1, v2, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    const/4 v0, 0x0
    const v1, 0x70000f1
    const/4 v2, 0x1
    const-string v3, "Thẻ SD"
    invoke-interface {p1, v0, v1, v2, v3}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
    :menu_done
    .line 361
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 367
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_0

    .line 368
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->createView(Landroid/view/LayoutInflater;)Landroid/view/View;

    move-result-object v0

    .line 371
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 1

    .prologue
    .line 376
    invoke-super {p0}, Landroid/support/v4/app/DialogFragment;->onDestroy()V

    .line 377
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v0, :cond_0

    .line 378
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager;->stop()V

    .line 380
    :cond_0
    return-void
.end method

.method public onFileRename(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V
    .locals 3
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "newPath"    # Ljava/lang/String;

    .prologue
    .line 1051
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/cerience/reader/app/FileItem;->getName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1052
    :cond_0
    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1054
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    if-eqz v1, :cond_2

    .line 1055
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    invoke-virtual {v1}, Landroid/view/ActionMode;->finish()V

    .line 1075
    :cond_2
    :goto_0
    return-void

    .line 1061
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 1062
    .local v0, "account":Lcom/cerience/reader/app/Account;
    if-eqz v0, :cond_5

    .line 1063
    invoke-virtual {v0}, Lcom/cerience/reader/app/Account;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1065
    invoke-virtual {v0, p2}, Lcom/cerience/reader/app/Account;->setAccountName(Ljava/lang/String;)V

    .line 1066
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/AccountManager;->update(Lcom/cerience/reader/app/Account;)V

    .line 1067
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0

    .line 1070
    :cond_4
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1, p1, p2, p0}, Lcom/cerience/reader/app/Account;->rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    goto :goto_0

    .line 1073
    :cond_5
    invoke-static {p1, p2, p0}, Lcom/cerience/reader/app/Device;->rename(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    goto :goto_0
.end method

.method public onFileRenamed(Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V
    .locals 1
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "newPath"    # Ljava/lang/String;

    .prologue
    .line 1079
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/cerience/reader/app/Bookmarks;->rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 1080
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/cerience/reader/app/RecentDocuments;->rename(Landroid/content/Context;Lcom/cerience/reader/app/FileItem;Ljava/lang/String;)V

    .line 1081
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    if-eqz v0, :cond_0

    .line 1082
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    invoke-interface {v0}, Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;->onItemsChanged()V

    .line 1084
    :cond_0
    return-void
.end method

.method public onFilesDeleted([Lcom/cerience/reader/app/FileItem;)V
    .locals 1
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 1088
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/cerience/reader/app/Bookmarks;->remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V

    .line 1089
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/cerience/reader/app/RecentDocuments;->remove(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;)V

    .line 1090
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    if-eqz v0, :cond_0

    .line 1091
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    invoke-interface {v0}, Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;->onItemsChanged()V

    .line 1093
    :cond_0
    return-void
.end method

.method public onFilesDownloaded([Lcom/cerience/reader/app/FileItem;Z)V
    .locals 6
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p2, "openAfterDownload"    # Z

    .prologue
    const/4 v5, 0x0

    .line 1036
    if-eqz p2, :cond_0

    .line 1038
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    .line 1039
    aget-object v2, p1, v5

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    .line 1040
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    const-class v4, Lcom/cerience/reader/app/RenderScreen;

    .line 1038
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 1041
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "fileItem"

    aget-object v2, p1, v5

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileItem;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1042
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->startActivity(Landroid/content/Intent;)V

    .line 1046
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_0
    return-void
.end method

.method public onFilesListed(Ljava/lang/String;[Lcom/cerience/reader/app/FileItem;Z)V
    .locals 5
    .param p1, "dir"    # Ljava/lang/String;
    .param p2, "fileItems"    # [Lcom/cerience/reader/app/FileItem;
    .param p3, "finalList"    # Z

    .prologue
    .line 1097
    iget-boolean v2, p0, Lcom/cerience/reader/app/FilesFragment;->paused:Z

    if-nez v2, :cond_2

    if-eqz p1, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1098
    :cond_0
    if-eqz p2, :cond_1

    .line 1099
    const/high16 v2, -0x80000000

    iput v2, p0, Lcom/cerience/reader/app/FilesFragment;->firstVisiblePos:I

    .line 1100
    invoke-virtual {p0, p2}, Lcom/cerience/reader/app/FilesFragment;->updateView([Lcom/cerience/reader/app/FileItem;)V

    .line 1102
    iget-boolean v2, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    if-nez v2, :cond_1

    .line 1104
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->dirPosOffsets:Ljava/util/HashMap;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;

    .line 1105
    .local v0, "dirPosOffset":Lcom/cerience/reader/app/FilesFragment$DirPosOffset;
    if-eqz v0, :cond_1

    iget v2, v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->pos:I

    array-length v3, p2

    if-ge v2, v3, :cond_1

    .line 1106
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v1

    .line 1107
    .local v1, "fileView":Landroid/widget/AbsListView;
    instance-of v2, v1, Landroid/widget/ListView;

    if-eqz v2, :cond_3

    .line 1109
    check-cast v1, Landroid/widget/ListView;

    .end local v1    # "fileView":Landroid/widget/AbsListView;
    iget v2, v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->pos:I

    iget v3, v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->offset:I

    invoke-virtual {v1, v2, v3}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 1123
    .end local v0    # "dirPosOffset":Lcom/cerience/reader/app/FilesFragment$DirPosOffset;
    :cond_1
    :goto_0
    if-eqz p3, :cond_2

    .line 1125
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V

    .line 1128
    :cond_2
    return-void

    .line 1111
    .restart local v0    # "dirPosOffset":Lcom/cerience/reader/app/FilesFragment$DirPosOffset;
    .restart local v1    # "fileView":Landroid/widget/AbsListView;
    :cond_3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v2, v3, :cond_4

    .line 1113
    iget v2, v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->pos:I

    iget v3, v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->offset:I

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/widget/AbsListView;->smoothScrollToPositionFromTop(III)V

    goto :goto_0

    .line 1116
    :cond_4
    iget v2, v0, Lcom/cerience/reader/app/FilesFragment$DirPosOffset;->pos:I

    invoke-virtual {v1, v2}, Landroid/widget/AbsListView;->setSelection(I)V

    goto :goto_0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 11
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
    .line 901
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    if-nez v0, :cond_0

    .line 903
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/app/FileItem;

    .line 904
    .local v8, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->isUp()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 905
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->navigateUp()Z

    .line 950
    .end local v8    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_0
    :goto_0
    return-void

    .line 906
    .restart local v8    # "fileItem":Lcom/cerience/reader/app/FileItem;
    :cond_1
    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->isAccount()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 907
    :cond_2
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->saveDirPosOffset(Z)V

    .line 908
    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->setCurDir(Ljava/lang/String;)V

    .line 909
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->saveCurDir()V

    goto :goto_0

    .line 912
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v6

    .line 913
    .local v6, "account":Lcom/cerience/reader/app/Account;
    if-eqz v6, :cond_4

    .line 914
    const/4 v0, 0x1

    new-array v9, v0, [Lcom/cerience/reader/app/FileItem;

    .line 915
    .local v9, "fileItems":[Lcom/cerience/reader/app/FileItem;
    const/4 v0, 0x0

    aput-object v8, v9, v0

    .line 916
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v6, v0, v9, v1, p0}, Lcom/cerience/reader/app/Account;->download(Landroid/content/Context;[Lcom/cerience/reader/app/FileItem;ZLcom/cerience/reader/app/OperationListener;)V

    goto :goto_0

    .line 917
    .end local v9    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :cond_4
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 918
    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 920
    new-instance v10, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 921
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-class v3, Lcom/cerience/reader/app/RenderScreen;

    .line 920
    invoke-direct {v10, v0, v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 922
    .local v10, "intent":Landroid/content/Intent;
    const-string v0, "fileItem"

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 923
    invoke-virtual {p0, v10}, Lcom/cerience/reader/app/FilesFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 926
    .end local v10    # "intent":Landroid/content/Intent;
    :cond_5
    invoke-direct {p0, v8}, Lcom/cerience/reader/app/FilesFragment;->promptRemoveRecent(Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0

    .line 928
    :cond_6
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 929
    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->exists()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 931
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->itemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    if-eqz v0, :cond_7

    .line 932
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->itemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    goto/16 :goto_0

    .line 934
    :cond_7
    new-instance v10, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->getFile()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 935
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const-class v3, Lcom/cerience/reader/app/RenderScreen;

    .line 934
    invoke-direct {v10, v0, v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 936
    .restart local v10    # "intent":Landroid/content/Intent;
    const-string v0, "fileItem"

    invoke-virtual {v8}, Lcom/cerience/reader/app/FileItem;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 937
    invoke-virtual {p0, v10}, Lcom/cerience/reader/app/FilesFragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 941
    .end local v10    # "intent":Landroid/content/Intent;
    :cond_8
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 942
    .local v7, "dlg":Landroid/app/AlertDialog$Builder;
    const v0, 0x7f040025

    invoke-virtual {v7, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 943
    const v0, 0x7f040044

    invoke-virtual {v7, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 944
    const v0, 0x7f0400cf

    const/4 v1, 0x0

    invoke-virtual {v7, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 945
    invoke-virtual {v7}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0
.end method

.method public onOperationFailed(Lcom/cerience/reader/app/FileItem;I)V
    .locals 2
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "resId"    # I

    .prologue
    const/4 v1, 0x0

    .line 1132
    const v0, 0x7f040039

    if-ne p2, v0, :cond_0

    .line 1137
    invoke-virtual {p0, p2}, Lcom/cerience/reader/app/FilesFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V

    .line 1147
    :goto_0
    return-void

    .line 1138
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 1139
    const v0, 0x7f040046

    if-ne p2, v0, :cond_1

    .line 1141
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->promptRemoveRecent(Lcom/cerience/reader/app/FileItem;)V

    goto :goto_0

    .line 1143
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p2, v1}, Lcom/cerience/reader/app/Utils;->showAlertDlg(Landroid/content/Context;IZ)V

    .line 1144
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->saveDirPosOffset(Z)V

    .line 1145
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0
.end method

.method private restoreDeviceRoot()V
    .locals 4
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z
    move-result v0
    if-eqz v0, :restore_root_done
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    if-eqz v0, :restore_root_done
    const-string v1, "repligo_sd_access"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "storage_root"
    const-string v3, "/storage/emulated/0"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lcom/cerience/reader/app/Device;->setStorageRoot(Ljava/lang/String;)V
    :restore_root_done
    return-void
.end method

.method private setDeviceRoot(Ljava/lang/String;)V
    .locals 4
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    if-eqz v0, :set_root_done
    invoke-static {p1}, Lcom/cerience/reader/app/Device;->setStorageRoot(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/cerience/reader/app/Prefs;->setCurrentDeviceDirectory(Landroid/content/Context;Ljava/lang/String;)V
    const-string v1, "repligo_sd_access"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const-string v2, "storage_root"
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FilesFragment;->setCurDir(Ljava/lang/String;)V
    :set_root_done
    return-void
.end method

.method private navigateToSdRoot(Landroid/net/Uri;)V
    .locals 6
    if-eqz p1, :sd_root_done
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :sd_root_done
    const-string v1, ":"
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v2
    if-ltz v2, :sd_root_fallback
    const/4 v1, 0x0
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    const-string v4, "primary"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :sd_root_external
    const-string v3, "/storage/emulated/0"
    goto :sd_root_apply
    :sd_root_external
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "/storage/"
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    goto :sd_root_apply
    :sd_root_fallback
    const-string v3, "/storage"
    :sd_root_apply
    invoke-direct {p0, v3}, Lcom/cerience/reader/app/FilesFragment;->setDeviceRoot(Ljava/lang/String;)V
    :sd_root_done
    return-void
.end method

.method private openSdPdfPicker()V
    .locals 4
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v0
    if-eqz v0, :sd_picker_done
    const-string v1, "repligo_sd_access"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "tree_uri"
    const/4 v3, 0x0
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :sd_request_tree
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->navigateToSdRoot(Landroid/net/Uri;)V
    goto :sd_picker_done
    :sd_request_tree
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.OPEN_DOCUMENT_TREE"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/16 v2, 0xc3
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    const/16 v2, 0x5d2
    invoke-virtual {p0, v1, v2}, Lcom/cerience/reader/app/FilesFragment;->startActivityForResult(Landroid/content/Intent;I)V
    :sd_picker_done
    return-void
.end method

.method private launchSdPdfPicker(Landroid/net/Uri;)V
    .locals 4
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.OPEN_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "application/pdf"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    const/16 v1, 0x41
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    if-eqz p1, :sd_launch_picker
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;
    move-result-object v2
    invoke-static {p1, v2}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    const-string v1, "android.provider.extra.INITIAL_URI"
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
    :sd_launch_picker
    const/16 v1, 0x5d1
    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/FilesFragment;->startActivityForResult(Landroid/content/Intent;I)V
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 7
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/DialogFragment;->onActivityResult(IILandroid/content/Intent;)V
    const/16 v0, 0x5d2
    if-ne p1, v0, :sd_check_pdf_result
    const/4 v0, -0x1
    if-ne p2, v0, :saf_result_done
    if-eqz p3, :saf_result_done
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v1
    if-eqz v1, :saf_result_done
    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I
    move-result v2
    and-int/lit8 v2, v2, 0x3
    if-nez v2, :sd_tree_have_flags
    const/4 v2, 0x1
    :sd_tree_have_flags
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v3
    if-eqz v3, :saf_result_done
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    invoke-virtual {v4, v1, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    const-string v4, "repligo_sd_access"
    const/4 v5, 0x0
    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    const-string v5, "tree_uri"
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->navigateToSdRoot(Landroid/net/Uri;)V
    goto :saf_result_done

    :sd_check_pdf_result
    const/16 v0, 0x5d1
    if-ne p1, v0, :saf_result_done
    const/4 v0, -0x1
    if-ne p2, v0, :saf_result_done
    if-eqz p3, :saf_result_done
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;
    move-result-object v1
    if-eqz v1, :saf_result_done
    invoke-virtual {p3}, Landroid/content/Intent;->getFlags()I
    move-result v2
    and-int/lit8 v2, v2, 0x3
    if-nez v2, :saf_have_pdf_flags
    const/4 v2, 0x1
    :saf_have_pdf_flags
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;
    move-result-object v3
    if-eqz v3, :saf_result_done
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    invoke-virtual {v4, v1, v2}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    new-instance v4, Landroid/content/Intent;
    const-string v5, "android.intent.action.VIEW"
    const-class v0, Lcom/cerience/reader/app/RenderScreen;
    invoke-direct {v4, v5, v1, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V
    const-string v5, "application/pdf"
    invoke-virtual {v4, v1, v5}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/FilesFragment;->startActivity(Landroid/content/Intent;)V
    :saf_result_done
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    const/4 v0, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I
    move-result v1
    const v2, 0x70000f0
    if-ne v1, v2, :check_sd_storage
    const-string v1, "/storage/emulated/0"
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->setDeviceRoot(Ljava/lang/String;)V
    return v0
    :check_sd_storage
    const v2, 0x70000f1
    if-ne v1, v2, :normal_storage_menu
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->openSdPdfPicker()V
    return v0
    :normal_storage_menu
    .line 384
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 414
    invoke-super {p0, p1}, Landroid/support/v4/app/DialogFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    :cond_0
    :goto_0
    return v0

    .line 386
    :pswitch_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/cerience/reader/app/Prefs;->setFileViewLayout(Landroid/content/Context;I)V

    .line 387
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    if-eqz v1, :cond_0

    .line 388
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    invoke-interface {v1}, Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;->onLayoutChanged()V

    goto :goto_0

    .line 393
    :pswitch_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/cerience/reader/app/Prefs;->setFileViewLayout(Landroid/content/Context;I)V

    .line 394
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    if-eqz v1, :cond_0

    .line 395
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    invoke-interface {v1}, Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;->onLayoutChanged()V

    goto :goto_0

    .line 400
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->saveDirPosOffset(Z)V

    .line 401
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0

    .line 405
    :pswitch_3
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/cerience/reader/app/RecentDocuments;->removeAll(Landroid/content/Context;)V

    .line 406
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    goto :goto_0

    .line 410
    :pswitch_4
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v1, v2, p0}, Lcom/cerience/reader/app/AccountManager;->showAddAccountDialog(Landroid/app/Activity;Lcom/cerience/reader/app/OperationListener;)V

    goto :goto_0

    .line 384
    :pswitch_data_0
    .packed-switch 0x7f070074
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public onPause()V
    .locals 2

    .prologue
    .line 441
    invoke-super {p0}, Landroid/support/v4/app/DialogFragment;->onPause()V

    .line 442
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    if-eqz v0, :cond_0

    .line 443
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 444
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    .line 446
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/FilesFragment;->paused:Z

    .line 447
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v0, :cond_1

    .line 448
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager;->cancelAll()V

    .line 450
    :cond_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/app/FilesFragment;->saveDirPosOffset(Z)V

    .line 451
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 5
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 420
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getFileViewLayout(Landroid/content/Context;)I

    move-result v1

    .line 421
    .local v1, "layout":I
    const v2, 0x7f070075

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 422
    .local v0, "item":Landroid/view/MenuItem;
    const/4 v2, 0x2

    if-eq v1, v2, :cond_4

    move v2, v3

    :goto_0
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 423
    const v2, 0x7f070074

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 424
    if-eq v1, v3, :cond_5

    move v2, v3

    :goto_1
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 425
    const v2, 0x7f070076

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 426
    if-eqz v0, :cond_1

    .line 427
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v2

    if-nez v2, :cond_6

    :cond_0
    move v2, v4

    :goto_2
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 429
    :cond_1
    const v2, 0x7f070077

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 430
    if-eqz v0, :cond_2

    .line 431
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileAdapter;->getCount()I

    move-result v2

    if-lez v2, :cond_7

    :goto_3
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 433
    :cond_2
    const v2, 0x7f070078

    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 434
    if-eqz v0, :cond_3

    .line 435
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 437
    :cond_3
    return-void

    :cond_4
    move v2, v4

    .line 422
    goto :goto_0

    :cond_5
    move v2, v4

    .line 424
    goto :goto_1

    :cond_6
    move v2, v3

    .line 427
    goto :goto_2

    :cond_7
    move v3, v4

    .line 431
    goto :goto_3
.end method

.method public onResume()V
    .locals 3

    .prologue
    .line 455
    invoke-super {p0}, Landroid/support/v4/app/DialogFragment;->onResume()V

    .line 456
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    if-nez v1, :cond_0

    .line 457
    new-instance v1, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;-><init>(Lcom/cerience/reader/app/FilesFragment;Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;)V

    iput-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    .line 458
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "SyncService"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 459
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->syncServiceReceiver:Lcom/cerience/reader/app/FilesFragment$SyncServiceReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 461
    .end local v0    # "intentFilter":Landroid/content/IntentFilter;
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/app/FilesFragment;->paused:Z

    .line 465
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    .line 466
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "args"    # Landroid/os/Bundle;

    .prologue
    .line 470
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->saveCurDir()V

    .line 471
    invoke-super {p0, p1}, Landroid/support/v4/app/DialogFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 472
    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 2
    .param p1, "view"    # Landroid/widget/AbsListView;
    .param p2, "firstVisibleItem"    # I
    .param p3, "visibleItemCount"    # I
    .param p4, "totalItemCount"    # I

    .prologue
    .line 958
    if-lez p3, :cond_1

    .line 959
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v0, :cond_0

    .line 960
    iget-boolean v0, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/FilesFragment;->firstVisiblePos:I

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_0

    .line 961
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager;->cancelAll()V

    .line 962
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/app/FilesFragment;->thumbIncrement:I

    .line 963
    invoke-direct {p0, p2}, Lcom/cerience/reader/app/FilesFragment;->nextThumbnail(I)I

    .line 966
    :cond_0
    iput p2, p0, Lcom/cerience/reader/app/FilesFragment;->firstVisiblePos:I

    .line 968
    :cond_1
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 3
    .param p1, "view"    # Landroid/widget/AbsListView;
    .param p2, "scrollState"    # I

    .prologue
    const/4 v2, 0x1

    .line 972
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v1, :cond_1

    .line 973
    if-eqz p2, :cond_2

    .line 974
    iput-boolean v2, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    .line 976
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 977
    .local v0, "fileView":Landroid/widget/AbsListView;
    iget v1, p0, Lcom/cerience/reader/app/FilesFragment;->curPos:I

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    if-lt v1, v2, :cond_0

    iget v1, p0, Lcom/cerience/reader/app/FilesFragment;->curPos:I

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getLastVisiblePosition()I

    move-result v2

    if-le v1, v2, :cond_1

    .line 978
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ThumbnailManager;->cancelAll()V

    .line 988
    .end local v0    # "fileView":Landroid/widget/AbsListView;
    :cond_1
    :goto_0
    return-void

    .line 980
    :cond_2
    iget-boolean v1, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    if-eqz v1, :cond_1

    .line 982
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    .line 983
    iput v2, p0, Lcom/cerience/reader/app/FilesFragment;->thumbIncrement:I

    .line 984
    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v1}, Lcom/cerience/reader/app/ThumbnailManager;->cancelAll()V

    .line 985
    iget v1, p0, Lcom/cerience/reader/app/FilesFragment;->firstVisiblePos:I

    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->nextThumbnail(I)I

    goto :goto_0
.end method

.method public onThumbnailComplete(Lcom/cerience/reader/app/FileItem;ILandroid/graphics/Bitmap;)V
    .locals 4
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "pos"    # I
    .param p3, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 1155
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    monitor-enter v3

    .line 1156
    :try_start_0
    iget-boolean v2, p0, Lcom/cerience/reader/app/FilesFragment;->paused:Z

    if-nez v2, :cond_3

    .line 1157
    const/high16 v1, -0x80000000

    .line 1158
    .local v1, "nextPos":I
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->getActiveView()Landroid/widget/AbsListView;

    move-result-object v0

    .line 1159
    .local v0, "fileView":Landroid/widget/AbsListView;
    iget-boolean v2, p0, Lcom/cerience/reader/app/FilesFragment;->scrolling:Z

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    if-lt p2, v2, :cond_0

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getLastVisiblePosition()I

    move-result v2

    if-lt p2, v2, :cond_4

    .line 1160
    :cond_0
    const/high16 v2, -0x80000000

    iput v2, p0, Lcom/cerience/reader/app/FilesFragment;->curPos:I

    .line 1165
    :goto_0
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    if-lt p2, v2, :cond_1

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getLastVisiblePosition()I

    move-result v2

    if-le p2, v2, :cond_2

    .line 1166
    :cond_1
    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    if-lt v1, v2, :cond_3

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getLastVisiblePosition()I

    move-result v2

    if-gt v1, v2, :cond_3

    .line 1167
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/app/FileAdapter;->setProgressPos(I)V

    .line 1168
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FileAdapter;->notifyDataSetChanged()V

    .line 1155
    .end local v0    # "fileView":Landroid/widget/AbsListView;
    .end local v1    # "nextPos":I
    :cond_3
    monitor-exit v3

    .line 1172
    return-void

    .line 1162
    .restart local v0    # "fileView":Landroid/widget/AbsListView;
    .restart local v1    # "nextPos":I
    :cond_4
    iget v2, p0, Lcom/cerience/reader/app/FilesFragment;->thumbIncrement:I

    add-int/2addr v2, p2

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->nextThumbnail(I)I

    move-result v1

    goto :goto_0

    .line 1155
    .end local v0    # "fileView":Landroid/widget/AbsListView;
    .end local v1    # "nextPos":I
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method public declared-synchronized refresh()V
    .locals 5

    .prologue
    .line 150
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    if-eqz v2, :cond_0

    .line 151
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->actionMode:Landroid/view/ActionMode;

    invoke-virtual {v2}, Landroid/view/ActionMode;->finish()V

    .line 154
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 156
    const/high16 v2, -0x80000000

    iput v2, p0, Lcom/cerience/reader/app/FilesFragment;->firstVisiblePos:I

    .line 157
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/RecentDocuments;->getFileItems(Landroid/content/Context;)[Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 158
    .local v1, "fileItems":[Lcom/cerience/reader/app/FileItem;
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->updateView([Lcom/cerience/reader/app/FileItem;)V

    .line 159
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    .end local v1    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 161
    :cond_2
    :try_start_1
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 163
    const v2, 0x7f0400d7

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    iget-object v4, p0, Lcom/cerience/reader/app/FilesFragment;->ext:Ljava/lang/String;

    invoke-static {v2, v3, v4, p0}, Lcom/cerience/reader/app/Device;->list(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 150
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2

    .line 165
    :cond_3
    :try_start_2
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 167
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 168
    const v2, 0x7f0400d7

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V

    .line 169
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/AccountManager;->find(Ljava/lang/String;)Lcom/cerience/reader/app/Account;

    move-result-object v0

    .line 170
    .local v0, "account":Lcom/cerience/reader/app/Account;
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-virtual {v0, v2, p0}, Lcom/cerience/reader/app/Account;->list(Ljava/lang/String;Lcom/cerience/reader/app/OperationListener;)V

    .line 171
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/SyncService;->syncFiles(Landroid/content/Context;)V

    goto :goto_0

    .line 173
    .end local v0    # "account":Lcom/cerience/reader/app/Account;
    :cond_4
    const/high16 v2, -0x80000000

    iput v2, p0, Lcom/cerience/reader/app/FilesFragment;->firstVisiblePos:I

    .line 174
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->accountManager:Lcom/cerience/reader/app/AccountManager;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/app/AccountManager;->getFileItems(Z)[Lcom/cerience/reader/app/FileItem;

    move-result-object v1

    .line 175
    .restart local v1    # "fileItems":[Lcom/cerience/reader/app/FileItem;
    array-length v2, v1

    if-lez v2, :cond_5

    .line 176
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/SyncService;->syncAccountInfo(Landroid/content/Context;)V

    .line 178
    :cond_5
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/FilesFragment;->updateView([Lcom/cerience/reader/app/FileItem;)V

    .line 179
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/cerience/reader/app/FilesFragment;->updateStatusBar(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0
.end method

.method public saveCurDir()V
    .locals 2

    .prologue
    .line 746
    iget-object v0, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 747
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag_select_folder_dialog"

    if-eq v0, v1, :cond_0

    .line 748
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getTag()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tag_open_file_dialog"

    if-eq v0, v1, :cond_0

    .line 750
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isDeviceFragment()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 751
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Prefs;->setCurrentDeviceDirectory(Landroid/content/Context;Ljava/lang/String;)V

    .line 756
    :cond_0
    :goto_0
    return-void

    .line 752
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 753
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Prefs;->setCurrentCloudDirectory(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setCurDir(Ljava/lang/String;)V
    .locals 0
    .param p1, "dir"    # Ljava/lang/String;

    .prologue
    .line 186
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment;->curDir:Ljava/lang/String;

    .line 187
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->refresh()V

    .line 188
    return-void
.end method

.method public setOnClickListener(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 191
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment;->clickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 192
    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    .prologue
    .line 195
    .local p1, "listener":Landroid/widget/AdapterView$OnItemClickListener;, "Landroid/widget/AdapterView$OnItemClickListener;"
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment;->itemClickListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 196
    return-void
.end method

.method public setOnViewChangedListener(Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    .prologue
    .line 199
    iput-object p1, p0, Lcom/cerience/reader/app/FilesFragment;->viewChangedListener:Lcom/cerience/reader/app/FilesFragment$OnViewChangedListener;

    .line 200
    return-void
.end method

.method public updateView([Lcom/cerience/reader/app/FileItem;)V
    .locals 7
    .param p1, "fileItems"    # [Lcom/cerience/reader/app/FileItem;

    .prologue
    const/16 v6, 0x8

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x0

    .line 850
    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getFileViewLayout(Landroid/content/Context;)I

    move-result v2

    if-ne v2, v5, :cond_2

    .line 851
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 852
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2, v3}, Landroid/widget/GridView;->setEmptyView(Landroid/view/View;)V

    .line 853
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2, v6}, Landroid/widget/GridView;->setVisibility(I)V

    .line 854
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    if-nez v2, :cond_0

    .line 855
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 857
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 858
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v4}, Landroid/widget/ListView;->setVisibility(I)V

    .line 859
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    monitor-enter v3

    .line 860
    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    const/4 v4, 0x2

    invoke-virtual {v2, p1, v4}, Lcom/cerience/reader/app/FileAdapter;->update([Lcom/cerience/reader/app/FileItem;I)V

    .line 859
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 876
    :goto_0
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isRecentFragment()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 877
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->emptyView:Landroid/widget/TextView;

    const v3, 0x7f0400f6

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 885
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    if-eqz v2, :cond_1

    if-eqz p1, :cond_1

    .line 887
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    array-length v2, p1

    if-lt v1, v2, :cond_6

    .line 894
    .end local v1    # "i":I
    :cond_1
    return-void

    .line 859
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 863
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 864
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 865
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v6}, Landroid/widget/ListView;->setVisibility(I)V

    .line 866
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    if-nez v2, :cond_3

    .line 867
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    invoke-virtual {v2, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 869
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/GridView;->setEmptyView(Landroid/view/View;)V

    .line 870
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->gridView:Landroid/widget/GridView;

    invoke-virtual {v2, v4}, Landroid/widget/GridView;->setVisibility(I)V

    .line 871
    iget-object v3, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    monitor-enter v3

    .line 872
    :try_start_2
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->fileAdapter:Lcom/cerience/reader/app/FileAdapter;

    const/4 v4, 0x1

    invoke-virtual {v2, p1, v4}, Lcom/cerience/reader/app/FileAdapter;->update([Lcom/cerience/reader/app/FileItem;I)V

    .line 871
    monitor-exit v3

    goto :goto_0

    :catchall_1
    move-exception v2

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v2

    .line 878
    :cond_4
    invoke-direct {p0}, Lcom/cerience/reader/app/FilesFragment;->isCloudFragment()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lcom/cerience/reader/app/FilesFragment;->canNavigateUp()Z

    move-result v2

    if-nez v2, :cond_5

    .line 879
    if-eqz p1, :cond_5

    array-length v2, p1

    if-nez v2, :cond_5

    .line 880
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->emptyView:Landroid/widget/TextView;

    const v3, 0x7f0400f3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 882
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->emptyView:Landroid/widget/TextView;

    const v3, 0x7f0400f5

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 888
    .restart local v1    # "i":I
    :cond_6
    aget-object v0, p1, v1

    .line 889
    .local v0, "fileItem":Lcom/cerience/reader/app/FileItem;
    invoke-virtual {v0}, Lcom/cerience/reader/app/FileItem;->isFile()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 890
    iget-object v2, p0, Lcom/cerience/reader/app/FilesFragment;->thumbnailManager:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/app/ThumbnailManager;->verifyThumbnail(Lcom/cerience/reader/app/FileItem;)V

    .line 887
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method
