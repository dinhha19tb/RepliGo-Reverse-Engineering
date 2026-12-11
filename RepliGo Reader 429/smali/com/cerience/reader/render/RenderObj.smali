.class public abstract Lcom/cerience/reader/render/RenderObj;
.super Ljava/lang/Object;
.source "RenderObj.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/render/RenderObj$ExtraParms;
    }
.end annotation


# static fields
.field public static final RO_CLIPSIMAGE:C = '\u0002'

.field public static final RO_LINECAPROUND:C = '\u0010'

.field public static final RO_LINECAPSQUARE:C = ' '

.field public static final RO_LINEJOINBEVEL:C = '\u0080'

.field public static final RO_LINEJOINROUND:C = '@'

.field public static final RO_NOANTIALIAS:C = '\u0001'

.field public static final RO_NONMARKINGFILL:C = '\u0004'

.field public static final RO_NONMARKINGSTROKE:C = '\u0008'


# instance fields
.field public color:I

.field protected extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

.field public userBBox:Lcom/cerience/reader/render/XYRect;

.field public userClipBox:Lcom/cerience/reader/render/XYRect;

.field protected userClipPaths:[Landroid/graphics/Path;


# direct methods
.method public constructor <init>(Lcom/cerience/reader/render/XYRect;ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V
    .locals 0
    .param p1, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "colorA"    # I
    .param p3, "clipBoxA"    # Lcom/cerience/reader/render/XYRect;
    .param p4, "clipPathsA"    # [Landroid/graphics/Path;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/cerience/reader/render/XYRect;",
            "I",
            "Lcom/cerience/reader/render/XYRect;",
            "[",
            "Landroid/graphics/Path;",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 66
    .local p5, "softMaskObjsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    .line 68
    iput p2, p0, Lcom/cerience/reader/render/RenderObj;->color:I

    .line 69
    iput-object p3, p0, Lcom/cerience/reader/render/RenderObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    .line 70
    iput-object p4, p0, Lcom/cerience/reader/render/RenderObj;->userClipPaths:[Landroid/graphics/Path;

    .line 71
    if-eqz p5, :cond_0

    .line 72
    invoke-virtual {p0, p5}, Lcom/cerience/reader/render/RenderObj;->setSoftMaskObjs(Ljava/util/Vector;)V

    .line 74
    :cond_0
    return-void
.end method

.method private invertColor(I)I
    .locals 5
    .param p1, "color"    # I

    .prologue
    .line 364
    shr-int/lit8 v3, p1, 0x10

    and-int/lit16 v2, v3, 0xff

    .line 365
    .local v2, "red":I
    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v1, v3, 0xff

    .line 366
    .local v1, "green":I
    and-int/lit16 v0, p1, 0xff

    .line 367
    .local v0, "blue":I
    rsub-int v3, v2, 0xff

    shl-int/lit8 v3, v3, 0x10

    rsub-int v4, v1, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v3, v4

    rsub-int v4, v0, 0xff

    or-int/2addr v3, v4

    return v3
.end method


# virtual methods
.method public calcDevBBox(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/RenderComps;)Landroid/graphics/RectF;
    .locals 7
    .param p1, "userBBoxA"    # Lcom/cerience/reader/render/XYRect;
    .param p2, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 77
    iget v1, p2, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v1, v1

    iget v2, p2, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v2, v2

    div-float v0, v1, v2

    .line 78
    .local v0, "scale":F
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p1, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    iget v3, p2, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    .line 79
    iget v3, p1, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    iget v4, p2, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 80
    iget v4, p1, Lcom/cerience/reader/render/XYRect;->x:I

    iget v5, p1, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    mul-float/2addr v4, v0

    iget v5, p2, Lcom/cerience/reader/render/RenderComps;->translateX:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    .line 81
    iget v5, p1, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, p1, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    mul-float/2addr v5, v0

    iget v6, p2, Lcom/cerience/reader/render/RenderComps;->translateY:I

    int-to-float v6, v6

    add-float/2addr v5, v6

    .line 78
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v1
.end method

.method public clearBitmaps()V
    .locals 6

    .prologue
    .line 257
    iget-object v4, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-eqz v4, :cond_0

    .line 258
    iget-object v4, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    if-eqz v4, :cond_0

    .line 259
    iget-object v4, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v2

    .line 260
    .local v2, "numObjs":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v2, :cond_1

    .line 272
    .end local v0    # "i":I
    .end local v2    # "numObjs":I
    :cond_0
    return-void

    .line 261
    .restart local v0    # "i":I
    .restart local v2    # "numObjs":I
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v4, v4, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    invoke-virtual {v4, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/render/RenderObj;

    .line 262
    .local v3, "ro":Lcom/cerience/reader/render/RenderObj;
    instance-of v4, v3, Lcom/cerience/reader/render/ImageObj;

    if-eqz v4, :cond_2

    move-object v1, v3

    .line 263
    check-cast v1, Lcom/cerience/reader/render/ImageObj;

    .line 264
    .local v1, "io":Lcom/cerience/reader/render/ImageObj;
    iget-object v4, v1, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v4, :cond_2

    .line 265
    iget-object v4, v1, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/EncImageObj;->clearEncodedImage()V

    .line 266
    iget-object v4, v1, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 260
    .end local v1    # "io":Lcom/cerience/reader/render/ImageObj;
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public clearFlag(C)V
    .locals 3
    .param p1, "flagA"    # C

    .prologue
    .line 132
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    xor-int/lit8 v2, p1, -0x1

    and-int/2addr v1, v2

    int-to-char v1, v1

    iput-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    .line 134
    return-void
.end method

.method public getBlendMode()I
    .locals 1

    .prologue
    .line 158
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 159
    const/4 v0, 0x0

    .line 161
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    goto :goto_0
.end method

.method public getFlag(C)Z
    .locals 2
    .param p1, "flagA"    # C

    .prologue
    const/4 v0, 0x0

    .line 120
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v1, :cond_1

    .line 123
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    and-int/2addr v1, p1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public getGroupNum()I
    .locals 1

    .prologue
    .line 276
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 277
    const/4 v0, 0x0

    .line 278
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->groupNum:I

    goto :goto_0
.end method

.method public getObjSize()I
    .locals 2

    .prologue
    .line 85
    const/16 v0, 0x10

    .line 86
    .local v0, "size":I
    add-int/lit8 v0, v0, 0x4

    .line 87
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v1, :cond_0

    .line 88
    add-int/lit8 v0, v0, 0x18

    .line 89
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v1, :cond_1

    .line 90
    add-int/lit8 v0, v0, 0x18

    .line 91
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-eqz v1, :cond_4

    .line 92
    add-int/lit8 v0, v0, 0xc

    .line 93
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    if-eqz v1, :cond_2

    .line 94
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    .line 95
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    if-eqz v1, :cond_3

    .line 96
    add-int/lit8 v0, v0, 0x10

    .line 97
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->tileSize:Lcom/cerience/reader/render/XYDimension;

    if-eqz v1, :cond_4

    .line 98
    add-int/lit8 v0, v0, 0x18

    .line 100
    :cond_4
    return v0
.end method

.method public getSoftMaskImageObj()Lcom/cerience/reader/render/ImageObj;
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 203
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v1, :cond_1

    .line 212
    :cond_0
    :goto_0
    return-object v0

    .line 206
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    if-eqz v1, :cond_0

    .line 209
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/cerience/reader/render/ImageObj;

    if-eqz v1, :cond_0

    .line 210
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    goto :goto_0
.end method

.method public getSoftMaskObjs()Ljava/util/Vector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    .line 195
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 196
    const/4 v0, 0x0

    .line 198
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    goto :goto_0
.end method

.method public getTileSize()Lcom/cerience/reader/render/XYDimension;
    .locals 1

    .prologue
    .line 245
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 246
    const/4 v0, 0x0

    .line 248
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v0, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->tileSize:Lcom/cerience/reader/render/XYDimension;

    goto :goto_0
.end method

.method public getUserClipBox()Lcom/cerience/reader/render/XYRect;
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    return-object v0
.end method

.method public getUserClipPaths()[Landroid/graphics/Path;
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->userClipPaths:[Landroid/graphics/Path;

    return-object v0
.end method

.method public hasTransparency()Z
    .locals 3

    .prologue
    const/16 v2, 0xff

    const/4 v0, 0x0

    .line 137
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v1, :cond_1

    .line 140
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    if-lt v1, v2, :cond_2

    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    if-ge v1, v2, :cond_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public render(Lcom/cerience/reader/render/RenderComps;)V
    .locals 0
    .param p1, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    .line 352
    return-void
.end method

.method public setBlendMode(I)V
    .locals 2
    .param p1, "blendModeA"    # I

    .prologue
    .line 165
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 169
    :goto_0
    return-void

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_1

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 168
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    int-to-char v1, p1

    iput-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    goto :goto_0
.end method

.method public setFillOpacity(D)V
    .locals 3
    .param p1, "fillOpacityA"    # D

    .prologue
    .line 144
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 148
    :goto_0
    return-void

    .line 146
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_1

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 147
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    const-wide v1, 0x406fe00000000000L    # 255.0

    mul-double/2addr v1, p1

    double-to-int v1, v1

    int-to-char v1, v1

    iput-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    goto :goto_0
.end method

.method public setFlag(C)V
    .locals 2
    .param p1, "flagA"    # C

    .prologue
    .line 127
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 128
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    or-int/2addr v1, p1

    int-to-char v1, v1

    iput-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    .line 129
    return-void
.end method

.method public setGroupNum(I)V
    .locals 1
    .param p1, "num"    # I

    .prologue
    .line 282
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iput p1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->groupNum:I

    .line 284
    return-void
.end method

.method public setLineCap(I)V
    .locals 3
    .param p1, "lineCap"    # I

    .prologue
    const/16 v2, 0x20

    const/16 v1, 0x10

    .line 217
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 218
    :cond_0
    if-nez p1, :cond_2

    .line 219
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 220
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 228
    :cond_1
    :goto_0
    return-void

    .line 221
    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 222
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->setFlag(C)V

    .line 223
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    goto :goto_0

    .line 224
    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 225
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 226
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderObj;->setFlag(C)V

    goto :goto_0
.end method

.method public setLineJoin(I)V
    .locals 3
    .param p1, "lineJoin"    # I

    .prologue
    const/16 v2, 0x80

    const/16 v1, 0x40

    .line 231
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 232
    :cond_0
    if-nez p1, :cond_2

    .line 233
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 234
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 242
    :cond_1
    :goto_0
    return-void

    .line 235
    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    .line 236
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->setFlag(C)V

    .line 237
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    goto :goto_0

    .line 238
    :cond_3
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 239
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 240
    invoke-virtual {p0, v2}, Lcom/cerience/reader/render/RenderObj;->setFlag(C)V

    goto :goto_0
.end method

.method public setNoAntialiasMode(Z)V
    .locals 2
    .param p1, "bNoAntiAlias"    # Z

    .prologue
    const/4 v1, 0x1

    .line 172
    if-nez p1, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 179
    :goto_0
    return-void

    .line 174
    :cond_0
    if-eqz p1, :cond_1

    .line 175
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->setFlag(C)V

    goto :goto_0

    .line 177
    :cond_1
    invoke-virtual {p0, v1}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    goto :goto_0
.end method

.method protected setPaintExtraParms(Landroid/graphics/Paint;Lcom/cerience/reader/render/RenderComps;)V
    .locals 11
    .param p1, "p"    # Landroid/graphics/Paint;
    .param p2, "renderComps"    # Lcom/cerience/reader/render/RenderComps;

    .prologue
    const/16 v7, 0xff

    const/4 v10, 0x2

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 291
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_0

    .line 292
    invoke-virtual {p1, v9}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 294
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    and-int/lit8 v6, v6, 0x30

    if-eqz v6, :cond_1

    .line 295
    const/16 v6, 0x10

    invoke-virtual {p0, v6}, Lcom/cerience/reader/render/RenderObj;->getFlag(C)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 296
    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 301
    :cond_1
    :goto_0
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->flags:C

    and-int/lit16 v6, v6, 0xc0

    if-eqz v6, :cond_2

    .line 302
    const/16 v6, 0x40

    invoke-virtual {p0, v6}, Lcom/cerience/reader/render/RenderObj;->getFlag(C)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 303
    sget-object v6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 310
    :cond_2
    :goto_1
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    if-eqz v6, :cond_4

    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->fillOpacity:C

    if-ne v6, v7, :cond_4

    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    if-ne v6, v7, :cond_4

    .line 313
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST:Landroid/graphics/PorterDuff$Mode;

    .line 314
    .local v3, "mode":Landroid/graphics/PorterDuff$Mode;
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    if-ne v6, v8, :cond_9

    .line 315
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    .line 330
    :cond_3
    :goto_2
    new-instance v6, Landroid/graphics/PorterDuffXfermode;

    invoke-direct {v6, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 333
    .end local v3    # "mode":Landroid/graphics/PorterDuff$Mode;
    :cond_4
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    if-eqz v6, :cond_6

    .line 334
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    array-length v2, v6

    .line 335
    .local v2, "len":I
    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v6

    new-array v1, v6, [F

    .line 336
    .local v1, "intervals":[F
    iget v6, p2, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    int-to-float v6, v6

    iget v7, p2, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    int-to-float v7, v7

    div-float v5, v6, v7

    .line 337
    .local v5, "scale":F
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3
    if-lt v0, v2, :cond_e

    .line 340
    if-ne v2, v8, :cond_5

    .line 342
    aget v6, v1, v9

    aput v6, v1, v8

    .line 344
    :cond_5
    new-instance v4, Landroid/graphics/DashPathEffect;

    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectStart:F

    mul-float/2addr v6, v5

    invoke-direct {v4, v1, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    .line 345
    .local v4, "pe":Landroid/graphics/DashPathEffect;
    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 347
    .end local v0    # "i":I
    .end local v1    # "intervals":[F
    .end local v2    # "len":I
    .end local v4    # "pe":Landroid/graphics/DashPathEffect;
    .end local v5    # "scale":F
    :cond_6
    return-void

    .line 297
    :cond_7
    const/16 v6, 0x20

    invoke-virtual {p0, v6}, Lcom/cerience/reader/render/RenderObj;->getFlag(C)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 298
    sget-object v6, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    goto :goto_0

    .line 304
    :cond_8
    const/16 v6, 0x80

    invoke-virtual {p0, v6}, Lcom/cerience/reader/render/RenderObj;->getFlag(C)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 305
    sget-object v6, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    goto :goto_1

    .line 316
    .restart local v3    # "mode":Landroid/graphics/PorterDuff$Mode;
    :cond_9
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    if-ne v6, v10, :cond_a

    .line 317
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    .line 318
    goto :goto_2

    :cond_a
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    const/4 v7, 0x4

    if-ne v6, v7, :cond_b

    .line 319
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DARKEN:Landroid/graphics/PorterDuff$Mode;

    .line 320
    goto :goto_2

    :cond_b
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    const/4 v7, 0x5

    if-ne v6, v7, :cond_c

    .line 321
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->LIGHTEN:Landroid/graphics/PorterDuff$Mode;

    .line 322
    goto :goto_2

    :cond_c
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    const/16 v7, 0xa

    if-ne v6, v7, :cond_d

    .line 324
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    .line 326
    iget v6, p0, Lcom/cerience/reader/render/RenderObj;->color:I

    invoke-direct {p0, v6}, Lcom/cerience/reader/render/RenderObj;->invertColor(I)I

    move-result v6

    const/high16 v7, -0x1000000

    or-int/2addr v6, v7

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setColor(I)V

    goto/16 :goto_2

    .line 327
    :cond_d
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-char v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->blendMode:C

    const/16 v7, 0xf

    if-ne v6, v7, :cond_3

    .line 328
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    goto/16 :goto_2

    .line 338
    .end local v3    # "mode":Landroid/graphics/PorterDuff$Mode;
    .restart local v0    # "i":I
    .restart local v1    # "intervals":[F
    .restart local v2    # "len":I
    .restart local v5    # "scale":F
    :cond_e
    iget-object v6, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v6, v6, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    aget v6, v6, v0

    mul-float/2addr v6, v5

    aput v6, v1, v0

    .line 337
    add-int/lit8 v0, v0, 0x1

    goto :goto_3
.end method

.method public setPathEffect([FF)V
    .locals 4
    .param p1, "pathEffectArrayA"    # [F
    .param p2, "pathEffectStartA"    # F

    .prologue
    const/4 v3, 0x0

    .line 182
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v1, :cond_0

    new-instance v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v1, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 183
    :cond_0
    array-length v0, p1

    .line 184
    .local v0, "len":I
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    new-array v2, v0, [F

    iput-object v2, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    .line 185
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iget-object v1, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectArray:[F

    invoke-static {p1, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 186
    iget-object v1, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iput p2, v1, Lcom/cerience/reader/render/RenderObj$ExtraParms;->pathEffectStart:F

    .line 187
    return-void
.end method

.method public setSoftMaskObjs(Ljava/util/Vector;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 190
    .local p1, "softMaskObjsA":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 191
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    iput-object p1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->softMaskObjs:Ljava/util/Vector;

    .line 192
    return-void
.end method

.method public setStrokeOpacity(D)V
    .locals 3
    .param p1, "strokeOpacityA"    # D

    .prologue
    .line 151
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    .line 155
    :goto_0
    return-void

    .line 153
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_1

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 154
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    const-wide v1, 0x406fe00000000000L    # 255.0

    mul-double/2addr v1, p1

    double-to-int v1, v1

    int-to-char v1, v1

    iput-char v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->strokeOpacity:C

    goto :goto_0
.end method

.method public setTileSize(II)V
    .locals 2
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 252
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    if-nez v0, :cond_0

    new-instance v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;

    invoke-direct {v0, p0}, Lcom/cerience/reader/render/RenderObj$ExtraParms;-><init>(Lcom/cerience/reader/render/RenderObj;)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    .line 253
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/render/RenderObj;->extraParms:Lcom/cerience/reader/render/RenderObj$ExtraParms;

    new-instance v1, Lcom/cerience/reader/render/XYDimension;

    invoke-direct {v1, p1, p2}, Lcom/cerience/reader/render/XYDimension;-><init>(II)V

    iput-object v1, v0, Lcom/cerience/reader/render/RenderObj$ExtraParms;->tileSize:Lcom/cerience/reader/render/XYDimension;

    .line 254
    return-void
.end method

.method public setUserClipBox(Lcom/cerience/reader/render/XYRect;)V
    .locals 0
    .param p1, "userClipBoxA"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 104
    iput-object p1, p0, Lcom/cerience/reader/render/RenderObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    .line 105
    return-void
.end method

.method public setUserClipPaths([Landroid/graphics/Path;)V
    .locals 0
    .param p1, "userClipPathsA"    # [Landroid/graphics/Path;

    .prologue
    .line 108
    iput-object p1, p0, Lcom/cerience/reader/render/RenderObj;->userClipPaths:[Landroid/graphics/Path;

    .line 109
    return-void
.end method
