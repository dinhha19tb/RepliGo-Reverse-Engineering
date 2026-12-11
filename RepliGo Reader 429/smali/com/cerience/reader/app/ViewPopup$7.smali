.class Lcom/cerience/reader/app/ViewPopup$7;
.super Ljava/lang/Object;
.source "ViewPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cerience/reader/app/ViewPopup;-><init>(Landroid/app/Activity;Lcom/cerience/reader/app/RenderView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ViewPopup;

.field private final synthetic val$autoCheckBox:Landroid/widget/CheckBox;

.field private final synthetic val$brightnessSeekBar:Landroid/widget/SeekBar;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ViewPopup;Landroid/widget/SeekBar;Landroid/widget/CheckBox;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/cerience/reader/app/ViewPopup$7;->this$0:Lcom/cerience/reader/app/ViewPopup;

    iput-object p2, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    iput-object p3, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$autoCheckBox:Landroid/widget/CheckBox;

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v6, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 139
    iget-object v5, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v5}, Landroid/widget/SeekBar;->isEnabled()Z

    move-result v5

    if-nez v5, :cond_0

    .line 140
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v5

    if-nez v5, :cond_0

    .line 142
    new-array v2, v6, [I

    .line 143
    .local v2, "viewLoc":[I
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 144
    new-array v0, v6, [I

    .line 145
    .local v0, "barLoc":[I
    iget-object v5, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v5, v0}, Landroid/widget/SeekBar;->getLocationOnScreen([I)V

    .line 146
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    aget v6, v2, v10

    int-to-float v6, v6

    add-float v3, v5, v6

    .line 147
    .local v3, "x":F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    aget v6, v2, v11

    int-to-float v6, v6

    add-float v4, v5, v6

    .line 148
    .local v4, "y":F
    new-instance v1, Landroid/graphics/RectF;

    aget v5, v0, v10

    int-to-float v5, v5

    aget v6, v0, v11

    int-to-float v6, v6

    .line 149
    aget v7, v0, v10

    iget-object v8, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v8}, Landroid/widget/SeekBar;->getWidth()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    .line 150
    aget v8, v0, v11

    iget-object v9, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v9}, Landroid/widget/SeekBar;->getHeight()I

    move-result v9

    add-int/2addr v8, v9

    int-to-float v8, v8

    .line 148
    invoke-direct {v1, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 151
    .local v1, "rect":Landroid/graphics/RectF;
    invoke-virtual {v1, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 153
    iget-object v5, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$autoCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v5, v10}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 154
    iget-object v5, p0, Lcom/cerience/reader/app/ViewPopup$7;->val$brightnessSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v5, v11}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 158
    .end local v0    # "barLoc":[I
    .end local v1    # "rect":Landroid/graphics/RectF;
    .end local v2    # "viewLoc":[I
    .end local v3    # "x":F
    .end local v4    # "y":F
    :cond_0
    return v10
.end method
