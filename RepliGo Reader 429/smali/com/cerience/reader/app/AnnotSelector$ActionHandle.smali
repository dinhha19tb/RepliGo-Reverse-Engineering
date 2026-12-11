.class Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
.super Ljava/lang/Object;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ActionHandle"
.end annotation


# static fields
.field protected static final ACTION_MOVE:I = 0x2

.field protected static final ACTION_NONE:I = 0x0

.field protected static final ACTION_RESIZE:I = 0x1

.field protected static final POS_MIDDLE_CENTER:I = 0x0

.field protected static final POS_NONE:I = -0x1

.field protected static final POS_X1:I = 0x7

.field protected static final POS_X1Y1:I = 0x1

.field protected static final POS_X1Y2:I = 0x4

.field protected static final POS_X2:I = 0x8

.field protected static final POS_X2Y1:I = 0x3

.field protected static final POS_X2Y2:I = 0x2

.field protected static final POS_Y1:I = 0x5

.field protected static final POS_Y2:I = 0x6

.field protected static final QO_OFFSET:I = 0x4

.field private static final SELECTION_HANDLE_RADIUS:I = 0x18


# instance fields
.field protected action:I

.field protected bitmap:Landroid/graphics/Bitmap;

.field protected devPoint:Landroid/graphics/Point;

.field protected endColor:I

.field protected position:I

.field protected rv:Lcom/cerience/reader/app/RenderView;

.field protected startColor:I

.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;IILcom/cerience/reader/render/XYRect;Landroid/graphics/Bitmap;)V
    .locals 1
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "position"    # I
    .param p4, "action"    # I
    .param p5, "devRect"    # Lcom/cerience/reader/render/XYRect;
    .param p6, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 234
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 235
    iput-object p2, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    .line 236
    iput p3, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->position:I

    .line 237
    iput p4, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->action:I

    .line 238
    iput-object p6, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    .line 239
    invoke-virtual {p0, p5}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->calcPoint(Lcom/cerience/reader/render/XYRect;)Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    .line 240
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->assignColors()V

    .line 241
    return-void
.end method


# virtual methods
.method assignColors()V
    .locals 1

    .prologue
    .line 252
    const v0, -0x9f3513

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->startColor:I

    .line 253
    const v0, -0xe66f30

    iput v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->endColor:I

    .line 254
    return-void
.end method

.method protected calcPoint(Lcom/cerience/reader/render/XYRect;)Landroid/graphics/Point;
    .locals 4
    .param p1, "r"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 258
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->position:I

    packed-switch v0, :pswitch_data_0

    .line 278
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 260
    :pswitch_0
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 262
    :pswitch_1
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 264
    :pswitch_2
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 266
    :pswitch_3
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 268
    :pswitch_4
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 270
    :pswitch_5
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 272
    :pswitch_6
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    .line 274
    :pswitch_7
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto/16 :goto_0

    .line 276
    :pswitch_8
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    goto/16 :goto_0

    .line 258
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method protected distance(II)I
    .locals 4
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 344
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    sub-int v0, v2, p1

    .line 345
    .local v0, "dx":I
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    sub-int v1, v2, p2

    .line 347
    .local v1, "dy":I
    mul-int v2, v0, v0

    mul-int v3, v1, v1

    add-int/2addr v2, v3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-int v2, v2

    return v2
.end method

.method draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "screenRect"    # Landroid/graphics/Rect;
    .param p3, "sizeForMinHandle"    # Z

    .prologue
    .line 351
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1

    .line 352
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14}, Landroid/graphics/Paint;-><init>()V

    .line 353
    .local v14, "paint":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/lit8 v11, v4, 0x2

    .line 354
    .local v11, "dx":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    div-int/lit8 v12, v4, 0x2

    .line 355
    .local v12, "dy":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    iget v7, v7, Landroid/graphics/Point;->y:I

    int-to-float v7, v7

    invoke-virtual {v4, v5, v6, v7}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v16

    .line 356
    .local v16, "screenPt":Landroid/graphics/Point;
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->offsetScreenPoint(Landroid/graphics/Point;)V

    .line 357
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    move-object/from16 v0, v16

    iget v5, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v5, v11

    int-to-float v5, v5

    move-object/from16 v0, v16

    iget v6, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v6, v12

    int-to-float v6, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v4, v5, v6, v14}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 391
    .end local v11    # "dx":I
    .end local v12    # "dy":I
    .end local v14    # "paint":Landroid/graphics/Paint;
    .end local v16    # "screenPt":Landroid/graphics/Point;
    :cond_0
    :goto_0
    return-void

    .line 358
    :cond_1
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->position:I

    if-eqz v4, :cond_0

    .line 360
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getScreenDimen(Landroid/graphics/Rect;Z)I

    move-result v10

    .line 361
    .local v10, "dimen":I
    int-to-float v4, v10

    const/high16 v5, 0x40a00000    # 5.0f

    div-float v17, v4, v5

    .line 362
    .local v17, "shadowSize":F
    const/high16 v4, 0x40000000    # 2.0f

    move/from16 v0, v17

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v17

    .line 365
    const/4 v3, 0x0

    .line 366
    .local v3, "gradient":Landroid/graphics/Shader;
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13}, Landroid/graphics/Paint;-><init>()V

    .line 367
    .local v13, "fillPaint":Landroid/graphics/Paint;
    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 368
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->endColor:I

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 369
    const/4 v4, 0x1

    invoke-virtual {v13, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 371
    new-instance v18, Landroid/graphics/Paint;

    invoke-direct/range {v18 .. v18}, Landroid/graphics/Paint;-><init>()V

    .line 373
    .local v18, "strokePaint":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->endColor:I

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 375
    const/4 v4, 0x0

    const v5, -0x9f9fa0

    move-object/from16 v0, v18

    move/from16 v1, v17

    move/from16 v2, v17

    invoke-virtual {v0, v1, v4, v2, v5}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 376
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 377
    const/4 v4, 0x1

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 379
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget v5, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    iget v7, v7, Landroid/graphics/Point;->y:I

    int-to-float v7, v7

    invoke-virtual {v4, v5, v6, v7}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v16

    .line 380
    .restart local v16    # "screenPt":Landroid/graphics/Point;
    new-instance v3, Landroid/graphics/RadialGradient;

    .end local v3    # "gradient":Landroid/graphics/Shader;
    move-object/from16 v0, v16

    iget v4, v0, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    move-object/from16 v0, v16

    iget v5, v0, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    .line 381
    int-to-float v6, v10

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->startColor:I

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->endColor:I

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 380
    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 382
    .restart local v3    # "gradient":Landroid/graphics/Shader;
    invoke-virtual {v13, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 387
    new-instance v15, Landroid/graphics/RectF;

    move-object/from16 v0, v16

    iget v4, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v10

    int-to-float v4, v4

    move-object/from16 v0, v16

    iget v5, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v5, v10

    int-to-float v5, v5

    move-object/from16 v0, v16

    iget v6, v0, Landroid/graphics/Point;->x:I

    add-int/2addr v6, v10

    int-to-float v6, v6

    move-object/from16 v0, v16

    iget v7, v0, Landroid/graphics/Point;->y:I

    add-int/2addr v7, v10

    int-to-float v7, v7

    invoke-direct {v15, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 388
    .local v15, "rectF":Landroid/graphics/RectF;
    const/high16 v4, 0x3fc00000    # 1.5f

    const/high16 v5, 0x3fc00000    # 1.5f

    move-object/from16 v0, p1

    move-object/from16 v1, v18

    invoke-virtual {v0, v15, v4, v5, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 389
    const/high16 v4, 0x3fc00000    # 1.5f

    const/high16 v5, 0x3fc00000    # 1.5f

    move-object/from16 v0, p1

    invoke-virtual {v0, v15, v4, v5, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_0
.end method

.method getAction()I
    .locals 1

    .prologue
    .line 248
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->action:I

    return v0
.end method

.method protected getDevDimen(Lcom/cerience/reader/render/XYRect;Z)I
    .locals 7
    .param p1, "devRect"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "clip"    # Z

    .prologue
    const/4 v6, 0x0

    .line 321
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget v1, v5, Lcom/cerience/reader/app/RenderState;->pageNum:I

    .line 322
    .local v1, "pageNum":I
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v1, p1}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v3

    .line 323
    .local v3, "screenR":Landroid/graphics/Rect;
    invoke-virtual {p0, v3, p2}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getScreenDimen(Landroid/graphics/Rect;Z)I

    move-result v2

    .line 324
    .local v2, "radius":I
    new-instance v4, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v4, v6, v6, v2, v2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 325
    .local v4, "screenRect":Lcom/cerience/reader/render/XYRect;
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5, v1, v4}, Lcom/cerience/reader/app/RenderView;->getPageRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v0

    .line 326
    .local v0, "devR":Landroid/graphics/Rect;
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    return v5
.end method

.method getPosition()I
    .locals 1

    .prologue
    .line 244
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->position:I

    return v0
.end method

.method protected getScreenDimen(Landroid/graphics/Rect;Z)I
    .locals 4
    .param p1, "screenRect"    # Landroid/graphics/Rect;
    .param p2, "clip"    # Z

    .prologue
    .line 330
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 331
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    .line 339
    :goto_0
    return v2

    .line 333
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getScreenDPI()I

    move-result v2

    div-int/lit8 v1, v2, 0x18

    .line 336
    .local v1, "radius":I
    if-eqz p2, :cond_1

    .line 337
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    div-int/lit8 v0, v2, 0x4

    .line 339
    .local v0, "maxRadius":I
    :goto_1
    const/4 v2, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_0

    .line 338
    .end local v0    # "maxRadius":I
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/lit8 v0, v2, 0x4

    .restart local v0    # "maxRadius":I
    goto :goto_1
.end method

.method protected offsetScreenPoint(Landroid/graphics/Point;)V
    .locals 1
    .param p1, "pt"    # Landroid/graphics/Point;

    .prologue
    .line 286
    iget v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->position:I

    packed-switch v0, :pswitch_data_0

    .line 318
    :goto_0
    :pswitch_0
    return-void

    .line 290
    :pswitch_1
    iget v0, p1, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 291
    iget v0, p1, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 294
    :pswitch_2
    iget v0, p1, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 295
    iget v0, p1, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 298
    :pswitch_3
    iget v0, p1, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 299
    iget v0, p1, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 302
    :pswitch_4
    iget v0, p1, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 303
    iget v0, p1, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 306
    :pswitch_5
    iget v0, p1, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 309
    :pswitch_6
    iget v0, p1, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 312
    :pswitch_7
    iget v0, p1, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p1, Landroid/graphics/Point;->x:I

    goto :goto_0

    .line 315
    :pswitch_8
    iget v0, p1, Landroid/graphics/Point;->x:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p1, Landroid/graphics/Point;->x:I

    goto :goto_0

    .line 286
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
    .end packed-switch
.end method

.method updatePoint(Lcom/cerience/reader/render/XYRect;)V
    .locals 1
    .param p1, "devRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 282
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->calcPoint(Lcom/cerience/reader/render/XYRect;)Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->devPoint:Landroid/graphics/Point;

    .line 283
    return-void
.end method
