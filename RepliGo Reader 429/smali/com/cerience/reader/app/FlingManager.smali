.class public Lcom/cerience/reader/app/FlingManager;
.super Ljava/lang/Object;
.source "FlingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private aborted:Z

.field private flinging:Z

.field private hint:I

.field private lastX:I

.field private lastY:I

.field private rv:Lcom/cerience/reader/app/RenderView;

.field private scroller:Landroid/widget/Scroller;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 2
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    .line 24
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p1}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    .line 25
    return-void
.end method

.method private init()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 32
    iput v0, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    iput v0, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    .line 33
    iput-boolean v0, p0, Lcom/cerience/reader/app/FlingManager;->aborted:Z

    .line 34
    iput-boolean v1, p0, Lcom/cerience/reader/app/FlingManager;->flinging:Z

    .line 35
    iput v1, p0, Lcom/cerience/reader/app/FlingManager;->hint:I

    .line 36
    return-void
.end method


# virtual methods
.method public isFlinging()Z
    .locals 1

    .prologue
    .line 39
    iget-boolean v0, p0, Lcom/cerience/reader/app/FlingManager;->flinging:Z

    return v0
.end method

.method public run()V
    .locals 15

    .prologue
    const/4 v14, 0x3

    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 43
    iget-boolean v12, p0, Lcom/cerience/reader/app/FlingManager;->aborted:Z

    if-eqz v12, :cond_0

    .line 80
    :goto_0
    return-void

    .line 47
    :cond_0
    iget-object v12, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v12}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 49
    iget-object v12, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v12}, Landroid/widget/Scroller;->getCurrX()I

    move-result v8

    .line 50
    .local v8, "x":I
    iget-object v12, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v12}, Landroid/widget/Scroller;->getCurrY()I

    move-result v9

    .line 51
    .local v9, "y":I
    iget v12, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    if-ne v8, v12, :cond_1

    iget v12, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    if-eq v9, v12, :cond_5

    .line 52
    :cond_1
    iget v12, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    sub-int v3, v12, v8

    .line 53
    .local v3, "dx":I
    iget v12, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    sub-int v4, v12, v9

    .line 54
    .local v4, "dy":I
    iget-object v12, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    iget v13, p0, Lcom/cerience/reader/app/FlingManager;->hint:I

    invoke-virtual {v12, v3, v4, v13}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    move-result v7

    .line 55
    .local v7, "scrolled":Z
    iput v8, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    .line 56
    iput v9, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    .line 57
    iget v12, p0, Lcom/cerience/reader/app/FlingManager;->hint:I

    if-ne v12, v11, :cond_2

    .line 58
    const/4 v12, 0x2

    iput v12, p0, Lcom/cerience/reader/app/FlingManager;->hint:I

    .line 59
    :cond_2
    if-nez v7, :cond_5

    .line 61
    iget-object v12, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    .line 62
    .local v6, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v12, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v12}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    iget-object v13, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v13}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v13

    sub-int v5, v12, v13

    .line 63
    .local v5, "rightBoundary":I
    iget-object v12, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v12}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v12

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    iget-object v13, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v13}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v13

    sub-int v0, v12, v13

    .line 64
    .local v0, "bottomBoundary":I
    iget-object v12, v6, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    if-eqz v12, :cond_3

    iget-object v12, v6, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    if-eq v12, v5, :cond_3

    move v1, v10

    .line 65
    .local v1, "doneX":Z
    :goto_1
    iget-object v12, v6, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    if-eqz v12, :cond_4

    iget-object v12, v6, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    if-eq v12, v0, :cond_4

    move v2, v10

    .line 66
    .local v2, "doneY":Z
    :goto_2
    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    .line 67
    invoke-virtual {p0}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 69
    iget-object v11, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11, v10, v10, v14}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto/16 :goto_0

    .end local v1    # "doneX":Z
    .end local v2    # "doneY":Z
    :cond_3
    move v1, v11

    .line 64
    goto :goto_1

    .restart local v1    # "doneX":Z
    :cond_4
    move v2, v11

    .line 65
    goto :goto_2

    .line 74
    .end local v0    # "bottomBoundary":I
    .end local v1    # "doneX":Z
    .end local v3    # "dx":I
    .end local v4    # "dy":I
    .end local v5    # "rightBoundary":I
    .end local v6    # "rs":Lcom/cerience/reader/app/RenderState;
    .end local v7    # "scrolled":Z
    :cond_5
    iget-object v10, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v10, p0}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_0

    .line 77
    .end local v8    # "x":I
    .end local v9    # "y":I
    :cond_6
    iget-object v11, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11, v10, v10, v14}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    .line 78
    iput-boolean v10, p0, Lcom/cerience/reader/app/FlingManager;->flinging:Z

    goto/16 :goto_0
.end method

.method public start(II)V
    .locals 9
    .param p1, "velocityX"    # I
    .param p2, "velocityY"    # I

    .prologue
    const v6, 0x7fffffff

    const/high16 v5, -0x80000000

    .line 83
    invoke-direct {p0}, Lcom/cerience/reader/app/FlingManager;->init()V

    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    iget v1, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    iget v2, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    move v3, p1

    move v4, p2

    move v7, v5

    move v8, v6

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 87
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    .line 88
    return-void
.end method

.method public start(III)V
    .locals 6
    .param p1, "dx"    # I
    .param p2, "dy"    # I
    .param p3, "duration"    # I

    .prologue
    .line 108
    invoke-direct {p0}, Lcom/cerience/reader/app/FlingManager;->init()V

    .line 109
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    iget v1, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    iget v2, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 110
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    .line 111
    return-void
.end method

.method public start(IIIIII)V
    .locals 9
    .param p1, "velocityX"    # I
    .param p2, "velocityY"    # I
    .param p3, "minX"    # I
    .param p4, "maxX"    # I
    .param p5, "minY"    # I
    .param p6, "maxY"    # I

    .prologue
    .line 91
    invoke-direct {p0}, Lcom/cerience/reader/app/FlingManager;->init()V

    .line 92
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    iget v1, p0, Lcom/cerience/reader/app/FlingManager;->lastX:I

    iget v2, p0, Lcom/cerience/reader/app/FlingManager;->lastY:I

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move v8, p6

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 95
    const/high16 v0, -0x80000000

    if-eq p3, v0, :cond_2

    const v0, 0x7fffffff

    if-ne p4, v0, :cond_2

    .line 96
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p3}, Landroid/widget/Scroller;->setFinalX(I)V

    .line 99
    :cond_0
    :goto_0
    const/high16 v0, -0x80000000

    if-eq p5, v0, :cond_3

    const v0, 0x7fffffff

    if-ne p6, v0, :cond_3

    .line 100
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p5}, Landroid/widget/Scroller;->setFinalY(I)V

    .line 104
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    .line 105
    return-void

    .line 97
    :cond_2
    const/high16 v0, -0x80000000

    if-ne p3, v0, :cond_0

    const v0, 0x7fffffff

    if-eq p4, v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p4}, Landroid/widget/Scroller;->setFinalX(I)V

    goto :goto_0

    .line 101
    :cond_3
    const/high16 v0, -0x80000000

    if-ne p5, v0, :cond_1

    const v0, 0x7fffffff

    if-eq p6, v0, :cond_1

    .line 102
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, p6}, Landroid/widget/Scroller;->setFinalY(I)V

    goto :goto_1
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 114
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/app/FlingManager;->aborted:Z

    .line 115
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/app/FlingManager;->flinging:Z

    .line 116
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, p0}, Lcom/cerience/reader/app/RenderView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 117
    iget-object v0, p0, Lcom/cerience/reader/app/FlingManager;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 118
    return-void
.end method
