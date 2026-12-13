.class public Lcom/cerience/reader/render/RenderContext;
.super Ljava/lang/Object;
.source "RenderContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final ALIGN_HCENTER:I = 0x2

.field public static final ALIGN_LEFT:I = 0x1

.field public static final ALIGN_RIGHT:I = 0x4

.field private static final IMAGESCROLLAMOUNT:I = 0x14

.field public static final LAYOUT_CONTINUOUS:I = 0x1

.field public static final LAYOUT_HORIZONTAL:I = 0x10000

.field public static final LAYOUT_SINGLEPAGE:I = 0x2

.field public static final LAYOUT_VERTICAL:I = 0x20000

.field private static final MARGIN:I = 0x5

.field public static final MINPAGEPAD:I = 0x5

.field private static final STATE_PAUSED:I = 0x0

.field private static final STATE_RUNNING:I = 0x1

.field private static final STATE_STOPPED:I = 0x2

.field public static final ZOOMSCALE:I = 0x64


# instance fields
.field private alignment:I

.field private backColor:I

.field private backDrawable:Landroid/graphics/drawable/Drawable;

.field public bm:Landroid/graphics/Bitmap;

.field private c:Landroid/graphics/Canvas;

.field private cancelled:Z

.field private clipAreas:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/XYRect;",
            ">;"
        }
    .end annotation
.end field

.field private curPageNum:I

.field private curPageReflowSize:I

.field private defPageHeight:I

.field private defPageWidth:I

.field private displayHeight:I

.field private displayWidth:I

.field public hDevDPI:I

.field public hUserDPI:I

.field private lastDevDPI:I

.field private lastNumObjs:I

.field private lastPageNum:I

.field private layout:I

.field public lineLocs:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/LineLocation;",
            ">;"
        }
    .end annotation
.end field

.field private margin:I

.field private maxPageHeight:I

.field private maxPageWidth:I

.field private minPageHeight:I

.field private minPageWidth:I

.field private numPages:I

.field private orientation:I

.field private p:Landroid/graphics/Paint;

.field private pagePadX:I

.field private pagePadY:I

.field private pdfObserver:Lcom/cerience/reader/render/PDFObserver;

.field private pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field public readMode:Z

.field private rotation:I

.field private screenHeight:I

.field private screenRes:I

.field private screenWidth:I

.field private scroll:Lcom/cerience/reader/render/XYPoint;

.field private scrollBarWH:I

.field private scrollRange:Lcom/cerience/reader/render/XYPoint;

.field private state:I

.field private thread:Ljava/lang/Thread;

.field private userRects:[Lcom/cerience/reader/render/XYRect;

.field public vDevDPI:I

.field public vUserDPI:I

.field private validRect:Lcom/cerience/reader/render/XYRect;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/PDFObserver;Lcom/cerience/reader/pdf/CpdfRender;IIIIIIIILandroid/graphics/drawable/Drawable;)V
    .locals 4
    .param p1, "pdfObserverA"    # Lcom/cerience/reader/render/PDFObserver;
    .param p2, "pdfRenderA"    # Lcom/cerience/reader/pdf/CpdfRender;
    .param p3, "displayWidthA"    # I
    .param p4, "displayHeightA"    # I
    .param p5, "screenResA"    # I
    .param p6, "scrollBarWHA"    # I
    .param p7, "rotationA"    # I
    .param p8, "layoutA"    # I
    .param p9, "alignmentA"    # I
    .param p10, "backColorA"    # I
    .param p11, "backDrawableA"    # Landroid/graphics/drawable/Drawable;

    .prologue
    const/4 v3, 0x1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    .line 70
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYPoint;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    .line 84
    const/4 v1, 0x5

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->margin:I

    .line 85
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->orientation:I

    .line 99
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v1}, Lcom/cerience/reader/render/XYRect;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    .line 100
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    .line 103
    const/4 v1, 0x2

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->alignment:I

    .line 104
    const v1, -0x777778

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->backColor:I

    .line 111
    iput-object p1, p0, Lcom/cerience/reader/render/RenderContext;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 112
    iput-object p2, p0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 113
    iput p3, p0, Lcom/cerience/reader/render/RenderContext;->displayWidth:I

    .line 114
    iput p4, p0, Lcom/cerience/reader/render/RenderContext;->displayHeight:I

    .line 115
    iput p5, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    .line 116
    iput p6, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    .line 117
    iput p7, p0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    .line 118
    iput p8, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    .line 119
    iput p9, p0, Lcom/cerience/reader/render/RenderContext;->alignment:I

    .line 120
    const/16 v1, 0x12c

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    .line 123
    invoke-virtual {p0, v3}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 126
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->displayWidth:I

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->displayHeight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 127
    .local v0, "maxWH":I
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    .line 128
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    .line 129
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    .line 130
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 131
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 134
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/CpdfRender;->getCachedNumPages()I

    move-result v1

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    .line 137
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->initUserRects()V

    .line 138
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->calcPagePadding()V

    .line 140
    if-eqz p10, :cond_0

    .line 141
    invoke-virtual {p0, p10}, Lcom/cerience/reader/render/RenderContext;->setBackColor(I)V

    .line 144
    :cond_0
    if-eqz p11, :cond_1

    .line 145
    invoke-virtual {p0, p11}, Lcom/cerience/reader/render/RenderContext;->setBackDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 148
    :cond_1
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->start()V

    .line 149
    return-void
.end method

.method private calcDPI(I)I
    .locals 2
    .param p1, "zoomLevel"    # I

    .prologue
    .line 169
    if-nez p1, :cond_1

    .line 171
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result p1

    .line 182
    :cond_0
    :goto_0
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    mul-int/2addr v1, p1

    div-int/lit16 v0, v1, 0x2710

    .line 183
    .local v0, "dpi":I
    return v0

    .line 172
    .end local v0    # "dpi":I
    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 174
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result p1

    .line 175
    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 177
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcFitHeightZoomLevel()I

    move-result p1

    .line 178
    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    .line 180
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcFitPortraitZoomLevel()I

    move-result p1

    goto :goto_0
.end method

.method private calcDefaultDPI()I
    .locals 1

    .prologue
    .line 152
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcDefaultZoomLevel()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/cerience/reader/render/RenderContext;->calcDPI(I)I

    move-result v0

    return v0
.end method

.method private calcPagePadding()V
    .locals 8

    .prologue
    const/16 v7, 0x28

    const/4 v6, 0x5

    const/4 v5, 0x0

    .line 267
    iget-boolean v3, p0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v3, :cond_2

    .line 268
    iput v5, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    .line 269
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isSinglePageLayout()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 270
    iput v5, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    .line 295
    :goto_0
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->backColor:I

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    if-nez v3, :cond_0

    .line 296
    iput v5, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    .line 297
    :cond_0
    return-void

    .line 271
    :cond_1
    iput v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    goto :goto_0

    .line 273
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isSinglePageLayout()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 277
    invoke-direct {p0, v5}, Lcom/cerience/reader/render/RenderContext;->calcDPI(I)I

    move-result v0

    .line 278
    .local v0, "devDPI":I
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isHorizontalLayout()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 279
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->minPageWidth:I

    mul-int/2addr v3, v0

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int v2, v3, v4

    .line 280
    .local v2, "minDevRectWidth":I
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    sub-int/2addr v3, v2

    div-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    .line 281
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    .line 282
    iput v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    goto :goto_0

    .line 284
    .end local v2    # "minDevRectWidth":I
    :cond_3
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->minPageHeight:I

    mul-int/2addr v3, v0

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    div-int v1, v3, v4

    .line 285
    .local v1, "minDevRectHeight":I
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    .line 286
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    .line 287
    iput v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    goto :goto_0

    .line 290
    .end local v0    # "devDPI":I
    .end local v1    # "minDevRectHeight":I
    :cond_4
    iput v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    iput v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    goto :goto_0
.end method

.method private copyArea(Lcom/cerience/reader/render/XYRect;II)Z
    .locals 7
    .param p1, "region"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "dx"    # I
    .param p3, "dy"    # I

    .prologue
    const/4 v6, 0x0

    .line 402
    invoke-virtual {p1}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v2

    .line 403
    .local v2, "src":Landroid/graphics/Rect;
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 404
    .local v0, "dst":Landroid/graphics/Rect;
    invoke-virtual {v0, p2, p3}, Landroid/graphics/Rect;->offset(II)V

    .line 405
    if-ltz p3, :cond_0

    if-nez p3, :cond_1

    if-gez p2, :cond_1

    .line 407
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v5, v2, v0, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 434
    :goto_0
    const/4 v4, 0x1

    return v4

    .line 408
    :cond_1
    if-nez p3, :cond_3

    if-ltz p2, :cond_3

    .line 410
    iget v4, v2, Landroid/graphics/Rect;->right:I

    iput v4, v2, Landroid/graphics/Rect;->left:I

    .line 411
    iget v4, v0, Landroid/graphics/Rect;->right:I

    iput v4, v0, Landroid/graphics/Rect;->left:I

    .line 413
    :cond_2
    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v4, v5

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 414
    .local v3, "w":I
    iget v4, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v3

    iput v4, v2, Landroid/graphics/Rect;->left:I

    .line 415
    iget v4, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v3

    iput v4, v0, Landroid/graphics/Rect;->left:I

    .line 416
    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v5, v2, v0, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 417
    iget v4, v2, Landroid/graphics/Rect;->left:I

    iput v4, v2, Landroid/graphics/Rect;->right:I

    .line 418
    iget v4, v0, Landroid/graphics/Rect;->left:I

    iput v4, v0, Landroid/graphics/Rect;->right:I

    .line 419
    iget v4, v2, Landroid/graphics/Rect;->left:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 412
    if-gt v4, v5, :cond_2

    goto :goto_0

    .line 422
    .end local v3    # "w":I
    :cond_3
    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    iput v4, v2, Landroid/graphics/Rect;->top:I

    .line 423
    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    iput v4, v0, Landroid/graphics/Rect;->top:I

    .line 425
    :cond_4
    iget v4, v2, Landroid/graphics/Rect;->top:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v4, v5

    invoke-static {p3, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 426
    .local v1, "h":I
    iget v4, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v1

    iput v4, v2, Landroid/graphics/Rect;->top:I

    .line 427
    iget v4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v4, v1

    iput v4, v0, Landroid/graphics/Rect;->top:I

    .line 428
    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v4, v5, v2, v0, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 429
    iget v4, v2, Landroid/graphics/Rect;->top:I

    iput v4, v2, Landroid/graphics/Rect;->bottom:I

    .line 430
    iget v4, v0, Landroid/graphics/Rect;->top:I

    iput v4, v0, Landroid/graphics/Rect;->bottom:I

    .line 431
    iget v4, v2, Landroid/graphics/Rect;->top:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 424
    if-gt v4, v5, :cond_4

    goto :goto_0
.end method

.method private drawBackground(Landroid/graphics/Canvas;II)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "startPageNum"    # I
    .param p3, "endPageNum"    # I

    .prologue
    const/high16 v4, 0x3f800000    # 1.0f

    .line 438
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->isPagePadded()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 439
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 440
    .local v0, "backPath":Landroid/graphics/Path;
    move v2, p2

    .local v2, "pageNum":I
    :goto_0
    if-le v2, p3, :cond_1

    .line 446
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 447
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    neg-int v3, v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    neg-int v4, v4

    int-to-float v4, v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->offset(FF)V

    .line 448
    sget-object v3, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z

    .line 449
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_2

    .line 450
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 452
    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 454
    .end local v0    # "backPath":Landroid/graphics/Path;
    .end local v2    # "pageNum":I
    :cond_0
    return-void

    .line 441
    .restart local v0    # "backPath":Landroid/graphics/Path;
    .restart local v2    # "pageNum":I
    :cond_1
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/render/XYRect;->getRectF()Landroid/graphics/RectF;

    move-result-object v1

    .line 442
    .local v1, "devRectF":Landroid/graphics/RectF;
    iget v3, v1, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v4

    iput v3, v1, Landroid/graphics/RectF;->right:F

    .line 443
    iget v3, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v4

    iput v3, v1, Landroid/graphics/RectF;->bottom:F

    .line 444
    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 440
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 451
    .end local v1    # "devRectF":Landroid/graphics/RectF;
    :cond_2
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->backColor:I

    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_1
.end method

.method private drawBorder(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYRect;Z)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "devRect"    # Lcom/cerience/reader/render/XYRect;
    .param p3, "active"    # Z

    .prologue
    .line 457
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->isPagePadded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 462
    .local v5, "p1":Landroid/graphics/Paint;
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 463
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    neg-int v0, v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 468
    const/high16 v0, -0x1000000

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 469
    iget v0, p2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v7, v0, v1

    .line 470
    .local v7, "right":I
    iget v0, p2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v6, v0, v1

    .line 471
    .local v6, "bottom":I
    iget v0, p2, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v0

    iget v0, p2, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v0

    int-to-float v3, v7

    iget v0, p2, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 472
    int-to-float v1, v7

    iget v0, p2, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v0

    int-to-float v3, v7

    add-int/lit8 v0, v6, 0x1

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 473
    iget v0, p2, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v0

    int-to-float v2, v6

    int-to-float v3, v7

    int-to-float v4, v6

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 474
    iget v0, p2, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v0

    iget v0, p2, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v0

    iget v0, p2, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v0

    add-int/lit8 v0, v6, 0x1

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 477
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 479
    .end local v5    # "p1":Landroid/graphics/Paint;
    .end local v6    # "bottom":I
    .end local v7    # "right":I
    :cond_0
    return-void
.end method

.method private drawReflowAnnotations(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)V
    .locals 24
    .param p1, "clipRect"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "devRect"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 711
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getReflowAnnotationBlocks(I)Ljava/util/Vector;

    move-result-object v21

    .line 712
    .local v21, "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    invoke-virtual/range {v21 .. v21}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 713
    new-instance v1, Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2, v3, v4}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    .line 714
    .local v1, "renderComps":Lcom/cerience/reader/render/RenderComps;
    invoke-virtual/range {v21 .. v21}, Ljava/util/Vector;->size()I

    move-result v16

    .line 715
    .local v16, "numBlocks":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    move/from16 v0, v16

    if-lt v13, v0, :cond_1

    .line 754
    .end local v1    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v13    # "i":I
    .end local v16    # "numBlocks":I
    :cond_0
    return-void

    .line 716
    .restart local v1    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v13    # "i":I
    .restart local v16    # "numBlocks":I
    :cond_1
    move-object/from16 v0, v21

    invoke-virtual {v0, v13}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/cerience/reader/blocker/ReflowBlockObj;

    .line 719
    .local v20, "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v20

    iget v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    move-object/from16 v0, v20

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    move-object/from16 v0, v20

    iget v4, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    move-object/from16 v0, v20

    iget v5, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    new-instance v7, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v7}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    move-object/from16 v6, p1

    invoke-virtual/range {v1 .. v7}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 720
    move-object/from16 v0, v20

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v10

    .local v10, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_2
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_3

    .line 715
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 721
    :cond_3
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    .line 722
    .local v17, "obj":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v2, :cond_6

    move-object/from16 v22, v17

    .line 723
    check-cast v22, Lcom/cerience/reader/blocker/TextLineObj;

    .line 724
    .local v22, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    const/4 v9, 0x0

    .line 726
    .local v9, "curTextObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v23, v0

    .line 727
    .local v23, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_1
    if-eqz v23, :cond_2

    .line 728
    move-object/from16 v0, v23

    iget-object v8, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    .line 729
    .local v8, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_2
    if-nez v8, :cond_4

    .line 736
    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v23, v0

    goto :goto_1

    .line 730
    :cond_4
    iget-object v2, v8, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    if-eq v2, v9, :cond_5

    .line 731
    iget-object v2, v8, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/render/TextObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 732
    iget-object v9, v8, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    .line 734
    :cond_5
    iget-object v8, v8, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    goto :goto_2

    .line 738
    .end local v8    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v9    # "curTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v22    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v23    # "word":Lcom/cerience/reader/blocker/WordObj;
    :cond_6
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/blocker/PathColl;

    if-eqz v2, :cond_7

    move-object/from16 v18, v17

    .line 739
    check-cast v18, Lcom/cerience/reader/blocker/PathColl;

    .line 740
    .local v18, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v18

    iget-object v2, v0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v12

    .local v12, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/PathObj;>;"
    :goto_3
    invoke-interface {v12}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 741
    invoke-interface {v12}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/render/PathObj;

    .line 742
    .local v19, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/PathObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_3

    .line 744
    .end local v12    # "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/PathObj;>;"
    .end local v18    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .end local v19    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_7
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/blocker/ImageColl;

    if-eqz v2, :cond_2

    move-object/from16 v14, v17

    .line 745
    check-cast v14, Lcom/cerience/reader/blocker/ImageColl;

    .line 746
    .local v14, "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    iget-object v2, v14, Lcom/cerience/reader/blocker/ImageColl;->imageObjs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v11

    .local v11, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    :goto_4
    invoke-interface {v11}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 747
    invoke-interface {v11}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/cerience/reader/render/ImageObj;

    .line 748
    .local v15, "imageObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual {v15, v1}, Lcom/cerience/reader/render/ImageObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_4
.end method

.method private initUserRects()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    .line 1206
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    add-int/lit8 v3, v3, 0x1

    new-array v3, v3, [Lcom/cerience/reader/render/XYRect;

    iput-object v3, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    .line 1209
    invoke-virtual {p0, v5, v5}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 1210
    .local v2, "userRect":Lcom/cerience/reader/render/XYRect;
    iget v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->minPageWidth:I

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->defPageWidth:I

    .line 1211
    iget v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->minPageHeight:I

    iput v3, p0, Lcom/cerience/reader/render/RenderContext;->defPageHeight:I

    .line 1214
    const/16 v3, 0xa

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1215
    .local v1, "lastPage":I
    const/4 v0, 0x2

    .local v0, "i":I
    :goto_0
    if-le v0, v1, :cond_0

    .line 1218
    return-void

    .line 1216
    :cond_0
    invoke-virtual {p0, v0, v5}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    .line 1215
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private invalidateScrollRange()V
    .locals 3

    .prologue
    .line 1221
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    const/4 v2, 0x0

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iput v2, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1222
    return-void
.end method

.method private isPagePadded()Z
    .locals 1

    .prologue
    .line 1237
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v0

    if-gtz v0, :cond_0

    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private isScrollRangeValid()Z
    .locals 1

    .prologue
    .line 1264
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private pause()V
    .locals 1

    .prologue
    .line 1276
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    .line 1277
    monitor-enter p0

    .line 1278
    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    .line 1279
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 1277
    monitor-exit p0

    .line 1281
    return-void

    .line 1277
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private render()V
    .locals 70

    .prologue
    .line 1284
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    .line 1285
    const/16 v46, 0x0

    .line 1286
    .local v46, "numObjs":I
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v2, :cond_1

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v60, v0

    .line 1287
    .local v60, "startPageNum":I
    :goto_0
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v2, :cond_2

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v34, v0

    .line 1288
    .local v34, "endPageNum":I
    :goto_1
    move/from16 v50, v60

    .local v50, "pageNum":I
    :goto_2
    move/from16 v0, v50

    move/from16 v1, v34

    if-le v0, v1, :cond_3

    .line 1546
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    if-nez v2, :cond_0

    .line 1548
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->removeAllElements()V

    .line 1549
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;->set(IIII)V

    .line 1550
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    if-eqz v2, :cond_0

    .line 1551
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    const/16 v3, 0xc

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Lcom/cerience/reader/render/PDFObserver;->pdfUpdate(II)V

    .line 1554
    :cond_0
    return-void

    .line 1286
    .end local v34    # "endPageNum":I
    .end local v50    # "pageNum":I
    .end local v60    # "startPageNum":I
    :cond_1
    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/RenderContext;->getFirstVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v60

    goto :goto_0

    .line 1287
    .restart local v60    # "startPageNum":I
    :cond_2
    const/4 v2, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v60

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/RenderContext;->getLastVisiblePage(ILcom/cerience/reader/render/XYPoint;)I

    move-result v34

    goto :goto_1

    .line 1289
    .restart local v34    # "endPageNum":I
    .restart local v50    # "pageNum":I
    :cond_3
    move-object/from16 v0, p0

    move/from16 v1, v50

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v24

    .line 1290
    .local v24, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {v24 .. v24}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v49

    .line 1291
    .local v49, "pageClipRect":Landroid/graphics/Rect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->isPagePadded()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1293
    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, v49

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->inset(II)V

    .line 1295
    :cond_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v2, v2, Lcom/cerience/reader/render/XYPoint;->x:I

    neg-int v2, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    neg-int v3, v3

    move-object/from16 v0, v49

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 1296
    new-instance v8, Lcom/cerience/reader/render/RenderComps;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v0, p0

    invoke-direct {v8, v2, v3, v4, v0}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Lcom/cerience/reader/render/RenderContext;)V

    .line 1298
    .local v8, "renderComps":Lcom/cerience/reader/render/RenderComps;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v28

    .local v28, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :goto_3
    invoke-interface/range {v28 .. v28}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_5

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    if-eqz v2, :cond_7

    .line 1539
    :cond_5
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v0, v50

    if-ne v0, v2, :cond_6

    .line 1540
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    if-nez v2, :cond_22

    .line 1541
    move/from16 v0, v46

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    .line 1288
    :cond_6
    :goto_4
    add-int/lit8 v50, v50, 0x1

    goto/16 :goto_2

    .line 1299
    :cond_7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v58

    .line 1303
    .local v58, "saveCount":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 1306
    new-instance v13, Lcom/cerience/reader/render/XYRect;

    invoke-interface/range {v28 .. v28}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v13, v2}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 1307
    .local v13, "devClipRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    invoke-virtual {v13}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 1308
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, v49

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 1311
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    if-eqz v2, :cond_8

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v2, :cond_c

    .line 1313
    :cond_8
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int v25, v2, v3

    .line 1314
    .local v25, "dx":I
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int v26, v2, v3

    .line 1315
    .local v26, "dy":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move/from16 v0, v25

    int-to-float v3, v0

    move/from16 v0, v26

    int-to-float v4, v0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1316
    move/from16 v0, v25

    neg-int v2, v0

    move/from16 v0, v26

    neg-int v3, v0

    invoke-virtual {v13, v2, v3}, Lcom/cerience/reader/render/XYRect;->translate(II)V

    .line 1350
    .end local v25    # "dx":I
    .end local v26    # "dy":I
    :cond_9
    :goto_5
    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v2, :cond_1e

    .line 1352
    const/16 v20, -0x1

    .line 1353
    .local v20, "backgroundBlockNumber":I
    const/16 v39, -0x1

    .line 1354
    .local v39, "lastGraphicBlockNumber":I
    iget v2, v13, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v68, v2, v3

    .line 1355
    .local v68, "xMax":I
    iget v2, v13, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v69, v2, v3

    .line 1356
    .local v69, "yMax":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, v50

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getReflowBlocks(I)Ljava/util/Vector;

    move-result-object v55

    .line 1357
    .local v55, "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    if-eqz v55, :cond_b

    .line 1358
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v45

    .line 1359
    .local v45, "numLineLocs":I
    const/16 v35, 0x0

    .local v35, "i":I
    :goto_6
    move/from16 v0, v35

    move/from16 v1, v45

    if-ge v0, v1, :cond_a

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    if-eqz v2, :cond_f

    .line 1464
    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v1, v24

    invoke-direct {v0, v13, v1}, Lcom/cerience/reader/render/RenderContext;->drawReflowAnnotations(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/XYRect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1533
    .end local v20    # "backgroundBlockNumber":I
    .end local v35    # "i":I
    .end local v39    # "lastGraphicBlockNumber":I
    .end local v45    # "numLineLocs":I
    .end local v55    # "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .end local v68    # "xMax":I
    .end local v69    # "yMax":I
    :cond_b
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move/from16 v0, v58

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_3

    .line 1317
    :cond_c
    :try_start_1
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v3, 0x5a

    if-ne v2, v3, :cond_d

    .line 1319
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v24

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    move-object/from16 v0, v24

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1320
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    const/high16 v3, 0x42b40000    # 90.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 1322
    iget v0, v13, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v61, v0

    .line 1323
    .local v61, "temp":I
    iget v2, v13, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int/2addr v2, v3

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1324
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    sub-int v2, v2, v61

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v2, v3

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1326
    iget v0, v13, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v61, v0

    .line 1327
    iget v2, v13, Lcom/cerience/reader/render/XYRect;->height:I

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1328
    move/from16 v0, v61

    iput v0, v13, Lcom/cerience/reader/render/XYRect;->height:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_5

    .line 1525
    .end local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    .end local v61    # "temp":I
    :catch_0
    move-exception v27

    .line 1527
    .local v27, "e":Ljava/lang/Exception;
    :try_start_2
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "RenderContext: Rendering Exception"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1533
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move/from16 v0, v58

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_3

    .line 1329
    .end local v27    # "e":Ljava/lang/Exception;
    .restart local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    :cond_d
    :try_start_3
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v3, 0xb4

    if-ne v2, v3, :cond_e

    .line 1331
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v24

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    move-object/from16 v0, v24

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v24

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1332
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    const/high16 v3, 0x43340000    # 180.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 1333
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v2, v3

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v2, v3

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v2, v3

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1334
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v2, v3

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v3

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v2, v3

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->y:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_5

    .line 1528
    .end local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    :catch_1
    move-exception v27

    .line 1530
    .local v27, "e":Ljava/lang/Error;
    :try_start_4
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "RenderContext: Rendering Error"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1533
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move/from16 v0, v58

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto/16 :goto_3

    .line 1335
    .end local v27    # "e":Ljava/lang/Error;
    .restart local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    :cond_e
    :try_start_5
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v3, 0x10e

    if-ne v2, v3, :cond_9

    .line 1337
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    move-object/from16 v0, v24

    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v24

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1338
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    const/high16 v3, 0x43870000    # 270.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 1340
    iget v0, v13, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v61, v0

    .line 1341
    .restart local v61    # "temp":I
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v24

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v2, v3

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, v3

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v2, v3

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1342
    move-object/from16 v0, v24

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v2, v61, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v3, v3, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int/2addr v2, v3

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1344
    iget v0, v13, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v61, v0

    .line 1345
    iget v2, v13, Lcom/cerience/reader/render/XYRect;->height:I

    iput v2, v13, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1346
    move/from16 v0, v61

    iput v0, v13, Lcom/cerience/reader/render/XYRect;->height:I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/Error; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_5

    .line 1531
    .end local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    .end local v61    # "temp":I
    :catchall_0
    move-exception v2

    .line 1533
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move/from16 v0, v58

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1534
    throw v2

    .line 1360
    .restart local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    .restart local v20    # "backgroundBlockNumber":I
    .restart local v35    # "i":I
    .restart local v39    # "lastGraphicBlockNumber":I
    .restart local v45    # "numLineLocs":I
    .restart local v55    # "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .restart local v68    # "xMax":I
    .restart local v69    # "yMax":I
    :cond_f
    :try_start_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    move/from16 v0, v35

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v43

    check-cast v43, Lcom/cerience/reader/render/LineLocation;

    .line 1361
    .local v43, "lineLoc":Lcom/cerience/reader/render/LineLocation;
    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move-object/from16 v0, v55

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v53

    check-cast v53, Lcom/cerience/reader/blocker/ReflowBlockObj;

    .line 1362
    .local v53, "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v2

    iget v2, v2, Lcom/cerience/reader/render/ColorMode;->backColor:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_11

    .line 1364
    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move/from16 v0, v20

    if-le v2, v0, :cond_11

    .line 1365
    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move/from16 v20, v0

    .line 1366
    move-object/from16 v0, v53

    iget v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->backgroundColor:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    const v3, 0xffffff

    if-eq v2, v3, :cond_11

    .line 1367
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 1368
    .local v7, "p2":Landroid/graphics/Paint;
    move-object/from16 v0, v53

    iget v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->backgroundColor:I

    const/high16 v3, -0x1000000

    or-int/2addr v2, v3

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1369
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1371
    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    move/from16 v42, v0

    .line 1372
    .local v42, "left":I
    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->yBegin:I

    move/from16 v65, v0

    .line 1373
    .local v65, "top":I
    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->yEnd:I

    move/from16 v21, v0

    .line 1377
    .local v21, "bottom":I
    add-int/lit8 v38, v35, 0x1

    .line 1378
    .local v38, "j":I
    :goto_7
    move/from16 v0, v38

    move/from16 v1, v45

    if-lt v0, v1, :cond_13

    .line 1397
    :cond_10
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->margin:I

    sub-int v3, v42, v3

    int-to-float v3, v3

    move/from16 v0, v65

    int-to-float v4, v0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/RenderContext;->margin:I

    sub-int v5, v42, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    move/from16 v0, v21

    int-to-float v6, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1402
    .end local v7    # "p2":Landroid/graphics/Paint;
    .end local v21    # "bottom":I
    .end local v38    # "j":I
    .end local v42    # "left":I
    .end local v65    # "top":I
    :cond_11
    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->xEnd:I

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->x:I

    if-lt v2, v3, :cond_12

    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->yEnd:I

    iget v3, v13, Lcom/cerience/reader/render/XYRect;->y:I

    if-lt v2, v3, :cond_12

    .line 1403
    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    move/from16 v0, v68

    if-gt v2, v0, :cond_12

    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->yBegin:I

    move/from16 v0, v69

    if-le v2, v0, :cond_16

    .line 1359
    :cond_12
    add-int/lit8 v35, v35, 0x1

    goto/16 :goto_6

    .line 1379
    .restart local v7    # "p2":Landroid/graphics/Paint;
    .restart local v21    # "bottom":I
    .restart local v38    # "j":I
    .restart local v42    # "left":I
    .restart local v65    # "top":I
    :cond_13
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    move/from16 v0, v38

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v44

    check-cast v44, Lcom/cerience/reader/render/LineLocation;

    .line 1380
    .local v44, "lineLoc2":Lcom/cerience/reader/render/LineLocation;
    move-object/from16 v0, v44

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move/from16 v0, v20

    if-eq v2, v0, :cond_14

    .line 1382
    move-object/from16 v0, v44

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move-object/from16 v0, v55

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v54

    check-cast v54, Lcom/cerience/reader/blocker/ReflowBlockObj;

    .line 1383
    .local v54, "reflowBlock2":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v54

    iget v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->backgroundColor:I

    move-object/from16 v0, v53

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->backgroundColor:I

    if-ne v2, v3, :cond_10

    .line 1384
    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move/from16 v20, v0

    .line 1387
    .end local v54    # "reflowBlock2":Lcom/cerience/reader/blocker/ReflowBlockObj;
    :cond_14
    move-object/from16 v0, v44

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    move/from16 v0, v42

    if-ne v2, v0, :cond_15

    .line 1388
    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->yEnd:I

    move/from16 v21, v0

    .line 1395
    :goto_8
    add-int/lit8 v38, v38, 0x1

    goto/16 :goto_7

    .line 1390
    :cond_15
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->margin:I

    sub-int v3, v42, v3

    int-to-float v3, v3

    move/from16 v0, v65

    int-to-float v4, v0

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/RenderContext;->margin:I

    sub-int v5, v42, v5

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    move/from16 v0, v21

    int-to-float v6, v0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1391
    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    move/from16 v42, v0

    .line 1392
    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->yBegin:I

    move/from16 v65, v0

    .line 1393
    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->yEnd:I

    move/from16 v21, v0

    goto :goto_8

    .line 1407
    .end local v7    # "p2":Landroid/graphics/Paint;
    .end local v21    # "bottom":I
    .end local v38    # "j":I
    .end local v42    # "left":I
    .end local v44    # "lineLoc2":Lcom/cerience/reader/render/LineLocation;
    .end local v65    # "top":I
    :cond_16
    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->type:I

    if-nez v2, :cond_18

    .line 1409
    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v14

    invoke-virtual/range {v8 .. v14}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 1410
    move-object/from16 v0, v53

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    move-object/from16 v0, v43

    iget v3, v0, Lcom/cerience/reader/render/LineLocation;->lineNumber:I

    invoke-virtual {v2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v56

    check-cast v56, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .line 1411
    .local v56, "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    move-object/from16 v0, v56

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->textObjs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v29

    .local v29, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/TextObj;>;"
    :goto_9
    invoke-interface/range {v29 .. v29}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_17

    .line 1417
    move-object/from16 v0, v56

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->underlines:Ljava/util/Vector;

    if-eqz v2, :cond_12

    .line 1418
    move-object/from16 v0, v56

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->textObjs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v63

    check-cast v63, Lcom/cerience/reader/render/TextObj;

    .line 1419
    .local v63, "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    move-object/from16 v0, v63

    iget v3, v0, Lcom/cerience/reader/render/TextObj;->color:I

    const/high16 v4, -0x1000000

    or-int/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1420
    move-object/from16 v0, v56

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->underlines:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v30

    .local v30, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :goto_a
    invoke-interface/range {v30 .. v30}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1421
    invoke-interface/range {v30 .. v30}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v66

    check-cast v66, Lcom/cerience/reader/render/XYRect;

    .line 1422
    .local v66, "underline":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v15, v2

    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v0, v2

    move/from16 v16, v0

    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v66

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    int-to-float v0, v2

    move/from16 v17, v0

    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v66

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    int-to-float v0, v2

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->p:Landroid/graphics/Paint;

    move-object/from16 v19, v0

    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_a

    .line 1412
    .end local v30    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .end local v63    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v66    # "underline":Lcom/cerience/reader/render/XYRect;
    :cond_17
    invoke-interface/range {v29 .. v29}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v64

    check-cast v64, Lcom/cerience/reader/render/TextObj;

    .line 1413
    .local v64, "to":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v64

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/TextObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_9

    .line 1425
    .end local v29    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/TextObj;>;"
    .end local v56    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    .end local v64    # "to":Lcom/cerience/reader/render/TextObj;
    :cond_18
    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->type:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_12

    move-object/from16 v0, v43

    iget v2, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move/from16 v0, v39

    if-le v2, v0, :cond_12

    .line 1426
    move-object/from16 v0, v43

    iget v0, v0, Lcom/cerience/reader/render/LineLocation;->blockNumber:I

    move/from16 v39, v0

    .line 1428
    move-object/from16 v0, v53

    iget v9, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleNumerator:I

    move-object/from16 v0, v53

    iget v10, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->scaleDenominator:I

    .line 1429
    move-object/from16 v0, v53

    iget v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateX:I

    move-object/from16 v0, v53

    iget v12, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->translateY:I

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v14

    .line 1428
    invoke-virtual/range {v8 .. v14}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 1430
    move-object/from16 v0, v53

    iget-object v2, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v31

    .local v31, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_19
    invoke-interface/range {v31 .. v31}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1431
    invoke-interface/range {v31 .. v31}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v47

    .line 1432
    .local v47, "obj":Ljava/lang/Object;
    move-object/from16 v0, v47

    instance-of v2, v0, Lcom/cerience/reader/blocker/TextLineObj;

    if-eqz v2, :cond_1c

    .line 1433
    move-object/from16 v0, v47

    check-cast v0, Lcom/cerience/reader/blocker/TextLineObj;

    move-object/from16 v62, v0

    .line 1434
    .local v62, "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    const/16 v23, 0x0

    .line 1436
    .local v23, "curTextObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v62

    iget-object v0, v0, Lcom/cerience/reader/blocker/TextLineObj;->firstWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v67, v0

    .line 1437
    .local v67, "word":Lcom/cerience/reader/blocker/WordObj;
    :goto_b
    if-eqz v67, :cond_19

    .line 1438
    move-object/from16 v0, v67

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->firstChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v22, v0

    .line 1439
    .local v22, "charObj":Lcom/cerience/reader/blocker/CharObj;
    :goto_c
    if-nez v22, :cond_1a

    .line 1446
    move-object/from16 v0, v67

    iget-object v0, v0, Lcom/cerience/reader/blocker/WordObj;->nextWord:Lcom/cerience/reader/blocker/WordObj;

    move-object/from16 v67, v0

    goto :goto_b

    .line 1440
    :cond_1a
    move-object/from16 v0, v22

    iget-object v2, v0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, v23

    if-eq v2, v0, :cond_1b

    .line 1441
    move-object/from16 v0, v22

    iget-object v2, v0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/render/TextObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 1442
    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->textObj:Lcom/cerience/reader/render/TextObj;

    move-object/from16 v23, v0

    .line 1444
    :cond_1b
    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/cerience/reader/blocker/CharObj;->nextChar:Lcom/cerience/reader/blocker/CharObj;

    move-object/from16 v22, v0

    goto :goto_c

    .line 1448
    .end local v22    # "charObj":Lcom/cerience/reader/blocker/CharObj;
    .end local v23    # "curTextObj":Lcom/cerience/reader/render/TextObj;
    .end local v62    # "textLine":Lcom/cerience/reader/blocker/TextLineObj;
    .end local v67    # "word":Lcom/cerience/reader/blocker/WordObj;
    :cond_1c
    move-object/from16 v0, v47

    instance-of v2, v0, Lcom/cerience/reader/blocker/PathColl;

    if-eqz v2, :cond_1d

    .line 1449
    move-object/from16 v0, v47

    check-cast v0, Lcom/cerience/reader/blocker/PathColl;

    move-object/from16 v51, v0

    .line 1450
    .local v51, "pathColl":Lcom/cerience/reader/blocker/PathColl;
    move-object/from16 v0, v51

    iget-object v2, v0, Lcom/cerience/reader/blocker/PathColl;->pathObjs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v33

    .local v33, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/PathObj;>;"
    :goto_d
    invoke-interface/range {v33 .. v33}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1451
    invoke-interface/range {v33 .. v33}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v52

    check-cast v52, Lcom/cerience/reader/render/PathObj;

    .line 1452
    .local v52, "pathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v52

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/PathObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_d

    .line 1454
    .end local v33    # "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/PathObj;>;"
    .end local v51    # "pathColl":Lcom/cerience/reader/blocker/PathColl;
    .end local v52    # "pathObj":Lcom/cerience/reader/render/PathObj;
    :cond_1d
    move-object/from16 v0, v47

    instance-of v2, v0, Lcom/cerience/reader/blocker/ImageColl;

    if-eqz v2, :cond_19

    .line 1455
    move-object/from16 v0, v47

    check-cast v0, Lcom/cerience/reader/blocker/ImageColl;

    move-object/from16 v36, v0

    .line 1456
    .local v36, "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    move-object/from16 v0, v36

    iget-object v2, v0, Lcom/cerience/reader/blocker/ImageColl;->imageObjs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v32

    .local v32, "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    :goto_e
    invoke-interface/range {v32 .. v32}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1457
    invoke-interface/range {v32 .. v32}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v37

    check-cast v37, Lcom/cerience/reader/render/ImageObj;

    .line 1458
    .local v37, "imageObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v37

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/ImageObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    goto :goto_e

    .line 1468
    .end local v20    # "backgroundBlockNumber":I
    .end local v31    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v32    # "en3":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/ImageObj;>;"
    .end local v35    # "i":I
    .end local v36    # "imageColl":Lcom/cerience/reader/blocker/ImageColl;
    .end local v37    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v39    # "lastGraphicBlockNumber":I
    .end local v43    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    .end local v45    # "numLineLocs":I
    .end local v47    # "obj":Ljava/lang/Object;
    .end local v53    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v55    # "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .end local v68    # "xMax":I
    .end local v69    # "yMax":I
    :cond_1e
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, v50

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v2

    if-nez v2, :cond_b

    .line 1469
    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move-object/from16 v0, p0

    iget v10, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v14

    invoke-virtual/range {v8 .. v14}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 1470
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, v50

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getObjs(I)Ljava/util/Vector;

    move-result-object v48

    .line 1471
    .local v48, "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    if-eqz v48, :cond_b

    invoke-virtual/range {v48 .. v48}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_b

    .line 1472
    invoke-virtual/range {v48 .. v48}, Ljava/util/Vector;->size()I

    move-result v46

    .line 1474
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v0, v50

    if-ne v0, v2, :cond_21

    .line 1475
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    move/from16 v59, v0

    .line 1477
    .local v59, "startIndex":I
    :goto_f
    if-nez v59, :cond_1f

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, v50

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1f

    .line 1478
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v3

    iget v3, v3, Lcom/cerience/reader/render/ColorMode;->backColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1480
    :cond_1f
    if-lez v46, :cond_20

    .line 1485
    invoke-virtual/range {v48 .. v48}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v41

    check-cast v41, Lcom/cerience/reader/render/RenderObj;

    .line 1486
    .local v41, "lastObj":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v41

    instance-of v2, v0, Lcom/cerience/reader/render/ImageObj;

    if-eqz v2, :cond_20

    .line 1487
    move-object/from16 v0, v41

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v40, v0

    .line 1488
    .local v40, "lastImageObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v40

    iget-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    and-int/lit8 v2, v2, 0x4

    const/4 v3, 0x4

    if-ne v2, v3, :cond_20

    .line 1489
    move-object/from16 v0, v40

    iget-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    and-int/lit8 v2, v2, -0x5

    int-to-byte v2, v2

    move-object/from16 v0, v40

    iput-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    .line 1490
    add-int/lit8 v46, v46, -0x1

    .line 1496
    .end local v40    # "lastImageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v41    # "lastObj":Lcom/cerience/reader/render/RenderObj;
    :cond_20
    move/from16 v35, v59

    .restart local v35    # "i":I
    :goto_10
    move/from16 v0, v35

    move/from16 v1, v46

    if-ge v0, v1, :cond_b

    move-object/from16 v0, p0

    iget-boolean v2, v0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    if-nez v2, :cond_b

    .line 1497
    move-object/from16 v0, v48

    move/from16 v1, v35

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v57

    check-cast v57, Lcom/cerience/reader/render/RenderObj;

    .line 1498
    .local v57, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v57

    invoke-virtual {v0, v8}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1496
    add-int/lit8 v35, v35, 0x1

    goto :goto_10

    .line 1476
    .end local v35    # "i":I
    .end local v57    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v59    # "startIndex":I
    :cond_21
    const/16 v59, 0x0

    .restart local v59    # "startIndex":I
    goto :goto_f

    .line 1542
    .end local v13    # "devClipRect":Lcom/cerience/reader/render/XYRect;
    .end local v48    # "objs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v58    # "saveCount":I
    .end local v59    # "startIndex":I
    :cond_22
    const/4 v2, 0x0

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    goto/16 :goto_4
.end method

.method private scroll(II)V
    .locals 10
    .param p1, "dx"    # I
    .param p2, "dy"    # I

    .prologue
    const/4 v9, 0x0

    .line 1594
    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-nez v3, :cond_2

    .line 1664
    :cond_1
    :goto_0
    return-void

    .line 1597
    :cond_2
    new-instance v2, Lcom/cerience/reader/render/XYRect;

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    invoke-direct {v2, v9, v9, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1599
    .local v2, "screenRect":Lcom/cerience/reader/render/XYRect;
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    if-eqz v3, :cond_3

    .line 1601
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {p0, v3, p1, p2}, Lcom/cerience/reader/render/RenderContext;->copyArea(Lcom/cerience/reader/render/XYRect;II)Z

    .line 1602
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v3, p1, p2}, Lcom/cerience/reader/render/XYRect;->translate(II)V

    .line 1603
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/render/XYRect;->intersect(Lcom/cerience/reader/render/XYRect;)V

    .line 1610
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    if-nez v3, :cond_5

    .line 1612
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    .line 1613
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ge v3, v4, :cond_4

    .line 1614
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v7

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v4, v5, v9, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1615
    :cond_4
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ge v3, v4, :cond_1

    .line 1616
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v7, v8

    invoke-direct {v4, v9, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    .line 1617
    :cond_5
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    if-lez v3, :cond_7

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    if-nez v3, :cond_7

    .line 1618
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ne v3, v4, :cond_7

    .line 1620
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    .line 1621
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ge v3, v4, :cond_6

    .line 1622
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v5, v6

    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v4, v9, v9, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1623
    :cond_6
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ge v3, v4, :cond_1

    .line 1624
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v7, v8

    invoke-direct {v4, v9, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1625
    :cond_7
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    if-lez v3, :cond_9

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    if-lez v3, :cond_9

    .line 1626
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ne v3, v4, :cond_9

    .line 1627
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ne v3, v4, :cond_9

    .line 1629
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    .line 1630
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ge v3, v4, :cond_8

    .line 1631
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v7

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v4, v9, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1632
    :cond_8
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ge v3, v4, :cond_1

    .line 1633
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v6, v7

    invoke-direct {v4, v9, v9, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1634
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    if-nez v3, :cond_b

    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    if-lez v3, :cond_b

    .line 1635
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ne v3, v4, :cond_b

    .line 1637
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->removeAllElements()V

    .line 1638
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ge v3, v4, :cond_a

    .line 1639
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v7, v8

    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1640
    :cond_a
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ge v3, v4, :cond_1

    .line 1641
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v6, v7

    invoke-direct {v4, v9, v9, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1646
    :cond_b
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    .local v0, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :goto_1
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_d

    .line 1653
    if-gez p1, :cond_e

    .line 1654
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/2addr v5, p1

    neg-int v6, p1

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    invoke-direct {v4, v5, v9, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1658
    :cond_c
    :goto_2
    if-gez p2, :cond_f

    .line 1659
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int/2addr v5, p2

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    neg-int v7, p2

    invoke-direct {v4, v9, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1647
    :cond_d
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/render/XYRect;

    .line 1648
    .local v1, "rect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/render/XYRect;->translate(II)V

    .line 1649
    invoke-virtual {v1, v2}, Lcom/cerience/reader/render/XYRect;->intersect(Lcom/cerience/reader/render/XYRect;)V

    goto :goto_1

    .line 1655
    .end local v1    # "rect":Lcom/cerience/reader/render/XYRect;
    :cond_e
    if-lez p1, :cond_c

    .line 1656
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    invoke-direct {v4, v9, v9, p1, v5}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_2

    .line 1660
    :cond_f
    if-lez p2, :cond_1

    .line 1661
    iget-object v3, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v4, Lcom/cerience/reader/render/XYRect;

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    invoke-direct {v4, v9, v9, v5, p2}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method private start()V
    .locals 2

    .prologue
    .line 1709
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    .line 1710
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderContext;->thread:Ljava/lang/Thread;

    .line 1711
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->thread:Ljava/lang/Thread;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 1712
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1713
    return-void
.end method


# virtual methods
.method public calcDefaultZoomLevel()I
    .locals 3

    .prologue
    .line 156
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcFitPageZoomLevel()I

    move-result v0

    .line 157
    .local v0, "zoomLevel":I
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-le v1, v2, :cond_0

    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    if-gt v1, v2, :cond_1

    .line 158
    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->calcFitWidthZoomLevel()I

    move-result v0

    .line 161
    :cond_1
    return v0
.end method

.method public calcFitHeightZoomLevel()I
    .locals 4

    .prologue
    .line 188
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int/lit8 v2, v2, -0xa

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v1, v2, v3

    .line 189
    .local v1, "usableHeight":I
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    div-int v0, v2, v3

    .line 190
    .local v0, "dpi":I
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    mul-int/2addr v2, v0

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-le v2, v3, :cond_0

    .line 192
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v2, v1, v2

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    div-int v0, v2, v3

    .line 194
    :cond_0
    mul-int/lit8 v2, v0, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v2, v3

    return v2
.end method

.method public calcFitPageZoomLevel()I
    .locals 4

    .prologue
    .line 199
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/lit8 v1, v1, -0xa

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x64

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    div-int/2addr v1, v2

    .line 200
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int/lit8 v2, v2, -0xa

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    div-int/2addr v2, v3

    .line 199
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 201
    .local v0, "dpi":I
    mul-int/lit8 v1, v0, 0x64

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v1, v2

    return v1
.end method

.method public calcFitPageZoomLevel(I)I
    .locals 5
    .param p1, "pageNum"    # I

    .prologue
    .line 205
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    .line 206
    .local v1, "userRect":Lcom/cerience/reader/render/XYRect;
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/lit8 v2, v2, -0xa

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x64

    iget v3, v1, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/2addr v2, v3

    .line 207
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int/lit8 v3, v3, -0xa

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x64

    iget v4, v1, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/2addr v3, v4

    .line 206
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 208
    .local v0, "dpi":I
    mul-int/lit8 v2, v0, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v2, v3

    return v2
.end method

.method public calcFitPortraitZoomLevel()I
    .locals 6

    .prologue
    .line 213
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->displayWidth:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->displayHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 214
    .local v2, "width":I
    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->displayWidth:I

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->displayHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 215
    .local v1, "height":I
    add-int/lit8 v3, v2, -0xa

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x64

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    div-int/2addr v3, v4

    .line 216
    add-int/lit8 v4, v1, -0xa

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x64

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    div-int/2addr v4, v5

    .line 215
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 217
    .local v0, "dpi":I
    mul-int/lit8 v3, v0, 0x64

    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v3, v4

    return v3
.end method

.method public calcFitWidthZoomLevel()I
    .locals 4

    .prologue
    .line 222
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/lit8 v2, v2, -0xa

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v1, v2, v3

    .line 223
    .local v1, "usableWidth":I
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    div-int v0, v2, v3

    .line 224
    .local v0, "dpi":I
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    mul-int/2addr v2, v0

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-le v2, v3, :cond_0

    .line 226
    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v2, v1, v2

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    div-int v0, v2, v3

    .line 228
    :cond_0
    mul-int/lit8 v2, v0, 0x64

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v2, v3

    return v2
.end method

.method public calcFitZoomLevel(II)I
    .locals 7
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 232
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/lit8 v4, v4, -0xa

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v3, v4, v5

    .line 233
    .local v3, "usableWidth":I
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v4, v3

    mul-int/lit8 v4, v4, 0x64

    div-int v1, v4, p1

    .line 234
    .local v1, "dpiWidth":I
    mul-int v4, p2, v1

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/lit8 v5, v5, 0x64

    div-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-le v4, v5, :cond_0

    .line 236
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v4, v3, v4

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    mul-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x64

    div-int v1, v4, p1

    .line 239
    :cond_0
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int/lit8 v4, v4, -0xa

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v2, v4, v5

    .line 240
    .local v2, "usableHeight":I
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v4, v2

    mul-int/lit8 v4, v4, 0x64

    div-int v0, v4, p2

    .line 241
    .local v0, "dpiHeight":I
    mul-int v4, p1, v0

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/lit8 v5, v5, 0x64

    div-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-le v4, v5, :cond_1

    .line 243
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int v4, v2, v4

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    mul-int/2addr v4, v5

    mul-int/lit8 v4, v4, 0x64

    div-int v0, v4, p2

    .line 245
    :cond_1
    mul-int/lit8 v4, v1, 0x64

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v4, v5

    mul-int/lit8 v5, v0, 0x64

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    div-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    return v4
.end method

.method public calcPage(II)V
    .locals 1
    .param p1, "zoomLevel"    # I
    .param p2, "pageNum"    # I

    .prologue
    .line 253
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    .line 254
    iput p2, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    .line 257
    invoke-direct {p0, p1}, Lcom/cerience/reader/render/RenderContext;->calcDPI(I)I

    move-result v0

    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    .line 260
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->calcPagePadding()V

    .line 263
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->invalidateScrollRange()V

    .line 264
    return-void
.end method

.method public calcReflow(IIIIZ)V
    .locals 38
    .param p1, "readingLevel"    # I
    .param p2, "pageNum"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "pageBlocked"    # Z

    .prologue
    .line 304
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    .line 305
    move/from16 v0, p2

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    .line 308
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    mul-int v3, v3, p1

    div-int/lit16 v3, v3, 0x2710

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    .line 311
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->calcPagePadding()V

    .line 314
    if-nez p5, :cond_1

    .line 315
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    .line 316
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    .line 324
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->isContinuousLayout()Z

    move-result v26

    .line 325
    .local v26, "continuousLayout":Z
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v37

    .line 326
    .local v37, "verticalLayout":Z
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    if-lez v3, :cond_0

    .line 327
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, p2

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getReflowBlocks(I)Ljava/util/Vector;

    move-result-object v34

    .line 328
    .local v34, "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    new-instance v3, Ljava/util/Vector;

    const/16 v4, 0x64

    const/16 v5, 0x32

    invoke-direct {v3, v4, v5}, Ljava/util/Vector;-><init>(II)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    .line 329
    const/4 v8, 0x0

    .line 330
    .local v8, "blockNumber":I
    invoke-virtual/range {v34 .. v34}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v27

    .local v27, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    :goto_1
    invoke-interface/range {v27 .. v27}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_2

    .line 367
    .end local v8    # "blockNumber":I
    .end local v27    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .end local v34    # "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    :cond_0
    if-eqz v26, :cond_a

    .line 368
    if-eqz v37, :cond_9

    .line 371
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    mul-int/lit8 v4, v4, 0x2

    sub-int v4, p4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    .line 390
    :goto_2
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->invalidateScrollRange()V

    .line 391
    return-void

    .line 319
    .end local v26    # "continuousLayout":Z
    .end local v37    # "verticalLayout":Z
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/RenderContext;->margin:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move-object/from16 v0, p0

    iget v7, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    .line 320
    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/render/RenderContext;->screenRes:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/render/RenderContext;->layout:I

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v10, p2

    .line 319
    invoke-virtual/range {v2 .. v10}, Lcom/cerience/reader/pdf/CpdfRender;->makeReflowBlocks(IIIIIIII)I

    move-result v3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    .line 321
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    move/from16 v0, p2

    invoke-virtual {v3, v0, v4, v5}, Lcom/cerience/reader/pdf/CpdfRender;->makeReflowAnnotationBlocks(III)V

    goto/16 :goto_0

    .line 331
    .restart local v8    # "blockNumber":I
    .restart local v26    # "continuousLayout":Z
    .restart local v27    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .restart local v34    # "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .restart local v37    # "verticalLayout":Z
    :cond_2
    invoke-interface/range {v27 .. v27}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v33

    check-cast v33, Lcom/cerience/reader/blocker/ReflowBlockObj;

    .line 332
    .local v33, "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    move-object/from16 v0, v33

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_6

    .line 333
    const/4 v9, 0x0

    .line 334
    .local v9, "textLineNumber":I
    move-object/from16 v0, v33

    iget-object v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v28

    .local v28, "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_3
    :goto_3
    invoke-interface/range {v28 .. v28}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_5

    .line 363
    .end local v9    # "textLineNumber":I
    .end local v28    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_4
    # Text blocks normally create line locations only for ReflowTextLineObj.
    # Add graphic line locations when a text block also contains PathColl
    # overlays, so the existing type-1 render pass actually draws table edges.
    move-object/from16 v10, v33
    iget v11, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I
    const/4 v12, 0x1
    if-ne v11, v12, :goto_4
    iget-object v10, v10, Lcom/cerience/reader/blocker/ReflowBlockObj;->objs:Ljava/util/Vector;
    invoke-virtual {v10}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;
    move-result-object v10

    :table_frame_scan
    invoke-interface {v10}, Ljava/util/Enumeration;->hasMoreElements()Z
    move-result v11
    if-eqz v11, :goto_4
    invoke-interface {v10}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;
    move-result-object v11
    instance-of v11, v11, Lcom/cerience/reader/blocker/PathColl;
    if-eqz v11, :table_frame_scan

    # Found at least one path: make 20px-high render slices across this block.
    move-object/from16 v0, v33
    iget v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I
    iget v12, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I
    sub-int/2addr v11, v12
    add-int/lit8 v11, v11, 0x13
    div-int/lit8 v11, v11, 0x14
    move/from16 v18, v11
    iget v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I
    move/from16 v19, v11
    const/16 v17, 0x0

    :table_frame_line_loop
    move/from16 v11, v17
    move/from16 v12, v18
    if-ge v11, v12, :goto_4
    new-instance v10, Lcom/cerience/reader/render/LineLocation;
    move-object/from16 v0, v33
    iget v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I
    move/from16 v12, v19
    iget v13, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I
    add-int/lit8 v14, v19, 0x14
    const/4 v15, 0x1
    move/from16 v16, v8
    invoke-direct/range {v10 .. v17}, Lcom/cerience/reader/render/LineLocation;-><init>(IIIIIII)V
    move-object/from16 v0, p0
    iget-object v11, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;
    invoke-virtual {v11, v10}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    add-int/lit8 v19, v19, 0x14
    add-int/lit8 v17, v17, 0x1
    goto :table_frame_line_loop

    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 335
    .restart local v9    # "textLineNumber":I
    .restart local v28    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    :cond_5
    invoke-interface/range {v28 .. v28}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v32

    .line 336
    .local v32, "obj":Ljava/lang/Object;
    move-object/from16 v0, v32

    instance-of v3, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    if-eqz v3, :cond_3

    move-object/from16 v35, v32

    .line 337
    check-cast v35, Lcom/cerience/reader/blocker/ReflowTextLineObj;

    .line 338
    .local v35, "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    new-instance v2, Lcom/cerience/reader/render/LineLocation;

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xBegin:I

    move-object/from16 v0, v35

    iget v4, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yBegin:I

    .line 339
    move-object/from16 v0, v35

    iget v5, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->xEnd:I

    move-object/from16 v0, v35

    iget v6, v0, Lcom/cerience/reader/blocker/ReflowTextLineObj;->yEnd:I

    const/4 v7, 0x0

    .line 338
    invoke-direct/range {v2 .. v9}, Lcom/cerience/reader/render/LineLocation;-><init>(IIIIIII)V

    .line 341
    .local v2, "lineLoc":Lcom/cerience/reader/render/LineLocation;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 342
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 345
    .end local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    .end local v9    # "textLineNumber":I
    .end local v28    # "en2":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/lang/Object;>;"
    .end local v32    # "obj":Ljava/lang/Object;
    .end local v35    # "reflowTextLine":Lcom/cerience/reader/blocker/ReflowTextLineObj;
    :cond_6
    move-object/from16 v0, v33

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_7

    move-object/from16 v0, v33

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->type:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_4

    .line 346
    :cond_7
    if-eqz v26, :cond_8

    if-eqz v37, :cond_8

    .line 348
    move-object/from16 v0, v33

    iget v3, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move-object/from16 v0, v33

    iget v4, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x14

    add-int/lit8 v3, v3, -0x1

    div-int/lit8 v36, v3, 0x14

    .line 349
    .local v36, "spaces":I
    move-object/from16 v0, v33

    iget v12, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    .line 350
    .local v12, "yLoc":I
    const/16 v17, 0x0

    .local v17, "lineNumber":I
    :goto_5
    move/from16 v0, v17

    move/from16 v1, v36

    if-ge v0, v1, :cond_4

    .line 351
    new-instance v2, Lcom/cerience/reader/render/LineLocation;

    move-object/from16 v0, v33

    iget v11, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    .line 352
    move-object/from16 v0, v33

    iget v13, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    add-int/lit8 v14, v12, 0x14

    const/4 v15, 0x1

    move-object v10, v2

    move/from16 v16, v8

    .line 351
    invoke-direct/range {v10 .. v17}, Lcom/cerience/reader/render/LineLocation;-><init>(IIIIIII)V

    .line 353
    .restart local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 354
    add-int/lit8 v12, v12, 0x14

    .line 350
    add-int/lit8 v17, v17, 0x1

    goto :goto_5

    .line 358
    .end local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    .end local v12    # "yLoc":I
    .end local v17    # "lineNumber":I
    .end local v36    # "spaces":I
    :cond_8
    new-instance v2, Lcom/cerience/reader/render/LineLocation;

    move-object/from16 v0, v33

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xBegin:I

    move/from16 v19, v0

    move-object/from16 v0, v33

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yBegin:I

    move/from16 v20, v0

    .line 359
    move-object/from16 v0, v33

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->xEnd:I

    move/from16 v21, v0

    move-object/from16 v0, v33

    iget v0, v0, Lcom/cerience/reader/blocker/ReflowBlockObj;->yEnd:I

    move/from16 v22, v0

    const/16 v23, 0x1

    const/16 v25, 0x0

    move-object/from16 v18, v2

    move/from16 v24, v8

    .line 358
    invoke-direct/range {v18 .. v25}, Lcom/cerience/reader/render/LineLocation;-><init>(IIIIIII)V

    .line 360
    .restart local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v3, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 374
    .end local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    .end local v8    # "blockNumber":I
    .end local v27    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    .end local v33    # "reflowBlock":Lcom/cerience/reader/blocker/ReflowBlockObj;
    .end local v34    # "reflowBlocks":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/blocker/ReflowBlockObj;>;"
    :cond_9
    const/4 v3, 0x1

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    add-int v4, v4, p3

    add-int/lit8 v4, v4, -0x1

    div-int v4, v4, p3

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v31

    .line 375
    .local v31, "numScreens":I
    mul-int v3, v31, p3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    goto/16 :goto_2

    .line 380
    .end local v31    # "numScreens":I
    :cond_a
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->getFirstReflowPos()Lcom/cerience/reader/render/XYPoint;

    move-result-object v29

    .line 381
    .local v29, "firstPos":Lcom/cerience/reader/render/XYPoint;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->getLastReflowPos()Lcom/cerience/reader/render/XYPoint;

    move-result-object v30

    .line 382
    .local v30, "lastPos":Lcom/cerience/reader/render/XYPoint;
    if-eqz v37, :cond_b

    .line 383
    move-object/from16 v0, v30

    iget v3, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move-object/from16 v0, v29

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v3, v4

    add-int v3, v3, p4

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    goto/16 :goto_2

    .line 385
    :cond_b
    move-object/from16 v0, v30

    iget v3, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move-object/from16 v0, v29

    iget v4, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    add-int v3, v3, p3

    move-object/from16 v0, p0

    iput v3, v0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    goto/16 :goto_2
.end method

.method public drawPageAnnotations(Landroid/graphics/Canvas;)V
    .locals 20
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 482
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-nez v3, :cond_0

    .line 483
    new-instance v16, Landroid/graphics/Paint;

    invoke-direct/range {v16 .. v16}, Landroid/graphics/Paint;-><init>()V

    .line 484
    .local v16, "p":Landroid/graphics/Paint;
    new-instance v2, Lcom/cerience/reader/render/RenderComps;

    const/4 v3, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v16

    invoke-direct {v2, v0, v1, v3}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    .line 487
    .local v2, "renderComps":Lcom/cerience/reader/render/RenderComps;
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 488
    move-object/from16 v0, p0

    iget v5, v0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v5, v6

    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v5, v6

    const/16 v6, 0x2710

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 489
    move-object/from16 v0, p0

    iget v6, v0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v6, v8

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v6, v8

    const/16 v8, 0x2710

    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 487
    invoke-direct {v7, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 491
    .local v7, "dummyRect":Lcom/cerience/reader/render/XYRect;
    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/RenderContext;->getFirstVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v19

    .line 492
    .local v19, "startPageNum":I
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v19

    invoke-virtual {v0, v1, v3}, Lcom/cerience/reader/render/RenderContext;->getLastVisiblePage(ILcom/cerience/reader/render/XYPoint;)I

    move-result v13

    .line 493
    .local v13, "endPageNum":I
    move/from16 v17, v19

    .local v17, "pageNum":I
    :goto_0
    move/from16 v0, v17

    if-le v0, v13, :cond_1

    .line 535
    .end local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .end local v7    # "dummyRect":Lcom/cerience/reader/render/XYRect;
    .end local v13    # "endPageNum":I
    .end local v16    # "p":Landroid/graphics/Paint;
    .end local v17    # "pageNum":I
    .end local v19    # "startPageNum":I
    :cond_0
    return-void

    .line 494
    .restart local v2    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    .restart local v7    # "dummyRect":Lcom/cerience/reader/render/XYRect;
    .restart local v13    # "endPageNum":I
    .restart local v16    # "p":Landroid/graphics/Paint;
    .restart local v17    # "pageNum":I
    .restart local v19    # "startPageNum":I
    :cond_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v3

    move/from16 v0, v17

    invoke-virtual {v3, v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getRenderObjs(I)Ljava/util/Vector;

    move-result-object v9

    .line 495
    .local v9, "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v9}, Ljava/util/Vector;->size()I

    move-result v15

    .line 496
    .local v15, "numObjs":I
    if-lez v15, :cond_3

    .line 497
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v10

    .line 500
    .local v10, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 501
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    if-nez v3, :cond_4

    .line 503
    iget v3, v10, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int v11, v3, v4

    .line 504
    .local v11, "dx":I
    iget v3, v10, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int v12, v3, v4

    .line 505
    .local v12, "dy":I
    int-to-float v3, v11

    int-to-float v4, v12

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 523
    .end local v11    # "dx":I
    .end local v12    # "dy":I
    :cond_2
    :goto_1
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v8, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v8}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 524
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_2
    if-lt v14, v15, :cond_7

    .line 531
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 493
    .end local v10    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v14    # "i":I
    :cond_3
    add-int/lit8 v17, v17, 0x1

    goto :goto_0

    .line 506
    .restart local v10    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_4
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v4, 0x5a

    if-ne v3, v4, :cond_5

    .line 508
    iget v3, v10, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, v10, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v10, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 509
    const/high16 v3, 0x42b40000    # 90.0f

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->rotate(F)V

    goto :goto_1

    .line 510
    :cond_5
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v4, 0xb4

    if-ne v3, v4, :cond_6

    .line 512
    iget v3, v10, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, v10, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v10, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, v10, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 513
    const/high16 v3, 0x43340000    # 180.0f

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->rotate(F)V

    goto :goto_1

    .line 514
    :cond_6
    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v4, 0x10e

    if-ne v3, v4, :cond_2

    .line 515
    iget v3, v10, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v10, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, v10, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 516
    const/high16 v3, 0x43870000    # 270.0f

    move-object/from16 v0, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Canvas;->rotate(F)V

    goto/16 :goto_1

    .line 527
    .restart local v14    # "i":I
    :cond_7
    invoke-virtual {v9, v14}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/render/RenderObj;

    .line 528
    .local v18, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 524
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_2
.end method

.method public drawPages(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYPoint;Ljava/lang/String;Z)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scrollA"    # Lcom/cerience/reader/render/XYPoint;
    .param p3, "pageMsg"    # Ljava/lang/String;
    .param p4, "drawObjects"    # Z

    .prologue
    .line 542
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v17, v0

    if-nez v17, :cond_1

    .line 642
    :cond_0
    :goto_0
    return-void

    .line 546
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->pause()V

    .line 551
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    move-object/from16 v18, v0

    monitor-enter v18

    .line 553
    :try_start_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    sub-int v11, v17, v19

    .line 554
    .local v11, "dx":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    sub-int v12, v17, v19

    .line 555
    .local v12, "dy":I
    move-object/from16 v0, p0

    invoke-direct {v0, v11, v12}, Lcom/cerience/reader/render/RenderContext;->scroll(II)V

    .line 556
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    move/from16 v0, v19

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 557
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    move/from16 v0, v19

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 560
    const/4 v9, 0x0

    .line 561
    .local v9, "diffX":I
    const/4 v10, 0x0

    .line 562
    .local v10, "diffY":I
    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v14

    .line 564
    .local v14, "mostVisiblePage":I
    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v8

    .line 565
    .local v8, "devRectPre":Lcom/cerience/reader/render/XYRect;
    const/16 v17, 0x1

    add-int/lit8 v19, v14, -0x2

    move/from16 v0, v17

    move/from16 v1, v19

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 566
    .local v16, "startPageNum":I
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    move/from16 v17, v0

    add-int/lit8 v19, v14, 0x2

    move/from16 v0, v17

    move/from16 v1, v19

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 567
    .local v13, "endPageNum":I
    move/from16 v15, v16

    .local v15, "pageNum":I
    :goto_1
    if-le v15, v13, :cond_9

    .line 570
    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v7

    .line 571
    .local v7, "devRectPost":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v17

    if-eqz v17, :cond_a

    .line 572
    iget v0, v7, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v17, v0

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v19, v0

    sub-int v10, v17, v19

    .line 573
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v17, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-eq v0, v1, :cond_2

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_2

    .line 575
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v17, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    sub-int v17, v17, v19

    div-int/lit8 v17, v17, 0x2

    sub-int v10, v10, v17

    .line 584
    :cond_2
    :goto_2
    if-nez v9, :cond_3

    if-eqz v10, :cond_4

    .line 586
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v19, v0

    add-int v19, v19, v9

    move/from16 v0, v19

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 587
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    add-int v19, v19, v10

    move/from16 v0, v19

    move-object/from16 v1, v17

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 588
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v17, v0

    add-int v17, v17, v9

    move/from16 v0, v17

    move-object/from16 v1, p2

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 589
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v17, v0

    add-int v17, v17, v10

    move/from16 v0, v17

    move-object/from16 v1, p2

    iput v0, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 590
    const/16 v17, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 593
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v17

    if-lez v17, :cond_6

    if-nez v11, :cond_5

    if-nez v12, :cond_5

    .line 594
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->lastDevDPI:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ne v0, v1, :cond_5

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->lastPageNum:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ne v0, v1, :cond_5

    .line 595
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    move/from16 v17, v0

    if-eqz v17, :cond_5

    if-nez v9, :cond_5

    if-eqz v10, :cond_6

    .line 597
    :cond_5
    const/16 v17, 0x0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    .line 600
    const/16 v17, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/render/RenderContext;->getFirstVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v16

    .line 601
    const/16 v17, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v16

    move-object/from16 v2, v17

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/render/RenderContext;->getLastVisiblePage(ILcom/cerience/reader/render/XYPoint;)I

    move-result v13

    .line 602
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v16

    invoke-direct {v0, v1, v2, v13}, Lcom/cerience/reader/render/RenderContext;->drawBackground(Landroid/graphics/Canvas;II)V

    .line 603
    move/from16 v15, v16

    :goto_3
    if-le v15, v13, :cond_b

    .line 551
    :cond_6
    monitor-exit v18
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 613
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/render/RenderContext;->lastDevDPI:I

    .line 614
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v17, v0

    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/render/RenderContext;->lastPageNum:I

    .line 619
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    move/from16 v17, v0

    if-eqz v17, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->isSinglePageLayout()Z

    move-result v17

    if-eqz v17, :cond_7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v17

    if-lez v17, :cond_7

    .line 620
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/render/RenderContext;->render()V

    .line 623
    :cond_7
    if-eqz p1, :cond_8

    .line 625
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, v19

    move-object/from16 v4, v20

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 629
    :cond_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->size()I

    move-result v17

    if-lez v17, :cond_0

    .line 630
    if-eqz p4, :cond_d

    .line 632
    monitor-enter p0

    .line 633
    const/16 v17, 0x1

    :try_start_1
    move/from16 v0, v17

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/render/RenderContext;->state:I

    .line 634
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->notify()V

    .line 632
    monitor-exit p0

    goto/16 :goto_0

    :catchall_0
    move-exception v17

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v17

    .line 568
    .end local v7    # "devRectPost":Lcom/cerience/reader/render/XYRect;
    :cond_9
    const/16 v17, 0x1

    :try_start_2
    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v15, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(IZ)Lcom/cerience/reader/render/XYRect;

    .line 567
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_1

    .line 578
    .restart local v7    # "devRectPost":Lcom/cerience/reader/render/XYRect;
    :cond_a
    iget v0, v7, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v17, v0

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v19, v0

    sub-int v9, v17, v19

    .line 579
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v17, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-eq v0, v1, :cond_2

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    move/from16 v19, v0

    move/from16 v0, v17

    move/from16 v1, v19

    if-ge v0, v1, :cond_2

    .line 581
    iget v0, v8, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v17, v0

    iget v0, v7, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    sub-int v17, v17, v19

    div-int/lit8 v17, v17, 0x2

    sub-int v9, v9, v17

    goto/16 :goto_2

    .line 604
    :cond_b
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    move/from16 v17, v0

    move/from16 v0, v17

    if-ne v15, v0, :cond_c

    const/4 v5, 0x1

    .line 605
    .local v5, "active":Z
    :goto_4
    move-object/from16 v0, p0

    invoke-virtual {v0, v15}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v6

    .line 606
    .local v6, "devRect":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p3

    invoke-virtual {v0, v1, v6, v15, v2}, Lcom/cerience/reader/render/RenderContext;->drawPaper(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYRect;ILjava/lang/String;)V

    .line 607
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-direct {v0, v1, v6, v5}, Lcom/cerience/reader/render/RenderContext;->drawBorder(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYRect;Z)V

    .line 603
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_3

    .line 604
    .end local v5    # "active":Z
    .end local v6    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_c
    const/4 v5, 0x0

    goto :goto_4

    .line 551
    .end local v7    # "devRectPost":Lcom/cerience/reader/render/XYRect;
    .end local v8    # "devRectPre":Lcom/cerience/reader/render/XYRect;
    .end local v9    # "diffX":I
    .end local v10    # "diffY":I
    .end local v11    # "dx":I
    .end local v12    # "dy":I
    .end local v13    # "endPageNum":I
    .end local v14    # "mostVisiblePage":I
    .end local v15    # "pageNum":I
    .end local v16    # "startPageNum":I
    :catchall_1
    move-exception v17

    monitor-exit v18
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v17

    .line 638
    .restart local v7    # "devRectPost":Lcom/cerience/reader/render/XYRect;
    .restart local v8    # "devRectPre":Lcom/cerience/reader/render/XYRect;
    .restart local v9    # "diffX":I
    .restart local v10    # "diffY":I
    .restart local v11    # "dx":I
    .restart local v12    # "dy":I
    .restart local v13    # "endPageNum":I
    .restart local v14    # "mostVisiblePage":I
    .restart local v15    # "pageNum":I
    .restart local v16    # "startPageNum":I
    :cond_d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->removeAllElements()V

    .line 639
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    move/from16 v20, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    move/from16 v21, v0

    invoke-virtual/range {v17 .. v21}, Lcom/cerience/reader/render/XYRect;->set(IIII)V

    goto/16 :goto_0
.end method

.method public drawPaper(Landroid/graphics/Canvas;Lcom/cerience/reader/render/XYRect;ILjava/lang/String;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "devRect"    # Lcom/cerience/reader/render/XYRect;
    .param p3, "pageNum"    # I
    .param p4, "pageMsg"    # Ljava/lang/String;

    .prologue
    .line 645
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 646
    .local v11, "p1":Landroid/graphics/Paint;
    sget-object v17, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 647
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v15

    .line 649
    .local v15, "pageRect":Landroid/graphics/Rect;
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    move/from16 v17, v0

    if-eqz v17, :cond_0

    const/4 v4, 0x0

    .line 650
    .local v4, "bitmap":Landroid/graphics/Bitmap;
    :goto_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->isPageBlank(I)Z

    move-result v12

    .line 651
    .local v12, "pageBlank":Z
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->isPageError(I)Z

    move-result v13

    .line 652
    .local v13, "pageError":Z
    move-object/from16 v0, p0

    iget-boolean v0, v0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    move/from16 v17, v0

    if-eqz v17, :cond_1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v17

    if-eqz v17, :cond_1

    const/4 v14, 0x1

    .line 654
    .local v14, "pageNoRead":Z
    :goto_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v9

    .local v9, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    :goto_2
    invoke-interface {v9}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v17

    if-nez v17, :cond_2

    .line 708
    return-void

    .line 649
    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .end local v9    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .end local v12    # "pageBlank":Z
    .end local v13    # "pageError":Z
    .end local v14    # "pageNoRead":Z
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    move/from16 v1, p3

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v4

    goto :goto_0

    .line 652
    .restart local v4    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v12    # "pageBlank":Z
    .restart local v13    # "pageError":Z
    :cond_1
    const/4 v14, 0x0

    goto :goto_1

    .line 655
    .restart local v9    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v14    # "pageNoRead":Z
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 656
    invoke-interface {v9}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lcom/cerience/reader/render/XYRect;

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/render/XYRect;->getRect()Landroid/graphics/Rect;

    move-result-object v5

    .line 657
    .local v5, "clipRect":Landroid/graphics/Rect;
    move-object/from16 v0, p1

    invoke-virtual {v0, v5}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 659
    if-eqz v4, :cond_9

    if-nez v12, :cond_9

    if-nez v13, :cond_9

    .line 661
    const/4 v6, 0x0

    .line 662
    .local v6, "dstRect":Landroid/graphics/RectF;
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    move/from16 v17, v0

    if-nez v17, :cond_6

    .line 664
    new-instance v6, Landroid/graphics/RectF;

    .end local v6    # "dstRect":Landroid/graphics/RectF;
    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, v20

    invoke-direct {v6, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 665
    .restart local v6    # "dstRect":Landroid/graphics/RectF;
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    sub-int v7, v17, v18

    .line 666
    .local v7, "dx":I
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    sub-int v8, v17, v18

    .line 667
    .local v8, "dy":I
    int-to-float v0, v7

    move/from16 v17, v0

    int-to-float v0, v8

    move/from16 v18, v0

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 683
    .end local v7    # "dx":I
    .end local v8    # "dy":I
    :cond_3
    :goto_3
    new-instance v16, Landroid/graphics/RectF;

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v19

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v20

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    invoke-direct/range {v16 .. v20}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 684
    .local v16, "srcRect":Landroid/graphics/RectF;
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    .line 685
    .local v10, "matrix":Landroid/graphics/Matrix;
    sget-object v17, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    invoke-virtual {v10, v0, v6, v1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 690
    monitor-enter v4

    .line 691
    :try_start_0
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v17

    if-nez v17, :cond_4

    .line 692
    const/16 v17, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v17

    invoke-virtual {v0, v4, v10, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 690
    :cond_4
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 706
    .end local v6    # "dstRect":Landroid/graphics/RectF;
    .end local v10    # "matrix":Landroid/graphics/Matrix;
    .end local v16    # "srcRect":Landroid/graphics/RectF;
    :cond_5
    :goto_4
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_2

    .line 668
    .restart local v6    # "dstRect":Landroid/graphics/RectF;
    :cond_6
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    move/from16 v17, v0

    const/16 v18, 0x5a

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_7

    .line 670
    new-instance v6, Landroid/graphics/RectF;

    .end local v6    # "dstRect":Landroid/graphics/RectF;
    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, v20

    invoke-direct {v6, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 671
    .restart local v6    # "dstRect":Landroid/graphics/RectF;
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v18, v0

    add-int v17, v17, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    sub-int v17, v17, v18

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    sub-int v18, v18, v19

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 672
    const/high16 v17, 0x42b40000    # 90.0f

    move-object/from16 v0, p1

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->rotate(F)V

    goto/16 :goto_3

    .line 673
    :cond_7
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    move/from16 v17, v0

    const/16 v18, 0xb4

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_8

    .line 675
    new-instance v6, Landroid/graphics/RectF;

    .end local v6    # "dstRect":Landroid/graphics/RectF;
    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, v20

    invoke-direct {v6, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 676
    .restart local v6    # "dstRect":Landroid/graphics/RectF;
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v18, v0

    add-int v17, v17, v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    sub-int v17, v17, v18

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v18, v18, v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    sub-int v18, v18, v19

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 677
    const/high16 v17, 0x43340000    # 180.0f

    move-object/from16 v0, p1

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->rotate(F)V

    goto/16 :goto_3

    .line 678
    :cond_8
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    move/from16 v17, v0

    const/16 v18, 0x10e

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_3

    .line 679
    new-instance v6, Landroid/graphics/RectF;

    .end local v6    # "dstRect":Landroid/graphics/RectF;
    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v20, v0

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    move/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, v20

    invoke-direct {v6, v0, v1, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 680
    .restart local v6    # "dstRect":Landroid/graphics/RectF;
    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v18, v0

    sub-int v17, v17, v18

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v18, v0

    move-object/from16 v0, p2

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v19, v0

    add-int v18, v18, v19

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v19, v0

    move-object/from16 v0, v19

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v19, v0

    sub-int v18, v18, v19

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 681
    const/high16 v17, 0x43870000    # 270.0f

    move-object/from16 v0, p1

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->rotate(F)V

    goto/16 :goto_3

    .line 690
    .restart local v10    # "matrix":Landroid/graphics/Matrix;
    .restart local v16    # "srcRect":Landroid/graphics/RectF;
    :catchall_0
    move-exception v17

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v17

    .line 697
    .end local v6    # "dstRect":Landroid/graphics/RectF;
    .end local v10    # "matrix":Landroid/graphics/Matrix;
    .end local v16    # "srcRect":Landroid/graphics/RectF;
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v17

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/ColorMode;->backColor:I

    move/from16 v17, v0

    move/from16 v0, v17

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 698
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    move/from16 v17, v0

    move/from16 v0, v17

    neg-int v0, v0

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    move/from16 v18, v0

    move/from16 v0, v18

    neg-int v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    move-object/from16 v0, p1

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 699
    move-object/from16 v0, p1

    invoke-virtual {v0, v15, v11}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 700
    if-eqz p4, :cond_5

    if-nez v12, :cond_a

    if-nez v13, :cond_a

    if-eqz v14, :cond_5

    .line 702
    :cond_a
    move-object/from16 v0, p1

    move-object/from16 v1, p4

    invoke-static {v0, v15, v1}, Lcom/cerience/reader/app/Utils;->drawMsg(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V

    goto/16 :goto_4
.end method

.method public getBackColor()I
    .locals 1

    .prologue
    .line 757
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->backColor:I

    return v0
.end method

.method public getDevRect(I)Lcom/cerience/reader/render/XYRect;
    .locals 1
    .param p1, "pageNum"    # I

    .prologue
    .line 761
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/render/RenderContext;->getDevRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    return-object v0
.end method

.method public getDevRect(IZ)Lcom/cerience/reader/render/XYRect;
    .locals 12
    .param p1, "pageNum"    # I
    .param p2, "needAccuracy"    # Z

    .prologue
    const/4 v11, 0x2

    const/4 v8, 0x0

    const/4 v10, 0x1

    .line 765
    new-instance v2, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v2}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 766
    .local v2, "devRect":Lcom/cerience/reader/render/XYRect;
    iget-boolean v6, p0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v6, :cond_6

    .line 767
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 773
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 774
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    if-lez v6, :cond_1

    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    .line 775
    .local v0, "curHeight":I
    :goto_0
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    if-ne p1, v6, :cond_2

    .line 776
    iput v0, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 778
    :goto_1
    iput v8, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 779
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v4

    .line 780
    .local v4, "pagePadY":I
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int/2addr v6, v4

    add-int/lit8 v7, p1, -0x1

    mul-int/2addr v6, v7

    add-int/2addr v6, v4

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 781
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    if-le p1, v6, :cond_0

    .line 782
    iget v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    sub-int v7, v0, v7

    add-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 829
    .end local v0    # "curHeight":I
    .end local v4    # "pagePadY":I
    :cond_0
    :goto_2
    return-object v2

    .line 774
    :cond_1
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    goto :goto_0

    .line 777
    .restart local v0    # "curHeight":I
    :cond_2
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_1

    .line 789
    .end local v0    # "curHeight":I
    :cond_3
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 790
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    if-lez v6, :cond_4

    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->curPageReflowSize:I

    .line 791
    .local v1, "curWidth":I
    :goto_3
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    if-ne p1, v6, :cond_5

    .line 792
    iput v1, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 794
    :goto_4
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v3

    .line 795
    .local v3, "pagePadX":I
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int/2addr v6, v3

    add-int/lit8 v7, p1, -0x1

    mul-int/2addr v6, v7

    add-int/2addr v6, v3

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 796
    iput v8, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 797
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    if-le p1, v6, :cond_0

    .line 798
    iget v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    sub-int v7, v1, v7

    add-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    goto :goto_2

    .line 790
    .end local v1    # "curWidth":I
    .end local v3    # "pagePadX":I
    :cond_4
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    goto :goto_3

    .line 793
    .restart local v1    # "curWidth":I
    :cond_5
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->width:I

    goto :goto_4

    .line 804
    .end local v1    # "curWidth":I
    :cond_6
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v5

    .line 805
    .local v5, "userRect":Lcom/cerience/reader/render/XYRect;
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 806
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    mul-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    div-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 807
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 808
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->alignment:I

    if-ne v6, v10, :cond_8

    .line 809
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 816
    :goto_5
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-long v6, v6

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-long v8, v8

    mul-long/2addr v6, v8

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-long v8, v8

    div-long/2addr v6, v8

    long-to-int v6, v6

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    mul-int/2addr v7, p1

    add-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 818
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isSinglePageLayout()Z

    move-result v6

    if-nez v6, :cond_7

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-ne v6, v10, :cond_0

    :cond_7
    iget v6, v2, Lcom/cerience/reader/render/XYRect;->height:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    if-ge v6, v7, :cond_0

    .line 819
    iget v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iget v8, v2, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    mul-int/lit8 v9, v9, 0x2

    add-int/2addr v8, v9

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 820
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-ne v6, v10, :cond_0

    iget v6, v2, Lcom/cerience/reader/render/XYRect;->width:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    if-ge v6, v7, :cond_0

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->alignment:I

    if-ne v6, v11, :cond_0

    .line 821
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v7, v2, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    goto/16 :goto_2

    .line 810
    :cond_8
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->alignment:I

    if-ne v6, v11, :cond_9

    .line 811
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    iget v7, v5, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    add-int/2addr v6, v7

    .line 812
    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v7, v8

    iget v8, v2, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 811
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    goto :goto_5

    .line 814
    :cond_9
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v7, v8

    iget v8, v2, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v7, v8

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    sub-int/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    goto/16 :goto_5

    .line 824
    :cond_a
    iget v6, v5, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-long v6, v6

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-long v8, v8

    mul-long/2addr v6, v8

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-long v8, v8

    div-long/2addr v6, v8

    long-to-int v6, v6

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    mul-int/2addr v7, p1

    add-int/2addr v6, v7

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 825
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    iget v7, v5, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    mul-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    div-int/2addr v6, v7

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    add-int/2addr v6, v7

    .line 826
    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->scrollBarWH:I

    sub-int/2addr v7, v8

    iget v8, v2, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    .line 825
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, v2, Lcom/cerience/reader/render/XYRect;->y:I

    goto/16 :goto_2
.end method

.method public getFirstReflowPos()Lcom/cerience/reader/render/XYPoint;
    .locals 4

    .prologue
    .line 833
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 834
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Lcom/cerience/reader/render/XYPoint;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    return-object v1
.end method

.method public getFirstVisiblePage(Lcom/cerience/reader/render/XYPoint;)I
    .locals 9
    .param p1, "scrollA"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    const/4 v6, 0x1

    .line 839
    const/4 v7, 0x0

    invoke-virtual {p0, v7}, Lcom/cerience/reader/render/RenderContext;->getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v3

    .line 840
    .local v3, "mostVisiblePage":I
    const/4 v2, 0x1

    .line 841
    .local v2, "minPage":I
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 842
    if-nez p1, :cond_1

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v7, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 843
    .local v5, "y":I
    :goto_0
    move v1, v3

    .local v1, "i":I
    :goto_1
    if-ge v1, v6, :cond_2

    .line 852
    :goto_2
    move v1, v2

    :goto_3
    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-le v1, v7, :cond_4

    .line 874
    .end local v5    # "y":I
    :cond_0
    :goto_4
    return v6

    .line 842
    .end local v1    # "i":I
    :cond_1
    iget v5, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_0

    .line 844
    .restart local v1    # "i":I
    .restart local v5    # "y":I
    :cond_2
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 845
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    if-gt v7, v5, :cond_3

    .line 846
    move v2, v1

    .line 847
    goto :goto_2

    .line 843
    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 853
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_4
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 854
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    if-le v7, v5, :cond_5

    move v6, v1

    .line 855
    goto :goto_4

    .line 852
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 858
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "i":I
    .end local v5    # "y":I
    :cond_6
    if-nez p1, :cond_7

    iget-object v7, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v7, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 859
    .local v4, "x":I
    :goto_5
    move v1, v3

    .restart local v1    # "i":I
    :goto_6
    if-ge v1, v6, :cond_8

    .line 868
    :goto_7
    move v1, v2

    :goto_8
    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-gt v1, v7, :cond_0

    .line 869
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 870
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    if-le v7, v4, :cond_a

    move v6, v1

    .line 871
    goto :goto_4

    .line 858
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "i":I
    .end local v4    # "x":I
    :cond_7
    iget v4, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto :goto_5

    .line 860
    .restart local v1    # "i":I
    .restart local v4    # "x":I
    :cond_8
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 861
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v7, v8

    if-gt v7, v4, :cond_9

    .line 862
    move v2, v1

    .line 863
    goto :goto_7

    .line 859
    :cond_9
    add-int/lit8 v1, v1, -0x1

    goto :goto_6

    .line 868
    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_8
.end method

.method public getLastNumObjs()I
    .locals 1

    .prologue
    .line 877
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    return v0
.end method

.method public getLastReflowPos()Lcom/cerience/reader/render/XYPoint;
    .locals 2

    .prologue
    .line 880
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getFirstReflowPos()Lcom/cerience/reader/render/XYPoint;

    move-result-object v0

    .line 882
    .local v0, "pos":Lcom/cerience/reader/render/XYPoint;
    :goto_0
    invoke-virtual {p0, v0}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .local v1, "tempPos":Lcom/cerience/reader/render/XYPoint;
    if-nez v1, :cond_0

    .line 884
    return-object v0

    .line 883
    :cond_0
    move-object v0, v1

    goto :goto_0
.end method

.method public getLastVisiblePage(ILcom/cerience/reader/render/XYPoint;)I
    .locals 7
    .param p1, "firstVisiblePage"    # I
    .param p2, "scrollA"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    .line 888
    move v2, p1

    .line 889
    .local v2, "lastVisiblePage":I
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 890
    if-nez p2, :cond_1

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    :goto_0
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int v4, v5, v6

    .line 891
    .local v4, "y":I
    add-int/lit8 v1, p1, 0x1

    .local v1, "i":I
    :goto_1
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-le v1, v5, :cond_2

    .line 906
    .end local v4    # "y":I
    :cond_0
    return v2

    .line 890
    .end local v1    # "i":I
    :cond_1
    iget v5, p2, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_0

    .line 892
    .restart local v1    # "i":I
    .restart local v4    # "y":I
    :cond_2
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 893
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v5, v4, :cond_0

    .line 894
    move v2, v1

    .line 891
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 898
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "i":I
    .end local v4    # "y":I
    :cond_3
    if-nez p2, :cond_4

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->x:I

    :goto_2
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int v3, v5, v6

    .line 899
    .local v3, "x":I
    add-int/lit8 v1, p1, 0x1

    .restart local v1    # "i":I
    :goto_3
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-gt v1, v5, :cond_0

    .line 900
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 901
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    if-ge v5, v3, :cond_0

    .line 902
    move v2, v1

    .line 899
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 898
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "i":I
    .end local v3    # "x":I
    :cond_4
    iget v5, p2, Lcom/cerience/reader/render/XYPoint;->x:I

    goto :goto_2
.end method

.method public getLayout()I
    .locals 1

    .prologue
    .line 910
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    return v0
.end method

.method public getMostVisiblePage(Lcom/cerience/reader/render/XYPoint;)I
    .locals 12
    .param p1, "scrollA"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    const/4 v9, 0x1

    .line 914
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v10

    if-eqz v10, :cond_9

    .line 915
    if-nez p1, :cond_1

    iget-object v10, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v8, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 919
    .local v8, "y":I
    :goto_0
    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    if-gt v8, v10, :cond_2

    move v5, v9

    .line 978
    .end local v8    # "y":I
    :cond_0
    :goto_1
    return v5

    .line 915
    :cond_1
    iget v8, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_0

    .line 921
    .restart local v8    # "y":I
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v10

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v11, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    sub-int/2addr v10, v11

    iget v11, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    sub-int/2addr v10, v11

    if-lt v8, v10, :cond_3

    .line 922
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    goto :goto_1

    .line 925
    :cond_3
    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    div-int/lit8 v10, v10, 0x2

    add-int v1, v10, v8

    .line 928
    .local v1, "centerY":I
    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    div-int/lit8 v4, v10, 0x2

    .line 929
    .local v4, "halfPagePadY":I
    const/4 v6, 0x1

    .line 930
    .local v6, "minPage":I
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    .local v5, "i":I
    :goto_2
    if-ge v5, v9, :cond_5

    .line 939
    :goto_3
    move v5, v6

    :goto_4
    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-le v5, v9, :cond_7

    .line 978
    .end local v1    # "centerY":I
    .end local v4    # "halfPagePadY":I
    .end local v8    # "y":I
    :cond_4
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    goto :goto_1

    .line 931
    .restart local v1    # "centerY":I
    .restart local v4    # "halfPagePadY":I
    .restart local v8    # "y":I
    :cond_5
    invoke-virtual {p0, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 932
    .local v2, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v10, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v11, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v10, v11

    add-int/2addr v10, v4

    if-gt v10, v8, :cond_6

    .line 933
    move v6, v5

    .line 934
    goto :goto_3

    .line 930
    :cond_6
    add-int/lit8 v5, v5, -0x1

    goto :goto_2

    .line 940
    .end local v2    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_7
    invoke-virtual {p0, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 941
    .restart local v2    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v9, v2, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v9, v4

    if-lt v1, v9, :cond_8

    .line 942
    iget v9, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v10, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v9, v10

    add-int/2addr v9, v4

    if-le v1, v9, :cond_0

    .line 939
    :cond_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 946
    .end local v1    # "centerY":I
    .end local v2    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v4    # "halfPagePadY":I
    .end local v5    # "i":I
    .end local v6    # "minPage":I
    .end local v8    # "y":I
    :cond_9
    if-nez p1, :cond_a

    iget-object v10, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v7, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 950
    .local v7, "x":I
    :goto_5
    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    if-gt v7, v10, :cond_b

    move v5, v9

    .line 951
    goto :goto_1

    .line 946
    .end local v7    # "x":I
    :cond_a
    iget v7, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto :goto_5

    .line 952
    .restart local v7    # "x":I
    :cond_b
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getScrollRange()Lcom/cerience/reader/render/XYPoint;

    move-result-object v10

    iget v10, v10, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v11, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    sub-int/2addr v10, v11

    iget v11, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    sub-int/2addr v10, v11

    if-lt v7, v10, :cond_c

    .line 953
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    goto :goto_1

    .line 956
    :cond_c
    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    div-int/lit8 v10, v10, 0x2

    add-int v0, v10, v7

    .line 959
    .local v0, "centerX":I
    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    div-int/lit8 v3, v10, 0x2

    .line 960
    .local v3, "halfPagePadX":I
    const/4 v6, 0x1

    .line 961
    .restart local v6    # "minPage":I
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    .restart local v5    # "i":I
    :goto_6
    if-ge v5, v9, :cond_e

    .line 970
    :goto_7
    move v5, v6

    :goto_8
    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-gt v5, v9, :cond_4

    .line 971
    invoke-virtual {p0, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 972
    .restart local v2    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v9, v2, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v9, v3

    if-lt v0, v9, :cond_d

    .line 973
    iget v9, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v10, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v9, v10

    add-int/2addr v9, v3

    if-le v0, v9, :cond_0

    .line 970
    :cond_d
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 962
    .end local v2    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_e
    invoke-virtual {p0, v5}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v2

    .line 963
    .restart local v2    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v10, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v11, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v10, v11

    add-int/2addr v10, v3

    if-gt v10, v7, :cond_f

    .line 964
    move v6, v5

    .line 965
    goto :goto_7

    .line 961
    :cond_f
    add-int/lit8 v5, v5, -0x1

    goto :goto_6
.end method

.method public getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;
    .locals 10
    .param p1, "curPos"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    .line 982
    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    if-eqz v6, :cond_0

    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v6

    if-lez v6, :cond_0

    .line 983
    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    invoke-virtual {p0, v6}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 984
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 985
    iget v6, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    add-int v5, v6, v7

    .line 986
    .local v5, "yCompare":I
    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v3

    .line 987
    .local v3, "numberLineLocs":I
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_0
    if-lt v1, v3, :cond_1

    .line 1005
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "index":I
    .end local v3    # "numberLineLocs":I
    .end local v5    # "yCompare":I
    :cond_0
    const/4 v6, 0x0

    :goto_1
    return-object v6

    .line 988
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .restart local v1    # "index":I
    .restart local v3    # "numberLineLocs":I
    .restart local v5    # "yCompare":I
    :cond_1
    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v6, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/LineLocation;

    .line 989
    .local v2, "lineLoc":Lcom/cerience/reader/render/LineLocation;
    iget v6, v2, Lcom/cerience/reader/render/LineLocation;->yEnd:I

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v6, v7

    if-le v6, v5, :cond_2

    .line 991
    new-instance v6, Lcom/cerience/reader/render/XYPoint;

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v2, Lcom/cerience/reader/render/LineLocation;->yBegin:I

    iget v9, v0, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v8, v9

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->margin:I

    mul-int/lit8 v9, v9, 0x2

    sub-int/2addr v8, v9

    invoke-direct {v6, v7, v8}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    goto :goto_1

    .line 987
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 995
    .end local v1    # "index":I
    .end local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    .end local v3    # "numberLineLocs":I
    .end local v5    # "yCompare":I
    :cond_3
    iget v6, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    add-int v4, v6, v7

    .line 996
    .local v4, "xCompare":I
    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v3

    .line 997
    .restart local v3    # "numberLineLocs":I
    const/4 v1, 0x0

    .restart local v1    # "index":I
    :goto_2
    if-ge v1, v3, :cond_0

    .line 998
    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v6, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/LineLocation;

    .line 999
    .restart local v2    # "lineLoc":Lcom/cerience/reader/render/LineLocation;
    iget v6, v2, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v6, v7

    if-le v6, v4, :cond_4

    .line 1000
    new-instance v6, Lcom/cerience/reader/render/XYPoint;

    iget v7, v2, Lcom/cerience/reader/render/LineLocation;->xBegin:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v7, v8

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->margin:I

    sub-int/2addr v7, v8

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-direct {v6, v7, v8}, Lcom/cerience/reader/render/XYPoint;-><init>(II)V

    goto :goto_1

    .line 997
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public getOrientation()I
    .locals 1

    .prologue
    .line 1055
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->orientation:I

    return v0
.end method

.method public getPageFromPoint(Lcom/cerience/reader/render/XYPoint;)I
    .locals 7
    .param p1, "ptScreen"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    .line 1009
    const/4 v5, 0x0

    invoke-virtual {p0, v5}, Lcom/cerience/reader/render/RenderContext;->getFirstVisiblePage(Lcom/cerience/reader/render/XYPoint;)I

    move-result v2

    .line 1010
    .local v2, "startPageNum":I
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1011
    iget v5, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v6, v6, Lcom/cerience/reader/render/XYPoint;->y:I

    add-int v4, v5, v6

    .line 1012
    .local v4, "y":I
    move v1, v2

    .local v1, "i":I
    :goto_0
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-le v1, v5, :cond_1

    .line 1025
    .end local v4    # "y":I
    :cond_0
    const/4 v5, 0x1

    :goto_1
    return v5

    .line 1013
    .restart local v4    # "y":I
    :cond_1
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1014
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    sub-int/2addr v5, v6

    if-lt v4, v5, :cond_2

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    add-int/2addr v5, v6

    if-gt v4, v5, :cond_2

    move v5, v1

    .line 1015
    goto :goto_1

    .line 1012
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1018
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    .end local v1    # "i":I
    .end local v4    # "y":I
    :cond_3
    iget v5, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget-object v6, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v6, v6, Lcom/cerience/reader/render/XYPoint;->x:I

    add-int v3, v5, v6

    .line 1019
    .local v3, "x":I
    move v1, v2

    .restart local v1    # "i":I
    :goto_2
    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    if-gt v1, v5, :cond_0

    .line 1020
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1021
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    sub-int/2addr v5, v6

    if-lt v3, v5, :cond_4

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    add-int/2addr v5, v6

    if-gt v3, v5, :cond_4

    move v5, v1

    .line 1022
    goto :goto_1

    .line 1019
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method public getPagePadX()I
    .locals 1

    .prologue
    .line 1029
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->pagePadX:I

    return v0
.end method

.method public getPagePadY()I
    .locals 1

    .prologue
    .line 1033
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->pagePadY:I

    return v0
.end method

.method public getPrevReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;
    .locals 4
    .param p1, "curPos"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    .line 1037
    const/4 v0, 0x0

    .line 1038
    .local v0, "prevPos":Lcom/cerience/reader/render/XYPoint;
    iget-object v2, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/cerience/reader/render/RenderContext;->lineLocs:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 1039
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getFirstReflowPos()Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 1040
    .local v1, "tempPos":Lcom/cerience/reader/render/XYPoint;
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1041
    :goto_0
    if-eqz v1, :cond_0

    iget v2, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v3, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    if-lt v2, v3, :cond_1

    .line 1052
    .end local v1    # "tempPos":Lcom/cerience/reader/render/XYPoint;
    :cond_0
    :goto_1
    return-object v0

    .line 1042
    .restart local v1    # "tempPos":Lcom/cerience/reader/render/XYPoint;
    :cond_1
    move-object v0, v1

    .line 1043
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    goto :goto_0

    .line 1047
    :cond_2
    move-object v0, v1

    .line 1048
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getNextReflowPos(Lcom/cerience/reader/render/XYPoint;)Lcom/cerience/reader/render/XYPoint;

    move-result-object v1

    .line 1046
    :cond_3
    if-eqz v1, :cond_0

    iget v2, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    iget v3, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    if-lt v2, v3, :cond_2

    goto :goto_1
.end method

.method public getRotation()I
    .locals 1

    .prologue
    .line 1056
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    return v0
.end method

.method public getScreenHeight()I
    .locals 1

    .prologue
    .line 1057
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    return v0
.end method

.method public getScreenWidth()I
    .locals 1

    .prologue
    .line 1058
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    return v0
.end method

.method public getScrollRange()Lcom/cerience/reader/render/XYPoint;
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 1062
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->isScrollRangeValid()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1063
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->numPages:I

    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1064
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1065
    iget-boolean v1, p0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v1, :cond_1

    .line 1067
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1073
    :goto_0
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1086
    .end local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_0
    :goto_1
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    return-object v1

    .line 1070
    .restart local v0    # "devRect":Lcom/cerience/reader/render/XYRect;
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto :goto_0

    .line 1075
    :cond_2
    iget-boolean v1, p0, Lcom/cerience/reader/render/RenderContext;->readMode:Z

    if-eqz v1, :cond_3

    .line 1077
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1083
    :goto_2
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadX()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->x:I

    goto :goto_1

    .line 1080
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->scrollRange:Lcom/cerience/reader/render/XYPoint;

    iget v2, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->getPagePadY()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iput v2, v1, Lcom/cerience/reader/render/XYPoint;->y:I

    goto :goto_2
.end method

.method public getUserRect(IZ)Lcom/cerience/reader/render/XYRect;
    .locals 11
    .param p1, "pageNum"    # I
    .param p2, "needAccuracy"    # Z

    .prologue
    .line 1091
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aget-object v8, v8, p1

    if-eqz v8, :cond_1

    .line 1093
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aget-object v5, v8, p1

    .line 1202
    .local v5, "userRect":Lcom/cerience/reader/render/XYRect;
    :cond_0
    :goto_0
    return-object v5

    .line 1095
    .end local v5    # "userRect":Lcom/cerience/reader/render/XYRect;
    :cond_1
    new-instance v5, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v5}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 1096
    .restart local v5    # "userRect":Lcom/cerience/reader/render/XYRect;
    if-eqz p2, :cond_8

    .line 1098
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    iget v10, p0, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    invoke-virtual {v8, p1, v9, v10}, Lcom/cerience/reader/pdf/CpdfRender;->getPageDimensions(III)Lcom/cerience/reader/render/XYDimension;

    move-result-object v4

    .line 1099
    .local v4, "userDim":Lcom/cerience/reader/render/XYDimension;
    iget v8, v4, Lcom/cerience/reader/render/XYDimension;->width:I

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1100
    iget v8, v4, Lcom/cerience/reader/render/XYDimension;->height:I

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    .line 1103
    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v9, 0x5a

    if-eq v8, v9, :cond_2

    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    const/16 v9, 0x10e

    if-ne v8, v9, :cond_3

    .line 1105
    :cond_2
    iget v3, v5, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1106
    .local v3, "temp":I
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1107
    iput v3, v5, Lcom/cerience/reader/render/XYRect;->height:I

    .line 1111
    .end local v3    # "temp":I
    :cond_3
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aput-object v5, v8, p1

    .line 1119
    .end local v4    # "userDim":Lcom/cerience/reader/render/XYDimension;
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v8

    if-eqz v8, :cond_d

    .line 1122
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    add-int/lit8 v9, p1, -0x1

    aget-object v8, v8, v9

    if-eqz v8, :cond_9

    .line 1124
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    add-int/lit8 v9, p1, -0x1

    aget-object v2, v8, v9

    .line 1125
    .local v2, "prevPageRect":Lcom/cerience/reader/render/XYRect;
    iget v8, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget v9, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v8, v9

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1137
    .end local v2    # "prevPageRect":Lcom/cerience/reader/render/XYRect;
    :cond_4
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->defPageHeight:I

    if-eq v8, v9, :cond_5

    .line 1138
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v9, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v7, v8, v9

    .line 1139
    .local v7, "y":I
    add-int/lit8 v0, p1, 0x1

    .local v0, "i":I
    :goto_2
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    array-length v8, v8

    if-lt v0, v8, :cond_b

    .line 1184
    .end local v0    # "i":I
    .end local v7    # "y":I
    :cond_5
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->defPageWidth:I

    if-ne v8, v9, :cond_6

    .line 1185
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->defPageHeight:I

    if-ne v8, v9, :cond_6

    .line 1186
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->minPageWidth:I

    if-lt v8, v9, :cond_6

    .line 1187
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    if-gt v8, v9, :cond_6

    .line 1188
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->minPageHeight:I

    if-lt v8, v9, :cond_6

    .line 1189
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    if-le v8, v9, :cond_0

    .line 1190
    :cond_6
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->invalidateScrollRange()V

    .line 1191
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->minPageWidth:I

    if-ge v8, v9, :cond_12

    .line 1192
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iput v8, p0, Lcom/cerience/reader/render/RenderContext;->minPageWidth:I

    .line 1193
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->calcPagePadding()V

    .line 1196
    :cond_7
    :goto_3
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->minPageHeight:I

    if-ge v8, v9, :cond_13

    .line 1197
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iput v8, p0, Lcom/cerience/reader/render/RenderContext;->minPageHeight:I

    goto/16 :goto_0

    .line 1115
    :cond_8
    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->defPageWidth:I

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    .line 1116
    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->defPageHeight:I

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_1

    .line 1128
    :cond_9
    const/4 v0, 0x1

    .restart local v0    # "i":I
    :goto_4
    if-ge v0, p1, :cond_4

    .line 1129
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aget-object v1, v8, v0

    .line 1130
    .local v1, "pageRect":Lcom/cerience/reader/render/XYRect;
    if-eqz v1, :cond_a

    .line 1131
    iget v8, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v9, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v8, v9

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1128
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1132
    :cond_a
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->defPageHeight:I

    add-int/2addr v8, v9

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->y:I

    goto :goto_5

    .line 1140
    .end local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    .restart local v7    # "y":I
    :cond_b
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aget-object v1, v8, v0

    .line 1141
    .restart local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    if-eqz v1, :cond_c

    .line 1143
    iput v7, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1144
    iget v8, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v7, v8

    .line 1139
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1146
    :cond_c
    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->defPageHeight:I

    add-int/2addr v7, v8

    goto :goto_6

    .line 1153
    .end local v0    # "i":I
    .end local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    .end local v7    # "y":I
    :cond_d
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    add-int/lit8 v9, p1, -0x1

    aget-object v8, v8, v9

    if-eqz v8, :cond_f

    .line 1155
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    add-int/lit8 v9, p1, -0x1

    aget-object v2, v8, v9

    .line 1156
    .restart local v2    # "prevPageRect":Lcom/cerience/reader/render/XYRect;
    iget v8, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1168
    .end local v2    # "prevPageRect":Lcom/cerience/reader/render/XYRect;
    :cond_e
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->defPageWidth:I

    if-eq v8, v9, :cond_5

    .line 1169
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, v5, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v6, v8, v9

    .line 1170
    .local v6, "x":I
    add-int/lit8 v0, p1, 0x1

    .restart local v0    # "i":I
    :goto_7
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    array-length v8, v8

    if-ge v0, v8, :cond_5

    .line 1171
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aget-object v1, v8, v0

    .line 1172
    .restart local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    if-eqz v1, :cond_11

    .line 1174
    iput v6, v1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1175
    iget v8, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v6, v8

    .line 1170
    :goto_8
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1159
    .end local v0    # "i":I
    .end local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "x":I
    :cond_f
    const/4 v0, 0x1

    .restart local v0    # "i":I
    :goto_9
    if-ge v0, p1, :cond_e

    .line 1160
    iget-object v8, p0, Lcom/cerience/reader/render/RenderContext;->userRects:[Lcom/cerience/reader/render/XYRect;

    aget-object v1, v8, v0

    .line 1161
    .restart local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    if-eqz v1, :cond_10

    .line 1162
    iget v8, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1159
    :goto_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 1163
    :cond_10
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->x:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->defPageWidth:I

    add-int/2addr v8, v9

    iput v8, v5, Lcom/cerience/reader/render/XYRect;->x:I

    goto :goto_a

    .line 1177
    .restart local v6    # "x":I
    :cond_11
    iget v8, p0, Lcom/cerience/reader/render/RenderContext;->defPageWidth:I

    add-int/2addr v6, v8

    goto :goto_8

    .line 1194
    .end local v0    # "i":I
    .end local v1    # "pageRect":Lcom/cerience/reader/render/XYRect;
    .end local v6    # "x":I
    :cond_12
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    if-le v8, v9, :cond_7

    .line 1195
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->width:I

    iput v8, p0, Lcom/cerience/reader/render/RenderContext;->maxPageWidth:I

    goto/16 :goto_3

    .line 1198
    :cond_13
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v9, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    if-le v8, v9, :cond_0

    .line 1199
    iget v8, v5, Lcom/cerience/reader/render/XYRect;->height:I

    iput v8, p0, Lcom/cerience/reader/render/RenderContext;->maxPageHeight:I

    goto/16 :goto_0
.end method

.method public isCancelled()Z
    .locals 1

    .prologue
    .line 1225
    iget-boolean v0, p0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    return v0
.end method

.method public isContinuousLayout()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 1229
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    and-int/lit8 v1, v1, 0x1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHorizontalLayout()Z
    .locals 2

    .prologue
    const/high16 v1, 0x10000

    .line 1233
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPageVisible(I)Z
    .locals 8
    .param p1, "pageNum"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1241
    iget v4, p0, Lcom/cerience/reader/render/RenderContext;->curPageNum:I

    if-ne p1, v4, :cond_1

    .line 1256
    :cond_0
    :goto_0
    return v2

    .line 1243
    :cond_1
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    iget-object v4, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v4, v4, Lcom/cerience/reader/render/XYPoint;->x:I

    iget-object v5, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v5, v5, Lcom/cerience/reader/render/XYPoint;->y:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v7, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    invoke-direct {v1, v4, v5, v6, v7}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 1244
    .local v1, "visibleRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0, p1}, Lcom/cerience/reader/render/RenderContext;->getDevRect(I)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1245
    .local v0, "devRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {p0}, Lcom/cerience/reader/render/RenderContext;->isVerticalLayout()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1246
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    if-le v4, v5, :cond_2

    move v2, v3

    .line 1247
    goto :goto_0

    .line 1248
    :cond_2
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    iget v5, v1, Lcom/cerience/reader/render/XYRect;->y:I

    if-ge v4, v5, :cond_0

    move v2, v3

    .line 1249
    goto :goto_0

    .line 1251
    :cond_3
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, v1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v5, v6

    if-le v4, v5, :cond_4

    move v2, v3

    .line 1252
    goto :goto_0

    .line 1253
    :cond_4
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    iget v5, v1, Lcom/cerience/reader/render/XYRect;->x:I

    if-ge v4, v5, :cond_0

    move v2, v3

    .line 1254
    goto :goto_0
.end method

.method public isRendering()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 1260
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSinglePageLayout()Z
    .locals 2

    .prologue
    .line 1268
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isVerticalLayout()Z
    .locals 2

    .prologue
    const/high16 v1, 0x20000

    .line 1272
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public reset(Z)V
    .locals 7
    .param p1, "totalReset"    # Z

    .prologue
    .line 1557
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->pause()V

    .line 1558
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    monitor-enter v1

    .line 1559
    if-eqz p1, :cond_0

    .line 1560
    const/4 v0, 0x0

    :try_start_0
    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->lastNumObjs:I

    .line 1561
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    .line 1562
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->clipAreas:Ljava/util/Vector;

    new-instance v2, Lcom/cerience/reader/render/XYRect;

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget v5, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    iget v6, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1563
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->validRect:Lcom/cerience/reader/render/XYRect;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/render/XYRect;->set(IIII)V

    .line 1558
    monitor-exit v1

    .line 1565
    return-void

    .line 1558
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 3

    .prologue
    const/4 v2, 0x2

    .line 1569
    :goto_0
    monitor-enter p0

    .line 1571
    :goto_1
    :try_start_0
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    if-eqz v0, :cond_1

    .line 1575
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1576
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->render()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1581
    :cond_0
    :try_start_1
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    if-ne v0, v2, :cond_4

    .line 1583
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1591
    :goto_2
    return-void

    .line 1572
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 1578
    :catch_0
    move-exception v0

    .line 1581
    :try_start_3
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    if-ne v0, v2, :cond_2

    .line 1583
    monitor-exit p0

    goto :goto_2

    .line 1569
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    .line 1586
    :cond_2
    const/4 v0, 0x0

    :try_start_4
    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    .line 1569
    :goto_3
    monitor-exit p0

    goto :goto_0

    .line 1580
    :catchall_1
    move-exception v0

    .line 1581
    iget v1, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    if-ne v1, v2, :cond_3

    .line 1583
    monitor-exit p0

    goto :goto_2

    .line 1586
    :cond_3
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    .line 1588
    throw v0

    .line 1586
    :cond_4
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3
.end method

.method public setAlignment(I)V
    .locals 1
    .param p1, "alignmentA"    # I

    .prologue
    .line 1667
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 1668
    iput p1, p0, Lcom/cerience/reader/render/RenderContext;->alignment:I

    .line 1669
    return-void
.end method

.method public setBackColor(I)V
    .locals 0
    .param p1, "backColorA"    # I

    .prologue
    .line 1672
    iput p1, p0, Lcom/cerience/reader/render/RenderContext;->backColor:I

    .line 1673
    return-void
.end method

.method public setBackDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1, "backDrawableA"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 1676
    iput-object p1, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    .line 1677
    return-void
.end method

.method public setLayout(I)V
    .locals 1
    .param p1, "layoutA"    # I

    .prologue
    .line 1680
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    if-eq v0, p1, :cond_0

    .line 1681
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 1682
    iput p1, p0, Lcom/cerience/reader/render/RenderContext;->layout:I

    .line 1683
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->initUserRects()V

    .line 1684
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->calcPagePadding()V

    .line 1685
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->invalidateScrollRange()V

    .line 1687
    :cond_0
    return-void
.end method

.method public setOrientation(I)V
    .locals 0
    .param p1, "orientationA"    # I

    .prologue
    .line 1690
    iput p1, p0, Lcom/cerience/reader/render/RenderContext;->orientation:I

    .line 1691
    return-void
.end method

.method public setRotation(I)V
    .locals 1
    .param p1, "rotationA"    # I

    .prologue
    .line 1694
    iget v0, p0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    if-eq v0, p1, :cond_0

    .line 1695
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 1696
    iput p1, p0, Lcom/cerience/reader/render/RenderContext;->rotation:I

    .line 1697
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->initUserRects()V

    .line 1698
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->calcPagePadding()V

    .line 1699
    invoke-direct {p0}, Lcom/cerience/reader/render/RenderContext;->invalidateScrollRange()V

    .line 1701
    :cond_0
    return-void
.end method

.method public setScreenSize(II)V
    .locals 0
    .param p1, "screenWidthA"    # I
    .param p2, "screenHeightA"    # I

    .prologue
    .line 1704
    iput p1, p0, Lcom/cerience/reader/render/RenderContext;->screenWidth:I

    .line 1705
    iput p2, p0, Lcom/cerience/reader/render/RenderContext;->screenHeight:I

    .line 1706
    return-void
.end method

.method public stop()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1716
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/render/RenderContext;->cancelled:Z

    .line 1717
    monitor-enter p0

    .line 1718
    const/4 v0, 0x2

    :try_start_0
    iput v0, p0, Lcom/cerience/reader/render/RenderContext;->state:I

    .line 1719
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 1717
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1722
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 1724
    :try_start_1
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1726
    :goto_0
    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->thread:Ljava/lang/Thread;

    .line 1729
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 1730
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1731
    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    .line 1734
    :cond_1
    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    .line 1735
    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 1736
    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    .line 1737
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    .line 1738
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 1739
    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->backDrawable:Landroid/graphics/drawable/Drawable;

    .line 1741
    :cond_2
    return-void

    .line 1717
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 1725
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public updateDisplaySize(II)V
    .locals 3
    .param p1, "displayWidth"    # I
    .param p2, "displayHeight"    # I

    .prologue
    .line 1744
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1745
    .local v0, "maxWH":I
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-lt v1, v0, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ge v1, v0, :cond_1

    .line 1746
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderContext;->reset(Z)V

    .line 1747
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1748
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    .line 1749
    iget-object v1, p0, Lcom/cerience/reader/render/RenderContext;->c:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/cerience/reader/render/RenderContext;->bm:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 1751
    :cond_1
    return-void
.end method

.method public updateScroll(Lcom/cerience/reader/render/XYPoint;)V
    .locals 2
    .param p1, "newScroll"    # Lcom/cerience/reader/render/XYPoint;

    .prologue
    .line 1754
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, p1, Lcom/cerience/reader/render/XYPoint;->x:I

    iput v1, v0, Lcom/cerience/reader/render/XYPoint;->x:I

    .line 1755
    iget-object v0, p0, Lcom/cerience/reader/render/RenderContext;->scroll:Lcom/cerience/reader/render/XYPoint;

    iget v1, p1, Lcom/cerience/reader/render/XYPoint;->y:I

    iput v1, v0, Lcom/cerience/reader/render/XYPoint;->y:I

    .line 1756
    return-void
.end method
