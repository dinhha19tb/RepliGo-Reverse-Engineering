.class public Lcom/cerience/reader/app/NavigationBar;
.super Landroid/view/View;
.source "NavigationBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;,
        Lcom/cerience/reader/app/NavigationBar$Thumbnail;
    }
.end annotation


# instance fields
.field private curPageNum:I

.field private listener:Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;

.field private margins:Landroid/graphics/Rect;

.field private renderView:Lcom/cerience/reader/app/RenderView;

.field private thumbCache:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/Integer;",
            "Lcom/cerience/reader/app/NavigationBar$Thumbnail;",
            ">;"
        }
    .end annotation
.end field

.field private thumbHeightEnlarged:I

.field private thumbHeightNormal:I

.field private thumbSpacing:I

.field private thumbWidthEnlarged:I

.field private thumbWidthNormal:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 49
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    .line 45
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/app/NavigationBar;->thumbCache:Ljava/util/Hashtable;

    .line 53
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 54
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/cerience/reader/app/NavigationBar;->setLayerType(ILandroid/graphics/Paint;)V

    .line 56
    :cond_0
    return-void
.end method

.method private calcIndent()I
    .locals 2

    .prologue
    .line 59
    iget v0, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthEnlarged:I

    iget v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method private calcLayout(Landroid/graphics/Rect;I)I
    .locals 7
    .param p1, "rect"    # Landroid/graphics/Rect;
    .param p2, "indent"    # I

    .prologue
    .line 63
    iget-object v4, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    if-nez v4, :cond_0

    .line 64
    const/4 v3, 0x0

    .line 83
    :goto_0
    return v3

    .line 68
    :cond_0
    iget-object v4, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, p2

    iput v4, p1, Landroid/graphics/Rect;->left:I

    .line 69
    invoke-virtual {p0}, Lcom/cerience/reader/app/NavigationBar;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightNormal:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    iput v4, p1, Landroid/graphics/Rect;->top:I

    .line 70
    invoke-virtual {p0}, Lcom/cerience/reader/app/NavigationBar;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v5

    sub-int/2addr v4, p2

    iput v4, p1, Landroid/graphics/Rect;->right:I

    .line 71
    iget v4, p1, Landroid/graphics/Rect;->top:I

    iget v5, p0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightNormal:I

    add-int/2addr v4, v5

    iput v4, p1, Landroid/graphics/Rect;->bottom:I

    .line 74
    iget-object v4, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v4}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v2

    .line 75
    .local v2, "numPages":I
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    iget v5, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    iget v6, p0, Lcom/cerience/reader/app/NavigationBar;->thumbSpacing:I

    add-int/2addr v5, v6

    div-int/2addr v4, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 78
    .local v3, "thumbCount":I
    iget v4, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    iget v5, p0, Lcom/cerience/reader/app/NavigationBar;->thumbSpacing:I

    add-int/2addr v4, v5

    mul-int/2addr v4, v3

    iget v5, p0, Lcom/cerience/reader/app/NavigationBar;->thumbSpacing:I

    sub-int v0, v4, v5

    .line 79
    .local v0, "actualWidth":I
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v4, v0

    div-int/lit8 v1, v4, 0x2

    .line 80
    .local v1, "dx":I
    iget v4, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v1

    iput v4, p1, Landroid/graphics/Rect;->left:I

    .line 81
    iget v4, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v4, v1

    iput v4, p1, Landroid/graphics/Rect;->right:I

    goto :goto_0
.end method

.method private calcPageHit(Landroid/view/MotionEvent;)I
    .locals 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 87
    iget-object v5, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    if-nez v5, :cond_0

    .line 88
    iget v3, p0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    .line 108
    :goto_0
    return v3

    .line 92
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 93
    .local v1, "layout":Landroid/graphics/Rect;
    invoke-direct {p0}, Lcom/cerience/reader/app/NavigationBar;->calcIndent()I

    move-result v0

    .line 94
    .local v0, "indent":I
    invoke-direct {p0, v1, v0}, Lcom/cerience/reader/app/NavigationBar;->calcLayout(Landroid/graphics/Rect;I)I

    .line 95
    iget-object v5, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v5}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v2

    .line 99
    .local v2, "numPages":I
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    .line 100
    .local v4, "x":F
    iget v5, v1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    cmpg-float v5, v4, v5

    if-gtz v5, :cond_1

    .line 101
    const/4 v3, 0x1

    .line 102
    .local v3, "pageNum":I
    goto :goto_0

    .end local v3    # "pageNum":I
    :cond_1
    iget v5, v1, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-ltz v5, :cond_2

    .line 103
    move v3, v2

    .line 104
    .restart local v3    # "pageNum":I
    goto :goto_0

    .line 105
    .end local v3    # "pageNum":I
    :cond_2
    iget v5, v1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    sub-float v5, v4, v5

    add-int/lit8 v6, v2, -0x1

    int-to-float v6, v6

    mul-float/2addr v5, v6

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/lit8 v3, v5, 0x1

    .restart local v3    # "pageNum":I
    goto :goto_0
.end method

.method private drawAnnotations(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V
    .locals 15
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "rect"    # Landroid/graphics/Rect;
    .param p3, "pageNum"    # I

    .prologue
    .line 112
    iget-object v2, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v13

    .line 113
    .local v13, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v2, v13, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getAnnotList()Lcom/cerience/reader/cpdf/PdfAnnotList;

    move-result-object v2

    move/from16 v0, p3

    invoke-virtual {v2, v0}, Lcom/cerience/reader/cpdf/PdfAnnotList;->getRenderObjs(I)Ljava/util/Vector;

    move-result-object v8

    .line 114
    .local v8, "annotObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v10

    .line 115
    .local v10, "numObjs":I
    if-nez v10, :cond_0

    .line 129
    :goto_0
    return-void

    .line 118
    :cond_0
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 119
    .local v11, "paint":Landroid/graphics/Paint;
    new-instance v1, Lcom/cerience/reader/render/RenderComps;

    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-direct {v1, v0, v11, v2}, Lcom/cerience/reader/render/RenderComps;-><init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V

    .line 120
    .local v1, "renderComps":Lcom/cerience/reader/render/RenderComps;
    new-instance v6, Lcom/cerience/reader/render/XYRect;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x2710

    const/16 v5, 0x2710

    invoke-direct {v6, v2, v3, v4, v5}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 121
    .local v6, "dummyRect":Lcom/cerience/reader/render/XYRect;
    iget-object v2, v13, Lcom/cerience/reader/app/RenderState;->rc:Lcom/cerience/reader/render/RenderContext;

    const/4 v3, 0x0

    move/from16 v0, p3

    invoke-virtual {v2, v0, v3}, Lcom/cerience/reader/render/RenderContext;->getUserRect(IZ)Lcom/cerience/reader/render/XYRect;

    move-result-object v14

    .line 122
    .local v14, "userRect":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, v14, Lcom/cerience/reader/render/XYRect;->width:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v7, Lcom/cerience/reader/render/ColorMode;

    invoke-direct {v7}, Lcom/cerience/reader/render/ColorMode;-><init>()V

    invoke-virtual/range {v1 .. v7}, Lcom/cerience/reader/render/RenderComps;->setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V

    .line 123
    move-object/from16 v0, p2

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    move-object/from16 v0, p2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 124
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_1
    if-lt v9, v10, :cond_1

    .line 128
    move-object/from16 v0, p2

    iget v2, v0, Landroid/graphics/Rect;->left:I

    neg-int v2, v2

    int-to-float v2, v2

    move-object/from16 v0, p2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    neg-int v3, v3

    int-to-float v3, v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_0

    .line 125
    :cond_1
    invoke-virtual {v8, v9}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/cerience/reader/render/RenderObj;

    .line 126
    .local v12, "ro":Lcom/cerience/reader/render/RenderObj;
    invoke-virtual {v12, v1}, Lcom/cerience/reader/render/RenderObj;->render(Lcom/cerience/reader/render/RenderComps;)V

    .line 124
    add-int/lit8 v9, v9, 0x1

    goto :goto_1
.end method

.method private drawThumbnail(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Rect;IZ)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "paint"    # Landroid/graphics/Paint;
    .param p3, "rect"    # Landroid/graphics/Rect;
    .param p4, "pageNum"    # I
    .param p5, "normal"    # Z

    .prologue
    .line 132
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    if-nez v15, :cond_0

    .line 183
    :goto_0
    return-void

    .line 136
    :cond_0
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v15}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v8

    .line 139
    .local v8, "rs":Lcom/cerience/reader/app/RenderState;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/app/NavigationBar;->thumbCache:Ljava/util/Hashtable;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/cerience/reader/app/NavigationBar$Thumbnail;

    .line 140
    .local v14, "thumb":Lcom/cerience/reader/app/NavigationBar$Thumbnail;
    if-nez v14, :cond_1

    .line 141
    iget-object v15, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v16, 0x48

    const/16 v17, 0x48

    move/from16 v0, p4

    move/from16 v1, v16

    move/from16 v2, v17

    invoke-virtual {v15, v0, v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->getPageDimensions(III)Lcom/cerience/reader/render/XYDimension;

    move-result-object v5

    .line 142
    .local v5, "dim":Lcom/cerience/reader/render/XYDimension;
    new-instance v14, Lcom/cerience/reader/app/NavigationBar$Thumbnail;

    .end local v14    # "thumb":Lcom/cerience/reader/app/NavigationBar$Thumbnail;
    iget v15, v5, Lcom/cerience/reader/render/XYDimension;->width:I

    iget v0, v5, Lcom/cerience/reader/render/XYDimension;->height:I

    move/from16 v16, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    invoke-direct {v14, v0, v15, v1}, Lcom/cerience/reader/app/NavigationBar$Thumbnail;-><init>(Lcom/cerience/reader/app/NavigationBar;II)V

    .line 143
    .restart local v14    # "thumb":Lcom/cerience/reader/app/NavigationBar$Thumbnail;
    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/cerience/reader/app/NavigationBar;->thumbCache:Ljava/util/Hashtable;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v14}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    .end local v5    # "dim":Lcom/cerience/reader/render/XYDimension;
    :cond_1
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->width()I

    move-result v15

    int-to-float v15, v15

    iget v0, v14, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->width:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v16, v0

    div-float v15, v15, v16

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->height()I

    move-result v16

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v16, v0

    iget v0, v14, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->height:I

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    div-float v16, v16, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 148
    .local v9, "scale":F
    iget v15, v14, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->width:I

    int-to-float v15, v15

    mul-float v12, v15, v9

    .line 149
    .local v12, "scaledWidth":F
    iget v15, v14, Lcom/cerience/reader/app/NavigationBar$Thumbnail;->height:I

    int-to-float v15, v15

    mul-float v10, v15, v9

    .line 150
    .local v10, "scaledHeight":F
    new-instance v11, Landroid/graphics/RectF;

    move-object/from16 v0, p3

    iget v15, v0, Landroid/graphics/Rect;->left:I

    int-to-float v15, v15

    move-object/from16 v0, p3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v16, v0

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v16, v0

    move-object/from16 v0, p3

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    add-float v17, v17, v12

    move-object/from16 v0, p3

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v18, v0

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    add-float v18, v18, v10

    move/from16 v0, v16

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-direct {v11, v15, v0, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 151
    .local v11, "scaledRect":Landroid/graphics/RectF;
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->width()I

    move-result v15

    int-to-float v15, v15

    sub-float/2addr v15, v12

    const/high16 v16, 0x40000000    # 2.0f

    div-float v15, v15, v16

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->height()I

    move-result v16

    move/from16 v0, v16

    int-to-float v0, v0

    move/from16 v16, v0

    sub-float v16, v16, v10

    const/high16 v17, 0x40000000    # 2.0f

    div-float v16, v16, v17

    move/from16 v0, v16

    invoke-virtual {v11, v15, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 154
    const/4 v6, 0x0

    .line 155
    .local v6, "drawn":Z
    iget-object v15, v8, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move/from16 v0, p4

    invoke-virtual {v15, v0}, Lcom/cerience/reader/pdf/CpdfRender;->getThumbnailBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 156
    .local v4, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v4, :cond_3

    .line 157
    new-instance v13, Landroid/graphics/RectF;

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v17

    move/from16 v0, v17

    int-to-float v0, v0

    move/from16 v17, v0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    move/from16 v0, v16

    move/from16 v1, v17

    move/from16 v2, v18

    invoke-direct {v13, v15, v0, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 158
    .local v13, "srcRect":Landroid/graphics/RectF;
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    .line 159
    .local v7, "matrix":Landroid/graphics/Matrix;
    sget-object v15, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v7, v13, v11, v15}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 160
    const/4 v15, 0x1

    move-object/from16 v0, p2

    invoke-virtual {v0, v15}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 165
    monitor-enter v4

    .line 166
    :try_start_0
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v15

    if-nez v15, :cond_2

    .line 167
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v4, v7, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 168
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/app/NavigationBar;->drawAnnotations(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V

    .line 169
    const/4 v6, 0x1

    .line 165
    :cond_2
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    .end local v7    # "matrix":Landroid/graphics/Matrix;
    .end local v13    # "srcRect":Landroid/graphics/RectF;
    :cond_3
    if-nez v6, :cond_4

    .line 174
    const v15, -0x333334

    move-object/from16 v0, p2

    invoke-virtual {v0, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 175
    sget-object v15, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p2

    invoke-virtual {v0, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 176
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v11, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 180
    :cond_4
    if-eqz p5, :cond_5

    const v15, -0x333334

    :goto_1
    move-object/from16 v0, p2

    invoke-virtual {v0, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    sget-object v15, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    move-object/from16 v0, p2

    invoke-virtual {v0, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 182
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v0, v11, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_0

    .line 165
    .restart local v7    # "matrix":Landroid/graphics/Matrix;
    .restart local v13    # "srcRect":Landroid/graphics/RectF;
    :catchall_0
    move-exception v15

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v15

    .line 180
    .end local v7    # "matrix":Landroid/graphics/Matrix;
    .end local v13    # "srcRect":Landroid/graphics/RectF;
    :cond_5
    const v15, -0xbbbbbc

    goto :goto_1
.end method


# virtual methods
.method public init(Lcom/cerience/reader/app/RenderView;)V
    .locals 0
    .param p1, "rv"    # Lcom/cerience/reader/app/RenderView;

    .prologue
    .line 186
    iput-object p1, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    .line 187
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 23
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 191
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    if-nez v2, :cond_1

    .line 244
    :cond_0
    :goto_0
    return-void

    .line 195
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v17

    .line 196
    .local v17, "rs":Lcom/cerience/reader/app/RenderState;
    if-eqz v17, :cond_0

    move-object/from16 v0, v17

    iget-boolean v2, v0, Lcom/cerience/reader/app/RenderState;->docLoaded:Z

    if-eqz v2, :cond_0

    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    if-eqz v2, :cond_0

    .line 201
    new-instance v15, Landroid/graphics/Rect;

    invoke-direct {v15}, Landroid/graphics/Rect;-><init>()V

    .line 202
    .local v15, "layout":Landroid/graphics/Rect;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/app/NavigationBar;->calcIndent()I

    move-result v14

    .line 203
    .local v14, "indent":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v2}, Lcom/cerience/reader/app/RenderView;->getNumPages()I

    move-result v16

    .line 204
    .local v16, "numPages":I
    move-object/from16 v0, p0

    invoke-direct {v0, v15, v14}, Lcom/cerience/reader/app/NavigationBar;->calcLayout(Landroid/graphics/Rect;I)I

    move-result v18

    .line 207
    .local v18, "thumbCount":I
    const/16 v20, 0x0

    .line 208
    .local v20, "visibleThumbnails":[I
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/CpdfRender;->getThumbnailArrayCount()I

    move-result v2

    move/from16 v0, v18

    if-eq v2, v0, :cond_2

    .line 209
    move/from16 v0, v18

    new-array v0, v0, [I

    move-object/from16 v20, v0

    .line 213
    :cond_2
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    .line 214
    .local v4, "p":Landroid/graphics/Paint;
    const/4 v2, 0x1

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 215
    new-instance v5, Landroid/graphics/Rect;

    iget v2, v15, Landroid/graphics/Rect;->left:I

    iget v3, v15, Landroid/graphics/Rect;->top:I

    iget v7, v15, Landroid/graphics/Rect;->left:I

    move-object/from16 v0, p0

    iget v8, v0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    add-int/2addr v7, v8

    iget v8, v15, Landroid/graphics/Rect;->top:I

    move-object/from16 v0, p0

    iget v9, v0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightNormal:I

    add-int/2addr v8, v9

    invoke-direct {v5, v2, v3, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 216
    .local v5, "r":Landroid/graphics/Rect;
    const/16 v19, 0x1

    .local v19, "thumbNum":I
    :goto_1
    move/from16 v0, v19

    move/from16 v1, v18

    if-le v0, v1, :cond_4

    .line 231
    invoke-virtual {v15}, Landroid/graphics/Rect;->width()I

    move-result v2

    mul-int/lit8 v3, v14, 0x2

    add-int v13, v2, v3

    .line 232
    .local v13, "enlargedWidth":I
    iget v2, v15, Landroid/graphics/Rect;->left:I

    sub-int v21, v2, v14

    .line 233
    .local v21, "x":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_3

    .line 234
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    add-int/lit8 v2, v2, -0x1

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthEnlarged:I

    sub-int v3, v13, v3

    mul-int/2addr v2, v3

    add-int/lit8 v3, v16, -0x1

    div-int/2addr v2, v3

    add-int v21, v21, v2

    .line 236
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/app/NavigationBar;->getHeight()I

    move-result v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightEnlarged:I

    sub-int/2addr v2, v3

    div-int/lit8 v22, v2, 0x2

    .line 237
    .local v22, "y":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthEnlarged:I

    add-int v2, v2, v21

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightEnlarged:I

    add-int v3, v3, v22

    move/from16 v0, v21

    move/from16 v1, v22

    invoke-virtual {v5, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 238
    move-object/from16 v0, p0

    iget v11, v0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    const/4 v12, 0x0

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object v9, v4

    move-object v10, v5

    invoke-direct/range {v7 .. v12}, Lcom/cerience/reader/app/NavigationBar;->drawThumbnail(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Rect;IZ)V

    .line 241
    if-eqz v20, :cond_0

    .line 242
    move-object/from16 v0, v17

    iget-object v2, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/CpdfRender;->setThumbnailArray([I)V

    goto/16 :goto_0

    .line 218
    .end local v13    # "enlargedWidth":I
    .end local v21    # "x":I
    .end local v22    # "y":I
    :cond_4
    const/4 v2, 0x1

    move/from16 v0, v19

    if-ne v0, v2, :cond_6

    .line 219
    const/4 v6, 0x1

    .line 223
    .local v6, "pageNum":I
    :goto_2
    const/4 v7, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/cerience/reader/app/NavigationBar;->drawThumbnail(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Rect;IZ)V

    .line 224
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    move-object/from16 v0, p0

    iget v3, v0, Lcom/cerience/reader/app/NavigationBar;->thumbSpacing:I

    add-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {v5, v2, v3}, Landroid/graphics/Rect;->offset(II)V

    .line 225
    if-eqz v20, :cond_5

    .line 226
    add-int/lit8 v2, v19, -0x1

    aput v6, v20, v2

    .line 216
    :cond_5
    add-int/lit8 v19, v19, 0x1

    goto/16 :goto_1

    .line 221
    .end local v6    # "pageNum":I
    :cond_6
    move/from16 v0, v19

    int-to-float v2, v0

    move/from16 v0, v16

    int-to-float v3, v0

    mul-float/2addr v2, v3

    move/from16 v0, v18

    int-to-float v3, v0

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v6

    .restart local v6    # "pageNum":I
    goto :goto_2
.end method

.method protected onSizeChanged(IIII)V
    .locals 5
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 248
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    if-nez v1, :cond_0

    .line 268
    :goto_0
    return-void

    .line 252
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/NavigationBar;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v4, 0xa

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 253
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/cerience/reader/app/NavigationBar;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x6

    invoke-static {v3, v4}, Lcom/cerience/reader/app/Utils;->calcScaledPixelSize(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    iput v3, v1, Landroid/graphics/Rect;->top:I

    .line 254
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int v1, p2, v1

    iget-object v2, p0, Lcom/cerience/reader/app/NavigationBar;->margins:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightEnlarged:I

    .line 255
    iget v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightEnlarged:I

    mul-int/lit8 v1, v1, 0x55

    div-int/lit8 v1, v1, 0x6e

    iput v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthEnlarged:I

    .line 256
    iget v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightEnlarged:I

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbHeightNormal:I

    .line 257
    iget v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthEnlarged:I

    mul-int/lit8 v1, v1, 0x3

    div-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    .line 258
    iget v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthEnlarged:I

    iget v2, p0, Lcom/cerience/reader/app/NavigationBar;->thumbWidthNormal:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/cerience/reader/app/NavigationBar;->thumbSpacing:I

    .line 264
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->renderView:Lcom/cerience/reader/app/RenderView;

    invoke-virtual {v1}, Lcom/cerience/reader/app/RenderView;->getRenderState()Lcom/cerience/reader/app/RenderState;

    move-result-object v0

    .line 265
    .local v0, "rs":Lcom/cerience/reader/app/RenderState;
    iget-object v1, v0, Lcom/cerience/reader/app/RenderState;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    const/16 v2, 0x1000

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/CpdfRender;->setThumbnailBitmapSize(I)V

    .line 267
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v2, 0x1

    .line 272
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 286
    :cond_0
    :goto_0
    return v2

    .line 276
    :pswitch_0
    invoke-direct {p0, p1}, Lcom/cerience/reader/app/NavigationBar;->calcPageHit(Landroid/view/MotionEvent;)I

    move-result v0

    .line 277
    .local v0, "pageHit":I
    iget v1, p0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    if-eq v0, v1, :cond_0

    .line 278
    iput v0, p0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    .line 279
    invoke-virtual {p0}, Lcom/cerience/reader/app/NavigationBar;->postInvalidate()V

    .line 280
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->listener:Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;

    if-eqz v1, :cond_0

    .line 281
    iget-object v1, p0, Lcom/cerience/reader/app/NavigationBar;->listener:Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;

    invoke-interface {v1, p0, v0, v2}, Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;->onNavigationBarChanged(Lcom/cerience/reader/app/NavigationBar;IZ)V

    goto :goto_0

    .line 272
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public setCurPageNum(I)V
    .locals 0
    .param p1, "pageNum"    # I

    .prologue
    .line 290
    iput p1, p0, Lcom/cerience/reader/app/NavigationBar;->curPageNum:I

    .line 291
    return-void
.end method

.method public setOnNavigationBarChangeListener(Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;

    .prologue
    .line 294
    iput-object p1, p0, Lcom/cerience/reader/app/NavigationBar;->listener:Lcom/cerience/reader/app/NavigationBar$OnNavigationBarChangeListener;

    .line 295
    return-void
.end method
