.class Lcom/cerience/reader/pdf/GfxPath;
.super Ljava/lang/Object;
.source "GfxPath.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field static final PATHCLOSE:I = 0x4

.field static final PATHCURVETO:I = 0x3

.field static final PATHLINETO:I = 0x2

.field static final PATHMOVETO:I = 0x1


# instance fields
.field private bClosed:Z

.field private bFinalized:Z

.field private bIsRect:Z

.field private bLastLineHor:Z

.field private firstX:F

.field private firstY:F

.field private justMoved:Z

.field private lastX:F

.field private lastY:F

.field private numSegments:I

.field private path:Landroid/graphics/Path;

.field public rectF:Landroid/graphics/RectF;

.field private type:I


# direct methods
.method constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput v1, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    .line 53
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 54
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    .line 55
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    .line 58
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    .line 59
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bFinalized:Z

    .line 60
    iput v1, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    .line 61
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 62
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/GfxPath;->bClosed:Z

    .line 63
    iput v1, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    .line 64
    return-void
.end method


# virtual methods
.method clear()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 93
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 94
    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    .line 95
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 97
    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    .line 98
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    .line 99
    iput-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bFinalized:Z

    .line 100
    iput v1, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    .line 101
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 102
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bClosed:Z

    .line 103
    iput v1, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    .line 104
    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 3

    .prologue
    .line 72
    new-instance v0, Lcom/cerience/reader/pdf/GfxPath;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxPath;-><init>()V

    .line 73
    .local v0, "p":Lcom/cerience/reader/pdf/GfxPath;
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 74
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Path;->set(Landroid/graphics/Path;)V

    .line 75
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 76
    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    .line 77
    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    .line 78
    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    .line 79
    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    .line 80
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    .line 81
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bFinalized:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxPath;->bFinalized:Z

    .line 82
    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    .line 83
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 84
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/GfxPath;->bClosed:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/GfxPath;->bClosed:Z

    .line 85
    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    iput v1, v0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    .line 86
    return-object v0
.end method

.method close()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 264
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-nez v0, :cond_0

    .line 265
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    iget v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 268
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    .line 269
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 272
    :cond_1
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 274
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    .line 275
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    .line 276
    return-void
.end method

.method curveTo(FFFFFF)V
    .locals 8
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "x3"    # F
    .param p6, "y3"    # F

    .prologue
    const/4 v7, 0x0

    .line 249
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    if-eqz v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    iget v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 252
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 253
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 254
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    .line 255
    iput-boolean v7, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 256
    iput p5, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    .line 257
    iput p6, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    .line 258
    return-void
.end method

.method public finalize([F)V
    .locals 9
    .param p1, "float_ctmA"    # [F

    .prologue
    const/4 v4, 0x3

    const/4 v8, 0x0

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 279
    iget-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bFinalized:Z

    if-nez v3, :cond_4

    .line 281
    const/16 v3, 0x9

    new-array v2, v3, [F

    .line 282
    .local v2, "values":[F
    aget v3, p1, v5

    aput v3, v2, v5

    .line 283
    aget v3, p1, v6

    aput v3, v2, v4

    .line 284
    aget v3, p1, v7

    aput v3, v2, v6

    .line 285
    const/4 v3, 0x4

    aget v4, p1, v4

    aput v4, v2, v3

    .line 286
    const/4 v3, 0x4

    aget v3, p1, v3

    aput v3, v2, v7

    .line 287
    const/4 v3, 0x5

    const/4 v4, 0x5

    aget v4, p1, v4

    aput v4, v2, v3

    .line 288
    const/16 v3, 0x8

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v2, v3

    .line 289
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 290
    .local v0, "matrix":Landroid/graphics/Matrix;
    invoke-virtual {v0, v2}, Landroid/graphics/Matrix;->setValues([F)V

    .line 291
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    invoke-virtual {v3, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 293
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 295
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    .line 296
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v1, v3, Landroid/graphics/RectF;->bottom:F

    .line 297
    .local v1, "temp":F
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iput v4, v3, Landroid/graphics/RectF;->bottom:F

    .line 298
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iput v1, v3, Landroid/graphics/RectF;->top:F

    .line 300
    .end local v1    # "temp":F
    :cond_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    .line 301
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v1, v3, Landroid/graphics/RectF;->right:F

    .line 302
    .restart local v1    # "temp":F
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iput v4, v3, Landroid/graphics/RectF;->right:F

    .line 303
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iput v1, v3, Landroid/graphics/RectF;->left:F

    .line 306
    .end local v1    # "temp":F
    :cond_1
    aget v3, p1, v6

    cmpl-float v3, v3, v8

    if-nez v3, :cond_2

    aget v3, p1, v7

    cmpl-float v3, v3, v8

    if-eqz v3, :cond_3

    .line 307
    :cond_2
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 310
    :cond_3
    iput-boolean v6, p0, Lcom/cerience/reader/pdf/GfxPath;->bFinalized:Z

    .line 312
    .end local v0    # "matrix":Landroid/graphics/Matrix;
    .end local v2    # "values":[F
    :cond_4
    return-void
.end method

.method getBBox([FF)Lcom/cerience/reader/render/XYRect;
    .locals 6
    .param p1, "float_ctmA"    # [F
    .param p2, "lineWidthA"    # F

    .prologue
    const/4 v5, 0x1

    const/high16 v3, 0x40000000    # 2.0f

    const v4, 0x3f7ff972    # 0.9999f

    .line 127
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxPath;->finalize([F)V

    .line 128
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0}, Lcom/cerience/reader/render/XYRect;-><init>()V

    .line 129
    .local v0, "bbox":Lcom/cerience/reader/render/XYRect;
    cmpl-float v2, p2, v3

    if-lez v2, :cond_2

    .line 130
    div-float v1, p2, v3

    .line 134
    .local v1, "halfLineWidth":F
    :goto_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v1

    float-to-int v2, v2

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 135
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v1

    float-to-int v2, v2

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 136
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v1

    add-float/2addr v2, v4

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 137
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->width:I

    if-gtz v2, :cond_0

    iput v5, v0, Lcom/cerience/reader/render/XYRect;->width:I

    .line 138
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxPath;->rectF:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v2, v1

    add-float/2addr v2, v4

    iget v3, v0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 139
    iget v2, v0, Lcom/cerience/reader/render/XYRect;->height:I

    if-gtz v2, :cond_1

    iput v5, v0, Lcom/cerience/reader/render/XYRect;->height:I

    .line 140
    :cond_1
    return-object v0

    .line 132
    .end local v1    # "halfLineWidth":F
    :cond_2
    move v1, p2

    .restart local v1    # "halfLineWidth":F
    goto :goto_0
.end method

.method getLastX()F
    .locals 1

    .prologue
    .line 151
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    return v0
.end method

.method getLastY()F
    .locals 1

    .prologue
    .line 155
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    return v0
.end method

.method getNativePath([F)Landroid/graphics/Path;
    .locals 2
    .param p1, "float_ctmA"    # [F

    .prologue
    .line 145
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/GfxPath;->finalize([F)V

    .line 146
    new-instance v0, Landroid/graphics/Path;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    invoke-direct {v0, v1}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 147
    .local v0, "newPath":Landroid/graphics/Path;
    return-object v0
.end method

.method public getNumSegments()I
    .locals 1

    .prologue
    .line 159
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    return v0
.end method

.method getPath()Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 172
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    return v0
.end method

.method public isClosed()Z
    .locals 1

    .prologue
    .line 168
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->bClosed:Z

    return v0
.end method

.method isCurPt()Z
    .locals 1

    .prologue
    .line 110
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-gtz v0, :cond_0

    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method isPath()Z
    .locals 1

    .prologue
    .line 117
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRect()Z
    .locals 1

    .prologue
    .line 163
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    return v0
.end method

.method lineTo(FF)V
    .locals 5
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    const/4 v4, 0x3

    const/4 v3, 0x0

    .line 199
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    if-eqz v0, :cond_0

    .line 200
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    iget v1, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    iget v2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 204
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    if-eqz v0, :cond_1

    .line 205
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_2

    .line 206
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 239
    :cond_1
    :goto_0
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    .line 240
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 241
    iput p1, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    .line 242
    iput p2, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    .line 243
    return-void

    .line 208
    :cond_2
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_7

    .line 209
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_3

    .line 210
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    goto :goto_0

    .line 213
    :cond_3
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-lez v0, :cond_4

    .line 214
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    if-nez v0, :cond_5

    .line 215
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 222
    :cond_4
    :goto_1
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    goto :goto_0

    .line 216
    :cond_5
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-ne v0, v4, :cond_4

    .line 217
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_6

    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_4

    .line 218
    :cond_6
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    goto :goto_1

    .line 226
    :cond_7
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-lez v0, :cond_8

    .line 227
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    if-eqz v0, :cond_9

    .line 228
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    .line 235
    :cond_8
    :goto_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->bLastLineHor:Z

    goto :goto_0

    .line 229
    :cond_9
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->numSegments:I

    if-ne v0, v4, :cond_8

    .line 230
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_a

    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_8

    .line 231
    :cond_a
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/GfxPath;->bIsRect:Z

    goto :goto_2
.end method

.method moveTo(FF)V
    .locals 1
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 190
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxPath;->justMoved:Z

    .line 191
    iput p1, p0, Lcom/cerience/reader/pdf/GfxPath;->lastX:F

    iput p1, p0, Lcom/cerience/reader/pdf/GfxPath;->firstX:F

    .line 192
    iput p2, p0, Lcom/cerience/reader/pdf/GfxPath;->lastY:F

    iput p2, p0, Lcom/cerience/reader/pdf/GfxPath;->firstY:F

    .line 193
    return-void
.end method

.method public setType(I)V
    .locals 2
    .param p1, "typeA"    # I

    .prologue
    .line 176
    iput p1, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    .line 177
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 178
    iget v0, p0, Lcom/cerience/reader/pdf/GfxPath;->type:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1

    .line 179
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 184
    :cond_0
    :goto_0
    return-void

    .line 181
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxPath;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    goto :goto_0
.end method
