.class public Lcom/cerience/reader/render/RenderComps;
.super Ljava/lang/Object;
.source "RenderComps.java"


# static fields
.field public static final NO_CLIP:I = 0x2710


# instance fields
.field public bitmap:Landroid/graphics/Bitmap;

.field public canvas:Landroid/graphics/Canvas;

.field public colorMode:Lcom/cerience/reader/render/ColorMode;

.field public devClip:Lcom/cerience/reader/render/XYRect;

.field public matrix:Landroid/graphics/Matrix;

.field public paint:Landroid/graphics/Paint;

.field public path:Landroid/graphics/Path;

.field public rc:Lcom/cerience/reader/render/RenderContext;

.field public scaleDenominator:I

.field public scaleNumerator:I

.field public translateX:I

.field public translateY:I

.field public userClip:Lcom/cerience/reader/render/XYRect;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "canvasA"    # Landroid/graphics/Canvas;
    .param p2, "paintA"    # Landroid/graphics/Paint;
    .param p3, "bitmapA"    # Landroid/graphics/Bitmap;

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    .line 43
    iput-object p2, p0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    .line 44
    iput-object p3, p0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    .line 45
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderComps;->matrix:Landroid/graphics/Matrix;

    .line 46
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderComps;->path:Landroid/graphics/Path;

    .line 47
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Lcom/cerience/reader/render/RenderContext;)V
    .locals 1
    .param p1, "canvasA"    # Landroid/graphics/Canvas;
    .param p2, "paintA"    # Landroid/graphics/Paint;
    .param p3, "bitmapA"    # Landroid/graphics/Bitmap;
    .param p4, "rcA"    # Lcom/cerience/reader/render/RenderContext;

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    .line 51
    iput-object p2, p0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    .line 52
    iput-object p3, p0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    .line 53
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderComps;->matrix:Landroid/graphics/Matrix;

    .line 54
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderComps;->path:Landroid/graphics/Path;

    .line 55
    iput-object p4, p0, Lcom/cerience/reader/render/RenderComps;->rc:Lcom/cerience/reader/render/RenderContext;

    .line 56
    return-void
.end method


# virtual methods
.method public recycleObjs()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 73
    iget-object v0, p0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 74
    iget-object v0, p0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 75
    iput-object v1, p0, Lcom/cerience/reader/render/RenderComps;->bitmap:Landroid/graphics/Bitmap;

    .line 77
    :cond_0
    iput-object v1, p0, Lcom/cerience/reader/render/RenderComps;->canvas:Landroid/graphics/Canvas;

    .line 78
    iput-object v1, p0, Lcom/cerience/reader/render/RenderComps;->paint:Landroid/graphics/Paint;

    .line 79
    return-void
.end method

.method public setParms(IIIILcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/ColorMode;)V
    .locals 6
    .param p1, "scaleNumeratorA"    # I
    .param p2, "scaleDenominatorA"    # I
    .param p3, "translateXA"    # I
    .param p4, "translateYA"    # I
    .param p5, "devClipA"    # Lcom/cerience/reader/render/XYRect;
    .param p6, "colorModeA"    # Lcom/cerience/reader/render/ColorMode;

    .prologue
    .line 60
    iput p1, p0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    .line 61
    iput p2, p0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    .line 62
    iput p3, p0, Lcom/cerience/reader/render/RenderComps;->translateX:I

    .line 63
    iput p4, p0, Lcom/cerience/reader/render/RenderComps;->translateY:I

    .line 64
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget v1, p5, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p5, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p5, Lcom/cerience/reader/render/XYRect;->height:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    iput-object v0, p0, Lcom/cerience/reader/render/RenderComps;->devClip:Lcom/cerience/reader/render/XYRect;

    .line 65
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    iget v1, p5, Lcom/cerience/reader/render/XYRect;->x:I

    sub-int/2addr v1, p3

    iget v2, p0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    mul-int/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    div-int/2addr v1, v2

    .line 66
    iget v2, p5, Lcom/cerience/reader/render/XYRect;->y:I

    sub-int/2addr v2, p4

    iget v3, p0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    mul-int/2addr v2, v3

    iget v3, p0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    div-int/2addr v2, v3

    .line 67
    iget v3, p5, Lcom/cerience/reader/render/XYRect;->width:I

    iget v4, p0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    div-int/2addr v3, v4

    .line 68
    iget v4, p5, Lcom/cerience/reader/render/XYRect;->height:I

    iget v5, p0, Lcom/cerience/reader/render/RenderComps;->scaleDenominator:I

    mul-int/2addr v4, v5

    iget v5, p0, Lcom/cerience/reader/render/RenderComps;->scaleNumerator:I

    div-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 65
    iput-object v0, p0, Lcom/cerience/reader/render/RenderComps;->userClip:Lcom/cerience/reader/render/XYRect;

    .line 69
    iput-object p6, p0, Lcom/cerience/reader/render/RenderComps;->colorMode:Lcom/cerience/reader/render/ColorMode;

    .line 70
    return-void
.end method
