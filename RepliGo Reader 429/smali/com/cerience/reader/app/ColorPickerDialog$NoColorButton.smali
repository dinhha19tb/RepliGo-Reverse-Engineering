.class Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;
.super Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;
.source "ColorPickerDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/ColorPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NoColorButton"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/ColorPickerDialog;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/ColorPickerDialog;Landroid/content/Context;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 186
    iput-object p1, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    .line 187
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/cerience/reader/app/ColorPickerDialog$ColorButton;-><init>(Lcom/cerience/reader/app/ColorPickerDialog;Landroid/content/Context;I)V

    .line 188
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v11, 0x0

    const/high16 v4, 0x3fc00000    # 1.5f

    const/high16 v10, 0x40a00000    # 5.0f

    .line 192
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 193
    .local v5, "p":Landroid/graphics/Paint;
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 194
    new-instance v7, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v7, v11, v11, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 195
    .local v7, "r":Landroid/graphics/RectF;
    invoke-virtual {v7, v13, v13}, Landroid/graphics/RectF;->inset(FF)V

    .line 198
    const/high16 v0, -0x1000000

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 199
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 200
    invoke-virtual {p1, v7, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 203
    iget v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->color:I

    iget-object v1, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/ColorPickerDialog;->access$0(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 204
    const/16 v0, -0x6700

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    const/high16 v0, 0x41000000    # 8.0f

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 206
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 207
    invoke-virtual {p1, v7, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 211
    :cond_0
    const v0, -0x333334

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 212
    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 213
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 214
    invoke-virtual {p1, v7, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 217
    const/4 v0, -0x1

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 218
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 219
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 220
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 221
    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    neg-float v0, v0

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v1

    sub-float/2addr v0, v1

    div-float/2addr v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v9, v0, 0x1

    .line 222
    .local v9, "textDy":I
    const-string v0, "No Color"

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    int-to-float v3, v9

    add-float/2addr v2, v3

    invoke-virtual {p1, v0, v1, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 225
    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x6

    int-to-float v8, v0

    .line 226
    .local v8, "right":F
    new-instance v6, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v0

    int-to-float v0, v0

    sub-float v0, v8, v0

    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {v6, v0, v11, v8, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 227
    .local v6, "iconR":Landroid/graphics/RectF;
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v6, v13, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 230
    const/4 v0, -0x1

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 231
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 232
    invoke-virtual {p1, v6, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 235
    const/high16 v0, -0x10000

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 236
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 237
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 238
    iget v0, v6, Landroid/graphics/RectF;->left:F

    add-float v1, v0, v4

    iget v0, v6, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v0, v4

    iget v0, v6, Landroid/graphics/RectF;->right:F

    sub-float v3, v0, v4

    iget v0, v6, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 241
    invoke-virtual {p0}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 242
    const/16 v0, -0x3400

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 243
    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 244
    invoke-virtual {p1, v7, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 246
    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 2
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 251
    iget-object v0, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v0}, Lcom/cerience/reader/app/ColorPickerDialog;->access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    iget-object v1, p0, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->this$0:Lcom/cerience/reader/app/ColorPickerDialog;

    invoke-static {v1}, Lcom/cerience/reader/app/ColorPickerDialog;->access$1(Lcom/cerience/reader/app/ColorPickerDialog;)I

    move-result v1

    add-int/lit8 v1, v1, 0xc

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/ColorPickerDialog$NoColorButton;->setMeasuredDimension(II)V

    .line 252
    return-void
.end method
