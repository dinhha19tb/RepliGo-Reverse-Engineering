.class Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;
.super Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StickyNoteDecorator"
.end annotation


# instance fields
.field private outline:Landroid/graphics/Path;

.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 1
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 927
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    .line 928
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 929
    check-cast p3, Lcom/cerience/reader/cpdf/PdfTextAnnot;

    .end local p3    # "annot":Lcom/cerience/reader/cpdf/PdfAnnot;
    invoke-virtual {p3}, Lcom/cerience/reader/cpdf/PdfTextAnnot;->getOutlinePath()Landroid/graphics/Path;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->outline:Landroid/graphics/Path;

    .line 930
    return-void
.end method


# virtual methods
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
    .line 933
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 934
    .local v7, "actionHandles":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/cerience/reader/app/AnnotSelector$ActionHandle;>;"
    new-instance v0, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    iget-object v1, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    iget-object v2, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    const/4 v3, 0x0

    const/4 v4, 0x2

    iget-object v5, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;IILcom/cerience/reader/render/XYRect;Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 935
    return-object v7
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 965
    new-instance v6, Landroid/graphics/Path;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->outline:Landroid/graphics/Path;

    invoke-direct {v6, v13}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 966
    .local v6, "path":Landroid/graphics/Path;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v13}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v7

    .line 967
    .local v7, "rs":Lcom/cerience/reader/app/RenderState;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    .line 968
    .local v1, "devR":Lcom/cerience/reader/render/XYRect;
    iget-boolean v13, v7, Lcom/cerience/reader/app/RenderState;->readMode:Z

    if-eqz v13, :cond_0

    .line 969
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    invoke-virtual {v13}, Lcom/cerience/reader/cpdf/PdfAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v2

    .line 970
    .local v2, "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    new-instance v1, Lcom/cerience/reader/render/XYRect;

    .end local v1    # "devR":Lcom/cerience/reader/render/XYRect;
    invoke-virtual {v2}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v1, v13}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 971
    .restart local v1    # "devR":Lcom/cerience/reader/render/XYRect;
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v14, v1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v9, v13, v14

    .line 973
    .local v9, "unscaledY2":I
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->width:I

    iget-object v14, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v14, v14, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v13, v14

    iget-object v14, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v14, v14, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v13, v14

    iput v13, v1, Lcom/cerience/reader/render/XYRect;->width:I

    .line 974
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->height:I

    iget-object v14, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v14, v14, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    mul-int/2addr v13, v14

    iget-object v14, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v14, v14, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    div-int/2addr v13, v14

    iput v13, v1, Lcom/cerience/reader/render/XYRect;->height:I

    .line 975
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->y:I

    if-gez v13, :cond_2

    .line 977
    const/4 v13, 0x0

    iput v13, v1, Lcom/cerience/reader/render/XYRect;->y:I

    .line 983
    .end local v2    # "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v9    # "unscaledY2":I
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    iget v14, v7, Lcom/cerience/reader/app/RenderState;->pageNum:I

    invoke-virtual {v13, v14, v1}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v8

    .line 984
    .local v8, "screenRect":Landroid/graphics/Rect;
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 985
    .local v4, "matrix":Landroid/graphics/Matrix;
    iget-object v13, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v13, v13, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    int-to-float v13, v13

    iget-object v14, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v14, v14, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    int-to-float v14, v14

    div-float/2addr v13, v14

    const v14, 0x3fe66666    # 1.8f

    mul-float/2addr v13, v14

    iget-object v14, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v14, v14, Lcom/cerience/reader/render/RenderContext;->vDevDPI:I

    int-to-float v14, v14

    iget-object v15, v7, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    iget v15, v15, Lcom/cerience/reader/render/RenderContext;->vUserDPI:I

    int-to-float v15, v15

    div-float/2addr v14, v15

    const v15, 0x3fe66666    # 1.8f

    mul-float/2addr v14, v15

    invoke-virtual {v4, v13, v14}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 986
    iget v13, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    int-to-float v13, v13

    invoke-virtual {v4, v13}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 987
    invoke-virtual {v8}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v11

    .line 988
    .local v11, "xCenter":F
    invoke-virtual {v8}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v12

    .line 989
    .local v12, "yCenter":F
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v13

    int-to-float v13, v13

    const v14, 0x3fe66666    # 1.8f

    mul-float v10, v13, v14

    .line 990
    .local v10, "width":F
    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v13

    int-to-float v13, v13

    const v14, 0x3fe66666    # 1.8f

    mul-float v3, v13, v14

    .line 991
    .local v3, "height":F
    iget v13, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    if-nez v13, :cond_3

    .line 992
    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v13, v10

    sub-float v13, v11, v13

    const v14, 0x3ee38866    # 0.4444f

    mul-float/2addr v14, v3

    sub-float v14, v12, v14

    invoke-virtual {v4, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 999
    :cond_1
    :goto_1
    invoke-virtual {v6, v4}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 1000
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    .line 1001
    .local v5, "p":Landroid/graphics/Paint;
    sget-object v13, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1002
    const/high16 v13, -0x1000000

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1003
    const/4 v13, 0x1

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 1004
    const/16 v13, 0x60

    invoke-virtual {v5, v13}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1005
    move-object/from16 v0, p1

    invoke-virtual {v0, v6, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1006
    return-void

    .line 979
    .end local v3    # "height":F
    .end local v4    # "matrix":Landroid/graphics/Matrix;
    .end local v5    # "p":Landroid/graphics/Paint;
    .end local v8    # "screenRect":Landroid/graphics/Rect;
    .end local v10    # "width":F
    .end local v11    # "xCenter":F
    .end local v12    # "yCenter":F
    .restart local v2    # "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .restart local v9    # "unscaledY2":I
    :cond_2
    iget v13, v1, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int v13, v9, v13

    iput v13, v1, Lcom/cerience/reader/render/XYRect;->y:I

    goto/16 :goto_0

    .line 993
    .end local v2    # "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    .end local v9    # "unscaledY2":I
    .restart local v3    # "height":F
    .restart local v4    # "matrix":Landroid/graphics/Matrix;
    .restart local v8    # "screenRect":Landroid/graphics/Rect;
    .restart local v10    # "width":F
    .restart local v11    # "xCenter":F
    .restart local v12    # "yCenter":F
    :cond_3
    iget v13, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v14, 0x5a

    if-ne v13, v14, :cond_4

    .line 994
    const v13, 0x3ee38866    # 0.4444f

    mul-float/2addr v13, v10

    add-float/2addr v13, v11

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v14, v3

    sub-float v14, v12, v14

    invoke-virtual {v4, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_1

    .line 995
    :cond_4
    iget v13, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v14, 0xb4

    if-ne v13, v14, :cond_5

    .line 996
    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v13, v10

    add-float/2addr v13, v11

    const v14, 0x3ee38866    # 0.4444f

    mul-float/2addr v14, v3

    add-float/2addr v14, v12

    invoke-virtual {v4, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_1

    .line 997
    :cond_5
    iget v13, v7, Lcom/cerience/reader/app/RenderState;->rotation:I

    const/16 v14, 0x10e

    if-ne v13, v14, :cond_1

    .line 998
    const v13, 0x3ee38866    # 0.4444f

    mul-float/2addr v13, v10

    sub-float v13, v11, v13

    const/high16 v14, 0x3f000000    # 0.5f

    mul-float/2addr v14, v3

    add-float/2addr v14, v12

    invoke-virtual {v4, v13, v14}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_1
.end method

.method protected updateRect(Landroid/graphics/Point;)V
    .locals 11
    .param p1, "devPt"    # Landroid/graphics/Point;

    .prologue
    .line 940
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->activeHandle:Lcom/cerience/reader/app/AnnotSelector$ActionHandle;

    invoke-virtual {v8}, Lcom/cerience/reader/app/AnnotSelector$ActionHandle;->getAction()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_1

    .line 941
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->width:I

    if-gez v8, :cond_2

    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->x:I

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v9, v9, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v8, v9

    add-int/lit8 v0, v8, 0x1

    .line 942
    .local v0, "left":I
    :goto_0
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->height:I

    if-gez v8, :cond_3

    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v8, v8, Lcom/cerience/reader/render/XYRect;->y:I

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v9, v9, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v8, v9

    add-int/lit8 v1, v8, 0x1

    .line 943
    .local v1, "top":I
    :goto_1
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v8, v8, Landroid/graphics/Point;->x:I

    sub-int v3, v8, v0

    .line 944
    .local v3, "xOffsetInRect":I
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v8, v8, Landroid/graphics/Point;->y:I

    sub-int v6, v8, v1

    .line 946
    .local v6, "yOffsetInRect":I
    iget v8, p1, Landroid/graphics/Point;->x:I

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v9, v9, Landroid/graphics/Point;->x:I

    iget-object v10, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v10, v10, Lcom/cerience/reader/render/XYRect;->width:I

    sub-int/2addr v10, v3

    sub-int/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 947
    .local v2, "xDev":I
    iget v8, p1, Landroid/graphics/Point;->y:I

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v8

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->maxDevPt:Landroid/graphics/Point;

    iget v9, v9, Landroid/graphics/Point;->y:I

    iget-object v10, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v10, v10, Lcom/cerience/reader/render/XYRect;->height:I

    sub-int/2addr v10, v6

    sub-int/2addr v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 948
    .local v5, "yDev":I
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v8, v8, Landroid/graphics/Point;->x:I

    sub-int v4, v2, v8

    .line 949
    .local v4, "xShift":I
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->prevDevPt:Landroid/graphics/Point;

    iget v8, v8, Landroid/graphics/Point;->y:I

    sub-int v7, v5, v8

    .line 950
    .local v7, "yShift":I
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->prevDevPt:Landroid/graphics/Point;

    iput v2, v8, Landroid/graphics/Point;->x:I

    .line 951
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->prevDevPt:Landroid/graphics/Point;

    iput v5, v8, Landroid/graphics/Point;->y:I

    .line 953
    if-nez v4, :cond_0

    if-eqz v7, :cond_1

    .line 955
    :cond_0
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v9, v8, Lcom/cerience/reader/render/XYRect;->x:I

    add-int/2addr v9, v4

    iput v9, v8, Lcom/cerience/reader/render/XYRect;->x:I

    .line 956
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v9, v8, Lcom/cerience/reader/render/XYRect;->y:I

    add-int/2addr v9, v7

    iput v9, v8, Lcom/cerience/reader/render/XYRect;->y:I

    .line 957
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    iget-object v9, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v8, v9}, Lcom/cerience/reader/cpdf/PdfAnnot;->setDevRect(Lcom/cerience/reader/render/XYRect;)V

    .line 960
    .end local v0    # "left":I
    .end local v1    # "top":I
    .end local v2    # "xDev":I
    .end local v3    # "xOffsetInRect":I
    .end local v4    # "xShift":I
    .end local v5    # "yDev":I
    .end local v6    # "yOffsetInRect":I
    .end local v7    # "yShift":I
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->updateActionHandles()V

    .line 961
    return-void

    .line 941
    :cond_2
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v0, v8, Lcom/cerience/reader/render/XYRect;->x:I

    goto :goto_0

    .line 942
    .restart local v0    # "left":I
    :cond_3
    iget-object v8, p0, Lcom/cerience/reader/app/AnnotSelector$StickyNoteDecorator;->devRect:Lcom/cerience/reader/render/XYRect;

    iget v1, v8, Lcom/cerience/reader/render/XYRect;->y:I

    goto :goto_1
.end method
