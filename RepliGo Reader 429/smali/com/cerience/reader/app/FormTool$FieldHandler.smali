.class Lcom/cerience/reader/app/FormTool$FieldHandler;
.super Ljava/lang/Object;
.source "FormTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FormTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FieldHandler"
.end annotation


# static fields
.field private static final OUTLINE_COLOR:I = -0x6700

.field private static final OUTLINE_DEV_PAD:I = 0xa


# instance fields
.field protected activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

.field protected devRect:Lcom/cerience/reader/render/XYRect;

.field protected field:Lcom/cerience/reader/cpdf/PdfField;

.field protected fieldWidgets:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation
.end field

.field protected hasFocus:Z

.field protected moved:Z

.field protected rv:Lcom/cerience/reader/app/RenderView;

.field protected zooming:Z


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 1
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 399
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 400
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->rv:Lcom/cerience/reader/app/RenderView;

    .line 401
    invoke-virtual {p0, p2}, Lcom/cerience/reader/app/FormTool$FieldHandler;->setActiveWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 402
    invoke-virtual {p0}, Lcom/cerience/reader/app/FormTool$FieldHandler;->addWidgets()V

    .line 403
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isReadOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    .line 404
    return-void

    .line 403
    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected static contains(Lcom/cerience/reader/render/XYRect;II)Z
    .locals 2
    .param p0, "devR"    # Lcom/cerience/reader/render/XYRect;
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 429
    iget v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/lit8 v0, v0, -0xa

    if-le p1, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0xa

    if-ge p1, v0, :cond_0

    .line 430
    iget v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/lit8 v0, v0, -0xa

    if-le p2, v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0xa

    if-ge p2, v0, :cond_0

    .line 431
    const/4 v0, 0x1

    .line 433
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static createInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/FormTool$FieldHandler;
    .locals 4
    .param p0, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p1, "tool"    # Lcom/cerience/reader/app/FormTool;
    .param p2, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .param p3, "editor"    # Lcom/cerience/reader/app/TextEditor;

    .prologue
    .line 388
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    .line 389
    .local v0, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_0

    .line 390
    new-instance v1, Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p1, p0, p2}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;-><init>(Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 396
    .local v1, "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    :goto_0
    return-object v1

    .line 391
    .end local v1    # "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    :cond_0
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 392
    new-instance v1, Lcom/cerience/reader/app/FormTool$ButtonHandler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p1, p0, p2}, Lcom/cerience/reader/app/FormTool$ButtonHandler;-><init>(Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .restart local v1    # "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    goto :goto_0

    .line 393
    .end local v1    # "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    :cond_1
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    .line 394
    new-instance v1, Lcom/cerience/reader/app/FormTool$TextHandler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p1, p0, p2, p3}, Lcom/cerience/reader/app/FormTool$TextHandler;-><init>(Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)V

    .restart local v1    # "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    goto :goto_0

    .line 395
    .end local v1    # "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    :cond_2
    new-instance v1, Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-direct {v1, p0, p2}, Lcom/cerience/reader/app/FormTool$FieldHandler;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .restart local v1    # "handler":Lcom/cerience/reader/app/FormTool$FieldHandler;
    goto :goto_0
.end method


# virtual methods
.method protected addWidgets()V
    .locals 4

    .prologue
    .line 450
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->fieldWidgets:Ljava/util/Vector;

    .line 451
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->kids()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 456
    return-void

    .line 451
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;

    .line 452
    .local v0, "kid":Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->isWidget()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 453
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->fieldWidgets:Ljava/util/Vector;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField$FieldOrWidget;->getWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method protected cancel()V
    .locals 0

    .prologue
    .line 406
    return-void
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/high16 v8, 0x41200000    # 10.0f

    .line 463
    iget-object v6, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v6, :cond_0

    .line 465
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget-object v6, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v6}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 466
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/lit8 v6, v6, -0xa

    iput v6, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 467
    iget v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/lit8 v6, v6, -0xa

    iput v6, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 468
    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v6, v6, 0x14

    iput v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 469
    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v6, v6, 0x14

    iput v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 470
    iget-object v6, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v7, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getPageNum()I

    move-result v7

    invoke-virtual {v6, v7, v0}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v4

    .line 471
    .local v4, "screenRect":Landroid/graphics/Rect;
    iget-object v6, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v6, v6, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v6, v6

    iget-object v7, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v7}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v7

    iget-object v7, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v7, v7, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v7, v7

    div-float v3, v6, v7

    .line 473
    .local v3, "scale":F
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 474
    .local v1, "p":Landroid/graphics/Paint;
    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 475
    const/4 v6, 0x1

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 476
    const/16 v6, -0x6700

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 477
    mul-float v5, v8, v3

    .line 478
    .local v5, "strokeWidth":F
    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 479
    mul-float v2, v8, v3

    .line 480
    .local v2, "radius":F
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1, v6, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 482
    .end local v0    # "devR":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "p":Landroid/graphics/Paint;
    .end local v2    # "radius":F
    .end local v3    # "scale":F
    .end local v4    # "screenRect":Landroid/graphics/Rect;
    .end local v5    # "strokeWidth":F
    :cond_0
    return-void
.end method

.method protected getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 1

    .prologue
    .line 446
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    return-object v0
.end method

.method protected getFieldWidgets()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation

    .prologue
    .line 459
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->fieldWidgets:Ljava/util/Vector;

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 426
    return-void
.end method

.method protected onTouchCancel()Z
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 420
    iget-boolean v3, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->moved:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->zooming:Z

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    or-int/2addr v0, v3

    iput-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    .line 421
    iput-boolean v1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->zooming:Z

    .line 422
    iput-boolean v1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->moved:Z

    .line 423
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    if-eqz v0, :cond_1

    :goto_1
    return v2

    :cond_0
    move v0, v2

    .line 420
    goto :goto_0

    :cond_1
    move v2, v1

    .line 423
    goto :goto_1
.end method

.method protected onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 413
    iget-boolean v3, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->moved:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->zooming:Z

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    or-int/2addr v0, v3

    iput-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    .line 414
    iput-boolean v1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->zooming:Z

    .line 415
    iput-boolean v1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->moved:Z

    .line 416
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfField;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    if-eqz v0, :cond_1

    :goto_1
    return v2

    :cond_0
    move v0, v2

    .line 413
    goto :goto_0

    :cond_1
    move v2, v1

    .line 416
    goto :goto_1
.end method

.method protected setActiveWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 1
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 437
    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    .line 438
    iget-boolean v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    if-eqz v0, :cond_0

    .line 439
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 440
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    .line 441
    invoke-virtual {p1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 443
    :cond_0
    return-void

    .line 437
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected setHasFocus(Z)V
    .locals 0
    .param p1, "hasFocus"    # Z

    .prologue
    .line 409
    iput-boolean p1, p0, Lcom/cerience/reader/app/FormTool$FieldHandler;->hasFocus:Z

    .line 410
    return-void
.end method
