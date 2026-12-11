.class Lcom/cerience/reader/app/RenderView$ScaleListener;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/RenderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScaleListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;

.field private touchZoomCenterPt:Landroid/graphics/Point;

.field private touchZoomCurrentLevel:I

.field private touchZoomMaxLevel:I

.field private touchZoomMinLevel:I


# direct methods
.method private constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 1

    .prologue
    .line 5685
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    .line 5690
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCenterPt:Landroid/graphics/Point;

    return-void
.end method

.method synthetic constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/RenderView$ScaleListener;)V
    .locals 0

    .prologue
    .line 5685
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/RenderView$ScaleListener;-><init>(Lcom/cerience/reader/app/RenderView;)V

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/RenderView$ScaleListener;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 5685
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 9
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .prologue
    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 5694
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v1

    .line 5695
    .local v1, "scaleFactor":F
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    .line 5696
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    iget v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMinLevel:I

    if-ge v2, v3, :cond_2

    .line 5697
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMinLevel:I

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    .line 5700
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_3

    .line 5701
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    if-eq v2, v3, :cond_1

    .line 5704
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    invoke-virtual {v2, v7, v3, v5, v8}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 5705
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2, v7}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 5706
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getPageMsg()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v5, v3, v4, v7}, Lcom/cerience/reader/render/RenderContext;->drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V

    .line 5715
    :cond_1
    :goto_1
    return v7

    .line 5698
    :cond_2
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    iget v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMaxLevel:I

    if-le v2, v3, :cond_0

    .line 5699
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMaxLevel:I

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    goto :goto_0

    .line 5709
    :cond_3
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->zoomLevel:I

    if-eq v2, v3, :cond_1

    .line 5710
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCenterPt:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCenterPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    invoke-virtual {v2, v3, v4, v5}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v0

    .line 5711
    .local v0, "pt":Landroid/graphics/Point;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    new-instance v4, Lcom/cerience/reader/render/XYPoint;

    iget v5, v0, Landroid/graphics/Point;->x:I

    iget v6, v0, Landroid/graphics/Point;->y:I

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    const/4 v5, 0x3

    invoke-virtual {v2, v8, v3, v4, v5}, Lcom/cerience/reader/app/RenderView;->calcView(ZILcom/cerience/reader/render/XYPoint;I)V

    .line 5712
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 8
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 5720
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$21(Lcom/cerience/reader/app/RenderView;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 5721
    new-instance v0, Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getFocusY()F

    move-result v3

    float-to-int v3, v3

    invoke-direct {v0, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 5722
    .local v0, "centerPt":Lcom/cerience/reader/render/XYPoint;
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/render/RenderContext;->getPageFromPoint(Lcom/cerience/reader/render/XYPoint;)I

    move-result v1

    .line 5723
    .local v1, "pageNum":I
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq v1, v2, :cond_0

    .line 5724
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v6, v7}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 5726
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v4, v4

    iget v5, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v5, v5

    invoke-virtual {v2, v3, v4, v5}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v2

    iput-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCenterPt:Landroid/graphics/Point;

    .line 5727
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v2, :cond_1

    .line 5728
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    aget v2, v2, v6

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMinLevel:I

    .line 5729
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->readingLevels:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    aget v2, v2, v3

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMaxLevel:I

    .line 5730
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->readingLevel:I

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    .line 5739
    :goto_0
    return v7

    .line 5732
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v2}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMinLevel:I

    .line 5733
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    aget v2, v2, v3

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMaxLevel:I

    .line 5734
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 5735
    iget v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMinLevel:I

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v3, v3, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v4}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v4

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomMinLevel:I

    .line 5737
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$8(Lcom/cerience/reader/app/RenderView;)I

    move-result v2

    iput v2, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->touchZoomCurrentLevel:I

    goto :goto_0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 2
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .prologue
    .line 5745
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$ScaleListener;->this$0:Lcom/cerience/reader/app/RenderView;

    new-instance v1, Lcom/cerience/reader/app/RenderView$ScaleListener$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/RenderView$ScaleListener$1;-><init>(Lcom/cerience/reader/app/RenderView$ScaleListener;)V

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->post(Ljava/lang/Runnable;)Z

    .line 5752
    return-void
.end method
