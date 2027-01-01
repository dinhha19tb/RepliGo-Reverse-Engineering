.class public Lcom/cerience/reader/app/ViewPopup;
.super Lcom/cerience/reader/app/ActionBarPopup;
.source "ViewPopup.java"


# instance fields
.field private nightButton:Landroid/widget/ToggleButton;

.field private normalButton:Landroid/widget/ToggleButton;

.field private sepiaButton:Landroid/widget/ToggleButton;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
    .locals 8
    .param p1, "activityA"    # Landroid/app/Activity;
    .param p2, "renderViewA"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 36
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/app/ActionBarPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    .line 39
    .local v4, "inflater":Landroid/view/LayoutInflater;
    const v6, 0x7f030026

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    .line 40
    .local v5, "view":Landroid/view/View;
    invoke-virtual {p0, v5}, Lcom/cerience/reader/app/ViewPopup;->setContentView(Landroid/view/View;)V

    .line 43
    const v6, 0x7f070065

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RadioGroup;

    .line 44
    .local v3, "displayGroup":Landroid/widget/RadioGroup;
    iget-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->isReadingView()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {}, Lcom/cerience/reader/blocker/TableReflowBuilder;->isTableZoomOnly()Z
    move-result v7
    if-eqz v7, :reflow_text_selected
    const v6, 0x7f0700a7
    goto :goto_0

    :reflow_text_selected
    const v6, 0x7f070067

    :goto_0
    invoke-virtual {v3, v6}, Landroid/widget/RadioGroup;->check(I)V

    .line 45
    new-instance v6, Lcom/cerience/reader/app/ViewPopup$1;

    invoke-direct {v6, p0}, Lcom/cerience/reader/app/ViewPopup$1;-><init>(Lcom/cerience/reader/app/ViewPopup;)V

    invoke-virtual {v3, v6}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 57
    const v6, 0x7f070068

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ToggleButton;

    iput-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    .line 58
    const v6, 0x7f070069

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ToggleButton;

    iput-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    .line 59
    const v6, 0x7f07006a

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ToggleButton;

    iput-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    .line 60
    invoke-direct {p0}, Lcom/cerience/reader/app/ViewPopup;->updateToggleButtons()V

    .line 62
    iget-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    new-instance v7, Lcom/cerience/reader/app/ViewPopup$2;

    invoke-direct {v7, p0}, Lcom/cerience/reader/app/ViewPopup$2;-><init>(Lcom/cerience/reader/app/ViewPopup;)V

    invoke-virtual {v6, v7}, Landroid/widget/ToggleButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 71
    iget-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    new-instance v7, Lcom/cerience/reader/app/ViewPopup$3;

    invoke-direct {v7, p0}, Lcom/cerience/reader/app/ViewPopup$3;-><init>(Lcom/cerience/reader/app/ViewPopup;)V

    invoke-virtual {v6, v7}, Landroid/widget/ToggleButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 80
    iget-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    new-instance v7, Lcom/cerience/reader/app/ViewPopup$4;

    invoke-direct {v7, p0}, Lcom/cerience/reader/app/ViewPopup$4;-><init>(Lcom/cerience/reader/app/ViewPopup;)V

    invoke-virtual {v6, v7}, Landroid/widget/ToggleButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 91
    const v6, 0x7f07006b

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 92
    .local v0, "autoCheckBox":Landroid/widget/CheckBox;
    const v6, 0x7f07006c

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/SeekBar;

    .line 93
    .local v1, "brightnessSeekBar":Landroid/widget/SeekBar;
    new-instance v6, Lcom/cerience/reader/app/ViewPopup$5;

    invoke-direct {v6, p0, v1}, Lcom/cerience/reader/app/ViewPopup$5;-><init>(Lcom/cerience/reader/app/ViewPopup;Landroid/widget/SeekBar;)V

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 103
    iget-object v6, p0, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v6}, Lcom/cerience/reader/app/Prefs;->getBrightness(Landroid/content/Context;)I

    move-result v2

    .line 104
    .local v2, "brightnessValue":I
    const/16 v6, 0xe6

    invoke-virtual {v1, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 105
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 106
    if-gez v2, :cond_0

    .line 107
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 108
    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 110
    :cond_0
    new-instance v6, Lcom/cerience/reader/app/ViewPopup$6;

    invoke-direct {v6, p0, v0}, Lcom/cerience/reader/app/ViewPopup$6;-><init>(Lcom/cerience/reader/app/ViewPopup;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 136
    new-instance v6, Lcom/cerience/reader/app/ViewPopup$7;

    invoke-direct {v6, p0, v1, v0}, Lcom/cerience/reader/app/ViewPopup$7;-><init>(Lcom/cerience/reader/app/ViewPopup;Landroid/widget/SeekBar;Landroid/widget/CheckBox;)V

    invoke-virtual {p0, v6}, Lcom/cerience/reader/app/ViewPopup;->setTouchInterceptor(Landroid/view/View$OnTouchListener;)V

    .line 161
    return-void

    .line 44
    .end local v0    # "autoCheckBox":Landroid/widget/CheckBox;
    .end local v1    # "brightnessSeekBar":Landroid/widget/SeekBar;
    .end local v2    # "brightnessValue":I
    :cond_1
    const v6, 0x7f070066

    goto/16 :goto_0
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/ViewPopup;)V
    .locals 0

    .prologue
    .line 173
    invoke-direct {p0}, Lcom/cerience/reader/app/ViewPopup;->updateToggleButtons()V

    return-void
.end method

.method private updateToggleButtons()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 174
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/cerience/reader/app/Prefs;->getBackColor(Landroid/content/Context;)I

    move-result v0

    .line 175
    .local v0, "backColor":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 176
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 177
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 178
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 179
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 180
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 181
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 197
    :goto_0
    return-void

    .line 182
    :cond_0
    const v1, -0x162746

    if-ne v0, v1, :cond_1

    .line 183
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 184
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 185
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 186
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 187
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 188
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setClickable(Z)V

    goto :goto_0

    .line 190
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 191
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->normalButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 192
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 193
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->sepiaButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setClickable(Z)V

    .line 194
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 195
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->nightButton:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v2}, Landroid/widget/ToggleButton;->setClickable(Z)V

    goto :goto_0
.end method


# virtual methods
.method public show(Lcom/cerience/reader/app/ActionBarHelper;I)V
    .locals 6
    .param p1, "actionBarHelper"    # Lcom/cerience/reader/app/ActionBarHelper;
    .param p2, "anchorId"    # I

    .prologue
    const/4 v2, -0x2

    .line 164
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/ViewPopup;->setHeight(I)V

    .line 165
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/ViewPopup;->setWidth(I)V

    .line 167
    invoke-virtual {p1, p2}, Lcom/cerience/reader/app/ActionBarHelper;->findActionItem(I)Landroid/widget/ImageButton;

    move-result-object v0

    .line 168
    .local v0, "anchor":Landroid/view/View;
    const/4 v2, 0x2

    new-array v1, v2, [I

    .line 169
    .local v1, "screenLoc":[I
    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 170
    iget-object v2, p0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    const/16 v3, 0x33

    const/4 v4, 0x0

    aget v4, v1, v4

    invoke-virtual {p0}, Lcom/cerience/reader/app/ViewPopup;->getTopPosition()I

    move-result v5

    invoke-virtual {p0, v2, v3, v4, v5}, Lcom/cerience/reader/app/ViewPopup;->showAtLocation(Landroid/view/View;III)V

    .line 171
    return-void
.end method

.method public updateLayout(Lcom/cerience/reader/app/ActionBarHelper;IZ)V
    .locals 5
    .param p1, "actionBarHelper"    # Lcom/cerience/reader/app/ActionBarHelper;
    .param p2, "anchorId"    # I
    .param p3, "delay"    # Z

    .prologue
    .line 202
    iget-object v1, p0, Lcom/cerience/reader/app/ViewPopup;->renderView:Lcom/cerience/reader/app/RenderView;

    new-instance v2, Lcom/cerience/reader/app/ViewPopup$8;

    invoke-direct {v2, p0, p1, p2}, Lcom/cerience/reader/app/ViewPopup$8;-><init>(Lcom/cerience/reader/app/ViewPopup;Lcom/cerience/reader/app/ActionBarHelper;I)V

    .line 210
    if-eqz p3, :cond_0

    const/16 v0, 0x1f4

    :goto_0
    int-to-long v3, v0

    .line 202
    invoke-virtual {v1, v2, v3, v4}, Lcom/cerience/reader/app/RenderView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 211
    return-void

    .line 210
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
