.class Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;
.super Landroid/view/View;
.source "ColorPickerDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ColorPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ColorButton"
.end annotation


# instance fields
.field protected color:I

.field final synthetic this$0:Lcom/cerience/reader/app/ColorPickerDialog;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/app/ColorPickerDialog;Landroid/content/Context;I)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "color"    # I

    .prologue
    const/4 v0, 0x1

    .line 107
    iput-object p1, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    .line 108
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 109
    iput p3, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->color:I

    .line 110
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->setFocusable(Z)V

    .line 111
    invoke-virtual {p0, v0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->setFocusableInTouchMode(Z)V

    .line 112
    return-void
.end method

.method private select()V
    .locals 2

    .prologue
    .line 174
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    iget v1, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->color:I

    invoke-static {v0, v1}, Lcom/cerience/reader/app/ColorPickerDialog;->access$2(Lcom/cerience/reader/app/ColorPickerDialog;I)V

    .line 175
    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->requestFocus()Z

    .line 176
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->access$3(Lcom/cerience/reader/app/ColorPickerDialog;)Landroid/widget/TableLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TableLayout;->invalidate()V

    .line 177
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-virtual {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->onColorSelected()V

    .line 178
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v5, 0x0

    const/high16 v4, 0x40a00000    # 5.0f

    .line 116
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 117
    .local v0, "p":Landroid/graphics/Paint;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 118
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v1, v5, v5, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 119
    .local v1, "r":Landroid/graphics/RectF;
    invoke-virtual {v1, v7, v7}, Landroid/graphics/RectF;->inset(FF)V

    .line 122
    iget v2, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->color:I

    iget-object v3, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v3}, Lcom/cerience/reader/app/ColorPickerDialog;->access$0(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 123
    const/16 v2, -0x6700

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    const/high16 v2, 0x41000000    # 8.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 125
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 126
    invoke-virtual {p1, v1, v4, v4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 130
    :cond_0
    iget v2, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->color:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 131
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 132
    invoke-virtual {p1, v1, v4, v4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 135
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 136
    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 137
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 138
    invoke-virtual {p1, v1, v4, v4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 141
    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->hasFocus()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 142
    const/16 v2, -0x3400

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 144
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 145
    invoke-virtual {p1, v1, v4, v4, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 147
    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 151
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v0

    iget-object v1, p0, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/ColorPickerDialog;->access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->setMeasuredDimension(II)V

    .line 152
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v0, 0x1

    .line 164
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_1

    .line 165
    invoke-direct {p0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->select()V

    .line 170
    :cond_0
    :goto_0
    return v0

    .line 166
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_0

    .line 168
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 156
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 157
    invoke-direct {p0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;->select()V

    .line 159
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
