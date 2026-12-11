.class public Lcom/cerience/reader/app/ThumbnailManager;
.super Ljava/lang/Object;
.source "ThumbnailManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/ThumbnailManager$CachedThread;,
        Lcom/cerience/reader/app/ThumbnailManager$RenderThread;,
        Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;,
        Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;,
        Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;,
        Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;,
        Lcom/cerience/reader/app/ThumbnailManager$ThumbnailThread;,
        Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;
    }
.end annotation


# static fields
.field public static final NUMBER_CACHED_SCREENS:I = 0x7

.field private static lruCache:Landroid/support/v4/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/LruCache",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cacheThread:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

.field private fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

.field private renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ThumbnailManager;->getLruCacheInstance(Landroid/app/Activity;)Landroid/support/v4/util/LruCache;

    move-result-object v0

    sput-object v0, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    .line 54
    new-instance v0, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    .line 56
    new-instance v0, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    .line 57
    new-instance v0, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->cacheThread:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    .line 58
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->start()V

    .line 59
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->cacheThread:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->start()V

    .line 60
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/ThumbnailManager;)Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    return-object v0
.end method

.method static synthetic access$1()Landroid/support/v4/util/LruCache;
    .locals 1

    .prologue
    .line 46
    sget-object v0, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    return-object v0
.end method

.method private declared-synchronized getLruCacheInstance(Landroid/app/Activity;)Landroid/support/v4/util/LruCache;
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Landroid/support/v4/util/LruCache",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .prologue
    .line 120
    monitor-enter p0

    :try_start_0
    sget-object v3, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    if-nez v3, :cond_0

    .line 122
    invoke-static {p1}, Lcom/cerience/reader/app/Utils;->getThumbSize(Landroid/app/Activity;)I

    move-result v2

    .line 123
    .local v2, "thumbSize":I
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 124
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 125
    iget v3, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x7

    iget v4, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/2addr v4, v2

    mul-int v0, v3, v4

    .line 126
    .local v0, "cacheSize":I
    new-instance v3, Landroid/support/v4/util/LruCache;

    invoke-direct {v3, v0}, Landroid/support/v4/util/LruCache;-><init>(I)V

    sput-object v3, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    .line 128
    .end local v0    # "cacheSize":I
    .end local v1    # "metrics":Landroid/util/DisplayMetrics;
    .end local v2    # "thumbSize":I
    :cond_0
    sget-object v3, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v3

    .line 120
    :catchall_0
    move-exception v3

    monitor-exit p0

    throw v3
.end method


# virtual methods
.method public cacheAvailable()I
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->availableSpace()I

    move-result v0

    return v0
.end method

.method public cancel(IZ)V
    .locals 1
    .param p1, "pos"    # I
    .param p2, "error"    # Z

    .prologue
    .line 116
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->cancel(IZ)V

    .line 117
    return-void
.end method

.method public cancelAll()V
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->cancelAll()V

    .line 112
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->cacheThread:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->cancelAll()V

    .line 113
    return-void
.end method

.method public deleteThumbnail(Lcom/cerience/reader/app/FileItem;)V
    .locals 1
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 94
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->remove(Lcom/cerience/reader/app/FileItem;)V

    .line 95
    return-void
.end method

.method public getThumbnail(Lcom/cerience/reader/app/FileItem;)Landroid/graphics/Bitmap;
    .locals 2
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 81
    sget-object v0, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public inCache(Lcom/cerience/reader/app/FileItem;)Z
    .locals 1
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 98
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->contains(Lcom/cerience/reader/app/FileItem;)Z

    move-result v0

    return v0
.end method

.method public loadThumbnail(Lcom/cerience/reader/app/FileItem;ILandroid/view/View;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V
    .locals 6
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;
    .param p2, "pos"    # I
    .param p3, "view"    # Landroid/view/View;
    .param p4, "listener"    # Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;

    .prologue
    .line 63
    sget-object v0, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 64
    .local v5, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v5, :cond_1

    .line 65
    if-eqz p4, :cond_0

    .line 67
    new-instance v0, Lcom/cerience/reader/app/ThumbnailManager$1;

    move-object v1, p0

    move-object v2, p4

    move-object v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/app/ThumbnailManager$1;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Lcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;Lcom/cerience/reader/app/FileItem;ILandroid/graphics/Bitmap;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 78
    :cond_0
    :goto_0
    return-void

    .line 73
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->contains(Lcom/cerience/reader/app/FileItem;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 74
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->cacheThread:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    invoke-virtual {v0, p1, p2, p4}, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->get(Lcom/cerience/reader/app/FileItem;ILcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V

    goto :goto_0

    .line 76
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    invoke-virtual {v0, p1, p2, p4}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->get(Lcom/cerience/reader/app/FileItem;ILcom/cerience/reader/app/ThumbnailManager$ThumbnailListener;)V

    goto :goto_0
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 106
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->renderThread:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->stop()V

    .line 107
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->cacheThread:Lcom/cerience/reader/app/ThumbnailManager$CachedThread;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$CachedThread;->stop()V

    .line 108
    return-void
.end method

.method public verifyThumbnail(Lcom/cerience/reader/app/FileItem;)V
    .locals 2
    .param p1, "fileItem"    # Lcom/cerience/reader/app/FileItem;

    .prologue
    .line 88
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager;->fileCache:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailCache;->contains(Lcom/cerience/reader/app/FileItem;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 89
    sget-object v0, Lcom/cerience/reader/app/ThumbnailManager;->lruCache:Landroid/support/v4/util/LruCache;

    invoke-virtual {p1}, Lcom/cerience/reader/app/FileItem;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :cond_0
    return-void
.end method
