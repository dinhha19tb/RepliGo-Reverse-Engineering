.class public Lcom/cerience/reader/app/Toolbar;
.super Landroid/widget/LinearLayout;
.source "Toolbar.java"


# instance fields
.field private animating:Z

.field private renderView:Lcom/cerience/reader/app/RenderView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v4, 0x1

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 34
    const-string v2, "layout_inflater"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 35
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v2, 0x7f030025

    invoke-virtual {v0, v2, p0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 37
    const v2, 0x7f070059

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 38
    .local v1, "view":Landroid/view/View;
    new-instance v2, Lcom/cerience/reader/app/Toolbar$1;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/Toolbar$1;-><init>(Lcom/cerience/reader/app/Toolbar;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    new-instance v2, Lcom/cerience/reader/app/Toolbar$2;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/Toolbar$2;-><init>(Lcom/cerience/reader/app/Toolbar;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 54
    const v2, 0x7f07005a

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 55
    new-instance v2, Lcom/cerience/reader/app/Toolbar$3;

    invoke-direct {v2, p0, p1}, Lcom/cerience/reader/app/Toolbar$3;-><init>(Lcom/cerience/reader/app/Toolbar;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    new-instance v2, Lcom/cerience/reader/app/Toolbar$4;

    invoke-direct {v2, p0}, Lcom/cerience/reader/app/Toolbar$4;-><init>(Lcom/cerience/reader/app/Toolbar;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 71
    const v2, 0x7f07005b

    const/16 v3, 0x8

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 72
    const v2, 0x7f07005c

    const/16 v3, 0x9

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 73
    const v2, 0x7f07005d

    const/16 v3, 0xa

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 74
    const v2, 0x7f07005e

    invoke-direct {p0, v2, v4}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 75
    const v2, 0x7f07005f

    const/4 v3, 0x7

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 76
    const v2, 0x7f070060

    const/4 v3, 0x2

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 77
    const v2, 0x7f070061

    const/4 v3, 0x5

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 78
    const v2, 0x7f070062

    const/4 v3, 0x6

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 79
    const v2, 0x7f070063

    const/4 v3, 0x3

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 80
    const v2, 0x7f070064

    const/4 v3, 0x4

    invoke-direct {p0, v2, v3}, Lcom/cerience/reader/app/Toolbar;->hookButton(II)V

    .line 81
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/Toolbar;)Lcom/cerience/reader/app/RenderView;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lcom/cerience/reader/app/Toolbar;->renderView:Lcom/cerience/reader/app/RenderView;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/Toolbar;Landroid/view/View;)V
    .locals 0

    .prologue
    .line 159
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/Toolbar;->showToast(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/Toolbar;Z)V
    .locals 0

    .prologue
    .line 29
    iput-boolean p1, p0, Lcom/cerience/reader/app/Toolbar;->animating:Z

    return-void
.end method

.method private adjustLayout()V
    .locals 5

    .prologue
    .line 93
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 94
    .local v0, "activity":Landroid/app/Activity;
    invoke-static {v0}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v3

    const/16 v4, 0x8

    invoke-static {v0, v4}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v4

    add-int v1, v3, v4

    .line 95
    .local v1, "marginY":I
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 96
    .local v2, "mlp":Landroid/view/ViewGroup$MarginLayoutParams;
    iget v3, v2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v4, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v2, v3, v1, v4, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 97
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->requestLayout()V

    .line 98
    return-void
.end method

.method private hookButton(II)V
    .locals 2
    .param p1, "resID"    # I
    .param p2, "drawMode"    # I

    .prologue
    .line 101
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 102
    .local v0, "view":Landroid/view/View;
    new-instance v1, Lcom/cerience/reader/app/Toolbar$5;

    invoke-direct {v1, p0, p2}, Lcom/cerience/reader/app/Toolbar$5;-><init>(Lcom/cerience/reader/app/Toolbar;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    new-instance v1, Lcom/cerience/reader/app/Toolbar$6;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/Toolbar$6;-><init>(Lcom/cerience/reader/app/Toolbar;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 116
    return-void
.end method

.method private showToast(Landroid/view/View;)V
    .locals 10
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 160
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 161
    .local v2, "tag":Ljava/lang/String;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v1, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 164
    .local v1, "screenWidth":I
    const/4 v6, 0x2

    new-array v0, v6, [I

    .line 165
    .local v0, "screenLoc":[I
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 166
    aget v6, v0, v8

    sub-int v6, v1, v6

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int v4, v6, v7

    .line 167
    .local v4, "xOffset":I
    aget v5, v0, v9

    .line 168
    .local v5, "yOffset":I
    iget-object v6, p0, Lcom/cerience/reader/app/Toolbar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6, v0}, Lcom/cerience/reader/app/RenderView;->getLocationOnScreen([I)V

    .line 169
    aget v6, v0, v9

    sub-int/2addr v5, v6

    .line 170
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    .line 171
    .local v3, "toast":Landroid/widget/Toast;
    const/16 v6, 0x35

    invoke-virtual {v3, v6, v4, v5}, Landroid/widget/Toast;->setGravity(III)V

    .line 172
    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 174
    .end local v0    # "screenLoc":[I
    .end local v1    # "screenWidth":I
    .end local v3    # "toast":Landroid/widget/Toast;
    .end local v4    # "xOffset":I
    .end local v5    # "yOffset":I
    :cond_0
    return-void
.end method


# virtual methods
.method public init(Lcom/cerience/reader/app/RenderView;)V
    .locals 0
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 119
    iput-object p1, p0, Lcom/cerience/reader/app/Toolbar;->renderView:Lcom/cerience/reader/app/RenderView;

    .line 120
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .prologue
    .line 85
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 86
    invoke-direct {p0}, Lcom/cerience/reader/app/Toolbar;->adjustLayout()V

    .line 87
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->update()V

    .line 88
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 124
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 125
    invoke-direct {p0}, Lcom/cerience/reader/app/Toolbar;->adjustLayout()V

    .line 126
    return-void
.end method

.method public show(Z)Z
    .locals 7
    .param p1, "show"    # Z

    .prologue
    const/16 v4, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 129
    iget-boolean v1, p0, Lcom/cerience/reader/app/Toolbar;->animating:Z

    if-nez v1, :cond_5

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getVisibility()I

    move-result v1

    if-eq v1, v4, :cond_1

    :cond_0
    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getVisibility()I

    move-result v1

    if-nez v1, :cond_5

    .line 130
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->update()V

    .line 133
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    if-eqz p1, :cond_2

    move v1, v3

    :goto_0
    int-to-float v5, v1

    if-eqz p1, :cond_3

    move v1, v2

    :goto_1
    int-to-float v1, v1

    invoke-direct {v0, v5, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 134
    .local v0, "anim":Landroid/view/animation/AlphaAnimation;
    const-wide/16 v5, 0x12c

    invoke-virtual {v0, v5, v6}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 135
    new-instance v1, Lcom/cerience/reader/app/Toolbar$7;

    invoke-direct {v1, p0}, Lcom/cerience/reader/app/Toolbar$7;-><init>(Lcom/cerience/reader/app/Toolbar;)V

    invoke-virtual {v0, v1}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 152
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/Toolbar;->startAnimation(Landroid/view/animation/Animation;)V

    .line 153
    if-eqz p1, :cond_4

    :goto_2
    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/Toolbar;->setVisibility(I)V

    .line 156
    .end local v0    # "anim":Landroid/view/animation/AlphaAnimation;
    :goto_3
    return v2

    :cond_2
    move v1, v2

    .line 133
    goto :goto_0

    :cond_3
    move v1, v3

    goto :goto_1

    .restart local v0    # "anim":Landroid/view/animation/AlphaAnimation;
    :cond_4
    move v3, v4

    .line 153
    goto :goto_2

    .end local v0    # "anim":Landroid/view/animation/AlphaAnimation;
    :cond_5
    move v2, v3

    .line 156
    goto :goto_3
.end method

.method public update()V
    .locals 8

    .prologue
    const v7, 0x7f07005a

    const v6, 0x7f070059

    const/4 v2, -0x2

    const/16 v5, 0x8

    const/4 v4, 0x0

    .line 177
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 179
    .local v1, "layoutParams":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 180
    .local v0, "ctx":Landroid/content/Context;
    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getCommentingTools(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "left"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 181
    const/16 v2, 0x9

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 185
    :goto_0
    const/16 v2, 0xf

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 186
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/Toolbar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    invoke-static {v0}, Lcom/cerience/reader/app/Prefs;->getToolbarPinned(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 189
    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 190
    invoke-virtual {p0, v7}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 196
    :goto_1
    iget-object v2, p0, Lcom/cerience/reader/app/Toolbar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 197
    const v2, 0x7f07005e

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 198
    const v2, 0x7f07005f

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 199
    const v2, 0x7f070060

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 200
    const v2, 0x7f070061

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 201
    const v2, 0x7f070062

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 202
    const v2, 0x7f070063

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 203
    const v2, 0x7f070064

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 214
    :goto_2
    invoke-virtual {p0}, Lcom/cerience/reader/app/Toolbar;->requestLayout()V

    .line 215
    return-void

    .line 183
    :cond_0
    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_0

    .line 192
    :cond_1
    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 193
    invoke-virtual {p0, v7}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 205
    :cond_2
    const v2, 0x7f07005e

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 206
    const v2, 0x7f07005f

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 207
    const v2, 0x7f070060

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 208
    const v2, 0x7f070061

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 209
    const v2, 0x7f070062

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 210
    const v2, 0x7f070063

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 211
    const v2, 0x7f070064

    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2
.end method
