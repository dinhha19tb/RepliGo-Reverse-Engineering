.class Lcom/cerience/reader/app/FormTool$ButtonHandler;
.super Lcom/cerience/reader/app/FormTool$FieldHandler;
.source "FormTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FormTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/FormTool;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 0
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 487
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->this$0:Lcom/cerience/reader/app/FormTool;

    .line 488
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/app/FormTool$FieldHandler;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 489
    return-void
.end method


# virtual methods
.method protected draw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 502
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 503
    invoke-super {p0, p1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->draw(Landroid/graphics/Canvas;)V

    .line 504
    :cond_0
    return-void
.end method

.method protected onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 493
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 494
    .local v0, "handled":Z
    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->hasFocus:Z

    if-eqz v1, :cond_0

    .line 495
    invoke-virtual {p0}, Lcom/cerience/reader/app/FormTool$ButtonHandler;->toggleButton()V

    .line 497
    :cond_0
    return v0
.end method

.method protected setFieldValue()V
    .locals 4

    .prologue
    const/4 v0, 0x1

    .line 507
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v1

    .line 509
    .local v1, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->fieldWidgets:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ne v2, v0, :cond_0

    .line 511
    .local v0, "allowToggleOff":Z
    :goto_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->isName()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 512
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v2

    const-string v3, "Off"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getName()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/ParseObject$ParseName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 514
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    const-string v3, "Off"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->setNameValue(Ljava/lang/String;)V

    .line 519
    :goto_1
    return-void

    .line 509
    .end local v0    # "allowToggleOff":Z
    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    .line 517
    .restart local v0    # "allowToggleOff":Z
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->field:Lcom/cerience/reader/cpdf/PdfField;

    iget-object v3, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->activeWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getAppearanceText()Lcom/cerience/reader/cpdf/ParseObject$ParseName;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfField;->setNameValue(Lcom/cerience/reader/cpdf/ParseObject$ParseName;)V

    goto :goto_1
.end method

.method protected toggleButton()V
    .locals 3

    .prologue
    .line 525
    invoke-virtual {p0}, Lcom/cerience/reader/app/FormTool$ButtonHandler;->setFieldValue()V

    .line 526
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->fieldWidgets:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 530
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$ButtonHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 531
    return-void

    .line 526
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 527
    .local v0, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createRenderObjs()V

    .line 528
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->setDirty(Z)V

    goto :goto_0
.end method
