.class Lcom/cerience/reader/app/RenderView$LinkRects;
.super Ljava/lang/Object;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/RenderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LinkRects"
.end annotation


# instance fields
.field private rects:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 5065
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized getRect(I)Lcom/cerience/reader/blocker/PageRect;
    .locals 6
    .param p1, "index"    # I

    .prologue
    .line 5080
    monitor-enter p0

    :try_start_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    if-nez v2, :cond_0

    .line 5082
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 5083
    .local v1, "rect":Lcom/cerience/reader/render/XYRect;
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 5084
    .local v0, "dummy":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 5085
    new-instance v2, Lcom/cerience/reader/blocker/PageRect;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lcom/cerience/reader/blocker/PageRect;-><init>(Ljava/util/Vector;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5091
    .end local v0    # "dummy":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v1    # "rect":Lcom/cerience/reader/render/XYRect;
    :goto_0
    monitor-exit p0

    return-object v2

    .line 5086
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lt p1, v2, :cond_1

    .line 5089
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    add-int/lit8 p1, v2, -0x1

    .line 5091
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    invoke-virtual {v2, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/blocker/PageRect;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 5080
    :catchall_0
    move-exception v2

    monitor-exit p0

    throw v2
.end method

.method declared-synchronized haveLinks()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 5074
    monitor-enter p0

    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    .line 5076
    :cond_0
    :goto_0
    monitor-exit p0

    return v0

    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 5074
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setRects(Ljava/util/Vector;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/blocker/PageRect;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 5095
    .local p1, "rectsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/PageRect;>;"
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    if-eqz v0, :cond_0

    .line 5096
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 5097
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    .line 5099
    :cond_0
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5100
    monitor-exit p0

    return-void

    .line 5095
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized size()I
    .locals 1

    .prologue
    .line 5068
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 5069
    const/4 v0, 0x0

    .line 5070
    :goto_0
    monitor-exit p0

    return v0

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$LinkRects;->rects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v0

    goto :goto_0

    .line 5068
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
