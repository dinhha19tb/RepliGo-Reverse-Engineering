.class public Lcom/cerience/reader/app/ObjectSelector;
.super Ljava/lang/Object;
.source "ObjectSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;
    }
.end annotation


# static fields
.field public static final CANCELLED:I = 0x4

.field protected static final DEFAULT_MOVE_THRESHOLD:I = 0x5

.field public static final FOCUS:I = 0x2

.field public static final INITIALIZED:I = 0x0

.field public static final SELECTED:I = 0x1

.field public static final TYPE_ANNOT:I = 0x4

.field public static final TYPE_FORM:I = 0x5

.field public static final TYPE_FREEHAND:I = 0x3

.field public static final TYPE_OBJECT:I = 0x0

.field public static final TYPE_POINT:I = 0x1

.field public static final TYPE_RECT:I = 0x2


# instance fields
.field protected listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

.field protected moveThreshold:I

.field protected rv:Lcom/cerience/reader/app/RenderView;

.field protected state:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 1
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/cerience/reader/app/ObjectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    .line 41
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/ObjectSelector;->listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    .line 42
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/ObjectSelector;->state:I

    .line 43
    const/4 v0, 0x5

    iput v0, p0, Lcom/cerience/reader/app/ObjectSelector;->moveThreshold:I

    .line 44
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;)V
    .locals 1
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "listener"    # Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    .prologue
    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/cerience/reader/app/ObjectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    .line 48
    iput-object p2, p0, Lcom/cerience/reader/app/ObjectSelector;->listener:Lcom/cerience/reader/app/ObjectSelector$OnSelectedListener;

    .line 49
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/app/ObjectSelector;->state:I

    .line 50
    const/4 v0, 0x5

    iput v0, p0, Lcom/cerience/reader/app/ObjectSelector;->moveThreshold:I

    .line 51
    return-void
.end method


# virtual methods
.method public allowLongPressEvents()Z
    .locals 1

    .prologue
    .line 74
    const/4 v0, 0x1

    return v0
.end method

.method protected calcMaxPoint()Landroid/graphics/Point;
    .locals 6

    .prologue
    .line 115
    iget-object v3, p0, Lcom/cerience/reader/app/ObjectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v3

    iget-object v1, v3, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 116
    .local v1, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    iget-object v3, p0, Lcom/cerience/reader/app/ObjectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    .line 117
    .local v2, "rs":Lcom/cerience/reader/app/RenderState;
    iget v3, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    iget-object v4, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v4, v4, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    iget-object v5, v2, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v5, v5, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    invoke-virtual {v1, v3, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->getPageDimensions(III)Lcom/cerience/reader/render/XYDimension;

    move-result-object v0

    .line 118
    .local v0, "dims":Lcom/cerience/reader/render/XYDimension;
    new-instance v3, Landroid/graphics/Point;

    iget v4, v0, Lcom/cerience/reader/render/XYDimension;->width:I

    add-int/lit8 v4, v4, -0x1

    iget v5, v0, Lcom/cerience/reader/render/XYDimension;->height:I

    add-int/lit8 v5, v5, -0x1

    invoke-direct {v3, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    return-object v3
.end method

.method public cancel(Z)V
    .locals 1
    .param p1, "repaint"    # Z

    .prologue
    .line 82
    const/4 v0, 0x4

    iput v0, p0, Lcom/cerience/reader/app/ObjectSelector;->state:I

    .line 83
    if-eqz p1, :cond_0

    .line 84
    iget-object v0, p0, Lcom/cerience/reader/app/ObjectSelector;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->postInvalidate()V

    .line 86
    :cond_0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 106
    return-void
.end method

.method public drawHandles(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 108
    return-void
.end method

.method public getSoftKeyboardSize()I
    .locals 1

    .prologue
    .line 97
    const/4 v0, 0x0

    return v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .prologue
    .line 91
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasFocus()Z
    .locals 1

    .prologue
    .line 70
    iget v0, p0, Lcom/cerience/reader/app/ObjectSelector;->state:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCancelled()Z
    .locals 1

    .prologue
    .line 78
    iget v0, p0, Lcom/cerience/reader/app/ObjectSelector;->state:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isEditing()Z
    .locals 1

    .prologue
    .line 66
    const/4 v0, 0x0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 58
    const/4 v0, 0x1

    return v0
.end method

.method protected isNewPoint(FFFF)Z
    .locals 2
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .prologue
    .line 111
    sub-float v0, p3, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/cerience/reader/app/ObjectSelector;->moveThreshold:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    sub-float v0, p4, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/cerience/reader/app/ObjectSelector;->moveThreshold:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected isPinchZoomEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x1

    .line 122
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    if-le v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSelected()Z
    .locals 1

    .prologue
    .line 62
    iget v0, p0, Lcom/cerience/reader/app/ObjectSelector;->state:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 100
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 103
    const/4 v0, 0x0

    return v0
.end method

.method public refresh()V
    .locals 0

    .prologue
    .line 88
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 94
    return-void
.end method

.method public type()I
    .locals 1

    .prologue
    .line 54
    const/4 v0, 0x0

    return v0
.end method
