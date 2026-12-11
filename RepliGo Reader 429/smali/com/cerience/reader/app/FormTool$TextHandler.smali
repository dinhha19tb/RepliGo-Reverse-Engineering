.class Lcom/cerience/reader/app/FormTool$TextHandler;
.super Lcom/cerience/reader/app/FormTool$FieldHandler;
.source "FormTool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/FormTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextHandler"
.end annotation


# instance fields
.field editor:Lcom/cerience/reader/app/TextEditor;

.field hardKeyboardHidden:I

.field orientation:I

.field final synthetic this$0:Lcom/cerience/reader/app/FormTool;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)V
    .locals 2
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .param p4, "editor"    # Lcom/cerience/reader/app/TextEditor;

    .prologue
    .line 640
    iput-object p1, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->this$0:Lcom/cerience/reader/app/FormTool;

    .line 641
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/app/FormTool$FieldHandler;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 642
    iput-object p4, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    .line 643
    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 644
    .local v0, "config":Landroid/content/res/Configuration;
    iget v1, v0, Landroid/content/res/Configuration;->orientation:I

    iput v1, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->orientation:I

    .line 645
    return-void
.end method


# virtual methods
.method protected draw(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 649
    invoke-super {p0, p1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->draw(Landroid/graphics/Canvas;)V

    .line 650
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/TextEditor;->draw(Landroid/graphics/Canvas;)V

    .line 651
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    const/4 v2, -0x1

    .line 664
    iget v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->hardKeyboardHidden:I

    iget v1, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    if-eq v0, v1, :cond_0

    .line 665
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0, v2, v2}, Lcom/cerience/reader/app/TextEditor;->activate(II)V

    .line 667
    :cond_0
    iget v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->orientation:I

    iget v1, p1, Landroid/content/res/Configuration;->orientation:I

    if-eq v0, v1, :cond_1

    .line 669
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->rv:Lcom/cerience/reader/app/RenderView;

    new-instance v1, Lcom/cerience/reader/app/FormTool$TextHandler$1;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/FormTool$TextHandler$1;-><init>(Lcom/cerience/reader/app/FormTool$TextHandler;)V

    .line 677
    const-wide/16 v2, 0x1f4

    .line 669
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/app/RenderView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 679
    :cond_1
    iget v0, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    iput v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->hardKeyboardHidden:I

    .line 680
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->orientation:I

    .line 681
    return-void
.end method

.method protected onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 4
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 654
    invoke-super {p0, p1, p2}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 655
    .local v0, "handled":Z
    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->hasFocus:Z

    if-eqz v1, :cond_0

    .line 656
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->editor:Lcom/cerience/reader/app/TextEditor;

    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/app/TextEditor;->activate(II)V

    .line 657
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool$TextHandler;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 659
    :cond_0
    return v0
.end method
