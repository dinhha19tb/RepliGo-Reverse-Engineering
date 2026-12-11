.class Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.super Ljava/lang/Object;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnnotDecorator"
.end annotation


# static fields
.field protected static final RECT_MIN_DIM:I = 0x14


# instance fields
.field protected activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

.field protected annot:Lcom/cerience/reader/cpdf/PdfAnnot;

.field protected devRect:Lcom/cerience/reader/render/XYRect;

.field protected handles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/app/AnnotSelector$ActionHandle;",
            ">;"
        }
    .end annotation
.end field

.field protected maxDevPt:Landroid/graphics/Point;

.field protected prevDevPt:Landroid/graphics/Point;

.field protected rv:Lcom/cerience/reader/app/RenderView;

.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 2
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 405
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    iput-object p3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    .line 407
    iput-object p2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    .line 408
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p3}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 409
    invoke-virtual {p1}, Lcom/cerience/reader/app/AnnotSelector;->calcMaxPoint()Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    .line 410
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->createActionHandles()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->handles:Ljava/util/ArrayList;

    .line 411
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 412
    return-void
.end method


# virtual methods
.method protected calcMaxRadius()I
    .locals 6

    .prologue
    .line 424
    const/4 v1, 0x0

    .line 425
    .local v1, "maxRadius":I
    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->handles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1

    .line 430
    return v1

    .line 425
    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 426
    .local v0, "handle":Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getDevDimen(Lcom/cerience/reader/render/XYRect;Z)I

    move-result v2

    .line 427
    .local v2, "radius":I
    if-ge v1, v2, :cond_0

    .line 428
    move v1, v2

    goto :goto_0
.end method

.method protected cancel()V
    .locals 0

    .prologue
    .line 455
    return-void
.end method

.method protected clipToPage(Landroid/graphics/Point;)V
    .locals 2
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    const/4 v1, 0x0

    .line 620
    iget v0, p1, Landroid/graphics/Point;->x:I

    if-gez v0, :cond_0

    .line 621
    iput v1, p1, Landroid/graphics/Point;->x:I

    .line 622
    :cond_0
    iget v0, p1, Landroid/graphics/Point;->y:I

    if-gez v0, :cond_1

    .line 623
    iput v1, p1, Landroid/graphics/Point;->y:I

    .line 624
    :cond_1
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    if-le v0, v1, :cond_2

    .line 625
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iput v0, p1, Landroid/graphics/Point;->x:I

    .line 626
    :cond_2
    iget v0, p1, Landroid/graphics/Point;->y:I

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    if-le v0, v1, :cond_3

    .line 627
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p1, Landroid/graphics/Point;->y:I

    .line 628
    :cond_3
    return-void
.end method

.method protected clipToPage(Lcom/cerience/reader/render/XYRect;)V
    .locals 2
    .param p1, "devR"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    const/4 v1, 0x0

    .line 631
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    if-gez v0, :cond_0

    .line 632
    iput v1, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 633
    :cond_0
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    if-gez v0, :cond_1

    .line 634
    iput v1, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 635
    :cond_1
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    if-le v0, v1, :cond_2

    .line 636
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 637
    :cond_2
    iget v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    if-le v0, v1, :cond_3

    .line 638
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget v1, p1, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 639
    :cond_3
    return-void
.end method

.method protected contains(III)Z
    .locals 3
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "pad"    # I

    .prologue
    const/4 v0, 0x0

    .line 527
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->width:I

    if-ltz v1, :cond_1

    .line 528
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, p3

    if-lt p1, v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v1, p3

    if-le p1, v1, :cond_2

    .line 541
    :cond_0
    :goto_0
    return v0

    .line 531
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    sub-int/2addr v1, p3

    if-lt p1, v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v1, p3

    if-gt p1, v1, :cond_0

    .line 534
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->height:I

    if-ltz v1, :cond_4

    .line 535
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, p3

    if-lt p2, v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v1, p3

    if-gt p2, v1, :cond_0

    .line 541
    :cond_3
    const/4 v0, 0x1

    goto :goto_0

    .line 538
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    sub-int/2addr v1, p3

    if-lt p2, v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v1, p3

    if-le p2, v1, :cond_3

    goto :goto_0
.end method

.method protected createActionHandles()Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/app/AnnotSelector$ActionHandle;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v6, 0x0

    .line 415
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 416
    .local v7, "actionHandles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/AnnotSelector$ActionHandle;>;"
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v3, 0x0

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;IILcom/cerience/reader/render/XYRect;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_0
    const/16 v0, 0x9

    if-lt v3, v0, :cond_0

    .line 420
    return-object v7

    .line 418
    :cond_0
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;IILcom/cerience/reader/render/XYRect;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v5, 0x1

    .line 644
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v3}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 645
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 646
    iget v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v3, v3, -0x1

    iput v3, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 647
    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v4}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v4

    invoke-virtual {v3, v4, v0}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v2

    .line 650
    .local v2, "screenRect":Landroid/graphics/Rect;
    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevBorderWidth()I

    move-result v3

    if-lez v3, :cond_0

    .line 651
    invoke-virtual {v2, v5, v5}, Landroid/graphics/Rect;->inset(II)V

    .line 652
    :cond_0
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 653
    .local v1, "p":Landroid/graphics/Paint;
    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 654
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 655
    const/16 v3, 0x60

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 656
    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 657
    return-void
.end method

.method protected drawHandles(Landroid/graphics/Canvas;)V
    .locals 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 662
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v2}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 663
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 664
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 665
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v3

    invoke-virtual {v2, v3, v0}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v1

    .line 666
    .local v1, "screenRect":Landroid/graphics/Rect;
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v1, v2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V

    .line 667
    return-void
.end method

.method protected drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "screenRect"    # Landroid/graphics/Rect;
    .param p3, "sizeForMin"    # Z

    .prologue
    .line 670
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->handles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 673
    return-void

    .line 670
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 671
    .local v0, "handle":Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    invoke-virtual {v0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V

    goto :goto_0
.end method

.method protected getMinRectSize()I
    .locals 3

    .prologue
    .line 615
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevBorderWidthF()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 616
    .local v0, "minSize":I
    const/16 v1, 0x14

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    return v1
.end method

.method protected getSoftKeyboardSize()I
    .locals 1

    .prologue
    .line 495
    const/4 v0, 0x0

    return v0
.end method

.method protected hitTest(II)Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    .locals 7
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 502
    const/4 v4, 0x0

    .line 504
    .local v4, "minHandle":Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->calcMaxRadius()I

    move-result v5

    mul-int/lit8 v2, v5, 0x3

    .line 505
    .local v2, "maxDist":I
    invoke-virtual {p0, p1, p2, v2}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->contains(III)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 507
    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    .line 509
    move v3, v2

    .line 510
    .local v3, "minDist":I
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->handles:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_2

    .line 523
    .end local v3    # "minDist":I
    :cond_1
    return-object v4

    .line 510
    .restart local v3    # "minDist":I
    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 511
    .local v1, "handle":Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    if-nez v4, :cond_3

    invoke-virtual {v1}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getPosition()I

    move-result v6

    if-nez v6, :cond_3

    .line 512
    move-object v4, v1

    .line 513
    goto :goto_0

    .line 514
    :cond_3
    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->distance(II)I

    move-result v0

    .line 516
    .local v0, "dist":I
    if-lt v3, v0, :cond_0

    .line 517
    move v3, v0

    .line 518
    move-object v4, v1

    goto :goto_0
.end method

.method protected isActived()Z
    .locals 1

    .prologue
    .line 487
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isEditing()Z
    .locals 1

    .prologue
    .line 483
    const/4 v0, 0x0

    return v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 498
    return-void
.end method

.method protected onPinchZoom()V
    .locals 0

    .prologue
    .line 480
    return-void
.end method

.method protected onTouchCancel()Z
    .locals 2

    .prologue
    .line 475
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 476
    .local v0, "handled":Z
    :goto_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 477
    return v0

    .line 475
    .end local v0    # "handled":Z
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onTouchDown(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 458
    iget v0, p1, Landroid/graphics/Point;->x:I

    iget v1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->hitTest(II)Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 459
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onTouchMove(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 463
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->clipToPage(Landroid/graphics/Point;)V

    .line 464
    invoke-virtual {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->updateRect(Landroid/graphics/Point;)V

    .line 465
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onTouchUp(Landroid/graphics/Point;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "devPt"    # Landroid/graphics/Point;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 469
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 470
    .local v0, "handled":Z
    :goto_0
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 471
    return v0

    .line 469
    .end local v0    # "handled":Z
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected refresh()V
    .locals 5

    .prologue
    .line 441
    new-instance v2, Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    iput-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 443
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 444
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v0, v2, v3

    .line 445
    .local v0, "xDiff":I
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v2, Lcom/cerience/reader/render/XYRect;->x:I

    div-int/lit8 v4, v0, 0x2

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 446
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v0

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 448
    .end local v0    # "xDiff":I
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 449
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v1, v2, v3

    .line 450
    .local v1, "yDiff":I
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v2, Lcom/cerience/reader/render/XYRect;->y:I

    div-int/lit8 v4, v1, 0x2

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 451
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 453
    .end local v1    # "yDiff":I
    :cond_1
    return-void
.end method

.method setMoveThreshold()V
    .locals 2

    .prologue
    .line 491
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    const/4 v1, 0x0

    iput v1, v0, Lcom/cerience/reader/app/AnnotSelector;->moveThreshold:I

    .line 492
    return-void
.end method

.method protected updateActionHandles()V
    .locals 4

    .prologue
    .line 434
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/cpdf/PdfAnnot;->makeScalarRect(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 435
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->handles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 438
    return-void

    .line 435
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 436
    .local v1, "handle":Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->updatePoint(Lcom/cerience/reader/render/XYRect;)V

    goto :goto_0
.end method

.method protected updateRect(Landroid/graphics/Point;)V
    .locals 9
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    const/4 v8, 0x0

    .line 545
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    if-eqz v4, :cond_0

    .line 546
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getAction()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 548
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getPosition()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    .line 607
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->updateActionHandles()V

    .line 608
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v5, p1, Landroid/graphics/Point;->x:I

    iput v5, v4, Landroid/graphics/Point;->x:I

    .line 609
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v5, p1, Landroid/graphics/Point;->y:I

    iput v5, v4, Landroid/graphics/Point;->y:I

    .line 610
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 611
    return-void

    .line 550
    :pswitch_0
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    add-int/lit8 v0, v4, -0x1

    .line 551
    .local v0, "x2":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    add-int/lit8 v2, v4, -0x1

    .line 552
    .local v2, "y2":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v5

    sub-int v5, v0, v5

    iget v6, p1, Landroid/graphics/Point;->x:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 553
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v5

    sub-int v5, v2, v5

    iget v6, p1, Landroid/graphics/Point;->y:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 554
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v5, v0, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    .line 555
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v5, v2, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    goto :goto_0

    .line 558
    .end local v0    # "x2":I
    .end local v2    # "y2":I
    :pswitch_1
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    add-int/lit8 v2, v4, -0x1

    .line 559
    .restart local v2    # "y2":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, p1, Landroid/graphics/Point;->x:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    .line 560
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v5

    sub-int v5, v2, v5

    iget v6, p1, Landroid/graphics/Point;->y:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 561
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v5, v2, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    goto/16 :goto_0

    .line 564
    .end local v2    # "y2":I
    :pswitch_2
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    add-int/lit8 v0, v4, -0x1

    .line 565
    .restart local v0    # "x2":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v5

    sub-int v5, v0, v5

    iget v6, p1, Landroid/graphics/Point;->x:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 566
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, p1, Landroid/graphics/Point;->y:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    .line 567
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v5, v0, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    goto/16 :goto_0

    .line 570
    .end local v0    # "x2":I
    :pswitch_3
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, p1, Landroid/graphics/Point;->x:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    .line 571
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, p1, Landroid/graphics/Point;->y:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    goto/16 :goto_0

    .line 574
    :pswitch_4
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    add-int/lit8 v2, v4, -0x1

    .line 575
    .restart local v2    # "y2":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v5

    sub-int v5, v2, v5

    iget v6, p1, Landroid/graphics/Point;->y:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 576
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v5, v2, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    goto/16 :goto_0

    .line 579
    .end local v2    # "y2":I
    :pswitch_5
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, p1, Landroid/graphics/Point;->y:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->height:I

    goto/16 :goto_0

    .line 582
    :pswitch_6
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    add-int/lit8 v0, v4, -0x1

    .line 583
    .restart local v0    # "x2":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v5

    sub-int v5, v0, v5

    iget v6, p1, Landroid/graphics/Point;->x:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 584
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v5, v0, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    goto/16 :goto_0

    .line 587
    .end local v0    # "x2":I
    :pswitch_7
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->getMinRectSize()I

    move-result v7

    add-int/2addr v6, v7

    iget v7, p1, Landroid/graphics/Point;->x:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->width:I

    goto/16 :goto_0

    .line 591
    :pswitch_8
    iget v4, p1, Landroid/graphics/Point;->x:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int v1, v4, v5

    .line 592
    .local v1, "xShift":I
    iget v4, p1, Landroid/graphics/Point;->y:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    sub-int v3, v4, v5

    .line 593
    .local v3, "yShift":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v5, v1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 594
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v5, v3

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 595
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->clipToPage(Lcom/cerience/reader/render/XYRect;)V

    goto/16 :goto_0

    .line 598
    .end local v1    # "xShift":I
    .end local v3    # "yShift":I
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    invoke-virtual {v4}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getAction()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 600
    iget v4, p1, Landroid/graphics/Point;->x:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    sub-int v1, v4, v5

    .line 601
    .restart local v1    # "xShift":I
    iget v4, p1, Landroid/graphics/Point;->y:I

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    sub-int v3, v4, v5

    .line 602
    .restart local v3    # "yShift":I
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v5, v1

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->x:I

    .line 603
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v5, v3

    iput v5, v4, Lcom/cerience/reader/render/XYRect;->y:I

    .line 604
    iget-object v4, p0, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {p0, v4}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->clipToPage(Lcom/cerience/reader/render/XYRect;)V

    goto/16 :goto_0

    .line 548
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_0
        :pswitch_3
        :pswitch_1
        :pswitch_2
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method
