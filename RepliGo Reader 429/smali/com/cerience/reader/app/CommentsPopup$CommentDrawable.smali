.class Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "CommentsPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/CommentsPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CommentDrawable"
.end annotation


# instance fields
.field private color:I

.field private size:I

.field final synthetic this$0:Lcom/cerience/reader/app/CommentsPopup;

.field private type:I


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/CommentsPopup;Landroid/content/Context;II)V
    .locals 1
    .param p2, "ctx"    # Landroid/content/Context;
    .param p3, "type"    # I
    .param p4, "color"    # I

    .prologue
    .line 281
    iput-object p1, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 282
    iput p4, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->color:I

    .line 283
    iput p3, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    .line 284
    const/16 v0, 0x24

    invoke-static {p2, v0}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    .line 285
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 289
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 291
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 292
    .local v5, "paint":Landroid/graphics/Paint;
    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 293
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    div-int/lit8 v0, v0, 0xb

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 294
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 295
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 296
    new-instance v10, Landroid/graphics/Rect;

    const/4 v0, 0x0

    const/4 v1, 0x0

    iget v2, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    iget v3, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    invoke-direct {v10, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 297
    .local v10, "dst":Landroid/graphics/Rect;
    iget-object v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->this$0:Lcom/cerience/reader/app/CommentsPopup;

    iget-object v0, v0, Lcom/cerience/reader/app/CommentsPopup;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    .line 299
    .local v11, "res":Landroid/content/res/Resources;
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xe

    if-eq v0, v1, :cond_0

    .line 300
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xd

    if-eq v0, v1, :cond_0

    .line 301
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xf

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0x10

    if-eq v0, v1, :cond_0

    .line 302
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xc

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    .line 305
    :cond_0
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_2

    .line 306
    const v12, 0x7f020033

    .line 324
    .local v12, "resID":I
    :goto_0
    const/4 v0, -0x1

    if-eq v12, v0, :cond_1

    .line 325
    invoke-static {v11, v12}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 326
    .local v8, "bmOrig":Landroid/graphics/Bitmap;
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x1

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 327
    .local v7, "bmMutable":Landroid/graphics/Bitmap;
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 328
    .local v9, "c":Landroid/graphics/Canvas;
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->color:I

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 329
    const/4 v0, 0x0

    invoke-virtual {p1, v7, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 330
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 331
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 399
    .end local v7    # "bmMutable":Landroid/graphics/Bitmap;
    .end local v8    # "bmOrig":Landroid/graphics/Bitmap;
    .end local v9    # "c":Landroid/graphics/Canvas;
    .end local v12    # "resID":I
    :cond_1
    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 400
    return-void

    .line 307
    :cond_2
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_3

    .line 308
    const v12, 0x7f020035

    .line 309
    .restart local v12    # "resID":I
    goto :goto_0

    .end local v12    # "resID":I
    :cond_3
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    .line 310
    const v12, 0x7f020036

    .line 311
    .restart local v12    # "resID":I
    goto :goto_0

    .end local v12    # "resID":I
    :cond_4
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_5

    .line 312
    const v12, 0x7f020037

    .line 313
    .restart local v12    # "resID":I
    goto :goto_0

    .end local v12    # "resID":I
    :cond_5
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xf

    if-ne v0, v1, :cond_6

    .line 314
    const v12, 0x7f020039

    .line 315
    .restart local v12    # "resID":I
    goto :goto_0

    .end local v12    # "resID":I
    :cond_6
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0x10

    if-ne v0, v1, :cond_7

    .line 316
    const v12, 0x7f02003a

    .line 317
    .restart local v12    # "resID":I
    goto :goto_0

    .end local v12    # "resID":I
    :cond_7
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_8

    .line 318
    const v12, 0x7f02003b

    .line 319
    .restart local v12    # "resID":I
    goto :goto_0

    .end local v12    # "resID":I
    :cond_8
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 320
    const v12, 0x7f02003d

    .line 321
    .restart local v12    # "resID":I
    goto :goto_0

    .line 322
    .end local v12    # "resID":I
    :cond_9
    const/4 v12, -0x1

    .restart local v12    # "resID":I
    goto :goto_0

    .line 333
    .end local v12    # "resID":I
    :cond_a
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_b

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    .line 334
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_b

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_b

    .line 335
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    .line 338
    :cond_b
    const v0, 0x7f02003f

    .line 337
    invoke-static {v11, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 339
    .local v6, "bm":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    invoke-virtual {p1, v6, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 340
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 341
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->color:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 342
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_c

    .line 344
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 345
    :cond_c
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    .line 347
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 348
    const/4 v1, 0x0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    div-int/lit8 v0, v0, 0x4

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x4

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 349
    :cond_d
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_e

    .line 351
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x7

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 352
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 353
    :cond_e
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_f

    .line 355
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 356
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x7

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 357
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x8

    div-int/lit8 v0, v0, 0xb

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 360
    :cond_f
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 362
    .end local v6    # "bm":Landroid/graphics/Bitmap;
    :cond_10
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_11

    .line 365
    const v0, 0x7f020034

    .line 364
    invoke-static {v11, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 366
    .restart local v6    # "bm":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    invoke-virtual {p1, v6, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 367
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_1

    .line 368
    .end local v6    # "bm":Landroid/graphics/Bitmap;
    :cond_11
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0x12

    if-ne v0, v1, :cond_12

    .line 370
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->color:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 371
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0xb

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0xa

    div-int/lit8 v0, v0, 0xb

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x9

    div-int/lit8 v0, v0, 0xb

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0xa

    div-int/lit8 v0, v0, 0xb

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 372
    const/16 v0, 0xff

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 374
    const v0, 0x7f020038

    .line 373
    invoke-static {v11, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 375
    .restart local v6    # "bm":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    invoke-virtual {p1, v6, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 376
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_1

    .line 377
    .end local v6    # "bm":Landroid/graphics/Bitmap;
    :cond_12
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0x11

    if-ne v0, v1, :cond_13

    .line 380
    const v0, 0x7f02003c

    .line 379
    invoke-static {v11, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 381
    .restart local v6    # "bm":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    invoke-virtual {p1, v6, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 382
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 383
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->color:I

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 384
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x16

    int-to-float v1, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x15

    div-int/lit8 v0, v0, 0x16

    int-to-float v2, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x13

    div-int/lit8 v0, v0, 0x16

    int-to-float v3, v0

    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    mul-int/lit8 v0, v0, 0x15

    div-int/lit8 v0, v0, 0x16

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 385
    .end local v6    # "bm":Landroid/graphics/Bitmap;
    :cond_13
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_14

    .line 388
    const v0, 0x7f02003e

    .line 387
    invoke-static {v11, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 389
    .restart local v6    # "bm":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    invoke-virtual {p1, v6, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 390
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_1

    .line 391
    .end local v6    # "bm":Landroid/graphics/Bitmap;
    :cond_14
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->type:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    .line 394
    const v0, 0x7f020040

    .line 393
    invoke-static {v11, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 395
    .restart local v6    # "bm":Landroid/graphics/Bitmap;
    const/4 v0, 0x0

    invoke-virtual {p1, v6, v0, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 396
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    goto/16 :goto_1
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .prologue
    .line 409
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .prologue
    .line 414
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    return v0
.end method

.method public getMinimumHeight()I
    .locals 1

    .prologue
    .line 419
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    return v0
.end method

.method public getMinimumWidth()I
    .locals 1

    .prologue
    .line 424
    iget v0, p0, Lcom/cerience/reader/app/CommentsPopup$CommentDrawable;->size:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    .prologue
    .line 404
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0
    .param p1, "alpha"    # I

    .prologue
    .line 429
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0
    .param p1, "cf"    # Landroid/graphics/ColorFilter;

    .prologue
    .line 433
    return-void
.end method
