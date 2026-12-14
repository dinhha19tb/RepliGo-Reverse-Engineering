.class Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/RenderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SimpleOnGestureListener"
.end annotation


# instance fields
.field private singleTapUpHandledEvent:Z

.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 5159
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 5160
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 5161
    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 16
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 5165
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    if-nez v11, :cond_0

    .line 5166
    const/4 v11, 0x0

    .line 5205
    :goto_0
    return v11

    .line 5168
    :cond_0
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    iget-boolean v11, v11, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v11, :cond_4

    .line 5169
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$8(Lcom/cerience/reader/app/RenderView;)I

    move-result v2

    .line 5170
    .local v2, "curZoomLevel":I
    const/4 v9, -0x1

    .line 5171
    .local v9, "zoomedInLevel":I
    const/4 v10, -0x1

    .line 5172
    .local v10, "zoomedOutLevel":I
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    new-instance v12, Lcom/cerience/reader/render/XYPoint;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v13

    float-to-int v13, v13

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v14

    float-to-int v14, v14

    invoke-direct {v12, v13, v14}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v11, v12}, Lcom/cerience/reader/render/RenderContext;->getPageFromPoint(Lcom/cerience/reader/render/XYPoint;)I

    move-result v5

    .line 5173
    .local v5, "pageNum":I
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p1

    invoke-virtual {v11, v5, v0}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v6

    .line 5175
    .local v6, "pagePt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11}, Lcom/cerience/reader/app/RenderView;->getOrientationZoomLevel()I

    move-result v10

    .line 5176
    mul-int/lit8 v11, v10, 0x2

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->zoomLevels:[I

    array-length v13, v13

    add-int/lit8 v13, v13, -0x1

    aget v12, v12, v13

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 5179
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/4 v12, 0x0

    invoke-virtual {v11, v6, v12, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getBlockObjFromPoint(Landroid/graphics/Point;ZI)Lcom/cerience/reader/blocker/BlockObj;

    move-result-object v1

    .line 5180
    .local v1, "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    if-eqz v1, :cond_1

    .line 5181
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v11, v11, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/lit8 v4, v11, 0x8

    .line 5182
    .local v4, "pad":I
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    iget v11, v1, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int/2addr v11, v4

    iget v12, v1, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    sub-int/2addr v12, v4

    .line 5183
    iget v13, v1, Lcom/cerience/reader/blocker/BlockObj;->xEnd:I

    iget v14, v1, Lcom/cerience/reader/blocker/BlockObj;->xBegin:I

    sub-int/2addr v13, v14

    mul-int/lit8 v14, v4, 0x2

    add-int/2addr v13, v14

    iget v14, v1, Lcom/cerience/reader/blocker/BlockObj;->yEnd:I

    iget v15, v1, Lcom/cerience/reader/blocker/BlockObj;->yBegin:I

    sub-int/2addr v14, v15

    mul-int/lit8 v15, v4, 0x2

    add-int/2addr v14, v15

    .line 5182
    invoke-direct {v7, v11, v12, v13, v14}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 5184
    .local v7, "pageRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11, v7}, Lcom/cerience/reader/app/RenderView;->access$9(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/render/XYRect;)I

    move-result v8

    .line 5185
    .local v8, "zoomedFitLevel":I
    if-le v8, v2, :cond_1

    .line 5186
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11, v7}, Lcom/cerience/reader/app/RenderView;->performZoom(Lcom/cerience/reader/render/XYRect;)V

    .line 5187
    const/4 v11, 0x1

    goto/16 :goto_0

    .line 5191
    .end local v4    # "pad":I
    .end local v7    # "pageRect":Lcom/cerience/reader/render/XYRect;
    .end local v8    # "zoomedFitLevel":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 5192
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    iget-object v11, v11, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget v12, v12, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v11, v12}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel(I)I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 5195
    :cond_2
    const/4 v11, -0x1

    if-eq v9, v11, :cond_4

    .line 5197
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v11}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v11

    iget v11, v11, Lcom/cerience/reader/app/RenderState;->pageNum:I

    if-eq v5, v11, :cond_3

    .line 5198
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v11, v5, v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 5200
    :cond_3
    if-ge v2, v9, :cond_5

    move v3, v9

    .line 5201
    .local v3, "newZoomLevel":I
    :goto_1
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v11, v3, v6}, Lcom/cerience/reader/app/RenderView;->performZoom(ILandroid/graphics/Point;)V

    .line 5205
    .end local v1    # "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    .end local v2    # "curZoomLevel":I
    .end local v3    # "newZoomLevel":I
    .end local v5    # "pageNum":I
    .end local v6    # "pagePt":Landroid/graphics/Point;
    .end local v9    # "zoomedInLevel":I
    .end local v10    # "zoomedOutLevel":I
    :cond_4
    const/4 v11, 0x1

    goto/16 :goto_0

    .restart local v1    # "blockObj":Lcom/cerience/reader/blocker/BlockObj;
    .restart local v2    # "curZoomLevel":I
    .restart local v5    # "pageNum":I
    .restart local v6    # "pagePt":Landroid/graphics/Point;
    .restart local v9    # "zoomedInLevel":I
    .restart local v10    # "zoomedOutLevel":I
    :cond_5
    move v3, v10

    .line 5200
    goto :goto_1
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 5211
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTapEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 5216
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/app/FlingManager;->isFlinging()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/cerience/reader/app/RenderView;->access$12(Lcom/cerience/reader/app/RenderView;Z)V

    .line 5220
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 5222
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/FlingManager;->stop()V

    .line 5223
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/RenderView;->access$14(Lcom/cerience/reader/app/RenderView;Z)V

    .line 5225
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 20
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .prologue
    .line 5230
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    if-eqz v1, :cond_1e

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v1, :cond_1e

    .line 5231
    const/high16 v4, -0x80000000

    .line 5232
    .local v4, "minX":I
    const/high16 v6, -0x80000000

    .line 5233
    .local v6, "minY":I
    const v5, 0x7fffffff

    .line 5234
    .local v5, "maxX":I
    const v7, 0x7fffffff

    .line 5235
    .local v7, "maxY":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-static {v1, v2}, Lcom/cerience/reader/app/RenderView;->access$15(Lcom/cerience/reader/app/RenderView;I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5236
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x0

    cmpg-float v1, p3, v1

    if-gez v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    invoke-static {v2, v1}, Lcom/cerience/reader/app/RenderView;->access$16(Lcom/cerience/reader/app/RenderView;Z)V

    .line 5237
    const/4 v1, 0x1

    .line 5373
    .end local v4    # "minX":I
    .end local v5    # "maxX":I
    .end local v6    # "minY":I
    .end local v7    # "maxY":I
    :goto_1
    return v1

    .line 5236
    .restart local v4    # "minX":I
    .restart local v5    # "maxX":I
    .restart local v6    # "minY":I
    .restart local v7    # "maxY":I
    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    .line 5238
    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 5239
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$17(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4

    .line 5240
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-gez v1, :cond_3

    const/4 v1, 0x1

    :goto_2
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    .line 5244
    :cond_2
    :goto_3
    const/4 v1, 0x1

    goto :goto_1

    .line 5240
    :cond_3
    const/4 v1, 0x0

    goto :goto_2

    .line 5241
    :cond_4
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$18(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 5242
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x0

    cmpg-float v1, p3, v1

    if-gez v1, :cond_5

    const/4 v1, 0x1

    :goto_4
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    goto :goto_4

    .line 5245
    :cond_6
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 5247
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-object v2, v2, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v10

    .line 5248
    .local v10, "curMostVisiblePageNum":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$19(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v19

    .line 5249
    .local v19, "oldMostVisiblePageNum":I
    move/from16 v0, v19

    if-eq v10, v0, :cond_7

    .line 5250
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v2, 0x1

    invoke-virtual {v1, v10, v2}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5251
    const/4 v1, 0x1

    goto/16 :goto_1

    .line 5259
    :cond_7
    const/16 v18, 0x5

    .line 5260
    .local v18, "minPagePad":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move/from16 v0, v19

    invoke-virtual {v1, v0}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v11

    .line 5261
    .local v11, "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$18(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 5263
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v9

    .line 5264
    .local v9, "clientWidth":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v1, v9

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v2

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v1, v2

    sub-int v4, v1, v18

    .line 5265
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v2

    add-int v5, v1, v18

    .line 5266
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$19(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v2

    if-gtz v1, :cond_8

    const/4 v15, 0x1

    .line 5267
    .local v15, "hitLeftSide":Z
    :goto_5
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$19(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v1, v9

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v2

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v1, v2

    if-ltz v1, :cond_9

    const/16 v16, 0x1

    .line 5268
    .local v16, "hitRightSide":Z
    :goto_6
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_b

    .line 5269
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x43fa0000    # 500.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_b

    .line 5271
    if-eqz v15, :cond_a

    const/4 v1, 0x0

    cmpl-float v1, p3, v1

    if-lez v1, :cond_a

    if-gtz v5, :cond_a

    const/4 v1, 0x1

    move/from16 v0, v19

    if-le v0, v1, :cond_a

    .line 5273
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v2, v19, -0x1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5274
    const/4 v1, 0x1

    goto/16 :goto_1

    .line 5266
    .end local v15    # "hitLeftSide":Z
    .end local v16    # "hitRightSide":Z
    :cond_8
    const/4 v15, 0x0

    goto :goto_5

    .line 5267
    .restart local v15    # "hitLeftSide":Z
    :cond_9
    const/16 v16, 0x0

    goto :goto_6

    .line 5275
    .restart local v16    # "hitRightSide":Z
    :cond_a
    if-eqz v16, :cond_b

    const/4 v1, 0x0

    cmpg-float v1, p3, v1

    if-gez v1, :cond_b

    if-ltz v4, :cond_b

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v1

    move/from16 v0, v19

    if-ge v0, v1, :cond_b

    .line 5277
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v2, v19, 0x1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5278
    const/4 v1, 0x1

    goto/16 :goto_1

    .line 5287
    :cond_b
    iget v1, v11, Lcom/cerience/reader/render/XYRect;->width:I

    if-ge v1, v9, :cond_11

    .line 5288
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v11, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v3, v9, v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    sub-int v12, v1, v2

    .line 5289
    .local v12, "dx":I
    if-gez v12, :cond_f

    .line 5290
    const/16 v1, -0x1f4

    mul-int/lit8 v2, v12, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p3, v0

    .line 5291
    move v4, v12

    .line 5292
    const v5, 0x7fffffff

    .line 5309
    .end local v12    # "dx":I
    :cond_c
    :goto_7
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$20(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-nez v1, :cond_e

    const/high16 v1, -0x80000000

    if-eq v4, v1, :cond_d

    const v1, 0x7fffffff

    if-ne v5, v1, :cond_e

    .line 5310
    :cond_d
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v2, 0x0

    invoke-virtual {v1, v10, v2}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5311
    const/4 v5, 0x0

    move v4, v5

    .line 5368
    .end local v9    # "clientWidth":I
    .end local v10    # "curMostVisiblePageNum":I
    .end local v11    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v15    # "hitLeftSide":Z
    .end local v16    # "hitRightSide":Z
    .end local v18    # "minPagePad":I
    .end local v19    # "oldMostVisiblePageNum":I
    :cond_e
    :goto_8
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v1

    move/from16 v0, p3

    float-to-int v2, v0

    move/from16 v0, p4

    float-to-int v3, v0

    invoke-virtual/range {v1 .. v7}, Lcom/cerience/reader/app/FlingManager;->start(IIIIII)V

    .line 5370
    const/4 v1, 0x1

    goto/16 :goto_1

    .line 5293
    .restart local v9    # "clientWidth":I
    .restart local v10    # "curMostVisiblePageNum":I
    .restart local v11    # "devRect":Lcom/cerience/reader/render/XYRect;
    .restart local v12    # "dx":I
    .restart local v15    # "hitLeftSide":Z
    .restart local v16    # "hitRightSide":Z
    .restart local v18    # "minPagePad":I
    .restart local v19    # "oldMostVisiblePageNum":I
    :cond_f
    if-lez v12, :cond_10

    .line 5294
    const/16 v1, 0x1f4

    mul-int/lit8 v2, v12, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p3, v0

    .line 5295
    const/high16 v4, -0x80000000

    .line 5296
    move v5, v12

    .line 5297
    goto :goto_7

    .line 5298
    :cond_10
    const/4 v5, 0x0

    move v4, v5

    .line 5300
    goto :goto_7

    .end local v12    # "dx":I
    :cond_11
    if-ltz v4, :cond_12

    .line 5301
    const/16 v1, 0x1f4

    mul-int/lit8 v2, v4, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p3, v0

    .line 5302
    move v5, v4

    .line 5303
    const/high16 v4, -0x80000000

    .line 5304
    goto :goto_7

    :cond_12
    if-gtz v5, :cond_c

    .line 5305
    const/16 v1, -0x1f4

    mul-int/lit8 v2, v5, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p3, v0

    .line 5306
    move v4, v5

    .line 5307
    const v5, 0x7fffffff

    goto :goto_7

    .line 5315
    .end local v9    # "clientWidth":I
    .end local v15    # "hitLeftSide":Z
    .end local v16    # "hitRightSide":Z
    :cond_13
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v8

    .line 5316
    .local v8, "clientHeight":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v1, v8

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v2

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v1, v2

    sub-int v6, v1, v18

    .line 5317
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v2

    add-int v7, v1, v18

    .line 5318
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$19(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v2

    if-gtz v1, :cond_14

    const/16 v17, 0x1

    .line 5319
    .local v17, "hitTopSide":Z
    :goto_9
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$19(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v1, v8

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v2

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v1, v2

    if-ltz v1, :cond_15

    const/4 v14, 0x1

    .line 5320
    .local v14, "hitBottomSide":Z
    :goto_a
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_17

    .line 5321
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x43fa0000    # 500.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_17

    .line 5323
    if-eqz v17, :cond_16

    const/4 v1, 0x0

    cmpl-float v1, p4, v1

    if-lez v1, :cond_16

    if-gtz v7, :cond_16

    const/4 v1, 0x1

    move/from16 v0, v19

    if-le v0, v1, :cond_16

    .line 5325
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v2, v19, -0x1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5326
    const/4 v1, 0x1

    goto/16 :goto_1

    .line 5318
    .end local v14    # "hitBottomSide":Z
    .end local v17    # "hitTopSide":Z
    :cond_14
    const/16 v17, 0x0

    goto :goto_9

    .line 5319
    .restart local v17    # "hitTopSide":Z
    :cond_15
    const/4 v14, 0x0

    goto :goto_a

    .line 5327
    .restart local v14    # "hitBottomSide":Z
    :cond_16
    if-eqz v14, :cond_17

    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-gez v1, :cond_17

    if-ltz v6, :cond_17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v1

    move/from16 v0, v19

    if-ge v0, v1, :cond_17

    .line 5329
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v2, v19, 0x1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5330
    const/4 v1, 0x1

    goto/16 :goto_1

    .line 5339
    :cond_17
    iget v1, v11, Lcom/cerience/reader/render/XYRect;->height:I

    if-ge v1, v8, :cond_1c

    .line 5340
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v2, v11, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v11, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v3, v8, v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    sub-int v13, v1, v2

    .line 5341
    .local v13, "dy":I
    if-gez v13, :cond_1a

    .line 5342
    const/16 v1, -0x1f4

    mul-int/lit8 v2, v13, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p4, v0

    .line 5343
    move v6, v13

    .line 5344
    const v7, 0x7fffffff

    .line 5361
    .end local v13    # "dy":I
    :cond_18
    :goto_b
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$20(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-nez v1, :cond_e

    const/high16 v1, -0x80000000

    if-eq v6, v1, :cond_19

    const v1, 0x7fffffff

    if-ne v7, v1, :cond_e

    .line 5362
    :cond_19
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v2, 0x0

    invoke-virtual {v1, v10, v2}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    .line 5363
    const/4 v7, 0x0

    move v6, v7

    goto/16 :goto_8

    .line 5345
    .restart local v13    # "dy":I
    :cond_1a
    if-lez v13, :cond_1b

    .line 5346
    const/16 v1, 0x1f4

    mul-int/lit8 v2, v13, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p4, v0

    .line 5347
    const/high16 v6, -0x80000000

    .line 5348
    move v7, v13

    .line 5349
    goto :goto_b

    .line 5350
    :cond_1b
    const/4 v7, 0x0

    move v6, v7

    .line 5352
    goto :goto_b

    .end local v13    # "dy":I
    :cond_1c
    if-ltz v6, :cond_1d

    .line 5353
    const/16 v1, 0x1f4

    mul-int/lit8 v2, v6, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p4, v0

    .line 5354
    move v7, v6

    .line 5355
    const/high16 v6, -0x80000000

    .line 5356
    goto :goto_b

    :cond_1d
    if-gtz v7, :cond_18

    .line 5357
    const/16 v1, -0x1f4

    mul-int/lit8 v2, v7, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v0, v1

    move/from16 p4, v0

    .line 5358
    move v6, v7

    .line 5359
    const v7, 0x7fffffff

    goto :goto_b

    .line 5373
    .end local v4    # "minX":I
    .end local v5    # "maxX":I
    .end local v6    # "minY":I
    .end local v7    # "maxY":I
    .end local v8    # "clientHeight":I
    .end local v10    # "curMostVisiblePageNum":I
    .end local v11    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v14    # "hitBottomSide":Z
    .end local v17    # "hitTopSide":Z
    .end local v18    # "minPagePad":I
    .end local v19    # "oldMostVisiblePageNum":I
    :cond_1e
    const/4 v1, 0x0

    goto/16 :goto_1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    # RenderView$2 is the sole delayed long-press dispatcher.
    # Avoid a second TableReflowViewer invocation for the same gesture.
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 5
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .prologue
    const/4 v0, 0x1

    const/4 v3, -0x1

    const/4 v1, 0x0

    .line 5386
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$21(Lcom/cerience/reader/app/RenderView;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 5391
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_0
    move v0, v1

    .line 5408
    :cond_1
    :goto_0
    return v0

    .line 5395
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v2

    if-eq v2, v3, :cond_3

    .line 5396
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v3}, Lcom/cerience/reader/app/RenderView;->access$23(Lcom/cerience/reader/app/RenderView;I)V

    .line 5397
    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v1}, Lcom/cerience/reader/app/RenderView;->access$24(Lcom/cerience/reader/app/RenderView;Z)V

    .line 5398
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5401
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-static {v1, v2}, Lcom/cerience/reader/app/RenderView;->access$15(Lcom/cerience/reader/app/RenderView;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 5405
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v1, :cond_1

    .line 5406
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    float-to-int v2, p3

    float-to-int v3, p4

    const/4 v4, 0x5

    invoke-virtual {v1, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->scrollDelta(III)Z

    goto :goto_0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 6
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 5413
    const/4 v2, 0x0

    .line 5414
    .local v2, "repaint":Z
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3, p1}, Lcom/cerience/reader/app/RenderView;->access$25(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)I

    move-result v0

    .line 5415
    .local v0, "hitLink":I
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v3

    if-eq v0, v3, :cond_0

    .line 5416
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3, v0}, Lcom/cerience/reader/app/RenderView;->access$23(Lcom/cerience/reader/app/RenderView;I)V

    .line 5417
    const/4 v2, 0x1

    .line 5419
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_3

    .line 5420
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/cerience/reader/app/RenderView;->access$24(Lcom/cerience/reader/app/RenderView;Z)V

    .line 5421
    const/4 v2, 0x1

    .line 5431
    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5432
    :cond_2
    return-void

    .line 5423
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$26(Lcom/cerience/reader/app/RenderView;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 5425
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 5426
    .local v1, "msg":Landroid/os/Message;
    const/4 v3, 0x0

    iput v3, v1, Landroid/os/Message;->what:I

    .line 5427
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v3

    iput-object v3, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 5428
    iget-object v3, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v3}, Lcom/cerience/reader/app/RenderView;->access$21(Lcom/cerience/reader/app/RenderView;)Landroid/os/Handler;

    move-result-object v3

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v3, v1, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 16
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 5436
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    if-eqz v12, :cond_0

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    if-eqz v12, :cond_0

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-nez v12, :cond_1

    .line 5437
    :cond_0
    const/4 v12, 0x0

    .line 5595
    :goto_0
    return v12

    .line 5439
    :cond_1
    move-object/from16 v0, p0

    iget-boolean v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->singleTapUpHandledEvent:Z

    if-eqz v12, :cond_2

    .line 5440
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->singleTapUpHandledEvent:Z

    .line 5441
    const/4 v12, 0x1

    goto :goto_0

    .line 5447
    :cond_2
    # Table Reflow: a single tap selects the word under the finger. The helper
    # first verifies the synthetic table marker; ordinary taps keep native behavior.
    move-object/from16 v0, p0
    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;
    move-object/from16 v0, p1
    invoke-static {v12, v0}, Lcom/cerience/reader/app/TableReflowViewer;->selectWord(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :table_tap_not_selected
    const/4 v12, 0x1
    goto :goto_0
    :table_tap_not_selected
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p1

    invoke-static {v12, v0}, Lcom/cerience/reader/app/RenderView;->access$2(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v1

    .line 5448
    .local v1, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    if-eqz v1, :cond_4

    .line 5449
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->isMarkup()Z

    move-result v12

    if-eqz v12, :cond_3

    .line 5450
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 5451
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    new-instance v13, Lcom/cerience/reader/app/AnnotSelector;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v15, 0x0

    invoke-direct {v13, v14, v1, v15}, Lcom/cerience/reader/app/AnnotSelector;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V

    iput-object v13, v12, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 5452
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v0, p1

    invoke-virtual {v12, v0}, Lcom/cerience/reader/app/ObjectSelector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 5453
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5454
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    .line 5455
    const/4 v12, 0x1

    goto :goto_0

    .line 5456
    :cond_3
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 5457
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 5458
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v14, 0x1

    invoke-static {v13, v1, v14}, Lcom/cerience/reader/app/FormTool;->getInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)Lcom/cerience/reader/app/ObjectSelector;

    move-result-object v13

    iput-object v13, v12, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 5459
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    move-object/from16 v0, p1

    invoke-virtual {v12, v0}, Lcom/cerience/reader/app/ObjectSelector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 5460
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5461
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5465
    :cond_4
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v12, v12, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v12}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v12

    const/4 v13, 0x5

    if-ne v12, v13, :cond_5

    .line 5466
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 5467
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5468
    :cond_5
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$7(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/ActionBarHelper;

    move-result-object v12

    invoke-virtual {v12}, Lcom/cerience/reader/app/ActionBarHelper;->inActionMode()Z

    move-result v12

    if-eqz v12, :cond_6

    .line 5469
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 5470
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5475
    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v12

    float-to-int v10, v12

    .line 5476
    .local v10, "x":I
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v12

    float-to-int v11, v12

    .line 5477
    .local v11, "y":I
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v12

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v13}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    div-int/lit8 v9, v12, 0x8

    .line 5478
    .local v9, "tapWH":I
    if-lt v10, v9, :cond_7

    if-lt v11, v9, :cond_7

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v12

    sub-int/2addr v12, v9

    if-gt v10, v12, :cond_7

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v12

    sub-int/2addr v12, v9

    if-le v11, v12, :cond_18

    .line 5479
    :cond_7
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v12, v13}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v4

    .line 5480
    .local v4, "curPageNum":I
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getClientHeight()I

    move-result v2

    .line 5481
    .local v2, "clientHeight":I
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getClientWidth()I

    move-result v3

    .line 5482
    .local v3, "clientWidth":I
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget v13, v13, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v12, v13}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 5483
    .local v5, "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    invoke-virtual {v12}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v8

    .line 5484
    .local v8, "scrollRange":Lcom/cerience/reader/render/XYPoint;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$18(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_10

    .line 5486
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_9

    .line 5487
    if-ge v11, v9, :cond_8

    .line 5488
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 5489
    .local v7, "dy":I
    if-lez v7, :cond_9

    .line 5490
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v14, 0x1f4

    invoke-virtual {v12, v13, v7, v14}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5491
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5493
    .end local v7    # "dy":I
    :cond_8
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v12

    sub-int/2addr v12, v9

    if-le v11, v12, :cond_9

    .line 5494
    iget v12, v8, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v13, v13, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v12, v13

    sub-int/2addr v12, v2

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 5495
    .restart local v7    # "dy":I
    if-lez v7, :cond_9

    .line 5496
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    const/4 v13, 0x0

    neg-int v14, v7

    const/16 v15, 0x1f4

    invoke-virtual {v12, v13, v14, v15}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5497
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5502
    .end local v7    # "dy":I
    :cond_9
    if-ge v10, v9, :cond_d

    .line 5503
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 5504
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5505
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    .line 5589
    :cond_a
    :goto_1
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5507
    :cond_b
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5508
    iget v12, v5, Lcom/cerience/reader/render/XYRect;->width:I

    if-le v12, v3, :cond_c

    .line 5509
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v13, v5, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v12, v13

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 5510
    .local v6, "dx":I
    if-lez v6, :cond_c

    .line 5511
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v14, 0x1f4

    invoke-virtual {v12, v6, v13, v14}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5512
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5515
    .end local v6    # "dx":I
    :cond_c
    const/4 v12, 0x1

    if-le v4, v12, :cond_a

    .line 5516
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v13, v4, -0x1

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto :goto_1

    .line 5519
    :cond_d
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v12

    sub-int/2addr v12, v9

    if-le v10, v12, :cond_a

    .line 5520
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_e

    .line 5521
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5522
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    goto :goto_1

    .line 5524
    :cond_e
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5525
    iget v12, v5, Lcom/cerience/reader/render/XYRect;->width:I

    if-le v12, v3, :cond_f

    .line 5526
    iget v12, v5, Lcom/cerience/reader/render/XYRect;->x:I

    iget v13, v5, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v12, v13

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v13, v13, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v12, v13

    sub-int/2addr v12, v3

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 5527
    .restart local v6    # "dx":I
    if-lez v6, :cond_f

    .line 5528
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    neg-int v13, v6

    const/4 v14, 0x0

    const/16 v15, 0x1f4

    invoke-virtual {v12, v13, v14, v15}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5529
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5532
    .end local v6    # "dx":I
    :cond_f
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v12

    if-ge v4, v12, :cond_a

    .line 5533
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v13, v4, 0x1

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto/16 :goto_1

    .line 5539
    :cond_10
    if-ge v10, v9, :cond_11

    .line 5540
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->x:I

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 5541
    .restart local v6    # "dx":I
    if-lez v6, :cond_12

    .line 5542
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v14, 0x1f4

    invoke-virtual {v12, v6, v13, v14}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5543
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5545
    .end local v6    # "dx":I
    :cond_11
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getWidth()I

    move-result v12

    sub-int/2addr v12, v9

    if-le v10, v12, :cond_12

    .line 5546
    iget v12, v8, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v13, v13, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v12, v13

    sub-int/2addr v12, v3

    invoke-static {v3, v12}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 5547
    .restart local v6    # "dx":I
    if-lez v6, :cond_12

    .line 5548
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    neg-int v13, v6

    const/4 v14, 0x0

    const/16 v15, 0x1f4

    invoke-virtual {v12, v13, v14, v15}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5549
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5553
    .end local v6    # "dx":I
    :cond_12
    if-ge v11, v9, :cond_15

    .line 5554
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_13

    .line 5555
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5556
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    goto/16 :goto_1

    .line 5558
    :cond_13
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5559
    iget v12, v5, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v12, v2, :cond_14

    .line 5560
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v12

    iget-object v12, v12, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v12, v12, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v13, v5, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v12, v13

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 5561
    .restart local v7    # "dy":I
    if-lez v7, :cond_14

    .line 5562
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    const/4 v13, 0x0

    const/16 v14, 0x1f4

    invoke-virtual {v12, v13, v7, v14}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5563
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5566
    .end local v7    # "dy":I
    :cond_14
    const/4 v12, 0x1

    if-le v4, v12, :cond_a

    .line 5567
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v13, v4, -0x1

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto/16 :goto_1

    .line 5570
    :cond_15
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v12

    sub-int/2addr v12, v9

    if-le v11, v12, :cond_a

    .line 5571
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$13(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_16

    .line 5572
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5573
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollScreenful(ZZ)Z

    goto/16 :goto_1

    .line 5575
    :cond_16
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$10(Lcom/cerience/reader/app/RenderView;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 5576
    iget v12, v5, Lcom/cerience/reader/render/XYRect;->height:I

    if-le v12, v2, :cond_17

    .line 5577
    iget v12, v5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v13, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v12, v13

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v13}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    iget-object v13, v13, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v13, v13, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v12, v13

    sub-int/2addr v12, v2

    invoke-static {v2, v12}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 5578
    .restart local v7    # "dy":I
    if-lez v7, :cond_17

    .line 5579
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v12}, Lcom/cerience/reader/app/RenderView;->access$11(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/FlingManager;

    move-result-object v12

    const/4 v13, 0x0

    neg-int v14, v7

    const/16 v15, 0x1f4

    invoke-virtual {v12, v13, v14, v15}, Lcom/cerience/reader/app/FlingManager;->start(III)V

    .line 5580
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5583
    .end local v7    # "dy":I
    :cond_17
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v12

    if-ge v4, v12, :cond_a

    .line 5584
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    add-int/lit8 v13, v4, 0x1

    const/4 v14, 0x1

    invoke-virtual {v12, v13, v14}, Lcom/cerience/reader/app/RenderView;->scrollToPage(IZ)Z

    goto/16 :goto_1

    .line 5593
    .end local v2    # "clientHeight":I
    .end local v3    # "clientWidth":I
    .end local v4    # "curPageNum":I
    .end local v5    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v8    # "scrollRange":Lcom/cerience/reader/render/XYPoint;
    :cond_18
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v12}, Lcom/cerience/reader/app/RenderView;->isOverlayBarsVisible()Z

    move-result v12

    if-eqz v12, :cond_19

    const/4 v12, 0x0

    :goto_2
    invoke-virtual {v13, v12}, Lcom/cerience/reader/app/RenderView;->showOverlayBars(Z)V

    .line 5595
    const/4 v12, 0x1

    goto/16 :goto_0

    .line 5593
    :cond_19
    const/4 v12, 0x1

    goto :goto_2
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x1

    .line 5604
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$27(Lcom/cerience/reader/app/RenderView;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v1}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, p1}, Lcom/cerience/reader/app/RenderView;->access$25(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 5605
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/cerience/reader/app/RenderView;->access$24(Lcom/cerience/reader/app/RenderView;Z)V

    .line 5606
    iput-boolean v0, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->singleTapUpHandledEvent:Z

    .line 5607
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 5608
    iget-object v1, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$SimpleOnGestureListener;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$22(Lcom/cerience/reader/app/RenderView;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/cerience/reader/app/RenderView;->access$28(Lcom/cerience/reader/app/RenderView;I)V

    .line 5611
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method
