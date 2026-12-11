.class public Lcom/cerience/reader/app/FreehandTool;
.super Lcom/cerience/reader/app/ObjectSelector;
.source "FreehandTool.java"


# static fields
.field private static final MIN_FREEHAND_SIZE:I = 0x9


# instance fields
.field private contents:Ljava/lang/String;

.field private drawingPaths:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYPoint;",
            ">;>;"
        }
    .end annotation
.end field

.field private drawingPoints:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYPoint;",
            ">;"
        }
    .end annotation
.end field

.field private p:Landroid/graphics/Paint;

.field private path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 2
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 35
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;)V

    .line 28
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    .line 31
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->path:Landroid/graphics/Path;

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    .line 36
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 37
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 39
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 40
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 41
    invoke-virtual {p0}, Lcom/cerience/reader/app/FreehandTool;->refresh()V

    .line 42
    return-void
.end method


# virtual methods
.method public cancel(Z)V
    .locals 1
    .param p1, "repaint"    # Z

    .prologue
    .line 64
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    .line 65
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    .line 66
    invoke-super {p0, p1}, Lcom/cerience/reader/app/ObjectSelector;->cancel(Z)V

    .line 67
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 131
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    if-eqz v2, :cond_1

    .line 132
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "iterPaths":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 137
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    if-eqz v2, :cond_1

    .line 138
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    invoke-virtual {p0, p1, v2}, Lcom/cerience/reader/app/FreehandTool;->drawPoints(Landroid/graphics/Canvas;Ljava/util/Vector;)V

    .line 141
    .end local v0    # "iterPaths":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_1
    return-void

    .line 133
    .restart local v0    # "iterPaths":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;>;"
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Vector;

    .line 134
    .local v1, "points":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/app/FreehandTool;->drawPoints(Landroid/graphics/Canvas;Ljava/util/Vector;)V

    goto :goto_0
.end method

.method drawPoints(Landroid/graphics/Canvas;Ljava/util/Vector;)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYPoint;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 144
    .local p2, "points":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYPoint;>;"
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v6

    .line 145
    .local v6, "size":I
    const/4 v7, 0x0

    invoke-virtual {p2, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/XYPoint;

    .line 146
    .local v2, "pt":Lcom/cerience/reader/render/XYPoint;
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v7}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    .line 147
    .local v3, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget v8, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v9, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v9, v9

    iget v10, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v10, v10

    invoke-virtual {v7, v8, v9, v10}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v4

    .line 148
    .local v4, "screenPt1":Landroid/graphics/Point;
    const/4 v5, 0x0

    .line 149
    .local v5, "screenPt2":Landroid/graphics/Point;
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 150
    .local v0, "endPt":Landroid/graphics/Point;
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->path:Landroid/graphics/Path;

    iget v8, v4, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    iget v9, v4, Landroid/graphics/Point;->y:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 151
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_0
    if-lt v1, v6, :cond_1

    .line 164
    if-eqz v5, :cond_0

    .line 166
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->path:Landroid/graphics/Path;

    iget v8, v5, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    iget v9, v5, Landroid/graphics/Point;->y:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 168
    :cond_0
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->path:Landroid/graphics/Path;

    iget-object v8, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 169
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->path:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->rewind()V

    .line 170
    return-void

    .line 156
    :cond_1
    invoke-virtual {p2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    .end local v2    # "pt":Lcom/cerience/reader/render/XYPoint;
    check-cast v2, Lcom/cerience/reader/render/XYPoint;

    .line 157
    .restart local v2    # "pt":Lcom/cerience/reader/render/XYPoint;
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget v8, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget v9, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    int-to-float v9, v9

    iget v10, v2, Lcom/cerience/reader/render/XYPoint;->y:I

    int-to-float v10, v10

    invoke-virtual {v7, v8, v9, v10}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v5

    .line 159
    iget v7, v4, Landroid/graphics/Point;->x:I

    iget v8, v5, Landroid/graphics/Point;->x:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    iput v7, v0, Landroid/graphics/Point;->x:I

    .line 160
    iget v7, v4, Landroid/graphics/Point;->y:I

    iget v8, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    iput v7, v0, Landroid/graphics/Point;->y:I

    .line 161
    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->path:Landroid/graphics/Path;

    iget v8, v4, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    iget v9, v4, Landroid/graphics/Point;->y:I

    int-to-float v9, v9

    iget v10, v0, Landroid/graphics/Point;->x:I

    int-to-float v10, v10

    iget v11, v0, Landroid/graphics/Point;->y:I

    int-to-float v11, v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 162
    move-object v4, v5

    .line 151
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method getDrawingPaths()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYPoint;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 54
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    return-object v0
.end method

.method getDrawingPoints()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYPoint;",
            ">;"
        }
    .end annotation

    .prologue
    .line 50
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    return-object v0
.end method

.method getDrawingPointsBBox()Lcom/cerience/reader/render/XYRect;
    .locals 9

    .prologue
    .line 173
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    .line 174
    const v3, 0x7fffffff

    .line 175
    .local v3, "xMin":I
    const v5, 0x7fffffff

    .line 176
    .local v5, "yMin":I
    const/high16 v2, -0x80000000

    .line 177
    .local v2, "xMax":I
    const/high16 v4, -0x80000000

    .line 178
    .local v4, "yMax":I
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_1

    .line 185
    new-instance v6, Lcom/cerience/reader/render/XYRect;

    sub-int v7, v2, v3

    sub-int v8, v4, v5

    invoke-direct {v6, v3, v5, v7, v8}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 187
    .end local v0    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    .end local v2    # "xMax":I
    .end local v3    # "xMin":I
    .end local v4    # "yMax":I
    .end local v5    # "yMin":I
    :goto_1
    return-object v6

    .line 179
    .restart local v0    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    .restart local v2    # "xMax":I
    .restart local v3    # "xMin":I
    .restart local v4    # "yMax":I
    .restart local v5    # "yMin":I
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/XYPoint;

    .line 180
    .local v1, "point":Lcom/cerience/reader/render/XYPoint;
    iget v6, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    if-le v3, v6, :cond_2

    iget v3, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 181
    :cond_2
    iget v6, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    if-le v5, v6, :cond_3

    iget v5, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 182
    :cond_3
    iget v6, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    if-ge v2, v6, :cond_4

    iget v2, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 183
    :cond_4
    iget v6, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    if-ge v4, v6, :cond_0

    iget v4, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_0

    .line 187
    .end local v0    # "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/render/XYPoint;>;"
    .end local v1    # "point":Lcom/cerience/reader/render/XYPoint;
    .end local v2    # "xMax":I
    .end local v3    # "xMin":I
    .end local v4    # "yMax":I
    .end local v5    # "yMin":I
    :cond_5
    const/4 v6, 0x0

    goto :goto_1
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 71
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->contents:Ljava/lang/String;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 59
    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/16 v8, 0x9

    const/4 v10, 0x1

    .line 81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v6

    if-nez v6, :cond_0

    .line 82
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    iput-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    .line 83
    iput v10, p0, Lcom/cerience/reader/app/FreehandTool;->state:I

    .line 85
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    if-eqz v6, :cond_3

    .line 86
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v7}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v7

    iget v7, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v6, v7, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    .line 87
    .local v1, "pagePt":Landroid/graphics/Point;
    new-instance v2, Lcom/cerience/reader/render/XYPoint;

    iget v6, v1, Landroid/graphics/Point;->x:I

    iget v7, v1, Landroid/graphics/Point;->y:I

    invoke-direct {v2, v6, v7}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    .line 88
    .local v2, "pt":Lcom/cerience/reader/render/XYPoint;
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    invoke-virtual {v6, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 89
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v6

    if-ne v6, v10, :cond_2

    .line 90
    iput v10, p0, Lcom/cerience/reader/app/FreehandTool;->state:I

    .line 91
    invoke-virtual {p0}, Lcom/cerience/reader/app/FreehandTool;->getDrawingPointsBBox()Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    .line 92
    .local v3, "rect":Lcom/cerience/reader/render/XYRect;
    if-eqz v3, :cond_2

    .line 94
    iget v6, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-ge v6, v8, :cond_1

    iget v6, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-ge v6, v8, :cond_1

    .line 95
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->clear()V

    .line 97
    iget v6, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, v3, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v7, v7, 0x2

    add-int v4, v6, v7

    .line 98
    .local v4, "xCenter":I
    iget v6, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget v7, v3, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v7, v7, 0x2

    add-int v5, v6, v7

    .line 99
    .local v5, "yCenter":I
    const/4 v0, 0x3

    .line 100
    .local v0, "halfPad":I
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v5, v0

    invoke-direct {v7, v4, v8}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 101
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v4, v0

    add-int v9, v5, v0

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 102
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v4, v0

    invoke-direct {v7, v8, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 103
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v4, v0

    sub-int v9, v5, v0

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 104
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    sub-int v8, v5, v0

    invoke-direct {v7, v4, v8}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 105
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    sub-int v8, v4, v0

    sub-int v9, v5, v0

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 106
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    sub-int v8, v4, v0

    invoke-direct {v7, v8, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 107
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    sub-int v8, v4, v0

    add-int v9, v5, v0

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 108
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v5, v0

    invoke-direct {v7, v4, v8}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 109
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v4, v0

    add-int v9, v5, v0

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 110
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v4, v0

    invoke-direct {v7, v8, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 111
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int v8, v4, v0

    sub-int v9, v5, v0

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 112
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    sub-int v8, v5, v0

    invoke-direct {v7, v4, v8}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 114
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int/lit8 v8, v4, -0x1

    add-int/lit8 v9, v5, -0x1

    invoke-direct {v7, v8, v9}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 115
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    add-int/lit8 v8, v4, -0x1

    invoke-direct {v7, v8, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 116
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    new-instance v7, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v7, v4, v5}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 119
    .end local v0    # "halfPad":I
    .end local v4    # "xCenter":I
    .end local v5    # "yCenter":I
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPaths:Ljava/util/Vector;

    iget-object v7, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    invoke-virtual {v6, v7}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 120
    const/4 v6, 0x0

    iput-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->drawingPoints:Ljava/util/Vector;

    .line 121
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    .line 124
    .end local v3    # "rect":Lcom/cerience/reader/render/XYRect;
    :cond_2
    iget-object v6, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 126
    .end local v1    # "pagePt":Landroid/graphics/Point;
    .end local v2    # "pt":Lcom/cerience/reader/render/XYPoint;
    :cond_3
    return v10
.end method

.method public refresh()V
    .locals 4

    .prologue
    .line 192
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/app/Prefs;->getFreehandColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 193
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    .line 194
    .local v0, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/cerience/reader/app/Prefs;->getFreehandWidth(Landroid/content/Context;)F

    move-result v2

    const v3, 0x40855555

    mul-float/2addr v2, v3

    iget-object v3, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v3, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget-object v3, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v3, v3, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v3, v3

    div-float v1, v2, v3

    .line 195
    .local v1, "strokeWidth":F
    iget-object v2, p0, Lcom/cerience/reader/app/FreehandTool;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 196
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 76
    iput-object p1, p0, Lcom/cerience/reader/app/FreehandTool;->contents:Ljava/lang/String;

    .line 77
    return-void
.end method

.method public type()I
    .locals 1

    .prologue
    .line 46
    const/4 v0, 0x3

    return v0
.end method
