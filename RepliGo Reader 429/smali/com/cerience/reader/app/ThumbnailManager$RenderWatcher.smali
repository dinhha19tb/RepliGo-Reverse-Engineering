.class public Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;
.super Ljava/util/Timer;
.source "ThumbnailManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ThumbnailManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RenderWatcher"
.end annotation


# static fields
.field private static final MAX_TOTAL_TIME:I = 0x7530

.field private static final PAGE_UPDATE_TIME:I = 0x3a98

.field private static final TIME_INTERVAL:I = 0x3e8


# instance fields
.field curTime:J

.field startTime:J

.field taskToWatch:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

.field final synthetic this$0:Lcom/cerience/reader/app/ThumbnailManager;

.field watcherTask:Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ThumbnailManager;)V
    .locals 0

    .prologue
    .line 672
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    .line 673
    invoke-direct {p0}, Ljava/util/Timer;-><init>()V

    .line 674
    return-void
.end method


# virtual methods
.method checkTimeout()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 689
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 690
    .local v0, "time":J
    iget-wide v2, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->startTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 691
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->taskToWatch:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->taskToWatch:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    iget-object v3, v3, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget v3, v3, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->pos:I

    invoke-virtual {v2, v3, v6}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->cancel(IZ)V

    .line 695
    :cond_0
    :goto_0
    return-void

    .line 692
    :cond_1
    iget-wide v2, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->curTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 693
    iget-object v2, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->taskToWatch:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    iget-object v3, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->taskToWatch:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    iget-object v3, v3, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->curRequest:Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;

    iget v3, v3, Lcom/cerience/reader/app/ThumbnailManager$ThumbnailRequest;->pos:I

    invoke-virtual {v2, v3, v6}, Lcom/cerience/reader/app/ThumbnailManager$RenderThread;->cancel(IZ)V

    goto :goto_0
.end method

.method start(Lcom/cerience/reader/app/ThumbnailManager$RenderThread;)V
    .locals 6
    .param p1, "taskToWatch"    # Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    .prologue
    const-wide/16 v2, 0x3e8

    .line 677
    iput-object p1, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->taskToWatch:Lcom/cerience/reader/app/ThumbnailManager$RenderThread;

    .line 678
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->startTime:J

    .line 679
    iget-wide v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->startTime:J

    iput-wide v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->curTime:J

    .line 680
    new-instance v0, Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;

    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->this$0:Lcom/cerience/reader/app/ThumbnailManager;

    invoke-direct {v0, v1, p0}, Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;-><init>(Lcom/cerience/reader/app/ThumbnailManager;Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;)V

    iput-object v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->watcherTask:Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;

    .line 681
    iget-object v1, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->watcherTask:Lcom/cerience/reader/app/ThumbnailManager$WatcherTask;

    move-object v0, p0

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->schedule(Ljava/util/TimerTask;JJ)V

    .line 682
    return-void
.end method

.method updateCurTime()V
    .locals 2

    .prologue
    .line 685
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/cerience/reader/app/ThumbnailManager$RenderWatcher;->curTime:J

    .line 686
    return-void
.end method
