.class public Lcom/cerience/reader/app/RectSelector;
.super Lcom/cerience/reader/app/ObjectSelector;
.source "RectSelector.java"


# static fields
.field public static final ARROW:I = 0x3

.field public static final LINE:I = 0x2

.field private static final MIN_LINE_LENGTH:I = 0x14

.field public static final OVAL:I = 0x1

.field public static final RECTANGLE:I


# instance fields
.field protected borderColor:I

.field protected borderWidth:F

.field protected endPoint:Landroid/graphics/Point;

.field protected fillColor:I

.field protected maxDevPt:Landroid/graphics/Point;

.field protected prevPoint:Landroid/graphics/PointF;

.field protected startPoint:Landroid/graphics/Point;

.field protected type:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;IFIILcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V
    .locals 1
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "type"    # I
    .param p3, "borderWidth"    # F
    .param p4, "borderColor"    # I
    .param p5, "fillColor"    # I
    .param p6, "listener"    # Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    .prologue
    .line 41
    invoke-direct {p0, p1, p6}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V

    .line 42
    iput p2, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    .line 43
    iput p3, p0, Lcom/cerience/reader/app/RectSelector;->borderWidth:F

    .line 44
    iput p4, p0, Lcom/cerience/reader/app/RectSelector;->borderColor:I

    .line 45
    iput p5, p0, Lcom/cerience/reader/app/RectSelector;->fillColor:I

    .line 46
    invoke-virtual {p0}, Lcom/cerience/reader/app/RectSelector;->calcMaxPoint()Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/RectSelector;->maxDevPt:Landroid/graphics/Point;

    .line 47
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 138
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    if-eqz v0, :cond_2

    .line 139
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v8

    .line 140
    .local v8, "rs":Lcom/cerience/reader/app/RenderState;
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 141
    .local v5, "p":Landroid/graphics/Paint;
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->borderWidth:F

    const v1, 0x40855555

    mul-float/2addr v0, v1

    iget-object v1, v8, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v1, v1, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget-object v1, v8, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v1, v1, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v1, v1

    div-float v12, v0, v1

    .line 142
    .local v12, "strokeWidth":F
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 143
    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 144
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget v6, v0, Lcom/cerience/reader/app/RenderState;->pageNum:I

    .line 145
    .local v6, "pageNum":I
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/RectSelector;->getXYRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 147
    .local v7, "r":Lcom/cerience/reader/render/XYRect;
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v6, v7}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v11

    .line 148
    .local v11, "screenRect":Landroid/graphics/Rect;
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->fillColor:I

    if-eqz v0, :cond_1

    .line 149
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->fillColor:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 151
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    if-nez v0, :cond_3

    .line 152
    invoke-virtual {p1, v11, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 155
    :cond_1
    :goto_0
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 156
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->borderColor:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 157
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    if-nez v0, :cond_4

    .line 158
    invoke-virtual {p1, v11, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 169
    .end local v5    # "p":Landroid/graphics/Paint;
    .end local v6    # "pageNum":I
    .end local v7    # "r":Lcom/cerience/reader/render/XYRect;
    .end local v8    # "rs":Lcom/cerience/reader/app/RenderState;
    .end local v11    # "screenRect":Landroid/graphics/Rect;
    .end local v12    # "strokeWidth":F
    :cond_2
    :goto_1
    return-void

    .line 153
    .restart local v5    # "p":Landroid/graphics/Paint;
    .restart local v6    # "pageNum":I
    .restart local v7    # "r":Lcom/cerience/reader/render/XYRect;
    .restart local v8    # "rs":Lcom/cerience/reader/app/RenderState;
    .restart local v11    # "screenRect":Landroid/graphics/Rect;
    .restart local v12    # "strokeWidth":F
    :cond_3
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v11}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1, v0, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 159
    :cond_4
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v11}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1, v0, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_1

    .line 160
    .end local v7    # "r":Lcom/cerience/reader/render/XYRect;
    .end local v11    # "screenRect":Landroid/graphics/Rect;
    :cond_5
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_6

    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 161
    :cond_6
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 162
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->borderColor:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v6, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v9

    .line 164
    .local v9, "screenPt1":Landroid/graphics/Point;
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v6, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v10

    .line 165
    .local v10, "screenPt2":Landroid/graphics/Point;
    iget v0, v9, Landroid/graphics/Point;->x:I

    int-to-float v1, v0

    iget v0, v9, Landroid/graphics/Point;->y:I

    int-to-float v2, v0

    iget v0, v10, Landroid/graphics/Point;->x:I

    int-to-float v3, v0

    iget v0, v10, Landroid/graphics/Point;->y:I

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1
.end method

.method protected enforceMinSize()V
    .locals 6

    .prologue
    const v5, 0x40855555

    .line 173
    iget v3, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    iget v3, p0, Lcom/cerience/reader/app/RectSelector;->borderWidth:F

    mul-float/2addr v3, v5

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float/2addr v3, v4

    float-to-int v1, v3

    .line 174
    .local v1, "minLength":I
    :goto_0
    iget v3, p0, Lcom/cerience/reader/app/RectSelector;->borderWidth:F

    mul-float/2addr v3, v5

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 175
    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    sub-int v2, v3, v4

    .line 176
    .local v2, "width":I
    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    iget-object v4, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    sub-int v0, v3, v4

    .line 177
    .local v0, "height":I
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v1, :cond_0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v3, v1, :cond_0

    .line 178
    if-gez v2, :cond_2

    neg-int v2, v1

    .line 179
    :goto_1
    if-gez v0, :cond_3

    neg-int v0, v1

    .line 180
    :goto_2
    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget-object v4, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/2addr v4, v2

    iput v4, v3, Landroid/graphics/Point;->x:I

    .line 181
    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget-object v4, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v2

    iput v4, v3, Landroid/graphics/Point;->y:I

    .line 183
    :cond_0
    return-void

    .line 173
    .end local v0    # "height":I
    .end local v1    # "minLength":I
    .end local v2    # "width":I
    :cond_1
    const/16 v1, 0x14

    goto :goto_0

    .restart local v0    # "height":I
    .restart local v1    # "minLength":I
    .restart local v2    # "width":I
    :cond_2
    move v2, v1

    .line 178
    goto :goto_1

    :cond_3
    move v0, v1

    .line 179
    goto :goto_2
.end method

.method getRect()Lcom/cerience/reader/render/XYRect;
    .locals 4

    .prologue
    .line 59
    invoke-virtual {p0}, Lcom/cerience/reader/app/RectSelector;->getXYRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 60
    .local v1, "r":Lcom/cerience/reader/render/XYRect;
    iget v2, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 61
    :cond_0
    iget v2, p0, Lcom/cerience/reader/app/RectSelector;->borderWidth:F

    const v3, 0x40855555

    mul-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    float-to-int v0, v2

    .line 62
    .local v0, "halfStrokeWidth":I
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    if-ltz v2, :cond_2

    .line 63
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v0

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 64
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v3, v0, 0x2

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 69
    :goto_0
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-ltz v2, :cond_3

    .line 70
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v0

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 71
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v3, v0, 0x2

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 77
    .end local v0    # "halfStrokeWidth":I
    :cond_1
    :goto_1
    return-object v1

    .line 66
    .restart local v0    # "halfStrokeWidth":I
    :cond_2
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 67
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    mul-int/lit8 v3, v0, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_0

    .line 73
    :cond_3
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 74
    iget v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    mul-int/lit8 v3, v0, 0x2

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_1
.end method

.method protected getXYRect()Lcom/cerience/reader/render/XYRect;
    .locals 6

    .prologue
    .line 186
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget-object v1, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget-object v5, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    sub-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 90
    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public objectType()I
    .locals 1

    .prologue
    .line 55
    iget v0, p0, Lcom/cerience/reader/app/RectSelector;->type:I

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v5, 0x3

    const/4 v1, 0x1

    const/4 v4, 0x4

    .line 95
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_3

    .line 96
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    if-nez v2, :cond_2

    .line 97
    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/cerience/reader/app/RectSelector;->prevPoint:Landroid/graphics/PointF;

    .line 98
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v0

    .line 99
    .local v0, "pagePt":Landroid/graphics/Point;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RectSelector;->withinPage(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 100
    iput-object v0, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    .line 101
    :cond_0
    iput v5, p0, Lcom/cerience/reader/app/RectSelector;->state:I

    .line 129
    .end local v0    # "pagePt":Landroid/graphics/Point;
    :cond_1
    :goto_0
    iget v2, p0, Lcom/cerience/reader/app/RectSelector;->state:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_9

    :goto_1
    return v1

    .line 103
    :cond_2
    iput v4, p0, Lcom/cerience/reader/app/RectSelector;->state:I

    goto :goto_0

    .line 105
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_6

    .line 106
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->prevPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->prevPoint:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/cerience/reader/app/RectSelector;->isNewPoint(FFFF)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 107
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->prevPoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 108
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v0

    .line 109
    .restart local v0    # "pagePt":Landroid/graphics/Point;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RectSelector;->withinPage(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 110
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    if-nez v2, :cond_4

    .line 111
    iput-object v0, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    .line 112
    :cond_4
    iput-object v0, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    .line 114
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_0

    .line 116
    .end local v0    # "pagePt":Landroid/graphics/Point;
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v1, :cond_8

    .line 117
    iget v2, p0, Lcom/cerience/reader/app/RectSelector;->state:I

    if-eq v2, v4, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->startPoint:Landroid/graphics/Point;

    if-eqz v2, :cond_1

    .line 118
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/RectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v0

    .line 119
    .restart local v0    # "pagePt":Landroid/graphics/Point;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/RectSelector;->withinPage(Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 120
    iput-object v0, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    .line 121
    :cond_7
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->endPoint:Landroid/graphics/Point;

    if-eqz v2, :cond_1

    .line 122
    invoke-virtual {p0}, Lcom/cerience/reader/app/RectSelector;->enforceMinSize()V

    .line 123
    iget-object v2, p0, Lcom/cerience/reader/app/RectSelector;->listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    invoke-interface {v2, p0}, Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;->onSelected(Lcom/cerience/reader/app/ObjectSelector;)V

    goto/16 :goto_0

    .line 126
    .end local v0    # "pagePt":Landroid/graphics/Point;
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v5, :cond_1

    .line 127
    iput v4, p0, Lcom/cerience/reader/app/RectSelector;->state:I

    goto/16 :goto_0

    .line 129
    :cond_9
    const/4 v1, 0x0

    goto/16 :goto_1
.end method

.method setColor(I)V
    .locals 0
    .param p1, "color"    # I

    .prologue
    .line 81
    iput p1, p0, Lcom/cerience/reader/app/RectSelector;->borderColor:I

    .line 82
    return-void
.end method

.method setFillColor(I)V
    .locals 0
    .param p1, "color"    # I

    .prologue
    .line 85
    iput p1, p0, Lcom/cerience/reader/app/RectSelector;->fillColor:I

    .line 86
    return-void
.end method

.method public type()I
    .locals 1

    .prologue
    .line 51
    const/4 v0, 0x2

    return v0
.end method

.method protected withinPage(Landroid/graphics/Point;)Z
    .locals 2
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    .line 133
    iget v0, p1, Landroid/graphics/Point;->x:I

    if-ltz v0, :cond_0

    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/cerience/reader/app/RectSelector;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    if-gt v0, v1, :cond_0

    iget v0, p1, Landroid/graphics/Point;->y:I

    if-ltz v0, :cond_0

    iget v0, p1, Landroid/graphics/Point;->y:I

    iget-object v1, p0, Lcom/cerience/reader/app/RectSelector;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
