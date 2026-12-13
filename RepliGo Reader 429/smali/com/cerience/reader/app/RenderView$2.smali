.class Lcom/cerience/reader/app/RenderView$2;
.super Landroid/os/Handler;
.source "RenderView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/RenderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/RenderView;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    .line 252
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 12
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v11, 0x5

    const/4 v6, 0x1

    const/4 v3, 0x0

    .line 254
    # Try the original-table viewer before normal long-press text selection.
    # RenderView disables GestureDetector's built-in long-press; this Handler
    # is the actual delayed long-press path used by the app.
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    invoke-static {v0, v1}, Lcom/cerience/reader/app/TableReflowViewer;->show(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :table_viewer_shown

    .line 255
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->supportsLongPressSelections:Z

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v6}, Lcom/cerience/reader/app/RenderView;->access$1(Lcom/cerience/reader/app/RenderView;Z)V

    .line 258
    const/4 v1, 0x0

    .line 259
    .local v1, "pagePt":Landroid/graphics/Point;
    iget-object v9, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v9, Landroid/view/MotionEvent;

    .line 260
    .local v9, "e":Landroid/view/MotionEvent;
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v9}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    int-to-float v4, v4

    invoke-virtual {v9}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v0, v2, v4, v5}, Lcom/cerience/reader/app/RenderView;->getPagePoint(IFF)Landroid/graphics/Point;

    move-result-object v1

    .line 271
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v9}, Lcom/cerience/reader/app/RenderView;->access$2(Lcom/cerience/reader/app/RenderView;Landroid/view/MotionEvent;)Lcom/cerience/reader/cpdf/PdfAnnot;

    move-result-object v8

    .line 272
    .local v8, "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    if-eqz v8, :cond_1

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfAnnot;->isMarkup()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfAnnot;->isTextMarkup()Z

    move-result v0

    if-nez v0, :cond_1

    .line 273
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 274
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    new-instance v2, Lcom/cerience/reader/app/AnnotSelector;

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-direct {v2, v4, v8, v3}, Lcom/cerience/reader/app/AnnotSelector;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)V

    iput-object v2, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 275
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0, v9}, Lcom/cerience/reader/app/ObjectSelector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 276
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->startActionMode()V

    .line 277
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v3}, Lcom/cerience/reader/app/RenderView;->access$1(Lcom/cerience/reader/app/RenderView;Z)V

    .line 278
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 300
    .end local v1    # "pagePt":Landroid/graphics/Point;
    .end local v8    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .end local v9    # "e":Landroid/view/MotionEvent;
    :cond_0
    :goto_0
    return-void

    :table_viewer_shown
    return-void

    .line 279
    .restart local v1    # "pagePt":Landroid/graphics/Point;
    .restart local v8    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    .restart local v9    # "e":Landroid/view/MotionEvent;
    :cond_1
    if-eqz v8, :cond_3

    invoke-virtual {v8}, Lcom/cerience/reader/cpdf/PdfAnnot;->isFormField()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 280
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ObjectSelector;->type()I

    move-result v0

    if-eq v0, v11, :cond_2

    .line 281
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0, v6}, Lcom/cerience/reader/app/ObjectSelector;->cancel(Z)V

    .line 282
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2, v8, v6}, Lcom/cerience/reader/app/FormTool;->getInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)Lcom/cerience/reader/app/ObjectSelector;

    move-result-object v2

    iput-object v2, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    .line 283
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, v0, Lcom/cerience/reader/app/RenderView;->selector:Lcom/cerience/reader/app/ObjectSelector;

    invoke-virtual {v0, v9}, Lcom/cerience/reader/app/ObjectSelector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 284
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v3}, Lcom/cerience/reader/app/RenderView;->access$1(Lcom/cerience/reader/app/RenderView;Z)V

    .line 285
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto :goto_0

    .line 286
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$3(Lcom/cerience/reader/app/RenderView;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v4, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v4}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v4

    iget v4, v4, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v0, v1, v2, v4}, Lcom/cerience/reader/pdf/CpdfRender;->isTextAtPoint(Landroid/graphics/Point;ZI)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 287
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 288
    iget-object v10, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v4, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    iget-object v2, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v2}, Lcom/cerience/reader/app/RenderView;->access$0(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget v7, v2, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object v2, v1

    move v5, v3

    invoke-virtual/range {v0 .. v7}, Lcom/cerience/reader/pdf/CpdfRender;->getObjRangeFromPoints(Landroid/graphics/Point;Landroid/graphics/Point;ZZZZI)Lcom/cerience/reader/blocker/ObjRange;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/cerience/reader/app/RenderView;->access$4(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/blocker/ObjRange;)V

    .line 289
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$5(Lcom/cerience/reader/app/RenderView;)Landroid/graphics/Point;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Landroid/graphics/Point;->set(II)V

    .line 290
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v11}, Lcom/cerience/reader/app/RenderView;->access$6(Lcom/cerience/reader/app/RenderView;I)V

    .line 291
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v3}, Lcom/cerience/reader/app/RenderView;->access$1(Lcom/cerience/reader/app/RenderView;Z)V

    .line 292
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0

    .line 293
    :cond_4
    if-nez v8, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0}, Lcom/cerience/reader/app/RenderView;->access$7(Lcom/cerience/reader/app/RenderView;)Lcom/cerience/reader/app/ActionBarHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/app/ActionBarHelper;->inActionMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 294
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 295
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->finishActionMode()Z

    .line 296
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-static {v0, v3}, Lcom/cerience/reader/app/RenderView;->access$1(Lcom/cerience/reader/app/RenderView;Z)V

    .line 297
    iget-object v0, p0, Lcom/cerience/reader/app/RenderView$2;->this$0:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    goto/16 :goto_0
.end method
