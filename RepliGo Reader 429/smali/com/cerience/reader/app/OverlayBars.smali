.class public Lcom/cerience/reader/app/OverlayBars;
.super Landroid/widget/RelativeLayout;
.source "OverlayBars.java"

# interfaces
.implements Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;


# instance fields
.field private animating:Z

.field private navBar:Lcom/cerience/reader/app/NavigationBar;

.field private pageNumView:Landroid/widget/TextView;

.field private renderView:Lcom/cerience/reader/app/RenderView;

.field private titleView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v3, 0x4

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    const-string v1, "layout_inflater"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 38
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f03001c

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 40
    const v1, 0x7f07003d

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/OverlayBars;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/cerience/reader/app/OverlayBars;->titleView:Landroid/widget/TextView;

    .line 41
    iget-object v1, p0, Lcom/cerience/reader/app/OverlayBars;->titleView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 42
    const v1, 0x7f070041

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/OverlayBars;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/cerience/reader/app/OverlayBars;->pageNumView:Landroid/widget/TextView;

    .line 43
    iget-object v1, p0, Lcom/cerience/reader/app/OverlayBars;->pageNumView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 44
    const v1, 0x7f07003f

    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/OverlayBars;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/NavigationBar;

    iput-object v1, p0, Lcom/cerience/reader/app/OverlayBars;->navBar:Lcom/cerience/reader/app/NavigationBar;

    .line 45
    iget-object v1, p0, Lcom/cerience/reader/app/OverlayBars;->navBar:Lcom/cerience/reader/app/NavigationBar;

    invoke-virtual {v1, p0}, Lcom/cerience/reader/app/NavigationBar;->setOnNavigationBarChangeListener(Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;)V

    .line 46
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/OverlayBars;Z)V
    .locals 0

    .prologue
    .line 31
    iput-boolean p1, p0, Lcom/cerience/reader/app/OverlayBars;->animating:Z

    return-void
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/OverlayBars;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method

.method private adjustLayout()V
    .locals 4

    .prologue
    .line 54
    invoke-virtual {p0}, Lcom/cerience/reader/app/OverlayBars;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-static {v3}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v0

    .line 55
    .local v0, "barSize":I
    const v3, 0x7f07003b

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/OverlayBars;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 56
    .local v2, "view":Landroid/view/View;
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 57
    .local v1, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {p0}, Lcom/cerience/reader/app/OverlayBars;->getContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-static {v3}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v3

    iput v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 58
    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    const v3, 0x7f07003f

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/OverlayBars;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 62
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .end local v1    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 63
    .restart local v1    # "lp":Landroid/widget/RelativeLayout$LayoutParams;
    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 64
    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    invoke-virtual {p0}, Lcom/cerience/reader/app/OverlayBars;->requestLayout()V

    .line 67
    return-void
.end method

.method private updatePageNumView(II)V
    .locals 5
    .param p1, "curPageNum"    # I
    .param p2, "totalPages"    # I

    .prologue
    .line 145
    iget-object v2, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 146
    .local v1, "res":Landroid/content/res/Resources;
    const v2, 0x7f0400d3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 147
    const-string v3, "%1"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    .line 146
    invoke-static {v2, v3, v4}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 148
    .local v0, "pageMsg":Ljava/lang/String;
    const-string v2, "%2"

    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/cerience/reader/app/Utils;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 149
    iget-object v2, p0, Lcom/cerience/reader/app/OverlayBars;->pageNumView:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object v2, p0, Lcom/cerience/reader/app/OverlayBars;->pageNumView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->isShown()Z

    move-result v2

    if-nez v2, :cond_0

    .line 151
    iget-object v2, p0, Lcom/cerience/reader/app/OverlayBars;->pageNumView:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 154
    :cond_0
    return-void
.end method


# virtual methods
.method public getNavBar()Lcom/cerience/reader/app/NavigationBar;
    .locals 1

    .prologue
    .line 70
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars;->navBar:Lcom/cerience/reader/app/NavigationBar;

    return-object v0
.end method

.method public init(Lcom/cerience/reader/app/RenderView;)V
    .locals 1
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 74
    iput-object p1, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    .line 75
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars;->navBar:Lcom/cerience/reader/app/NavigationBar;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/app/NavigationBar;->init(Lcom/cerience/reader/app/RenderView;)V

    .line 76
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .prologue
    .line 80
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    .line 81
    invoke-direct {p0}, Lcom/cerience/reader/app/OverlayBars;->adjustLayout()V

    .line 82
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 140
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 141
    invoke-direct {p0}, Lcom/cerience/reader/app/OverlayBars;->adjustLayout()V

    .line 142
    return-void
.end method

.method public onNavigationBarChanged(Lcom/cerience/reader/app/NavigationBar;IZ)V
    .locals 3
    .param p1, "navBar"    # Lcom/cerience/reader/app/NavigationBar;
    .param p2, "pageNum"    # I
    .param p3, "fromUser"    # Z

    .prologue
    const/4 v2, 0x1

    .line 86
    if-eqz p3, :cond_0

    .line 87
    iget-object v0, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, v2, v2}, Lcom/cerience/reader/app/RenderView;->gotoPage(ILcom/cerience/reader/render/XYPoint;ZZ)V

    .line 89
    :cond_0
    return-void
.end method

.method public show(Z)Z
    .locals 8
    .param p1, "show"    # Z

    .prologue
    const/16 v5, 0x8

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 92
    iget-boolean v2, p0, Lcom/cerience/reader/app/OverlayBars;->animating:Z

    if-nez v2, :cond_5

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/app/OverlayBars;->getVisibility()I

    move-result v2

    if-eq v2, v5, :cond_1

    :cond_0
    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/cerience/reader/app/OverlayBars;->getVisibility()I

    move-result v2

    if-nez v2, :cond_5

    .line 94
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    .line 95
    .local v1, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v2, v1, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/CpdfRender;->setThumbnailVisibility(Z)V

    .line 98
    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/OverlayBars;->updateViews(Z)V

    .line 99
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    if-eqz p1, :cond_2

    move v2, v4

    :goto_0
    int-to-float v6, v2

    if-eqz p1, :cond_3

    move v2, v3

    :goto_1
    int-to-float v2, v2

    invoke-direct {v0, v6, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 100
    .local v0, "anim":Landroid/view/animation/AlphaAnimation;
    const-wide/16 v6, 0x12c

    invoke-virtual {v0, v6, v7}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 101
    new-instance v2, Lcom/cerience/reader/app/OverlayBars$1;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/OverlayBars$1;-><init>(Lcom/cerience/reader/app/OverlayBars;Z)V

    invoke-virtual {v0, v2}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 131
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/OverlayBars;->startAnimation(Landroid/view/animation/Animation;)V

    .line 132
    if-eqz p1, :cond_4

    :goto_2
    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/OverlayBars;->setVisibility(I)V

    .line 135
    .end local v0    # "anim":Landroid/view/animation/AlphaAnimation;
    .end local v1    # "rs":Lcom/cerience/reader/app/RenderState;
    :goto_3
    return v3

    .restart local v1    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_2
    move v2, v3

    .line 99
    goto :goto_0

    :cond_3
    move v2, v4

    goto :goto_1

    .restart local v0    # "anim":Landroid/view/animation/AlphaAnimation;
    :cond_4
    move v4, v5

    .line 132
    goto :goto_2

    .end local v0    # "anim":Landroid/view/animation/AlphaAnimation;
    .end local v1    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_5
    move v3, v4

    .line 135
    goto :goto_3
.end method

.method public updateViews(Z)V
    .locals 5
    .param p1, "invalidateOnly"    # Z

    .prologue
    .line 157
    if-nez p1, :cond_1

    .line 158
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    .line 159
    .local v1, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->isFlinging()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget-object v4, v1, Lcom/cerience/reader/app/RenderState;->scroll:Lcom/cerience/reader/render/XYPoint;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v0

    .line 160
    .local v0, "curPageNum":I
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v2

    .line 163
    .local v2, "totalPages":I
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->titleView:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/cerience/reader/app/RenderState;->docTitle:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->titleView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->isShown()Z

    move-result v3

    if-nez v3, :cond_0

    .line 165
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->titleView:Landroid/widget/TextView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 169
    :cond_0
    invoke-direct {p0, v0, v2}, Lcom/cerience/reader/app/OverlayBars;->updatePageNumView(II)V

    .line 172
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->navBar:Lcom/cerience/reader/app/NavigationBar;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/app/NavigationBar;->setCurPageNum(I)V

    .line 174
    .end local v0    # "curPageNum":I
    .end local v1    # "rs":Lcom/cerience/reader/app/RenderState;
    .end local v2    # "totalPages":I
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->navBar:Lcom/cerience/reader/app/NavigationBar;

    invoke-virtual {v3}, Lcom/cerience/reader/app/NavigationBar;->postInvalidate()V

    .line 175
    return-void

    .line 159
    .restart local v1    # "rs":Lcom/cerience/reader/app/RenderState;
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/app/OverlayBars;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v3}, Lcom/cerience/reader/app/RenderView;->getPageNum()I

    move-result v0

    goto :goto_0
.end method
