.class public Lcom/cerience/reader/app/FormTool;
.super Lcom/cerience/reader/app/ObjectSelector;
.source "FormTool.java"

# interfaces
.implements Lcom/cerience/reader/app/TextEditor$TextEditorCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/FormTool$ButtonHandler;,
        Lcom/cerience/reader/app/FormTool$ChoiceHandler;,
        Lcom/cerience/reader/app/FormTool$FieldHandler;,
        Lcom/cerience/reader/app/FormTool$TextHandler;
    }
.end annotation


# static fields
.field private static instance:Lcom/cerience/reader/app/FormTool;


# instance fields
.field private activateOnDown:Z

.field private annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

.field private curPage:Lcom/cerience/reader/pdf/Page;

.field private editor:Lcom/cerience/reader/app/TextEditor;

.field private eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

.field private fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

.field private moveEvent:Z

.field private pageNum:I

.field protected prevScreenPt:Landroid/graphics/PointF;

.field private widgetList:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 3
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p2, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 64
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/ObjectSelector;-><init>(Lcom/cerience/reader/app/RenderView;)V

    .line 65
    invoke-virtual {p2}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/app/FormTool;->pageNum:I

    .line 66
    invoke-virtual {p1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    .line 67
    .local v0, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget v2, p0, Lcom/cerience/reader/app/FormTool;->pageNum:I

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/FormTool;->curPage:Lcom/cerience/reader/pdf/Page;

    .line 68
    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/FormTool;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    .line 69
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    .line 70
    invoke-direct {p0}, Lcom/cerience/reader/app/FormTool;->buildWidgetList()V

    .line 71
    new-instance v2, Lcom/cerience/reader/app/TextEditor;

    move-object v1, p2

    check-cast v1, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-direct {v2, p1, v1, p0}, Lcom/cerience/reader/app/TextEditor;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor$TextEditorCallback;)V

    iput-object v2, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    .line 72
    check-cast p2, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local p2    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-static {p1, p0, p2, v1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->createInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/FormTool$FieldHandler;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    .line 73
    return-void
.end method

.method private buildWidgetList()V
    .locals 5

    .prologue
    .line 193
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/app/FormTool;->widgetList:Ljava/util/Vector;

    .line 194
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    iget v3, p0, Lcom/cerience/reader/app/FormTool;->pageNum:I

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getAnnotObjs(IZ)Ljava/util/Vector;

    move-result-object v1

    .line 195
    .local v1, "annots":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/cpdf/PdfAnnot;>;"
    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 200
    return-void

    .line 195
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 196
    .local v0, "a":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getType()I

    move-result v3

    const/16 v4, 0x15

    if-ne v3, v4, :cond_0

    .line 197
    iget-object v3, p0, Lcom/cerience/reader/app/FormTool;->widgetList:Ljava/util/Vector;

    check-cast v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local v0    # "a":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method private findActiveWidget(Landroid/graphics/Point;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 5
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    .line 203
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->widgetList:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 208
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 203
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 204
    .local v0, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isSupported()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    iget v3, p1, Landroid/graphics/Point;->x:I

    iget v4, p1, Landroid/graphics/Point;->y:I

    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/FormTool$FieldHandler;->contains(Lcom/cerience/reader/render/XYRect;II)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0
.end method

.method static getInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;Z)Lcom/cerience/reader/app/ObjectSelector;
    .locals 1
    .param p0, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p1, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;
    .param p2, "activateOnDown"    # Z

    .prologue
    .line 56
    sget-object v0, Lcom/cerience/reader/app/FormTool;->instance:Lcom/cerience/reader/app/FormTool;

    if-nez v0, :cond_0

    .line 57
    new-instance v0, Lcom/cerience/reader/app/FormTool;

    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/app/FormTool;-><init>(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    sput-object v0, Lcom/cerience/reader/app/FormTool;->instance:Lcom/cerience/reader/app/FormTool;

    .line 58
    sget-object v0, Lcom/cerience/reader/app/FormTool;->instance:Lcom/cerience/reader/app/FormTool;

    iput-boolean p2, v0, Lcom/cerience/reader/app/FormTool;->activateOnDown:Z

    .line 60
    .end local p1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :goto_0
    sget-object v0, Lcom/cerience/reader/app/FormTool;->instance:Lcom/cerience/reader/app/FormTool;

    return-object v0

    .line 59
    .restart local p1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    :cond_0
    sget-object v0, Lcom/cerience/reader/app/FormTool;->instance:Lcom/cerience/reader/app/FormTool;

    check-cast p1, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .end local p1    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/FormTool;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    goto :goto_0
.end method

.method private navigateTab(Z)Z
    .locals 7
    .param p1, "forward"    # Z

    .prologue
    const v5, 0x7fffffff

    .line 351
    const/4 v0, 0x0

    .line 352
    .local v0, "handled":Z
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v4}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v3

    .line 353
    .local v3, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    const/4 v2, 0x0

    .line 354
    .local v2, "tabWidget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    if-eqz p1, :cond_1

    .line 355
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/FormTool;->nextTabWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v2

    .line 359
    :goto_0
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/FormTool;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 360
    if-eqz v2, :cond_0

    .line 362
    invoke-virtual {p0, v5, v5}, Lcom/cerience/reader/app/FormTool;->getCharObjPos(II)I

    move-result v1

    .line 363
    .local v1, "pos":I
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/app/TextEditor;->setTextPos(I)V

    .line 364
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lcom/cerience/reader/app/TextEditor;->scrollToField(ZZ)Z

    .line 365
    const/4 v0, 0x1

    .line 367
    .end local v1    # "pos":I
    :cond_0
    return v0

    .line 357
    :cond_1
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/FormTool;->getPrevTabWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v2

    goto :goto_0
.end method


# virtual methods
.method public allowLongPressEvents()Z
    .locals 1

    .prologue
    .line 97
    const/4 v0, 0x0

    return v0
.end method

.method public cancel(Z)V
    .locals 1
    .param p1, "repaint"    # Z

    .prologue
    .line 102
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FormTool$FieldHandler;->cancel()V

    .line 103
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor;->deactivate()V

    .line 105
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/cerience/reader/app/FormTool;->instance:Lcom/cerience/reader/app/FormTool;

    .line 106
    invoke-super {p0, p1}, Lcom/cerience/reader/app/ObjectSelector;->cancel(Z)V

    .line 107
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 187
    iget v0, p0, Lcom/cerience/reader/app/FormTool;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-nez v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->draw(Landroid/graphics/Canvas;)V

    .line 190
    :cond_0
    return-void
.end method

.method public getCharObjPos(II)I
    .locals 2
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 339
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    instance-of v1, v1, Lcom/cerience/reader/app/FormTool$TextHandler;

    if-nez v1, :cond_0

    .line 340
    const/4 v1, -0x1

    .line 342
    :goto_0
    return v1

    .line 341
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 342
    .local v0, "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjPos(II)I

    move-result v1

    goto :goto_0
.end method

.method public getCharRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 2
    .param p1, "textPos"    # I

    .prologue
    .line 334
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 335
    .local v0, "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/cpdf/TextRenderer;->getCharObjRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    return-object v1
.end method

.method public getFontHeight()I
    .locals 2

    .prologue
    .line 346
    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v1

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 347
    .local v0, "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/TextRenderer;->getFontHeight()I

    move-result v1

    return v1
.end method

.method public getPrevTabWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 4
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 235
    const/4 v0, 0x0

    .line 236
    .local v0, "prevWidget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {p0}, Lcom/cerience/reader/app/FormTool;->tabOrderWidgets()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 241
    const/4 v0, 0x0

    .end local v0    # "prevWidget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    :cond_0
    return-object v0

    .line 236
    .restart local v0    # "prevWidget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 237
    .local v1, "w":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    if-eq v1, p1, :cond_0

    .line 239
    move-object v0, v1

    goto :goto_0
.end method

.method public getSoftKeyboardSize()I
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor;->getSoftKeyboardSize()I

    move-result v0

    return v0
.end method

.method public handleEditorEvent(I)Z
    .locals 2
    .param p1, "actionCode"    # I

    .prologue
    const/4 v1, 0x1

    .line 281
    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    .line 282
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FormTool;->navigateTab(Z)Z

    move-result v0

    .line 286
    :goto_0
    return v0

    .line 283
    :cond_0
    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    .line 284
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 286
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public handleKeyPress(ILandroid/view/KeyEvent;)Z
    .locals 9
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 249
    const/4 v0, 0x0

    .line 253
    .local v0, "handled":Z
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getMetaState()I

    move-result v3

    .line 254
    .local v3, "metaState":I
    invoke-virtual {p2}, Landroid/view/KeyEvent;->isShiftPressed()Z

    move-result v7

    if-nez v7, :cond_6

    and-int/lit8 v7, v3, 0x40

    if-nez v7, :cond_6

    and-int/lit16 v7, v3, 0x80

    if-nez v7, :cond_6

    move v1, v5

    .line 256
    .local v1, "isShiftPressed":Z
    :goto_0
    iget-object v7, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v7}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v4

    .line 257
    .local v4, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    const/4 v2, 0x0

    .line 258
    .local v2, "isTabPress":Z
    const/16 v7, 0x3d

    if-eq p1, v7, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result v7

    const/16 v8, 0x9

    if-ne v7, v8, :cond_7

    .line 259
    :cond_0
    const/4 v2, 0x1

    .line 267
    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    if-nez v2, :cond_3

    :cond_2
    const/16 v7, 0x13

    if-ne p1, v7, :cond_8

    .line 268
    :cond_3
    invoke-direct {p0, v5}, Lcom/cerience/reader/app/FormTool;->navigateTab(Z)Z

    move-result v5

    if-nez v5, :cond_4

    .line 269
    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 270
    :cond_4
    const/4 v0, 0x1

    .line 277
    :cond_5
    :goto_2
    return v0

    .end local v1    # "isShiftPressed":Z
    .end local v2    # "isTabPress":Z
    .end local v4    # "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    :cond_6
    move v1, v6

    .line 254
    goto :goto_0

    .line 260
    .restart local v1    # "isShiftPressed":Z
    .restart local v2    # "isTabPress":Z
    .restart local v4    # "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    :cond_7
    const/16 v7, 0x42

    if-ne p1, v7, :cond_1

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v7

    const/16 v8, 0x1000

    invoke-virtual {v7, v8}, Lcom/cerience/reader/cpdf/PdfField;->flagIsClear(I)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 264
    const/4 v2, 0x1

    goto :goto_1

    .line 271
    :cond_8
    if-nez v2, :cond_9

    const/16 v5, 0x14

    if-ne p1, v5, :cond_5

    .line 273
    :cond_9
    invoke-direct {p0, v6}, Lcom/cerience/reader/app/FormTool;->navigateTab(Z)Z

    move-result v5

    if-nez v5, :cond_a

    .line 274
    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/app/RenderView;->cancelSelection(Z)V

    .line 275
    :cond_a
    const/4 v0, 0x1

    goto :goto_2
.end method

.method public hasNextTab()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 290
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    if-nez v2, :cond_1

    .line 293
    :cond_0
    :goto_0
    return v1

    .line 292
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    .line 293
    .local v0, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/FormTool;->nextTabWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0
.end method

.method public isEditing()Z
    .locals 1

    .prologue
    .line 92
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0}, Lcom/cerience/reader/app/TextEditor;->isEditing()Z

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    .prologue
    .line 87
    const/4 v0, 0x0

    return v0
.end method

.method protected isMoveEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v3, 0x1

    .line 212
    iget-boolean v4, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    if-eqz v4, :cond_1

    .line 219
    :cond_0
    :goto_0
    return v3

    .line 214
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    sub-float/2addr v4, v5

    float-to-int v0, v4

    .line 215
    .local v0, "dx":I
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    sub-float/2addr v4, v5

    float-to-int v1, v4

    .line 216
    .local v1, "dy":I
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    iput v5, v4, Landroid/graphics/PointF;->x:F

    .line 217
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    iput v5, v4, Landroid/graphics/PointF;->y:F

    .line 218
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    .line 219
    .local v2, "minMoveDist":I
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-gt v4, v2, :cond_0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v4

    if-gt v4, v2, :cond_0

    const/4 v3, 0x0

    goto :goto_0
.end method

.method nextTabWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    .locals 3
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 227
    new-instance v0, Lcom/cerience/reader/app/WidgetTabOrder;

    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->curPage:Lcom/cerience/reader/pdf/Page;

    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    invoke-direct {v0, v1, v2, p1}, Lcom/cerience/reader/app/WidgetTabOrder;-><init>(Lcom/cerience/reader/pdf/Page;Lcom/cerience/reader/cpdf/PdfAnnotList;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 228
    .local v0, "witer":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/cpdf/PdfWidgetAnnot;>;"
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 229
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 230
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 127
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 128
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x1

    .line 137
    const/4 v0, 0x0

    .line 138
    .local v0, "handled":Z
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-nez v4, :cond_4

    .line 139
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v5

    iput v5, v4, Landroid/graphics/PointF;->x:F

    .line 140
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->prevScreenPt:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v5

    iput v5, v4, Landroid/graphics/PointF;->y:F

    .line 142
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget v5, p0, Lcom/cerience/reader/app/FormTool;->pageNum:I

    invoke-virtual {v4, v5, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    .line 143
    .local v1, "pagePt":Landroid/graphics/Point;
    invoke-direct {p0, v1}, Lcom/cerience/reader/app/FormTool;->findActiveWidget(Landroid/graphics/Point;)Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 144
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v4, :cond_2

    iget-boolean v4, p0, Lcom/cerience/reader/app/FormTool;->activateOnDown:Z

    if-eqz v4, :cond_2

    .line 145
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v6, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4, p0, v5, v6}, Lcom/cerience/reader/app/FormTool$FieldHandler;->createInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/FormTool$FieldHandler;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    .line 146
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/TextEditor;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 147
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v4, v1, p1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 151
    :cond_0
    :goto_0
    if-eqz v0, :cond_3

    :goto_1
    iput v2, p0, Lcom/cerience/reader/app/FormTool;->state:I

    .line 181
    .end local v1    # "pagePt":Landroid/graphics/Point;
    :cond_1
    :goto_2
    iput-boolean v7, p0, Lcom/cerience/reader/app/FormTool;->activateOnDown:Z

    .line 182
    return v0

    .line 148
    .restart local v1    # "pagePt":Landroid/graphics/Point;
    :cond_2
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FormTool;->isPinchZoomEvent(Landroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 149
    iput-boolean v3, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    goto :goto_0

    :cond_3
    move v2, v3

    .line 151
    goto :goto_1

    .line 153
    .end local v1    # "pagePt":Landroid/graphics/Point;
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_5

    .line 154
    iget-boolean v2, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/FormTool;->isMoveEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    or-int/2addr v2, v3

    iput-boolean v2, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    goto :goto_2

    .line 156
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    if-ne v4, v3, :cond_a

    .line 159
    iget-boolean v4, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    if-nez v4, :cond_7

    .line 160
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    if-eqz v4, :cond_8

    .line 161
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v5}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v5

    if-eq v4, v5, :cond_6

    .line 162
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    iget-object v6, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v4, p0, v5, v6}, Lcom/cerience/reader/app/FormTool$FieldHandler;->createInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/FormTool$FieldHandler;

    move-result-object v4

    iput-object v4, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    .line 163
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    iget-object v5, p0, Lcom/cerience/reader/app/FormTool;->eventWidget:Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/TextEditor;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 165
    :cond_6
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget v5, p0, Lcom/cerience/reader/app/FormTool;->pageNum:I

    invoke-virtual {v4, v5, p1}, Lcom/cerience/reader/app/RenderView;->getPagePoint(ILandroid/view/MotionEvent;)Landroid/graphics/Point;

    move-result-object v1

    .line 166
    .restart local v1    # "pagePt":Landroid/graphics/Point;
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v4, v1, p1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z

    move-result v0

    .line 167
    const/4 v0, 0x1

    .line 171
    .end local v1    # "pagePt":Landroid/graphics/Point;
    :goto_3
    if-eqz v0, :cond_9

    :goto_4
    iput v2, p0, Lcom/cerience/reader/app/FormTool;->state:I

    .line 174
    :cond_7
    iput-boolean v7, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    goto :goto_2

    .line 169
    :cond_8
    iget-object v4, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/cerience/reader/app/TextEditor;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    goto :goto_3

    :cond_9
    move v2, v3

    .line 171
    goto :goto_4

    .line 175
    :cond_a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-ne v3, v2, :cond_1

    .line 176
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    if-eqz v2, :cond_b

    .line 177
    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v2}, Lcom/cerience/reader/app/FormTool$FieldHandler;->onTouchCancel()Z

    move-result v0

    .line 179
    :cond_b
    iput-boolean v7, p0, Lcom/cerience/reader/app/FormTool;->moveEvent:Z

    goto :goto_2
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 122
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/TextEditor;->setText(Ljava/lang/String;)V

    .line 123
    return-void
.end method

.method setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V
    .locals 2
    .param p1, "widget"    # Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .prologue
    .line 110
    if-eqz p1, :cond_2

    .line 111
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v0}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v0

    if-eq v0, p1, :cond_1

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-static {v0, p0, p1, v1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->createInstance(Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/app/FormTool;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;Lcom/cerience/reader/app/TextEditor;)Lcom/cerience/reader/app/FormTool$FieldHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    .line 114
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/FormTool$FieldHandler;->setHasFocus(Z)V

    .line 116
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->editor:Lcom/cerience/reader/app/TextEditor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/TextEditor;->setWidget(Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    .line 117
    iget-object v0, p0, Lcom/cerience/reader/app/FormTool;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->invalidate()V

    .line 118
    return-void
.end method

.method tabOrderWidgets()Ljava/lang/Iterable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable",
            "<",
            "Lcom/cerience/reader/cpdf/PdfWidgetAnnot;",
            ">;"
        }
    .end annotation

    .prologue
    .line 223
    new-instance v0, Lcom/cerience/reader/app/WidgetTabOrder;

    iget-object v1, p0, Lcom/cerience/reader/app/FormTool;->curPage:Lcom/cerience/reader/pdf/Page;

    iget-object v2, p0, Lcom/cerience/reader/app/FormTool;->annotList:Lcom/cerience/reader/cpdf/PdfAnnotList;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/app/WidgetTabOrder;-><init>(Lcom/cerience/reader/pdf/Page;Lcom/cerience/reader/cpdf/PdfAnnotList;Lcom/cerience/reader/cpdf/PdfWidgetAnnot;)V

    return-object v0
.end method

.method public textChanged(Ljava/lang/CharSequence;II)Z
    .locals 11
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I

    .prologue
    const/4 v8, 0x1

    .line 297
    iget-object v9, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v7

    .line 298
    .local v7, "widget":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getField()Lcom/cerience/reader/cpdf/PdfField;

    move-result-object v1

    .line 299
    .local v1, "field":Lcom/cerience/reader/cpdf/PdfField;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v9

    const/4 v10, 0x2

    if-ne v9, v10, :cond_2

    .line 300
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 301
    .local v3, "newText":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getValue()Lcom/cerience/reader/cpdf/PdfField$FieldValue;

    move-result-object v2

    .line 302
    .local v2, "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    if-eqz v2, :cond_0

    .line 303
    invoke-virtual {v2}, Lcom/cerience/reader/cpdf/PdfField$FieldValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 304
    .local v0, "curText":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 305
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 306
    .local v5, "sb":Ljava/lang/StringBuffer;
    add-int v9, p2, p3

    invoke-virtual {v5, p2, v9, v3}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    .line 307
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 309
    invoke-virtual {v7}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->isAutoFontSizing()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_0

    .line 310
    iget-object v9, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getActiveWidget()Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    move-result-object v9

    invoke-virtual {v9}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->getRenderer()Lcom/cerience/reader/cpdf/WidgetRenderer;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/cpdf/TextRenderer;

    .line 311
    .local v4, "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/TextRenderer;->recalcFontSize()V

    .line 315
    .end local v0    # "curText":Ljava/lang/String;
    .end local v4    # "renderer":Lcom/cerience/reader/cpdf/TextRenderer;
    .end local v5    # "sb":Ljava/lang/StringBuffer;
    :cond_0
    invoke-virtual {v1, v3}, Lcom/cerience/reader/cpdf/PdfField;->setStringValue(Ljava/lang/String;)V

    .line 316
    iget-object v9, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    invoke-virtual {v9}, Lcom/cerience/reader/app/FormTool$FieldHandler;->getFieldWidgets()Ljava/util/Vector;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_1

    .line 330
    .end local v2    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v3    # "newText":Ljava/lang/String;
    :goto_1
    return v8

    .line 316
    .restart local v2    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .restart local v3    # "newText":Ljava/lang/String;
    :cond_1
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;

    .line 317
    .local v6, "w":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->createRenderObjs()V

    .line 318
    invoke-virtual {v6, v8}, Lcom/cerience/reader/cpdf/PdfWidgetAnnot;->setDirty(Z)V

    goto :goto_0

    .line 321
    .end local v2    # "fv":Lcom/cerience/reader/cpdf/PdfField$FieldValue;
    .end local v3    # "newText":Ljava/lang/String;
    .end local v6    # "w":Lcom/cerience/reader/cpdf/PdfWidgetAnnot;
    :cond_2
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v9

    if-ne v9, v8, :cond_4

    .line 322
    const-string v8, " "

    invoke-virtual {p1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 323
    iget-object v8, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    check-cast v8, Lcom/cerience/reader/app/FormTool$ButtonHandler;

    invoke-virtual {v8}, Lcom/cerience/reader/app/FormTool$ButtonHandler;->toggleButton()V

    .line 330
    :cond_3
    :goto_2
    const/4 v8, 0x0

    goto :goto_1

    .line 325
    :cond_4
    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfField;->getType()I

    move-result v8

    const/4 v9, 0x3

    if-ne v8, v9, :cond_3

    .line 326
    const-string v8, " "

    invoke-virtual {p1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 327
    iget-object v8, p0, Lcom/cerience/reader/app/FormTool;->fieldHandler:Lcom/cerience/reader/app/FormTool$FieldHandler;

    check-cast v8, Lcom/cerience/reader/app/FormTool$ChoiceHandler;

    invoke-static {v8}, Lcom/cerience/reader/app/FormTool$ChoiceHandler;->access$1(Lcom/cerience/reader/app/FormTool$ChoiceHandler;)V

    goto :goto_2
.end method

.method public type()I
    .locals 1

    .prologue
    .line 77
    const/4 v0, 0x5

    return v0
.end method
