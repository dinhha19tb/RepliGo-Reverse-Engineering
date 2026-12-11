.class Lcom/cerience/reader/app/AnnotSelector$LineDecorator;
.super Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LineDecorator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 781
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    .line 782
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 783
    return-void
.end method

.method private resizeX1Y1(Landroid/graphics/Point;)V
    .locals 6
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    const/4 v5, 0x0

    .line 847
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v2, v3

    add-int/lit8 v0, v2, -0x1

    .line 848
    .local v0, "x2":I
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    add-int/lit8 v1, v2, -0x1

    .line 849
    .local v1, "y2":I
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget v4, p1, Landroid/graphics/Point;->x:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->x:I

    .line 850
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    iget v4, p1, Landroid/graphics/Point;->y:I

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->y:I

    .line 851
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int v3, v0, v3

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->width:I

    .line 852
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v3, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int v3, v1, v3

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/cerience/reader/render/XYRect;->height:I

    .line 854
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {p0, v2, v0, v1}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->snapLineToAngle(Lcom/cerience/reader/render/XYRect;II)V

    .line 855
    return-void
.end method

.method private resizeX2Y2(Landroid/graphics/Point;)V
    .locals 5
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    .line 858
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget v2, p1, Landroid/graphics/Point;->x:I

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 859
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v2, p1, Landroid/graphics/Point;->y:I

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 860
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct {p0, v0, v3, v3}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->snapLineToAngle(Lcom/cerience/reader/render/XYRect;II)V

    .line 861
    return-void
.end method

.method private snapLineToAngle(Lcom/cerience/reader/render/XYRect;II)V
    .locals 9
    .param p1, "devRect"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "xEnd"    # I
    .param p3, "yEnd"    # I

    .prologue
    const/4 v8, 0x0

    const/4 v7, -0x1

    .line 895
    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v5

    iget-object v5, v5, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v5, v5, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v5, v5

    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v6}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v6

    iget-object v6, v6, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v6, v6, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v6, v6

    div-float v2, v5, v6

    .line 896
    .local v2, "scale":F
    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v2

    const v6, 0x40855555

    mul-float/2addr v5, v6

    float-to-int v3, v5

    .line 897
    .local v3, "threshold":I
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v4

    .line 898
    .local v4, "width":I
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 899
    .local v1, "height":I
    sub-int v5, v4, v1

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    mul-int/lit8 v6, v3, 0x2

    if-ge v5, v6, :cond_4

    .line 901
    add-int v5, v4, v1

    div-int/lit8 v0, v5, 0x2

    .line 902
    .local v0, "average":I
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    if-gez v5, :cond_3

    neg-int v5, v0

    :goto_0
    iput v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 903
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->height:I

    if-gez v5, :cond_0

    neg-int v0, v0

    .end local v0    # "average":I
    :cond_0
    iput v0, p1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 906
    if-eq p2, v7, :cond_1

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int v5, p2, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, p1, Lcom/cerience/reader/render/XYRect;->x:I

    .line 907
    :cond_1
    if-eq p3, v7, :cond_2

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v5, p3, v5

    add-int/lit8 v5, v5, 0x1

    iput v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 921
    :cond_2
    :goto_1
    return-void

    .restart local v0    # "average":I
    :cond_3
    move v5, v0

    .line 902
    goto :goto_0

    .line 908
    .end local v0    # "average":I
    :cond_4
    if-ge v4, v3, :cond_5

    .line 910
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->height:I

    if-eqz v5, :cond_2

    .line 911
    iput v8, p1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 912
    if-eq p2, v7, :cond_2

    iput p2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    goto :goto_1

    .line 914
    :cond_5
    if-ge v1, v3, :cond_2

    .line 916
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    if-eqz v5, :cond_2

    .line 917
    iput v8, p1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 918
    if-eq p3, v7, :cond_2

    iput p3, p1, Lcom/cerience/reader/render/XYRect;->y:I

    goto :goto_1
.end method


# virtual methods
.method protected contains(III)Z
    .locals 3
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "pad"    # I

    .prologue
    .line 814
    invoke-super {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->contains(III)Z

    move-result v1

    if-nez v1, :cond_0

    .line 815
    const/4 v0, 0x0

    .line 827
    :goto_0
    return v0

    .line 818
    :cond_0
    const/4 v0, 0x0

    .line 819
    .local v0, "contained":Z
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, p3, :cond_1

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, p3, :cond_1

    .line 820
    const/4 v0, 0x1

    .line 821
    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, p3, :cond_2

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, p3, :cond_2

    .line 822
    const/4 v0, 0x1

    .line 823
    goto :goto_0

    .line 825
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/cerience/reader/app/RenderState;->readMode:Z

    invoke-virtual {v1, p1, p2, v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->contains(IIZ)Z

    move-result v0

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

    .line 786
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 787
    .local v7, "actionHandles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/AnnotSelector$ActionHandle;>;"
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v3, 0x0

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;IILcom/cerience/reader/render/XYRect;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 788
    const/4 v3, 0x1

    .local v3, "i":I
    :goto_0
    const/4 v0, 0x3

    if-lt v3, v0, :cond_0

    .line 791
    return-object v7

    .line 789
    :cond_0
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;IILcom/cerience/reader/render/XYRect;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 788
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 14
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 865
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v7

    .line 866
    .local v7, "pageNum":I
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v7, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v9

    .line 867
    .local v9, "screenPt1":Landroid/graphics/Point;
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v13, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 868
    .local v13, "width":I
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 869
    .local v6, "height":I
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v1, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v1, v13

    int-to-float v1, v1

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v2, v2, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v2, v6

    int-to-float v2, v2

    invoke-virtual {v0, v7, v1, v2}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v10

    .line 870
    .local v10, "screenPt2":Landroid/graphics/Point;
    new-instance v11, Landroid/graphics/Rect;

    iget v0, v9, Landroid/graphics/Point;->x:I

    iget v1, v9, Landroid/graphics/Point;->y:I

    iget v2, v10, Landroid/graphics/Point;->x:I

    iget v3, v10, Landroid/graphics/Point;->y:I

    invoke-direct {v11, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 872
    .local v11, "screenRect":Landroid/graphics/Rect;
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 873
    .local v5, "p":Landroid/graphics/Paint;
    const/high16 v0, -0x1000000

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 874
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 875
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v0}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v1

    iget-object v1, v1, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v1, v1, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v1, v1

    div-float v8, v0, v1

    .line 876
    .local v8, "scale":F
    const/high16 v0, 0x42e10000    # 112.5f

    mul-float v12, v0, v8

    .line 877
    .local v12, "selectWidth":F
    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 878
    const/16 v0, 0x60

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 879
    iget v0, v11, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget v0, v11, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    iget v0, v11, Landroid/graphics/Rect;->right:I

    int-to-float v3, v0

    iget v0, v11, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 880
    return-void
.end method

.method protected drawHandles(Landroid/graphics/Canvas;)V
    .locals 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 884
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v6}, Lcom/cerience/reader/cpdf/PdfAnnot;->getPageNum()I

    move-result v1

    .line 885
    .local v1, "pageNum":I
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v7, v7

    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v8, v8

    invoke-virtual {v6, v1, v7, v8}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v2

    .line 886
    .local v2, "screenPt1":Landroid/graphics/Point;
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v5, v6, Lcom/cerience/reader/render/XYRect;->width:I

    .line 887
    .local v5, "width":I
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v0, v6, Lcom/cerience/reader/render/XYRect;->height:I

    .line 888
    .local v0, "height":I
    iget-object v6, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget-object v7, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v7, v7, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v7, v5

    int-to-float v7, v7

    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v8, v0

    int-to-float v8, v8

    invoke-virtual {v6, v1, v7, v8}, Lcom/cerience/reader/app/RenderView;->getScreenPoint(IFF)Landroid/graphics/Point;

    move-result-object v3

    .line 889
    .local v3, "screenPt2":Landroid/graphics/Point;
    new-instance v4, Landroid/graphics/Rect;

    iget v6, v2, Landroid/graphics/Point;->x:I

    iget v7, v2, Landroid/graphics/Point;->y:I

    iget v8, v3, Landroid/graphics/Point;->x:I

    iget v9, v3, Landroid/graphics/Point;->y:I

    invoke-direct {v4, v6, v7, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 890
    .local v4, "screenRect":Landroid/graphics/Rect;
    const/4 v6, 0x0

    invoke-virtual {p0, p1, v4, v6}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V

    .line 891
    return-void
.end method

.method protected refresh()V
    .locals 2

    .prologue
    .line 804
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v1}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRect()Lcom/cerience/reader/render/XYRect;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 805
    return-void
.end method

.method setMoveThreshold()V
    .locals 2

    .prologue
    .line 809
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    const/4 v1, 0x5

    iput v1, v0, Lcom/cerience/reader/app/AnnotSelector;->moveThreshold:I

    .line 810
    return-void
.end method

.method protected updateActionHandles()V
    .locals 4

    .prologue
    .line 796
    iget-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 797
    .local v0, "devR":Lcom/cerience/reader/render/XYRect;
    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->handles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 800
    return-void

    .line 797
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    .line 798
    .local v1, "handle":Lcom/cerience/reader/app/AnnotSelector$ActionHandle;
    invoke-virtual {v1, v0}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->updatePoint(Lcom/cerience/reader/render/XYRect;)V

    goto :goto_0
.end method

.method protected updateRect(Landroid/graphics/Point;)V
    .locals 3
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    const/4 v2, 0x2

    .line 832
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    invoke-virtual {v1}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_0

    .line 833
    invoke-super {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;->updateRect(Landroid/graphics/Point;)V

    .line 843
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->updateActionHandles()V

    .line 844
    return-void

    .line 835
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    invoke-virtual {v1}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getPosition()I

    move-result v0

    .line 836
    .local v0, "pos":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 837
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->resizeX1Y1(Landroid/graphics/Point;)V

    .line 841
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    goto :goto_0

    .line 838
    :cond_2
    if-ne v0, v2, :cond_1

    .line 839
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/AnnotSelector$LineDecorator;->resizeX2Y2(Landroid/graphics/Point;)V

    goto :goto_1
.end method
