.class public Lcom/cerience/reader/app/ActionBarCompat;
.super Landroid/widget/RelativeLayout;
.source "ActionBarCompat.java"


# instance fields
.field private actionMode:Z

.field private activity:Landroid/app/Activity;

.field private anim:Landroid/view/animation/AlphaAnimation;

.field private items:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;",
            ">;"
        }
    .end annotation
.end field

.field private menuResId:I

.field private overflowCount:I

.field private overflowDialog:Landroid/app/AlertDialog;

.field private overflowMenu:Landroid/widget/PopupMenu;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 50
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 51
    return-void
.end method

.method static synthetic access$0(Lcom/cerience/reader/app/ActionBarCompat;)Landroid/app/Activity;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$1(Lcom/cerience/reader/app/ActionBarCompat;)I
    .locals 1

    .prologue
    .line 44
    iget v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->menuResId:I

    return v0
.end method

.method static synthetic access$2(Lcom/cerience/reader/app/ActionBarCompat;Landroid/view/animation/AlphaAnimation;)V
    .locals 0

    .prologue
    .line 43
    iput-object p1, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    return-void
.end method

.method private clear()V
    .locals 5

    .prologue
    .line 54
    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->getChildCount()I

    move-result v0

    .line 55
    .local v0, "count":I
    add-int/lit8 v1, v0, -0x1

    .local v1, "i":I
    :goto_0
    if-gez v1, :cond_0

    .line 66
    return-void

    .line 56
    :cond_0
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/ActionBarCompat;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 57
    .local v3, "view":Landroid/view/View;
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v2

    .line 58
    .local v2, "id":I
    const v4, 0x7f07001e

    if-eq v2, v4, :cond_1

    .line 59
    const v4, 0x7f070021

    if-eq v2, v4, :cond_1

    .line 60
    const v4, 0x7f07001c

    if-eq v2, v4, :cond_1

    .line 61
    const v4, 0x7f07001d

    if-eq v2, v4, :cond_1

    .line 62
    const v4, 0x7f070022

    if-eq v2, v4, :cond_1

    .line 63
    invoke-virtual {p0, v1}, Lcom/cerience/reader/app/ActionBarCompat;->removeViewAt(I)V

    .line 55
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0
.end method


# virtual methods
.method public inActionMode()Z
    .locals 1

    .prologue
    .line 69
    iget-boolean v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    return v0
.end method

.method public loadMenu(Landroid/app/Activity;IZ)V
    .locals 17
    .param p1, "activityA"    # Landroid/app/Activity;
    .param p2, "menuResIdA"    # I
    .param p3, "actionModeA"    # Z

    .prologue
    .line 73
    move-object/from16 v0, p1

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    .line 74
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/app/ActionBarCompat;->menuResId:I

    .line 75
    move/from16 v0, p3

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    .line 78
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    invoke-virtual {v14}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    .line 79
    .local v12, "res":Landroid/content/res/Resources;
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    if-eqz v14, :cond_0

    .line 80
    const v14, 0x7f020018

    invoke-virtual {v12, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/app/ActionBarCompat;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 86
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/ActionBarCompat;->clear()V

    .line 89
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    move-object/from16 v0, p0

    iget v15, v0, Lcom/cerience/reader/app/ActionBarCompat;->menuResId:I

    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    move/from16 v16, v0

    invoke-static/range {v14 .. v16}, Lcom/cerience/reader/app/ActionBarHelper;->getActionMenuItems(Landroid/app/Activity;IZ)Ljava/util/Vector;

    move-result-object v14

    move-object/from16 v0, p0

    iput-object v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->items:Ljava/util/Vector;

    .line 90
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    .line 91
    .local v4, "btns":Ljava/util/Vector;, "Ljava/util/Vector<Landroid/widget/ImageButton;>;"
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    invoke-static {v14}, Lcom/cerience/reader/app/ActionBarHelper;->isOverflowMenuAvailable(Z)Z

    move-result v5

    .line 92
    .local v5, "canOverflow":Z
    const/4 v14, 0x0

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    .line 93
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->items:Ljava/util/Vector;

    invoke-virtual {v14}, Ljava/util/Vector;->size()I

    move-result v14

    if-lt v7, v14, :cond_1

    .line 129
    const v14, 0x7f07001e

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/app/ActionBarCompat;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 130
    .local v2, "backBtn":Landroid/view/View;
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    if-nez v14, :cond_4

    invoke-static {}, Lcom/cerience/reader/app/ActionBarHelper;->isBackButtonDesireable()Z

    move-result v14

    if-eqz v14, :cond_4

    const/4 v14, 0x0

    :goto_2
    invoke-virtual {v2, v14}, Landroid/view/View;->setVisibility(I)V

    .line 131
    new-instance v14, Lcom/cerience/reader/app/ActionBarCompat$3;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Lcom/cerience/reader/app/ActionBarCompat$3;-><init>(Lcom/cerience/reader/app/ActionBarCompat;)V

    invoke-virtual {v2, v14}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    const v14, 0x7f07001c

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/app/ActionBarCompat;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageButton;

    .line 142
    .local v6, "doneBtn":Landroid/widget/ImageButton;
    const v14, 0x7f07001d

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/app/ActionBarCompat;->findViewById(I)Landroid/view/View;

    move-result-object v13

    .line 143
    .local v13, "sepView":Landroid/view/View;
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    if-eqz v14, :cond_5

    const/4 v14, 0x0

    :goto_3
    invoke-virtual {v6, v14}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 144
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    if-eqz v14, :cond_6

    const/4 v14, 0x0

    :goto_4
    invoke-virtual {v13, v14}, Landroid/view/View;->setVisibility(I)V

    .line 145
    new-instance v14, Lcom/cerience/reader/app/ActionBarCompat$4;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Lcom/cerience/reader/app/ActionBarCompat$4;-><init>(Lcom/cerience/reader/app/ActionBarCompat;)V

    invoke-virtual {v6, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    const v14, 0x7f070022

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/app/ActionBarCompat;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageButton;

    .line 159
    .local v11, "overflowBtn":Landroid/widget/ImageButton;
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    if-lez v14, :cond_7

    const/4 v14, 0x0

    :goto_5
    invoke-virtual {v11, v14}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 160
    new-instance v14, Lcom/cerience/reader/app/ActionBarCompat$5;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Lcom/cerience/reader/app/ActionBarCompat$5;-><init>(Lcom/cerience/reader/app/ActionBarCompat;)V

    invoke-virtual {v11, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    const v9, 0x7f070022

    .line 169
    .local v9, "lastId":I
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v14

    add-int/lit8 v7, v14, -0x1

    :goto_6
    if-gez v7, :cond_8

    .line 183
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/ActionBarCompat;->requestLayout()V

    .line 184
    return-void

    .line 82
    .end local v2    # "backBtn":Landroid/view/View;
    .end local v4    # "btns":Ljava/util/Vector;, "Ljava/util/Vector<Landroid/widget/ImageButton;>;"
    .end local v5    # "canOverflow":Z
    .end local v6    # "doneBtn":Landroid/widget/ImageButton;
    .end local v7    # "i":I
    .end local v9    # "lastId":I
    .end local v11    # "overflowBtn":Landroid/widget/ImageButton;
    .end local v13    # "sepView":Landroid/view/View;
    :cond_0
    const v14, 0x7f06000a

    invoke-virtual {v12, v14}, Landroid/content/res/Resources;->getColor(I)I

    move-result v14

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/app/ActionBarCompat;->setBackgroundColor(I)V

    goto/16 :goto_0

    .line 94
    .restart local v4    # "btns":Ljava/util/Vector;, "Ljava/util/Vector<Landroid/widget/ImageButton;>;"
    .restart local v5    # "canOverflow":Z
    .restart local v7    # "i":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->items:Ljava/util/Vector;

    invoke-virtual {v14, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 95
    .local v8, "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    invoke-virtual {v8}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getShownAsAction()Z

    move-result v14

    if-eqz v14, :cond_3

    .line 96
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    invoke-static {v14}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v14

    const v15, 0x7f03000d

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-virtual {v14, v15, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageButton;

    .line 97
    .local v3, "btn":Landroid/widget/ImageButton;
    new-instance v14, Lcom/cerience/reader/app/ActionBarCompat$1;

    move-object/from16 v0, p0

    invoke-direct {v14, v0, v8}, Lcom/cerience/reader/app/ActionBarCompat$1;-><init>(Lcom/cerience/reader/app/ActionBarCompat;Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;)V

    invoke-virtual {v3, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    new-instance v14, Lcom/cerience/reader/app/ActionBarCompat$2;

    move-object/from16 v0, p0

    invoke-direct {v14, v0, v3, v8}, Lcom/cerience/reader/app/ActionBarCompat$2;-><init>(Lcom/cerience/reader/app/ActionBarCompat;Landroid/widget/ImageButton;Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;)V

    invoke-virtual {v3, v14}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 118
    invoke-virtual {v8}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getItemId()I

    move-result v14

    invoke-virtual {v3, v14}, Landroid/widget/ImageButton;->setId(I)V

    .line 119
    invoke-virtual {v8}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v3, v14}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 120
    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/app/ActionBarCompat;->addView(Landroid/view/View;)V

    .line 121
    invoke-virtual {v4, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 93
    .end local v3    # "btn":Landroid/widget/ImageButton;
    :cond_2
    :goto_7
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    .line 122
    :cond_3
    if-eqz v5, :cond_2

    .line 124
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p0

    iput v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    goto :goto_7

    .line 130
    .end local v8    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    .restart local v2    # "backBtn":Landroid/view/View;
    :cond_4
    const/16 v14, 0x8

    goto/16 :goto_2

    .line 143
    .restart local v6    # "doneBtn":Landroid/widget/ImageButton;
    .restart local v13    # "sepView":Landroid/view/View;
    :cond_5
    const/16 v14, 0x8

    goto/16 :goto_3

    .line 144
    :cond_6
    const/16 v14, 0x8

    goto/16 :goto_4

    .line 159
    .restart local v11    # "overflowBtn":Landroid/widget/ImageButton;
    :cond_7
    const/16 v14, 0x8

    goto/16 :goto_5

    .line 170
    .restart local v9    # "lastId":I
    :cond_8
    invoke-virtual {v4, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageButton;

    .line 172
    .restart local v3    # "btn":Landroid/widget/ImageButton;
    invoke-virtual {v3}, Landroid/widget/ImageButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    check-cast v10, Landroid/widget/RelativeLayout$LayoutParams;

    .line 173
    .local v10, "lp":Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v14

    add-int/lit8 v14, v14, -0x1

    if-ne v7, v14, :cond_9

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    if-nez v14, :cond_9

    .line 176
    const/16 v14, 0xb

    invoke-virtual {v10, v14}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 180
    :goto_8
    invoke-virtual {v3, v10}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    invoke-virtual {v3}, Landroid/widget/ImageButton;->getId()I

    move-result v9

    .line 169
    add-int/lit8 v7, v7, -0x1

    goto/16 :goto_6

    .line 178
    :cond_9
    const/4 v14, 0x0

    invoke-virtual {v10, v14, v9}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_8
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 188
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 190
    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 191
    .local v0, "lp":Landroid/view/ViewGroup$LayoutParams;
    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1}, Lcom/cerience/reader/app/Utils;->getBarSize(Landroid/app/Activity;)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 192
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ActionBarCompat;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->isShown()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 197
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    if-eqz v1, :cond_0

    .line 198
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v1}, Landroid/widget/PopupMenu;->dismiss()V

    .line 200
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_1

    .line 201
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 205
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    iget v2, p0, Lcom/cerience/reader/app/ActionBarCompat;->menuResId:I

    iget-boolean v3, p0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    invoke-virtual {p0, v1, v2, v3}, Lcom/cerience/reader/app/ActionBarCompat;->loadMenu(Landroid/app/Activity;IZ)V

    .line 207
    :cond_2
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 7
    .param p1, "changed"    # Z
    .param p2, "l"    # I
    .param p3, "t"    # I
    .param p4, "r"    # I
    .param p5, "b"    # I

    .prologue
    const/4 v6, 0x4

    .line 211
    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    .line 214
    const v4, 0x7f070021

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/ActionBarCompat;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 215
    .local v3, "titleView":Landroid/view/View;
    iget-boolean v4, p0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    if-eqz v4, :cond_0

    .line 216
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 228
    :goto_0
    return-void

    .line 219
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->getChildCount()I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/cerience/reader/app/ActionBarCompat;->indexOfChild(Landroid/view/View;)I

    move-result v5

    sub-int/2addr v4, v5

    add-int/lit8 v1, v4, -0x1

    .line 220
    .local v1, "itemCount":I
    iget-object v4, p0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/cerience/reader/app/ActionBarHelper;->getAvailableWidth(Landroid/app/Activity;)I

    move-result v0

    .line 221
    .local v0, "availWidth":I
    iget-object v4, p0, Lcom/cerience/reader/app/ActionBarCompat;->activity:Landroid/app/Activity;

    invoke-static {v4}, Lcom/cerience/reader/app/ActionBarHelper;->getActionItemWidth(Landroid/app/Activity;)I

    move-result v2

    .line 222
    .local v2, "itemWidth":I
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v4

    mul-int v5, v2, v1

    sub-int v5, v0, v5

    if-lt v4, v5, :cond_1

    .line 223
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 225
    :cond_1
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public show(Z)Z
    .locals 6
    .param p1, "show"    # Z

    .prologue
    const/16 v3, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 232
    if-nez p1, :cond_0

    .line 233
    iput-boolean v2, p0, Lcom/cerience/reader/app/ActionBarCompat;->actionMode:Z

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    if-eqz v0, :cond_1

    .line 237
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {v0}, Landroid/view/animation/AlphaAnimation;->cancel()V

    .line 240
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->getVisibility()I

    move-result v0

    if-eq v0, v3, :cond_3

    :cond_2
    if-nez p1, :cond_7

    invoke-virtual {p0}, Lcom/cerience/reader/app/ActionBarCompat;->getVisibility()I

    move-result v0

    if-nez v0, :cond_7

    .line 242
    :cond_3
    new-instance v4, Landroid/view/animation/AlphaAnimation;

    if-eqz p1, :cond_4

    move v0, v2

    :goto_0
    int-to-float v5, v0

    if-eqz p1, :cond_5

    move v0, v1

    :goto_1
    int-to-float v0, v0

    invoke-direct {v4, v5, v0}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object v4, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    .line 243
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    const-wide/16 v4, 0x12c

    invoke-virtual {v0, v4, v5}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 244
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    new-instance v4, Lcom/cerience/reader/app/ActionBarCompat$6;

    invoke-direct {v4, p0}, Lcom/cerience/reader/app/ActionBarCompat$6;-><init>(Lcom/cerience/reader/app/ActionBarCompat;)V

    invoke-virtual {v0, v4}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 258
    iget-object v0, p0, Lcom/cerience/reader/app/ActionBarCompat;->anim:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ActionBarCompat;->startAnimation(Landroid/view/animation/Animation;)V

    .line 259
    if-eqz p1, :cond_6

    :goto_2
    invoke-virtual {p0, v2}, Lcom/cerience/reader/app/ActionBarCompat;->setVisibility(I)V

    .line 262
    :goto_3
    return v1

    :cond_4
    move v0, v1

    .line 242
    goto :goto_0

    :cond_5
    move v0, v2

    goto :goto_1

    :cond_6
    move v2, v3

    .line 259
    goto :goto_2

    :cond_7
    move v1, v2

    .line 262
    goto :goto_3
.end method

.method public showOverflowMenu(Landroid/app/Activity;I)V
    .locals 8
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "menuResId"    # I

    .prologue
    .line 266
    iget v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    if-lez v6, :cond_1

    .line 267
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0xb

    if-lt v6, v7, :cond_3

    .line 269
    new-instance v6, Landroid/widget/PopupMenu;

    const v7, 0x7f070022

    invoke-virtual {p0, v7}, Lcom/cerience/reader/app/ActionBarCompat;->findViewById(I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v6, p1, v7}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    .line 270
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v6}, Landroid/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v6

    iget-object v7, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v7}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v7

    invoke-virtual {v6, p2, v7}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 273
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->items:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .local v3, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 281
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v6}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 284
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    new-instance v7, Lcom/cerience/reader/app/ActionBarCompat$7;

    invoke-direct {v7, p0, p1}, Lcom/cerience/reader/app/ActionBarCompat$7;-><init>(Lcom/cerience/reader/app/ActionBarCompat;Landroid/app/Activity;)V

    invoke-virtual {v6, v7}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 292
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v6}, Landroid/widget/PopupMenu;->show()V

    .line 320
    .end local v3    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    :cond_1
    :goto_1
    return-void

    .line 274
    .restart local v3    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 275
    .local v4, "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    invoke-virtual {v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getShownAsAction()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 276
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowMenu:Landroid/widget/PopupMenu;

    invoke-virtual {v6}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v6

    invoke-virtual {v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getItemId()I

    move-result v7

    invoke-interface {v6, v7}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v6, v7}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 295
    .end local v3    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    .end local v4    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    :cond_3
    iget v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    new-array v2, v6, [I

    .line 296
    .local v2, "ids":[I
    iget v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowCount:I

    new-array v5, v6, [Ljava/lang/CharSequence;

    .line 297
    .local v5, "titles":[Ljava/lang/CharSequence;
    const/4 v1, 0x0

    .line 298
    .local v1, "i":I
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->items:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .restart local v3    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;>;"
    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_5

    .line 308
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 309
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    new-instance v6, Lcom/cerience/reader/app/ActionBarCompat$8;

    invoke-direct {v6, p0, p1, v2}, Lcom/cerience/reader/app/ActionBarCompat$8;-><init>(Lcom/cerience/reader/app/ActionBarCompat;Landroid/app/Activity;[I)V

    invoke-virtual {v0, v5, v6}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 316
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v6

    iput-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowDialog:Landroid/app/AlertDialog;

    .line 317
    iget-object v6, p0, Lcom/cerience/reader/app/ActionBarCompat;->overflowDialog:Landroid/app/AlertDialog;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    goto :goto_1

    .line 299
    .end local v0    # "builder":Landroid/app/AlertDialog$Builder;
    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;

    .line 300
    .restart local v4    # "item":Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;
    invoke-virtual {v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getShownAsAction()Z

    move-result v6

    if-nez v6, :cond_4

    .line 301
    invoke-virtual {v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getItemId()I

    move-result v6

    aput v6, v2, v1

    .line 302
    invoke-virtual {v4}, Lcom/cerience/reader/app/ActionBarHelper$ActionMenuItem;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    aput-object v6, v5, v1

    .line 303
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method
