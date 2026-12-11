.class public Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;
.super Ljava/util/TimerTask;
.source "ThumbnailManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WatcherTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;

.field watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;)V
    .locals 0
    .param p2, "watcher"    # Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    .prologue
    .line 704
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 705
    iput-object p2, p0, Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    .line 706
    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 710
    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;->watcher:Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->checkTimeout()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 712
    :goto_0
    return-void

    .line 711
    :catch_0
    move-exception v0

    goto :goto_0
.end method
