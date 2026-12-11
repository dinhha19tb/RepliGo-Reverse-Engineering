.class public Lcom/cerience/reader/app/AnnotSelector;
.super Lcom/cerience/reader/app/ObjectSelector;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/AnnotSelector$ActionHandle;,
        Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;,
        Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;,
        Lcom/cerience/reader/app/AnnotSelector$LineDecorator;,
        Lcom/cerience/reader/app/AnnotSelector$StaticDecorator;,
        Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;,
        Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;,
        Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;
    }
.end annotation


# instance fields
.field private annot:Lcom/cerience/reader/cpdf/PdfAnnot;

.field private decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

.field private isNew:Z

.field private prevScreenPt:Landroid/graphics/PointF;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V
    .locals 2
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;
    .param p3, "isNew"    # Z

    .prologue
    .line 60
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;)V

    .line 61
    iput-object p2, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 62
    iput-boolean p3, p0, Lcom/cerience/reader/app/AnnotSelector;->isNew:Z

    .line 64
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 65
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    .line 81
    :goto_0
    return-void

    .line 66
    :cond_0
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_1

    .line 67
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$FreehandDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    goto :goto_0

    .line 68
    :cond_1
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_2

    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_3

    .line 69
    :cond_2
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    goto :goto_0

    .line 70
    :cond_3
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->isDrawing()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 72
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    goto :goto_0

    .line 73
    :cond_4
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_5

    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_6

    .line 74
    :cond_5
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$TextBoxDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    goto :goto_0

    .line 75
    :cond_6
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_7

    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_7

    .line 76
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_8

    .line 77
    :cond_7
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    goto :goto_0

    .line 79
    :cond_8
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$StaticDecorator;

    invoke-direct {v0, p0, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$StaticDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    goto :goto_0
.end method


# virtual methods
.method public allowLongPressEvents()Z
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->isEditing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public cancel(Z)V
    .locals 1
    .param p1, "repaint"    # Z

    .prologue
    .line 123
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->cancel()V

    .line 124
    invoke-super {p0, p1}, Lcom/cerience/reader/app/ObjectSelector;->cancel(Z)V

    .line 125
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 189
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 190
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->draw(Landroid/graphics/Canvas;)V

    .line 192
    :cond_0
    return-void
.end method

.method public drawHandles(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 196
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v0, :cond_0

    .line 197
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->drawHandles(Landroid/graphics/Canvas;)V

    .line 199
    :cond_0
    return-void
.end method

.method getAnnot()Lcom/cerience/reader/cpdf/PdfAnnot;
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    return-object v0
.end method

.method public getSoftKeyboardSize()I
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getSoftKeyboardSize()I

    move-result v0

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isTextMarkup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getSubject()Ljava/lang/String;

    move-result-object v0

    .line 131
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getContents()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public isEditing()Z
    .locals 1

    .prologue
    .line 104
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->isEditing()Z

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isNewAnnot()Z
    .locals 1

    .prologue
    .line 108
    iget-boolean v0, p0, Lcom/cerience/reader/app/AnnotSelector;->isNew:Z

    return v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 143
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 144
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v6, 0x5

    const/4 v2, 0x3

    const/4 v3, 0x1

    .line 148
    const/4 v0, 0x0

    .line 149
    .local v0, "handled":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_3

    .line 150
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/AnnotSelector;->isPinchZoomEvent(Landroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 151
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onPinchZoom()V

    .line 184
    :cond_0
    :goto_0
    return v0

    .line 153
    :cond_1
    new-instance v4, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v4, p0, Lcom/cerience/reader/app/AnnotSelector;->prevScreenPt:Landroid/graphics/PointF;

    .line 154
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v4, v5, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    .line 155
    .local v1, "pagePt":Landroid/graphics/Point;
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v4, v1, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onTouchDown(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 156
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->isActived()Z

    move-result v4

    if-eqz v4, :cond_2

    :goto_1
    iput v2, p0, Lcom/cerience/reader/app/AnnotSelector;->state:I

    goto :goto_0

    :cond_2
    move v2, v3

    goto :goto_1

    .line 159
    .end local v1    # "pagePt":Landroid/graphics/Point;
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_5

    .line 160
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/AnnotSelector;->isPinchZoomEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 161
    iput v3, p0, Lcom/cerience/reader/app/AnnotSelector;->state:I

    .line 162
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onPinchZoom()V

    goto :goto_0

    .line 163
    :cond_4
    iget v2, p0, Lcom/cerience/reader/app/AnnotSelector;->state:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_0

    .line 164
    const/4 v0, 0x1

    .line 165
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->prevScreenPt:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector;->prevScreenPt:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/cerience/reader/app/AnnotSelector;->isNewPoint(FFFF)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 166
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->setMoveThreshold()V

    .line 167
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 168
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    .line 169
    .restart local v1    # "pagePt":Landroid/graphics/Point;
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v2, v1, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onTouchMove(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 170
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 174
    .end local v1    # "pagePt":Landroid/graphics/Point;
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v3, :cond_6

    .line 175
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v2, v3, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    .line 176
    .restart local v1    # "pagePt":Landroid/graphics/Point;
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v2, v1, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 177
    iput v6, p0, Lcom/cerience/reader/app/AnnotSelector;->moveThreshold:I

    goto/16 :goto_0

    .line 179
    .end local v1    # "pagePt":Landroid/graphics/Point;
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-ne v3, v2, :cond_0

    .line 181
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->onTouchCancel()Z

    move-result v0

    .line 182
    iput v6, p0, Lcom/cerience/reader/app/AnnotSelector;->moveThreshold:I

    goto/16 :goto_0
.end method

.method public refresh()V
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->decorator:Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;

    invoke-virtual {v0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->refresh()V

    .line 119
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 136
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->isTextMarkup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->setSubject(Ljava/lang/String;)V

    .line 139
    :goto_0
    return-void

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/PdfAnnot;->setContents(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public type()I
    .locals 1

    .prologue
    .line 85
    const/4 v0, 0x4

    return v0
.end method
