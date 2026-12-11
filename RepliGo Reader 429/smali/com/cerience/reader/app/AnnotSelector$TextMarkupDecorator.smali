.class Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;
.super Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;
.source "AnnotSelector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/app/AnnotSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextMarkupDecorator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cerience/reader/app/AnnotSelector;


# direct methods
.method constructor <init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p2, "rv"    # Lcom/cerience/reader/app/RenderView;
    .param p3, "annot"    # Lcom/cerience/reader/cpdf/PdfAnnot;

    .prologue
    .line 698
    iput-object p1, p0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->this$0:Lcom/cerience/reader/app/AnnotSelector;

    .line 699
    invoke-direct {p0, p1, p2, p3}, Lcom/cerience/reader/app/AnnotSelector$AnnotDecorator;-><init>(Lcom/cerience/reader/app/AnnotSelector;Lcom/cerience/reader/app/RenderView;Lcom/cerience/reader/cpdf/PdfAnnot;)V

    .line 700
    return-void
.end method


# virtual methods
.method protected createActionHandles()Ljava/util/ArrayList;
    .locals 1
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
    .line 704
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 709
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    .line 710
    .local v13, "rs":Lcom/cerience/reader/app/RenderState;
    const/4 v6, 0x0

    .line 711
    .local v6, "lastRect":Landroid/graphics/Rect;
    new-instance v12, Landroid/graphics/Region;

    invoke-direct {v12}, Landroid/graphics/Region;-><init>()V

    .line 712
    .local v12, "region":Landroid/graphics/Region;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/PdfAnnot;->getDevRects()Ljava/util/Vector;

    move-result-object v5

    .line 713
    .local v5, "devRects":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/XYRect;>;"
    const/16 v8, 0xa

    .line 714
    .local v8, "offset":I
    iget-boolean v0, v13, Lcom/cerience/reader/app/RenderState;->readMode:Z

    move/from16 v16, v0

    if-eqz v16, :cond_0

    .line 715
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->annot:Lcom/cerience/reader/cpdf/PdfAnnot;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/cpdf/PdfAnnot;->getReflowRects()Ljava/util/Vector;

    move-result-object v5

    .line 716
    iget-object v0, v13, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v16, v0

    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move/from16 v16, v0

    mul-int/lit8 v16, v16, 0xa

    iget-object v0, v13, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    move/from16 v17, v0

    div-int v8, v16, v17

    .line 718
    :cond_0
    invoke-virtual {v5}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-nez v17, :cond_1

    .line 743
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9}, Landroid/graphics/Paint;-><init>()V

    .line 744
    .local v9, "p":Landroid/graphics/Paint;
    const/high16 v16, -0x1000000

    move/from16 v0, v16

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 745
    const/16 v16, 0x60

    move/from16 v0, v16

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 746
    new-instance v16, Landroid/graphics/CornerPathEffect;

    const/high16 v17, 0x3f800000    # 1.0f

    invoke-direct/range {v16 .. v17}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    move-object/from16 v0, v16

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 747
    sget-object v16, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, v16

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 748
    const/high16 v16, 0x41a00000    # 20.0f

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v17

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hDevDPI:I

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v18

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    iget v0, v0, Lcom/cerience/reader/render/RenderContext;->hUserDPI:I

    move/from16 v18, v0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    div-float v17, v17, v18

    mul-float v15, v16, v17

    .line 749
    .local v15, "width":F
    invoke-virtual {v9, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 750
    const/16 v16, 0x1

    move/from16 v0, v16

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 752
    invoke-virtual {v12}, Landroid/graphics/Region;->getBoundaryPath()Landroid/graphics/Path;

    move-result-object v10

    .line 753
    .local v10, "path":Landroid/graphics/Path;
    move-object/from16 v0, p1

    invoke-virtual {v0, v10, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 754
    return-void

    .line 718
    .end local v9    # "p":Landroid/graphics/Paint;
    .end local v10    # "path":Landroid/graphics/Path;
    .end local v15    # "width":F
    :cond_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/cerience/reader/render/XYRect;

    .line 720
    .local v4, "devRect":Lcom/cerience/reader/render/XYRect;
    new-instance v11, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v11, v4}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 721
    .local v11, "r":Lcom/cerience/reader/render/XYRect;
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->x:I

    move/from16 v17, v0

    sub-int v17, v17, v8

    move/from16 v0, v17

    iput v0, v11, Lcom/cerience/reader/render/XYRect;->x:I

    .line 722
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v17, v0

    sub-int v17, v17, v8

    move/from16 v0, v17

    iput v0, v11, Lcom/cerience/reader/render/XYRect;->y:I

    .line 723
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->width:I

    move/from16 v17, v0

    mul-int/lit8 v18, v8, 0x2

    add-int/lit8 v18, v18, -0x1

    add-int v17, v17, v18

    move/from16 v0, v17

    iput v0, v11, Lcom/cerience/reader/render/XYRect;->width:I

    .line 724
    iget v0, v11, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v17, v0

    mul-int/lit8 v18, v8, 0x2

    add-int/lit8 v18, v18, -0x1

    add-int v17, v17, v18

    move/from16 v0, v17

    iput v0, v11, Lcom/cerience/reader/render/XYRect;->height:I

    .line 725
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/app/AnnotSelector$TextMarkupDecorator;->rv:Lcom/cerience/reader/app/RenderView;

    move-object/from16 v17, v0

    iget v0, v13, Lcom/cerience/reader/app/RenderState;->pageNum:I

    move/from16 v18, v0

    move-object/from16 v0, v17

    move/from16 v1, v18

    invoke-virtual {v0, v1, v11}, Lcom/cerience/reader/app/RenderView;->getScreenRect(ILcom/cerience/reader/render/XYRect;)Landroid/graphics/Rect;

    move-result-object v3

    .line 730
    .local v3, "curRect":Landroid/graphics/Rect;
    if-eqz v6, :cond_2

    iget v0, v3, Landroid/graphics/Rect;->right:I

    move/from16 v17, v0

    iget v0, v6, Landroid/graphics/Rect;->left:I

    move/from16 v18, v0

    move/from16 v0, v17

    move/from16 v1, v18

    if-lt v0, v1, :cond_2

    iget v0, v3, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    iget v0, v6, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    move/from16 v0, v17

    move/from16 v1, v18

    if-le v0, v1, :cond_3

    .line 732
    :cond_2
    move-object v7, v3

    .line 739
    .local v7, "newRect":Landroid/graphics/Rect;
    :goto_1
    invoke-virtual {v12, v7}, Landroid/graphics/Region;->union(Landroid/graphics/Rect;)Z

    .line 740
    move-object v6, v3

    goto/16 :goto_0

    .line 735
    .end local v7    # "newRect":Landroid/graphics/Rect;
    :cond_3
    iget v0, v3, Landroid/graphics/Rect;->top:I

    move/from16 v17, v0

    iget v0, v6, Landroid/graphics/Rect;->bottom:I

    move/from16 v18, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->min(II)I

    move-result v14

    .line 736
    .local v14, "top":I
    iget v0, v3, Landroid/graphics/Rect;->bottom:I

    move/from16 v17, v0

    iget v0, v6, Landroid/graphics/Rect;->top:I

    move/from16 v18, v0

    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 737
    .local v2, "bottom":I
    new-instance v7, Landroid/graphics/Rect;

    iget v0, v3, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    iget v0, v3, Landroid/graphics/Rect;->right:I

    move/from16 v18, v0

    move/from16 v0, v17

    move/from16 v1, v18

    invoke-direct {v7, v0, v14, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .restart local v7    # "newRect":Landroid/graphics/Rect;
    goto :goto_1
.end method
