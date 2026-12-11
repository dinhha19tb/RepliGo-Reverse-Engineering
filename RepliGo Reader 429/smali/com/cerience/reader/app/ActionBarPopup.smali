.class public Lcom/cerience/reader/app/ActionBarPopup;
.super Landroid/widget/PopupWindow;
.source "ActionBarPopup.java"


# instance fields
.field protected activity:Landroid/app/Activity;

.field protected pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field protected renderView:Lcom/cerience/reader/app/RenderView;

.field protected totalPages:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
    .locals 1
    .param p1, "activityA"    # Landroid/app/Activity;
    .param p2, "renderViewA"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 25
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    .line 27
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarPopup;->activity:Landroid/app/Activity;

    .line 28
    iput-object p2, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    .line 29
    invoke-virtual {p2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iput-object v0, p0, Lcom/cerience/reader/app/ActionBarPopup;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 30
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarPopup;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/CpdfRender;->getNumPages()I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/app/ActionBarPopup;->totalPages:I

    .line 33
    const v0, 0x1030002

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ActionBarPopup;->setAnimationStyle(I)V

    .line 34
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ActionBarPopup;->setFocusable(Z)V

    .line 35
    const/16 v0, 0x30

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ActionBarPopup;->setSoftInputMode(I)V

    .line 37
    return-void
.end method


# virtual methods
.method protected getAvailableHeight()I
    .locals 3

    .prologue
    .line 40
    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getHeight()I

    move-result v1

    .line 41
    .local v1, "height":I
    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarPopup;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v0

    .line 42
    .local v0, "barSize":I
    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->isActionBarVisible()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 43
    sub-int/2addr v1, v0

    .line 45
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->isOverlayBarsVisible()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 46
    sub-int/2addr v1, v0

    .line 48
    :cond_1
    return v1
.end method

.method protected getIdealWidth()I
    .locals 2

    .prologue
    .line 52
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarPopup;->activity:Landroid/app/Activity;

    const/16 v1, 0xf0

    invoke-static {v0, v1}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v0

    return v0
.end method

.method protected getTopPosition()I
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 56
    const/4 v1, 0x2

    new-array v0, v1, [I

    .line 57
    .local v0, "screenLoc":[I
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/RenderView;->getLocationOnScreen([I)V

    .line 58
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->isActionBarVisible()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 59
    aget v1, v0, v3

    iget-object v2, p0, Lcom/cerience/reader/app/ActionBarPopup;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v2

    add-int/2addr v1, v2

    aput v1, v0, v3

    .line 61
    :cond_0
    aget v1, v0, v3

    return v1
.end method

.method public updateLayout(Z)V
    .locals 5
    .param p1, "delay"    # Z

    .prologue
    .line 67
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    new-instance v2, Lcom/cerience/reader/app/ActionBarPopup$1;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/ActionBarPopup$1;-><init>(Lcom/cerience/reader/app/ActionBarPopup;)V

    .line 74
    if-eqz p1, :cond_0

    const/16 v0, 0x1f4

    :goto_0
    int-to-long v3, v0

    .line 67
    invoke-virtual {v1, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    return-void

    .line 74
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
