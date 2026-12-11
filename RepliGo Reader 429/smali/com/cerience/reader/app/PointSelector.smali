.class public Lcom/cerience/reader/app/PointSelector;
.super Lcom/cerience/reader/app/ObjectSelector;
.source "PointSelector.java"


# instance fields
.field private point:Landroid/graphics/Point;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Landroid/graphics/Point;Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V
    .locals 0
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "point"    # Landroid/graphics/Point;
    .param p3, "listener"    # Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    .prologue
    .line 18
    invoke-direct {p0, p1, p3}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 19
    iput-object p2, p0, Lcom/cerience/reader/app/PointSelector;->point:Landroid/graphics/Point;

    .line 20
    return-void
.end method


# virtual methods
.method getPoint()Landroid/graphics/Point;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/cerience/reader/app/PointSelector;->point:Landroid/graphics/Point;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lcom/cerience/reader/app/PointSelector;->point:Landroid/graphics/Point;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v0, 0x1

    .line 38
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_2

    .line 39
    iget-object v1, p0, Lcom/cerience/reader/app/PointSelector;->point:Landroid/graphics/Point;

    if-nez v1, :cond_1

    .line 40
    iget-object v1, p0, Lcom/cerience/reader/app/PointSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v2, p0, Lcom/cerience/reader/app/PointSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v1, v2, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/PointSelector;->point:Landroid/graphics/Point;

    .line 41
    iput v3, p0, Lcom/cerience/reader/app/PointSelector;->state:I

    .line 53
    :cond_0
    :goto_0
    iget v1, p0, Lcom/cerience/reader/app/PointSelector;->state:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_4

    :goto_1
    return v0

    .line 44
    :cond_1
    iput v2, p0, Lcom/cerience/reader/app/PointSelector;->state:I

    goto :goto_0

    .line 46
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_3

    .line 47
    iget-object v1, p0, Lcom/cerience/reader/app/PointSelector;->listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    if-eqz v1, :cond_0

    .line 48
    iget-object v1, p0, Lcom/cerience/reader/app/PointSelector;->listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    invoke-interface {v1, p0}, Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;->onSelected(Lcom/cerience/reader/app/ObjectSelector;)V

    goto :goto_0

    .line 50
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v3, :cond_0

    .line 51
    iput v2, p0, Lcom/cerience/reader/app/PointSelector;->state:I

    goto :goto_0

    .line 53
    :cond_4
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public type()I
    .locals 1

    .prologue
    .line 24
    const/4 v0, 0x1

    return v0
.end method
