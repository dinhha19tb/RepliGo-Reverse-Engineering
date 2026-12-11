.class public Lcom/cerience/reader/pdf/GfxState;
.super Ljava/lang/Object;
.source "GfxState.java"

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;
    }
.end annotation


# static fields
.field public static final gfxBlendColor:I = 0xe

.field public static final gfxBlendColorBurn:I = 0x7

.field public static final gfxBlendColorDodge:I = 0x6

.field public static final gfxBlendDarken:I = 0x4

.field public static final gfxBlendDifference:I = 0xa

.field public static final gfxBlendExclusion:I = 0xb

.field public static final gfxBlendHardLight:I = 0x8

.field public static final gfxBlendHue:I = 0xc

.field public static final gfxBlendLighten:I = 0x5

.field public static final gfxBlendLuminosity:I = 0xf

.field public static final gfxBlendMultiply:I = 0x1

.field public static final gfxBlendNormal:I = 0x0

.field public static final gfxBlendOverlay:I = 0x3

.field public static final gfxBlendSaturation:I = 0xd

.field public static final gfxBlendScreen:I = 0x2

.field public static final gfxBlendSoftLight:I = 0x9


# instance fields
.field private blendMode:I

.field private charSpace:F

.field private clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

.field private ctm:[I

.field private curX:F

.field private curY:F

.field private fillColor:Lcom/cerience/reader/pdf/GfxColor;

.field private fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private fillOpacity:D

.field private fillOverprint:Z

.field private fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

.field private flatness:I

.field private float_ctm:[F

.field private font:Lcom/cerience/reader/pdf/GfxFont;

.field private fontSize:F

.field private gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

.field private hDPI:I

.field private horizScaling:F

.field private leading:F

.field private lineCap:I

.field private lineDash:[F

.field private lineDashStart:F

.field private lineJoin:I

.field private lineWidth:F

.field private lineX:F

.field private lineY:F

.field private miterLimit:F

.field private noRotate_ctm:[F

.field private pageHeight:I

.field private pageWidth:I

.field private path:Lcom/cerience/reader/pdf/GfxPath;

.field private px1:I

.field private px2:I

.field private py1:I

.field private py2:I

.field private render:I

.field private rise:F

.field rotate:I

.field private saved:Lcom/cerience/reader/pdf/GfxState;

.field private strokeAdjust:Z

.field private strokeColor:Lcom/cerience/reader/pdf/GfxColor;

.field private strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

.field private strokeOpacity:D

.field private strokeOverprint:Z

.field private strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

.field private textMat:[F

.field transfer:[Lcom/cerience/reader/pdf/Function;

.field private vDPI:I

.field private wordSpace:F


# direct methods
.method constructor <init>()V
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v4, 0x1

    const/4 v6, 0x4

    const/4 v3, 0x0

    const/4 v5, 0x6

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/16 v0, 0x11

    new-array v0, v0, [Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    .line 55
    new-instance v1, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v2, "/Normal"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v1, v0, v3

    .line 56
    new-instance v1, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v2, "/Compatible"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v1, v0, v4

    .line 57
    new-instance v1, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v2, "/Multiply"

    invoke-direct {v1, v2, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v1, v0, v7

    const/4 v1, 0x3

    .line 58
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Screen"

    invoke-direct {v2, v3, v7}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    .line 59
    new-instance v1, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v2, "/Overlay"

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v1, v0, v6

    const/4 v1, 0x5

    .line 60
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Darken"

    invoke-direct {v2, v3, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    .line 61
    new-instance v1, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v2, "/Lighten"

    const/4 v3, 0x5

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v1, v0, v5

    const/4 v1, 0x7

    .line 62
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/ColorDodge"

    invoke-direct {v2, v3, v5}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 63
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/ColorBurn"

    const/4 v4, 0x7

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 64
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/HardLight"

    const/16 v4, 0x8

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 65
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/SoftLight"

    const/16 v4, 0x9

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 66
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Difference"

    const/16 v4, 0xa

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 67
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Exclusion"

    const/16 v4, 0xb

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 68
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Hue"

    const/16 v4, 0xc

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 69
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Saturation"

    const/16 v4, 0xd

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 70
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Color"

    const/16 v4, 0xe

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 71
    new-instance v2, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v3, "/Luminosity"

    const/16 v4, 0xf

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    .line 79
    new-array v0, v5, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    .line 80
    new-array v0, v5, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    .line 81
    new-array v0, v5, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    .line 110
    new-array v0, v6, [Lcom/cerience/reader/pdf/Function;

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    .line 138
    new-array v0, v5, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    .line 171
    return-void
.end method

.method constructor <init>(IILcom/cerience/reader/pdf/PDFRectangle;IZ)V
    .locals 11
    .param p1, "hDPIA"    # I
    .param p2, "vDPIA"    # I
    .param p3, "pageBox"    # Lcom/cerience/reader/pdf/PDFRectangle;
    .param p4, "rotateA"    # I
    .param p5, "upsideDown"    # Z

    .prologue
    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const/16 v2, 0x11

    new-array v2, v2, [Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const/4 v3, 0x0

    .line 55
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Normal"

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x1

    .line 56
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Compatible"

    const/4 v6, 0x0

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x2

    .line 57
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Multiply"

    const/4 v6, 0x1

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x3

    .line 58
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Screen"

    const/4 v6, 0x2

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x4

    .line 59
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Overlay"

    const/4 v6, 0x3

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x5

    .line 60
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Darken"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x6

    .line 61
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Lighten"

    const/4 v6, 0x5

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/4 v3, 0x7

    .line 62
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/ColorDodge"

    const/4 v6, 0x6

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0x8

    .line 63
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/ColorBurn"

    const/4 v6, 0x7

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0x9

    .line 64
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/HardLight"

    const/16 v6, 0x8

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0xa

    .line 65
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/SoftLight"

    const/16 v6, 0x9

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0xb

    .line 66
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Difference"

    const/16 v6, 0xa

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0xc

    .line 67
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Exclusion"

    const/16 v6, 0xb

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0xd

    .line 68
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Hue"

    const/16 v6, 0xc

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0xe

    .line 69
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Saturation"

    const/16 v6, 0xd

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0xf

    .line 70
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Color"

    const/16 v6, 0xe

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    const/16 v3, 0x10

    .line 71
    new-instance v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    const-string v5, "/Luminosity"

    const/16 v6, 0xf

    invoke-direct {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;-><init>(Ljava/lang/String;I)V

    aput-object v4, v2, v3

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    .line 79
    const/4 v2, 0x6

    new-array v2, v2, [I

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    .line 80
    const/4 v2, 0x6

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    .line 81
    const/4 v2, 0x6

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    .line 110
    const/4 v2, 0x4

    new-array v2, v2, [Lcom/cerience/reader/pdf/Function;

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    .line 138
    const/4 v2, 0x6

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    .line 184
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->hDPI:I

    .line 185
    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->vDPI:I

    .line 186
    iput p4, p0, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    .line 187
    iget v2, p3, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    .line 188
    iget v2, p3, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    .line 189
    iget v2, p3, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    .line 190
    iget v2, p3, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    .line 191
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->hDPI:I

    int-to-float v2, v2

    const/high16 v3, 0x42900000    # 72.0f

    div-float v0, v2, v3

    .line 192
    .local v0, "kx":F
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->vDPI:I

    int-to-float v2, v2

    const/high16 v3, 0x42900000    # 72.0f

    div-float v1, v2, v3

    .line 193
    .local v1, "ky":F
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    const/16 v3, 0x5a

    if-ne v2, v3, :cond_2

    .line 194
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 195
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x1

    if-eqz p5, :cond_0

    move v2, v1

    :goto_0
    aput v2, v3, v4

    .line 196
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    aput v0, v2, v3

    .line 197
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x3

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 198
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x4

    neg-float v4, v0

    iget v5, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    aput v4, v2, v3

    .line 199
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x5

    if-eqz p5, :cond_1

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    neg-int v2, v2

    :goto_1
    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v2, v5

    aput v2, v3, v4

    .line 200
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    .line 201
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    .line 237
    :goto_2
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    aput v4, v2, v3

    .line 238
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    aput v4, v2, v3

    .line 239
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    aput v4, v2, v3

    .line 240
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    aput v4, v2, v3

    .line 241
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    const/4 v3, 0x4

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x4

    aget v4, v4, v5

    aput v4, v2, v3

    .line 242
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    const/4 v3, 0x5

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x5

    aget v4, v4, v5

    aput v4, v2, v3

    .line 244
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x0

    aget v2, v2, v3

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_b

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    .line 246
    :goto_3
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_c

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    .line 248
    :goto_4
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_d

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    .line 250
    :goto_5
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x3

    aget v2, v2, v3

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_e

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    .line 252
    :goto_6
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x4

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x4

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    aput v4, v2, v3

    .line 253
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x5

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x5

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-int v4, v4

    aput v4, v2, v3

    .line 255
    new-instance v2, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 256
    new-instance v2, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 257
    new-instance v2, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    .line 258
    new-instance v2, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    .line 259
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

    .line 260
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

    .line 261
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->blendMode:I

    .line 262
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillOpacity:D

    .line 263
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    iput-wide v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOpacity:D

    .line 264
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillOverprint:Z

    .line 265
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOverprint:Z

    .line 266
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    const/4 v7, 0x2

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    const/4 v9, 0x3

    const/4 v10, 0x0

    aput-object v10, v8, v9

    aput-object v10, v6, v7

    aput-object v10, v4, v5

    aput-object v10, v2, v3

    .line 268
    const/high16 v2, 0x42c80000    # 100.0f

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    .line 270
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineDash:[F

    .line 271
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineDashStart:F

    .line 272
    const/4 v2, 0x1

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->flatness:I

    .line 273
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineJoin:I

    .line 274
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineCap:I

    .line 275
    const/high16 v2, 0x41200000    # 10.0f

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->miterLimit:F

    .line 276
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeAdjust:Z

    .line 278
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->font:Lcom/cerience/reader/pdf/GfxFont;

    .line 279
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    .line 280
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v2, v3

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x1

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 281
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x2

    const/4 v4, 0x0

    aput v4, v2, v3

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x3

    const/high16 v4, 0x3f800000    # 1.0f

    aput v4, v2, v3

    .line 282
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x4

    const/4 v4, 0x0

    aput v4, v2, v3

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x5

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 283
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->charSpace:F

    .line 284
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->wordSpace:F

    .line 285
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    .line 286
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->leading:F

    .line 287
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->rise:F

    .line 288
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->render:I

    .line 290
    new-instance v2, Lcom/cerience/reader/pdf/GfxPath;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxPath;-><init>()V

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    .line 291
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 292
    const/4 v2, 0x0

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    .line 294
    new-instance v2, Lcom/cerience/reader/pdf/GfxBBox;

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget v5, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    int-to-float v5, v5

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v5, v6

    iget v6, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    int-to-float v6, v6

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/cerience/reader/pdf/GfxBBox;-><init>(FFFF)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    .line 296
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->saved:Lcom/cerience/reader/pdf/GfxState;

    .line 297
    return-void

    .line 195
    :cond_0
    neg-float v2, v1

    goto/16 :goto_0

    .line 199
    :cond_1
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    goto/16 :goto_1

    .line 202
    :cond_2
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    const/16 v3, 0xb4

    if-ne v2, v3, :cond_5

    .line 203
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x0

    neg-float v4, v0

    aput v4, v2, v3

    .line 204
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x1

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 205
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 206
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x3

    if-eqz p5, :cond_3

    move v2, v1

    :goto_7
    aput v2, v3, v4

    .line 207
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x4

    iget v4, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    aput v4, v2, v3

    .line 208
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x5

    if-eqz p5, :cond_4

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    neg-int v2, v2

    :goto_8
    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v2, v5

    aput v2, v3, v4

    .line 209
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    .line 210
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    goto/16 :goto_2

    .line 206
    :cond_3
    neg-float v2, v1

    goto :goto_7

    .line 208
    :cond_4
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    goto :goto_8

    .line 211
    :cond_5
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    const/16 v3, 0x10e

    if-ne v2, v3, :cond_8

    .line 212
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 213
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x1

    if-eqz p5, :cond_6

    neg-float v2, v1

    :goto_9
    aput v2, v3, v4

    .line 214
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    neg-float v4, v0

    aput v4, v2, v3

    .line 215
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x3

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 216
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x4

    iget v4, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    aput v4, v2, v3

    .line 217
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x5

    if-eqz p5, :cond_7

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    :goto_a
    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v2, v5

    aput v2, v3, v4

    .line 218
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    .line 219
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    goto/16 :goto_2

    :cond_6
    move v2, v1

    .line 213
    goto :goto_9

    .line 217
    :cond_7
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    neg-int v2, v2

    goto :goto_a

    .line 221
    :cond_8
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x0

    aput v0, v2, v3

    .line 222
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x1

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 223
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    const/4 v4, 0x0

    aput v4, v2, v3

    .line 224
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x3

    if-eqz p5, :cond_9

    neg-float v2, v1

    :goto_b
    aput v2, v3, v4

    .line 225
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x4

    neg-float v4, v0

    iget v5, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    int-to-float v5, v5

    mul-float/2addr v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    aput v4, v2, v3

    .line 226
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x5

    if-eqz p5, :cond_a

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    :goto_c
    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v2, v5

    aput v2, v3, v4

    .line 227
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    .line 228
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    iget v3, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int v2, v2

    iput v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    goto/16 :goto_2

    :cond_9
    move v2, v1

    .line 224
    goto :goto_b

    .line 226
    :cond_a
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    neg-int v2, v2

    goto :goto_c

    .line 245
    :cond_b
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    goto/16 :goto_3

    .line 247
    :cond_c
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    goto/16 :goto_4

    .line 249
    :cond_d
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x2

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    goto/16 :goto_5

    .line 251
    :cond_e
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x3

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v4, v6

    double-to-int v4, v4

    aput v4, v2, v3

    goto/16 :goto_6
.end method


# virtual methods
.method clearPath()V
    .locals 1

    .prologue
    .line 1239
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->clear()V

    .line 1241
    return-void
.end method

.method clip()V
    .locals 8

    .prologue
    .line 1248
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1250
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1252
    .local v0, "bbox":Lcom/cerience/reader/render/XYRect;
    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1253
    .local v3, "minPtX":I
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1254
    .local v4, "minPtY":I
    iget v5, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v1, v5, v6

    .line 1255
    .local v1, "maxPtX":I
    iget v5, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v6, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v2, v5, v6

    .line 1257
    .local v2, "maxPtY":I
    int-to-float v5, v3

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_0

    .line 1258
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v6, v3

    iput v6, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    .line 1260
    :cond_0
    int-to-float v5, v4

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_1

    .line 1261
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v6, v4

    iput v6, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    .line 1263
    :cond_1
    int-to-float v5, v1

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_2

    .line 1264
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v6, v1

    iput v6, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    .line 1266
    :cond_2
    int-to-float v5, v2

    iget-object v6, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_3

    .line 1267
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v6, v2

    iput v6, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    .line 1269
    :cond_3
    return-void
.end method

.method clipToStrokePath()V
    .locals 12

    .prologue
    const/4 v11, 0x0

    const/high16 v10, 0x40000000    # 2.0f

    .line 1274
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Lcom/cerience/reader/pdf/GfxPath;->getBBox([FF)Lcom/cerience/reader/render/XYRect;

    move-result-object v0

    .line 1276
    .local v0, "bbox":Lcom/cerience/reader/render/XYRect;
    iget v3, v0, Lcom/cerience/reader/render/XYRect;->x:I

    .line 1277
    .local v3, "minPtX":I
    iget v4, v0, Lcom/cerience/reader/render/XYRect;->y:I

    .line 1278
    .local v4, "minPtY":I
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int v1, v7, v8

    .line 1279
    .local v1, "maxPtX":I
    iget v7, v0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v8, v0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int v2, v7, v8

    .line 1283
    .local v2, "maxPtY":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    aget v7, v7, v11

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 1284
    .local v5, "t0":I
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v8, 0x2

    aget v7, v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 1285
    .local v6, "t1":I
    if-le v5, v6, :cond_4

    .line 1286
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v5

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    sub-int/2addr v3, v7

    .line 1287
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v5

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    add-int/2addr v1, v7

    .line 1292
    :goto_0
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    aget v7, v7, v11

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 1293
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v8, 0x3

    aget v7, v7, v8

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 1294
    if-le v5, v6, :cond_5

    .line 1295
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v5

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    sub-int/2addr v4, v7

    .line 1296
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v5

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    add-int/2addr v2, v7

    .line 1302
    :goto_1
    int-to-float v7, v3

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_0

    .line 1303
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v8, v3

    iput v8, v7, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    .line 1305
    :cond_0
    int-to-float v7, v4

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    cmpl-float v7, v7, v8

    if-lez v7, :cond_1

    .line 1306
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v8, v4

    iput v8, v7, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    .line 1308
    :cond_1
    int-to-float v7, v1

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    cmpg-float v7, v7, v8

    if-gez v7, :cond_2

    .line 1309
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v8, v1

    iput v8, v7, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    .line 1311
    :cond_2
    int-to-float v7, v2

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    cmpg-float v7, v7, v8

    if-gez v7, :cond_3

    .line 1312
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    int-to-float v8, v2

    iput v8, v7, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    .line 1314
    :cond_3
    return-void

    .line 1289
    :cond_4
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v6

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    sub-int/2addr v3, v7

    .line 1290
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v6

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    add-int/2addr v1, v7

    goto :goto_0

    .line 1298
    :cond_5
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v6

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    sub-int/2addr v4, v7

    .line 1299
    iget v7, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    int-to-float v8, v6

    mul-float/2addr v7, v8

    div-float/2addr v7, v10

    float-to-int v7, v7

    add-int/2addr v2, v7

    goto :goto_1
.end method

.method public clone()Ljava/lang/Object;
    .locals 4

    .prologue
    .line 304
    new-instance v1, Lcom/cerience/reader/pdf/GfxState;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxState;-><init>()V

    .line 307
    .local v1, "state":Lcom/cerience/reader/pdf/GfxState;
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->hDPI:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->hDPI:I

    .line 308
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->vDPI:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->vDPI:I

    .line 311
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    .line 312
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    .line 313
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    .line 316
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->px1:I

    .line 317
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->py1:I

    .line 318
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->px2:I

    .line 319
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->py2:I

    .line 322
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    .line 323
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    .line 326
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    .line 329
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 331
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 333
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColor;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/GfxColor;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    .line 334
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColor;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/GfxColor;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    .line 335
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

    if-eqz v2, :cond_0

    .line 336
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxPattern;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/GfxPattern;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

    .line 338
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

    if-eqz v2, :cond_1

    .line 339
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxPattern;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/GfxPattern;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

    .line 341
    :cond_1
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->blendMode:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->blendMode:I

    .line 342
    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillOpacity:D

    iput-wide v2, v1, Lcom/cerience/reader/pdf/GfxState;->fillOpacity:D

    .line 343
    iget-wide v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOpacity:D

    iput-wide v2, v1, Lcom/cerience/reader/pdf/GfxState;->strokeOpacity:D

    .line 344
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxState;->fillOverprint:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxState;->fillOverprint:Z

    .line 345
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOverprint:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxState;->strokeOverprint:Z

    .line 350
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    new-array v2, v2, [Lcom/cerience/reader/pdf/Function;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    .line 351
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    array-length v2, v2

    add-int/lit8 v0, v2, -0x1

    .local v0, "i":I
    :goto_0
    if-gez v0, :cond_3

    .line 357
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    .line 360
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineDash:[F

    if-eqz v2, :cond_2

    .line 361
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineDash:[F

    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineDash:[F

    .line 363
    :cond_2
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineDashStart:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineDashStart:F

    .line 366
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->flatness:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->flatness:I

    .line 369
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineJoin:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineJoin:I

    .line 370
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineCap:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineCap:I

    .line 371
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->miterLimit:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->miterLimit:F

    .line 372
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/GfxState;->strokeAdjust:Z

    iput-boolean v2, v1, Lcom/cerience/reader/pdf/GfxState;->strokeAdjust:Z

    .line 375
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->font:Lcom/cerience/reader/pdf/GfxFont;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->font:Lcom/cerience/reader/pdf/GfxFont;

    .line 379
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    .line 382
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    .line 385
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->charSpace:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->charSpace:F

    .line 386
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->wordSpace:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->wordSpace:F

    .line 387
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    .line 388
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->leading:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->leading:F

    .line 389
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->rise:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->rise:F

    .line 390
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->render:I

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->render:I

    .line 393
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    .line 397
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 398
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->curY:F

    .line 401
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    .line 402
    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    iput v2, v1, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    .line 405
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxBBox;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/GfxBBox;

    iput-object v2, v1, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    .line 413
    return-object v1

    .line 352
    :cond_3
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    if-eqz v2, :cond_4

    .line 353
    iget-object v3, v1, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Function;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/Function;

    aput-object v2, v3, v0

    .line 351
    :cond_4
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_0
.end method

.method closePath()V
    .locals 1

    .prologue
    .line 1230
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->close()V

    .line 1231
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->getLastX()F

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 1232
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->getLastY()F

    move-result v0

    iput v0, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    .line 1233
    return-void
.end method

.method concatCTM(FFFFFF)V
    .locals 11
    .param p1, "a"    # F
    .param p2, "b"    # F
    .param p3, "c"    # F
    .param p4, "d"    # F
    .param p5, "e"    # F
    .param p6, "f"    # F

    .prologue
    .line 984
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x0

    aget v0, v5, v6

    .line 985
    .local v0, "a1":F
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x1

    aget v1, v5, v6

    .line 986
    .local v1, "b1":F
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x2

    aget v2, v5, v6

    .line 987
    .local v2, "c1":F
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x3

    aget v3, v5, v6

    .line 990
    .local v3, "d1":F
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x0

    mul-float v7, p1, v0

    mul-float v8, p2, v2

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 991
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x1

    mul-float v7, p1, v1

    mul-float v8, p2, v3

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 992
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x2

    mul-float v7, p3, v0

    mul-float v8, p4, v2

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 993
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x3

    mul-float v7, p3, v1

    mul-float v8, p4, v3

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 994
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x4

    mul-float v7, p5, v0

    mul-float v8, p6, v2

    add-float/2addr v7, v8

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v9, 0x4

    aget v8, v8, v9

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 995
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x5

    mul-float v7, p5, v1

    mul-float v8, p6, v3

    add-float/2addr v7, v8

    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v9, 0x5

    aget v8, v8, v9

    add-float/2addr v7, v8

    aput v7, v5, v6

    .line 998
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    const/4 v5, 0x6

    if-lt v4, v5, :cond_0

    .line 1007
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x0

    aget v5, v5, v6

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_3

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x0

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    add-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    .line 1009
    :goto_1
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x1

    aget v5, v5, v6

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_4

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x1

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x1

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    add-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    .line 1011
    :goto_2
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x2

    aget v5, v5, v6

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_5

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x2

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x2

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    add-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    .line 1013
    :goto_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v6, 0x3

    aget v5, v5, v6

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-ltz v5, :cond_6

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x3

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x3

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    add-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    .line 1015
    :goto_4
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x4

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x4

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    aput v7, v5, v6

    .line 1016
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x5

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x5

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    aput v7, v5, v6

    .line 1017
    return-void

    .line 999
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v5, v5, v4

    float-to-double v5, v5

    const-wide v7, 0x4202a05f20000000L    # 1.0E10

    cmpl-double v5, v5, v7

    if-lez v5, :cond_2

    .line 1000
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const v6, 0x501502f9    # 1.0E10f

    aput v6, v5, v4

    .line 998
    :cond_1
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 1001
    :cond_2
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v5, v5, v4

    float-to-double v5, v5

    const-wide v7, -0x3dfd5fa0e0000000L    # -1.0E10

    cmpg-double v5, v5, v7

    if-gez v5, :cond_1

    .line 1002
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const v6, -0x2feafd07    # -1.0E10f

    aput v6, v5, v4

    goto :goto_5

    .line 1008
    :cond_3
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x0

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    goto/16 :goto_1

    .line 1010
    :cond_4
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x1

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x1

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    goto/16 :goto_2

    .line 1012
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x2

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x2

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    goto/16 :goto_3

    .line 1014
    :cond_6
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x3

    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v8, 0x3

    aget v7, v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v7, v9

    double-to-int v7, v7

    aput v7, v5, v6

    goto/16 :goto_4
.end method

.method curveTo(FFFFFF)V
    .locals 7
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F
    .param p5, "x3"    # F
    .param p6, "y3"    # F

    .prologue
    .line 1223
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iput p5, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    iput p6, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxPath;->curveTo(FFFFFF)V

    .line 1224
    return-void
.end method

.method getBlendMode()I
    .locals 1

    .prologue
    .line 544
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->blendMode:I

    return v0
.end method

.method getCTM()[I
    .locals 1

    .prologue
    .line 431
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    return-object v0
.end method

.method getCharSpace()F
    .locals 1

    .prologue
    .line 654
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->charSpace:F

    return v0
.end method

.method getClipBBox()Lcom/cerience/reader/pdf/GfxBBox;
    .locals 1

    .prologue
    .line 717
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    return-object v0
.end method

.method getCurX()F
    .locals 1

    .prologue
    .line 708
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    return v0
.end method

.method getCurY()F
    .locals 1

    .prologue
    .line 713
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    return v0
.end method

.method getFillCMYK()Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 2

    .prologue
    .line 520
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v0

    return-object v0
.end method

.method getFillColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 493
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    return-object v0
.end method

.method getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 528
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getFillGray()I
    .locals 2

    .prologue
    .line 504
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v0

    return v0
.end method

.method getFillOpacity()D
    .locals 2

    .prologue
    .line 548
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillOpacity:D

    return-wide v0
.end method

.method getFillOverprint()Z
    .locals 1

    .prologue
    .line 556
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillOverprint:Z

    return v0
.end method

.method getFillPattern()Lcom/cerience/reader/pdf/GfxPattern;
    .locals 1

    .prologue
    .line 536
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

    return-object v0
.end method

.method getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;
    .locals 2

    .prologue
    .line 512
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v0

    return-object v0
.end method

.method getFlatness()I
    .locals 1

    .prologue
    .line 595
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->flatness:I

    return v0
.end method

.method getFont()Lcom/cerience/reader/pdf/GfxFont;
    .locals 1

    .prologue
    .line 631
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->font:Lcom/cerience/reader/pdf/GfxFont;

    return-object v0
.end method

.method getFontSize()F
    .locals 1

    .prologue
    .line 639
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    return v0
.end method

.method getFontTransMat()[I
    .locals 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 930
    const/4 v1, 0x4

    new-array v0, v1, [I

    .line 934
    .local v0, "m":[I
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v1, v1, v4

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v2, v2, v4

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v2, v2, v5

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v3, v3, v6

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    aput v1, v0, v4

    .line 935
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v1, v1, v4

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v2, v2, v5

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v2, v2, v5

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v3, v3, v7

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    aput v1, v0, v5

    .line 936
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v1, v1, v6

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v2, v2, v4

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v2, v2, v7

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v3, v3, v6

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    aput v1, v0, v6

    .line 937
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v1, v1, v6

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v2, v2, v5

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v2, v2, v7

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v3, v3, v7

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    aput v1, v0, v7

    .line 942
    aget v1, v0, v4

    int-to-float v1, v1

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    aput v1, v0, v4

    .line 943
    aget v1, v0, v5

    int-to-float v1, v1

    iget v2, p0, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    aput v1, v0, v5

    .line 944
    return-object v0
.end method

.method getHDPI()I
    .locals 1

    .prologue
    .line 418
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->hDPI:I

    return v0
.end method

.method getHorizScaling()F
    .locals 1

    .prologue
    .line 669
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    return v0
.end method

.method getLeading()F
    .locals 1

    .prologue
    .line 677
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->leading:F

    return v0
.end method

.method getLineCap()I
    .locals 1

    .prologue
    .line 609
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineCap:I

    return v0
.end method

.method getLineDash()[F
    .locals 1

    .prologue
    .line 580
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineDash:[F

    return-object v0
.end method

.method getLineDashStart()F
    .locals 1

    .prologue
    .line 588
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineDashStart:F

    return v0
.end method

.method getLineJoin()I
    .locals 1

    .prologue
    .line 602
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineJoin:I

    return v0
.end method

.method getLineWidth()F
    .locals 1

    .prologue
    .line 572
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    return v0
.end method

.method getLineX()F
    .locals 1

    .prologue
    .line 779
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    return v0
.end method

.method getLineY()F
    .locals 1

    .prologue
    .line 784
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    return v0
.end method

.method getMiterLimit()F
    .locals 1

    .prologue
    .line 617
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->miterLimit:F

    return v0
.end method

.method getNoRotateCTM()[F
    .locals 1

    .prologue
    .line 443
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->noRotate_ctm:[F

    return-object v0
.end method

.method getPageHeight()I
    .locals 1

    .prologue
    .line 479
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->pageHeight:I

    return v0
.end method

.method getPageWidth()I
    .locals 1

    .prologue
    .line 471
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->pageWidth:I

    return v0
.end method

.method getPath()Lcom/cerience/reader/pdf/GfxPath;
    .locals 1

    .prologue
    .line 699
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    return-object v0
.end method

.method getRender()I
    .locals 1

    .prologue
    .line 692
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->render:I

    return v0
.end method

.method getRise()F
    .locals 1

    .prologue
    .line 685
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->rise:F

    return v0
.end method

.method getRotate()I
    .locals 1

    .prologue
    .line 486
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->rotate:I

    return v0
.end method

.method getStrokeAdjust()Z
    .locals 1

    .prologue
    .line 624
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeAdjust:Z

    return v0
.end method

.method getStrokeCMYK()Lcom/cerience/reader/pdf/GfxCMYK;
    .locals 2

    .prologue
    .line 524
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getCMYK(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxCMYK;

    move-result-object v0

    return-object v0
.end method

.method getStrokeColor()Lcom/cerience/reader/pdf/GfxColor;
    .locals 1

    .prologue
    .line 500
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    return-object v0
.end method

.method getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 1

    .prologue
    .line 532
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    return-object v0
.end method

.method getStrokeGray()I
    .locals 2

    .prologue
    .line 508
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getGray(Lcom/cerience/reader/pdf/GfxColor;)I

    move-result v0

    return v0
.end method

.method getStrokeOpacity()D
    .locals 2

    .prologue
    .line 552
    iget-wide v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOpacity:D

    return-wide v0
.end method

.method getStrokeOverprint()Z
    .locals 1

    .prologue
    .line 560
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOverprint:Z

    return v0
.end method

.method getStrokePattern()Lcom/cerience/reader/pdf/GfxPattern;
    .locals 1

    .prologue
    .line 540
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

    return-object v0
.end method

.method getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;
    .locals 2

    .prologue
    .line 516
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getRGB(Lcom/cerience/reader/pdf/GfxColor;)Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v0

    return-object v0
.end method

.method getTextMat()[F
    .locals 1

    .prologue
    .line 646
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    return-object v0
.end method

.method getTransfer()[Lcom/cerience/reader/pdf/Function;
    .locals 1

    .prologue
    .line 564
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    return-object v0
.end method

.method getTransformedFontSize()I
    .locals 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    .line 917
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v4, v4, v6

    iget v5, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    mul-float v0, v4, v5

    .line 918
    .local v0, "x1":F
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    aget v4, v4, v7

    iget v5, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    mul-float v2, v4, v5

    .line 919
    .local v2, "y1":F
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x0

    aget v4, v4, v5

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v5, v5, v6

    mul-float/2addr v5, v2

    add-float v1, v4, v5

    .line 920
    .local v1, "x2":F
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v5, 0x1

    aget v4, v4, v5

    mul-float/2addr v4, v0

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v5, v5, v7

    mul-float/2addr v5, v2

    add-float v3, v4, v5

    .line 921
    .local v3, "y2":F
    mul-float v4, v1, v1

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-int v4, v4

    return v4
.end method

.method getTransformedLineWidth()F
    .locals 1

    .prologue
    .line 907
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    invoke-virtual {p0, v0}, Lcom/cerience/reader/pdf/GfxState;->transformWidth(F)F

    move-result v0

    return v0
.end method

.method getUserClipBBox()Lcom/cerience/reader/pdf/GfxBBox;
    .locals 13

    .prologue
    .line 721
    const/4 v8, 0x6

    new-array v1, v8, [F

    .line 725
    .local v1, "ictm":[F
    const/high16 v8, 0x3f800000    # 1.0f

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x0

    aget v9, v9, v10

    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v11, 0x3

    aget v10, v10, v11

    mul-float/2addr v9, v10

    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v11, 0x1

    aget v10, v10, v11

    iget-object v11, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v12, 0x2

    aget v11, v11, v12

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    div-float v0, v8, v9

    .line 726
    .local v0, "det":F
    const/4 v8, 0x0

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x3

    aget v9, v9, v10

    mul-float/2addr v9, v0

    aput v9, v1, v8

    .line 727
    const/4 v8, 0x1

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x1

    aget v9, v9, v10

    neg-float v9, v9

    mul-float/2addr v9, v0

    aput v9, v1, v8

    .line 728
    const/4 v8, 0x2

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x2

    aget v9, v9, v10

    neg-float v9, v9

    mul-float/2addr v9, v0

    aput v9, v1, v8

    .line 729
    const/4 v8, 0x3

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x0

    aget v9, v9, v10

    mul-float/2addr v9, v0

    aput v9, v1, v8

    .line 730
    const/4 v8, 0x4

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x2

    aget v9, v9, v10

    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v11, 0x5

    aget v10, v10, v11

    mul-float/2addr v9, v10

    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v11, 0x3

    aget v10, v10, v11

    iget-object v11, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v12, 0x4

    aget v11, v11, v12

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    aput v9, v1, v8

    .line 731
    const/4 v8, 0x5

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v10, 0x1

    aget v9, v9, v10

    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v11, 0x4

    aget v10, v10, v11

    mul-float/2addr v9, v10

    iget-object v10, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v11, 0x0

    aget v10, v10, v11

    iget-object v11, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v12, 0x5

    aget v11, v11, v12

    mul-float/2addr v10, v11

    sub-float/2addr v9, v10

    mul-float/2addr v9, v0

    aput v9, v1, v8

    .line 735
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v9, 0x0

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v10, 0x2

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x4

    aget v9, v1, v9

    add-float v4, v8, v9

    .local v4, "xMax1":F
    move v5, v4

    .line 736
    .local v5, "xMin1":F
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v9, 0x1

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v10, 0x3

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x5

    aget v9, v1, v9

    add-float v6, v8, v9

    .local v6, "yMax1":F
    move v7, v6

    .line 737
    .local v7, "yMin1":F
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v9, 0x0

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v10, 0x2

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x4

    aget v9, v1, v9

    add-float v2, v8, v9

    .line 738
    .local v2, "tx":F
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v9, 0x1

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v10, 0x3

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x5

    aget v9, v1, v9

    add-float v3, v8, v9

    .line 739
    .local v3, "ty":F
    cmpg-float v8, v2, v5

    if-gez v8, :cond_6

    .line 740
    move v5, v2

    .line 744
    :cond_0
    :goto_0
    cmpg-float v8, v3, v7

    if-gez v8, :cond_7

    .line 745
    move v7, v3

    .line 749
    :cond_1
    :goto_1
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v9, 0x0

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v10, 0x2

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x4

    aget v9, v1, v9

    add-float v2, v8, v9

    .line 750
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v9, 0x1

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v10, 0x3

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x5

    aget v9, v1, v9

    add-float v3, v8, v9

    .line 751
    cmpg-float v8, v2, v5

    if-gez v8, :cond_8

    .line 752
    move v5, v2

    .line 756
    :cond_2
    :goto_2
    cmpg-float v8, v3, v7

    if-gez v8, :cond_9

    .line 757
    move v7, v3

    .line 761
    :cond_3
    :goto_3
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v9, 0x0

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v10, 0x2

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x4

    aget v9, v1, v9

    add-float v2, v8, v9

    .line 762
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v8, v8, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v9, 0x1

    aget v9, v1, v9

    mul-float/2addr v8, v9

    iget-object v9, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v9, v9, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v10, 0x3

    aget v10, v1, v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    const/4 v9, 0x5

    aget v9, v1, v9

    add-float v3, v8, v9

    .line 763
    cmpg-float v8, v2, v5

    if-gez v8, :cond_a

    .line 764
    move v5, v2

    .line 768
    :cond_4
    :goto_4
    cmpg-float v8, v3, v7

    if-gez v8, :cond_b

    .line 769
    move v7, v3

    .line 774
    :cond_5
    :goto_5
    new-instance v8, Lcom/cerience/reader/pdf/GfxBBox;

    invoke-direct {v8, v5, v7, v4, v6}, Lcom/cerience/reader/pdf/GfxBBox;-><init>(FFFF)V

    return-object v8

    .line 741
    :cond_6
    cmpl-float v8, v2, v4

    if-lez v8, :cond_0

    .line 742
    move v4, v2

    goto :goto_0

    .line 746
    :cond_7
    cmpl-float v8, v3, v6

    if-lez v8, :cond_1

    .line 747
    move v6, v3

    goto :goto_1

    .line 753
    :cond_8
    cmpl-float v8, v2, v4

    if-lez v8, :cond_2

    .line 754
    move v4, v2

    goto :goto_2

    .line 758
    :cond_9
    cmpl-float v8, v3, v6

    if-lez v8, :cond_3

    .line 759
    move v6, v3

    goto :goto_3

    .line 765
    :cond_a
    cmpl-float v8, v2, v4

    if-lez v8, :cond_4

    .line 766
    move v4, v2

    goto :goto_4

    .line 770
    :cond_b
    cmpl-float v8, v3, v6

    if-lez v8, :cond_5

    .line 771
    move v6, v3

    goto :goto_5
.end method

.method getVDPI()I
    .locals 1

    .prologue
    .line 423
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->vDPI:I

    return v0
.end method

.method getWordSpace()F
    .locals 1

    .prologue
    .line 662
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->wordSpace:F

    return v0
.end method

.method getX1()I
    .locals 1

    .prologue
    .line 448
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->px1:I

    return v0
.end method

.method getX2()I
    .locals 1

    .prologue
    .line 458
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->px2:I

    return v0
.end method

.method getY1()I
    .locals 1

    .prologue
    .line 453
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->py1:I

    return v0
.end method

.method getY2()I
    .locals 1

    .prologue
    .line 463
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->py2:I

    return v0
.end method

.method getfloatCTM()[F
    .locals 1

    .prologue
    .line 439
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    return-object v0
.end method

.method hasSaves()Z
    .locals 1

    .prologue
    .line 1392
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->saved:Lcom/cerience/reader/pdf/GfxState;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isCurPt()Z
    .locals 1

    .prologue
    .line 791
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->isCurPt()Z

    move-result v0

    return v0
.end method

.method isPath()Z
    .locals 1

    .prologue
    .line 798
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPath;->isPath()Z

    move-result v0

    return v0
.end method

.method lineTo(FF)V
    .locals 1
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 1216
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/pdf/GfxPath;->lineTo(FF)V

    .line 1217
    return-void
.end method

.method moveTo(FF)V
    .locals 1
    .param p1, "x"    # F
    .param p2, "y"    # F

    .prologue
    .line 1209
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    invoke-virtual {v0, p1, p2}, Lcom/cerience/reader/pdf/GfxPath;->moveTo(FF)V

    .line 1210
    return-void
.end method

.method parseBlendMode(Ljava/lang/Object;)Ljava/lang/Integer;
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v4, 0x0

    .line 1402
    instance-of v3, p1, Ljava/lang/String;

    if-eqz v3, :cond_2

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1403
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    array-length v3, v3

    if-lt v0, v3, :cond_0

    move-object v3, v4

    .line 1423
    .end local v0    # "i":I
    :goto_1
    return-object v3

    .restart local v0    # "i":I
    :cond_0
    move-object v3, p1

    .line 1404
    check-cast v3, Ljava/lang/String;

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    aget-object v5, v5, v0

    iget-object v5, v5, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;->name:Ljava/lang/String;

    if-ne v3, v5, :cond_1

    .line 1405
    new-instance v3, Ljava/lang/Integer;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    aget-object v4, v4, v0

    iget v4, v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;->mode:I

    invoke-direct {v3, v4}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_1

    .line 1403
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1409
    .end local v0    # "i":I
    :cond_2
    instance-of v3, p1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v3, :cond_8

    .line 1410
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_2
    move-object v3, p1

    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    if-lt v0, v3, :cond_3

    .line 1421
    new-instance v3, Ljava/lang/Integer;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_1

    :cond_3
    move-object v3, p1

    .line 1411
    check-cast v3, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 1412
    .local v2, "obj2":Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_4

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    :cond_4
    move-object v3, v4

    .line 1413
    goto :goto_1

    .line 1415
    :cond_5
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    array-length v3, v3

    if-lt v1, v3, :cond_6

    .line 1410
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    move-object v3, v2

    .line 1416
    check-cast v3, Ljava/lang/String;

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    aget-object v5, v5, v1

    iget-object v5, v5, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;->name:Ljava/lang/String;

    if-ne v3, v5, :cond_7

    .line 1417
    new-instance v3, Ljava/lang/Integer;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->gfxBlendModeNames:[Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;

    aget-object v4, v4, v1

    iget v4, v4, Lcom/cerience/reader/pdf/GfxState$GfxBlendModeInfo;->mode:I

    invoke-direct {v3, v4}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_1

    .line 1415
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .end local v0    # "i":I
    .end local v1    # "j":I
    .end local v2    # "obj2":Ljava/lang/Object;
    :cond_8
    move-object v3, v4

    .line 1423
    goto :goto_1
.end method

.method restore()Lcom/cerience/reader/pdf/GfxState;
    .locals 2

    .prologue
    .line 1371
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->saved:Lcom/cerience/reader/pdf/GfxState;

    if-eqz v1, :cond_0

    .line 1372
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->saved:Lcom/cerience/reader/pdf/GfxState;

    .line 1375
    .local v0, "oldState":Lcom/cerience/reader/pdf/GfxState;
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    .line 1376
    iget v1, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 1377
    iget v1, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    .line 1378
    iget v1, p0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    .line 1379
    iget v1, p0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    iput v1, v0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    .line 1385
    :goto_0
    return-object v0

    .line 1382
    .end local v0    # "oldState":Lcom/cerience/reader/pdf/GfxState;
    :cond_0
    move-object v0, p0

    .restart local v0    # "oldState":Lcom/cerience/reader/pdf/GfxState;
    goto :goto_0
.end method

.method save()Lcom/cerience/reader/pdf/GfxState;
    .locals 1

    .prologue
    .line 1360
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxState;

    .line 1361
    .local v0, "newState":Lcom/cerience/reader/pdf/GfxState;
    iput-object p0, v0, Lcom/cerience/reader/pdf/GfxState;->saved:Lcom/cerience/reader/pdf/GfxState;

    .line 1362
    return-object v0
.end method

.method setBlendMode(I)V
    .locals 0
    .param p1, "mode"    # I

    .prologue
    .line 1054
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->blendMode:I

    .line 1055
    return-void
.end method

.method setCTM(FFFFFF)V
    .locals 7
    .param p1, "a"    # F
    .param p2, "b"    # F
    .param p3, "c"    # F
    .param p4, "d"    # F
    .param p5, "e"    # F
    .param p6, "f"    # F

    .prologue
    .line 950
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x0

    aput p1, v1, v2

    .line 951
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x1

    aput p2, v1, v2

    .line 952
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x2

    aput p3, v1, v2

    .line 953
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x3

    aput p4, v1, v2

    .line 954
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x4

    aput p5, v1, v2

    .line 955
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x5

    aput p6, v1, v2

    .line 958
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x6

    if-lt v0, v1, :cond_0

    .line 967
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_3

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    .line 969
    :goto_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_4

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    .line 971
    :goto_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_5

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x2

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    .line 973
    :goto_3
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x3

    aget v1, v1, v2

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_6

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    .line 975
    :goto_4
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x4

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x4

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    aput v3, v1, v2

    .line 976
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x5

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    aput v3, v1, v2

    .line 977
    return-void

    .line 959
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v1, v1, v0

    float-to-double v1, v1

    const-wide v3, 0x4202a05f20000000L    # 1.0E10

    cmpl-double v1, v1, v3

    if-lez v1, :cond_2

    .line 960
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const v2, 0x501502f9    # 1.0E10f

    aput v2, v1, v0

    .line 958
    :cond_1
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 961
    :cond_2
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v1, v1, v0

    float-to-double v1, v1

    const-wide v3, -0x3dfd5fa0e0000000L    # -1.0E10

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    .line 962
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const v2, -0x2feafd07    # -1.0E10f

    aput v2, v1, v0

    goto :goto_5

    .line 968
    :cond_3
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    goto/16 :goto_1

    .line 970
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x1

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    goto/16 :goto_2

    .line 972
    :cond_5
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x2

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    goto/16 :goto_3

    .line 974
    :cond_6
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v3, v5

    double-to-int v3, v3

    aput v3, v1, v2

    goto/16 :goto_4
.end method

.method setCharSpace(F)V
    .locals 0
    .param p1, "space"    # F

    .prologue
    .line 1163
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->charSpace:F

    .line 1164
    return-void
.end method

.method setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 1
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 1038
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->fillColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColor;->set(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1039
    return-void
.end method

.method setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V
    .locals 0
    .param p1, "colorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;

    .prologue
    .line 1030
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->fillColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 1031
    return-void
.end method

.method setFillOpacity(D)V
    .locals 0
    .param p1, "opac"    # D

    .prologue
    .line 1058
    iput-wide p1, p0, Lcom/cerience/reader/pdf/GfxState;->fillOpacity:D

    .line 1059
    return-void
.end method

.method setFillOverprint(Z)V
    .locals 0
    .param p1, "op"    # Z

    .prologue
    .line 1066
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GfxState;->fillOverprint:Z

    .line 1067
    return-void
.end method

.method setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V
    .locals 0
    .param p1, "pattern"    # Lcom/cerience/reader/pdf/GfxPattern;

    .prologue
    .line 1046
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->fillPattern:Lcom/cerience/reader/pdf/GfxPattern;

    .line 1047
    return-void
.end method

.method setFlatness(I)V
    .locals 0
    .param p1, "flatnessA"    # I

    .prologue
    .line 1102
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->flatness:I

    .line 1103
    return-void
.end method

.method setFont(Lcom/cerience/reader/pdf/GfxFont;F)V
    .locals 0
    .param p1, "fontA"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p2, "fontSizeA"    # F

    .prologue
    .line 1139
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->font:Lcom/cerience/reader/pdf/GfxFont;

    .line 1140
    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->fontSize:F

    .line 1141
    return-void
.end method

.method setHorizScaling(F)V
    .locals 1
    .param p1, "scale"    # F

    .prologue
    .line 1179
    const v0, 0x3c23d70a    # 0.01f

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/GfxState;->horizScaling:F

    .line 1180
    return-void
.end method

.method setLeading(F)V
    .locals 0
    .param p1, "leadingA"    # F

    .prologue
    .line 1187
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->leading:F

    .line 1188
    return-void
.end method

.method setLineCap(I)V
    .locals 0
    .param p1, "lineCapA"    # I

    .prologue
    .line 1116
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->lineCap:I

    .line 1117
    return-void
.end method

.method setLineDash([FF)V
    .locals 0
    .param p1, "dash"    # [F
    .param p2, "start"    # F

    .prologue
    .line 1094
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->lineDash:[F

    .line 1095
    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->lineDashStart:F

    .line 1096
    return-void
.end method

.method setLineJoin(I)V
    .locals 0
    .param p1, "lineJoinA"    # I

    .prologue
    .line 1109
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->lineJoin:I

    .line 1110
    return-void
.end method

.method setLineWidth(F)V
    .locals 0
    .param p1, "width"    # F

    .prologue
    .line 1086
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->lineWidth:F

    .line 1087
    return-void
.end method

.method setMiterLimit(F)V
    .locals 0
    .param p1, "miterLimitA"    # F

    .prologue
    .line 1124
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->miterLimit:F

    .line 1125
    return-void
.end method

.method setPath(Lcom/cerience/reader/pdf/GfxPath;)V
    .locals 0
    .param p1, "pathA"    # Lcom/cerience/reader/pdf/GfxPath;

    .prologue
    .line 703
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->path:Lcom/cerience/reader/pdf/GfxPath;

    .line 704
    return-void
.end method

.method setRender(I)V
    .locals 0
    .param p1, "renderA"    # I

    .prologue
    .line 1202
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->render:I

    .line 1203
    return-void
.end method

.method setRise(F)V
    .locals 0
    .param p1, "riseA"    # F

    .prologue
    .line 1195
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->rise:F

    .line 1196
    return-void
.end method

.method setStrokeAdjust(Z)V
    .locals 0
    .param p1, "sa"    # Z

    .prologue
    .line 1131
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeAdjust:Z

    .line 1132
    return-void
.end method

.method setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 1
    .param p1, "color"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 1042
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColor:Lcom/cerience/reader/pdf/GfxColor;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/GfxColor;->set(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1043
    return-void
.end method

.method setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V
    .locals 0
    .param p1, "colorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;

    .prologue
    .line 1034
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeColorSpace:Lcom/cerience/reader/pdf/GfxColorSpace;

    .line 1035
    return-void
.end method

.method setStrokeOpacity(D)V
    .locals 0
    .param p1, "opac"    # D

    .prologue
    .line 1062
    iput-wide p1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOpacity:D

    .line 1063
    return-void
.end method

.method setStrokeOverprint(Z)V
    .locals 0
    .param p1, "op"    # Z

    .prologue
    .line 1070
    iput-boolean p1, p0, Lcom/cerience/reader/pdf/GfxState;->strokeOverprint:Z

    .line 1071
    return-void
.end method

.method setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V
    .locals 0
    .param p1, "pattern"    # Lcom/cerience/reader/pdf/GfxPattern;

    .prologue
    .line 1050
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxState;->strokePattern:Lcom/cerience/reader/pdf/GfxPattern;

    .line 1051
    return-void
.end method

.method setTextMat(FFFFFF)V
    .locals 2
    .param p1, "a"    # F
    .param p2, "b"    # F
    .param p3, "c"    # F
    .param p4, "d"    # F
    .param p5, "e"    # F
    .param p6, "f"    # F

    .prologue
    .line 1150
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 1151
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x1

    aput p2, v0, v1

    .line 1152
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x2

    aput p3, v0, v1

    .line 1153
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x3

    aput p4, v0, v1

    .line 1154
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x4

    aput p5, v0, v1

    .line 1155
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x5

    aput p6, v0, v1

    .line 1156
    return-void
.end method

.method setTransfer([Lcom/cerience/reader/pdf/Function;)V
    .locals 3
    .param p1, "funcs"    # [Lcom/cerience/reader/pdf/Function;

    .prologue
    .line 1076
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 1079
    return-void

    .line 1077
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->transfer:[Lcom/cerience/reader/pdf/Function;

    aget-object v2, p1, v0

    aput-object v2, v1, v0

    .line 1076
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method setWordSpace(F)V
    .locals 0
    .param p1, "space"    # F

    .prologue
    .line 1171
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->wordSpace:F

    .line 1172
    return-void
.end method

.method shift(FF)V
    .locals 1
    .param p1, "dx"    # F
    .param p2, "dy"    # F

    .prologue
    .line 1352
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    add-float/2addr v0, p1

    iput v0, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 1353
    iget v0, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    add-float/2addr v0, p2

    iput v0, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    .line 1354
    return-void
.end method

.method shiftCTM(FF)V
    .locals 5
    .param p1, "tx"    # F
    .param p2, "ty"    # F

    .prologue
    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v3, 0x5

    const/4 v2, 0x4

    .line 1020
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v1, v0, v2

    add-float/2addr v1, p1

    aput v1, v0, v2

    .line 1021
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v1, v0, v3

    add-float/2addr v1, p2

    aput v1, v0, v3

    .line 1022
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v1, v1, v2

    mul-float/2addr v1, v4

    float-to-int v1, v1

    aput v1, v0, v2

    .line 1023
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    aget v1, v1, v3

    mul-float/2addr v1, v4

    float-to-int v1, v1

    aput v1, v0, v3

    .line 1024
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    add-float/2addr v1, p1

    iput v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    .line 1025
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    add-float/2addr v1, p2

    iput v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    .line 1026
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    add-float/2addr v1, p1

    iput v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    .line 1027
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->clipBBox:Lcom/cerience/reader/pdf/GfxBBox;

    iget v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    add-float/2addr v1, p2

    iput v1, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    .line 1028
    return-void
.end method

.method textMoveTo(FF)V
    .locals 2
    .param p1, "tx"    # F
    .param p2, "ty"    # F

    .prologue
    .line 1330
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    .line 1331
    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    .line 1332
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/GfxState;->textTransform(FF)Lcom/cerience/reader/pdf/FPoint;

    move-result-object v0

    .line 1333
    .local v0, "pt":Lcom/cerience/reader/pdf/FPoint;
    iget v1, v0, Lcom/cerience/reader/pdf/FPoint;->x:F

    iput v1, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 1334
    iget v1, v0, Lcom/cerience/reader/pdf/FPoint;->y:F

    iput v1, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    .line 1335
    return-void
.end method

.method textSetPos(FF)V
    .locals 0
    .param p1, "tx"    # F
    .param p2, "ty"    # F

    .prologue
    .line 1318
    iput p1, p0, Lcom/cerience/reader/pdf/GfxState;->lineX:F

    .line 1319
    iput p2, p0, Lcom/cerience/reader/pdf/GfxState;->lineY:F

    .line 1320
    return-void
.end method

.method textShift(FF)V
    .locals 3
    .param p1, "tx"    # F
    .param p2, "ty"    # F

    .prologue
    .line 1345
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/pdf/GfxState;->textTransformDelta(FF)Lcom/cerience/reader/pdf/FPoint;

    move-result-object v0

    .line 1346
    .local v0, "d":Lcom/cerience/reader/pdf/FPoint;
    iget v1, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    iget v2, v0, Lcom/cerience/reader/pdf/FPoint;->x:F

    add-float/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/GfxState;->curX:F

    .line 1347
    iget v1, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    iget v2, v0, Lcom/cerience/reader/pdf/FPoint;->y:F

    add-float/2addr v1, v2

    iput v1, p0, Lcom/cerience/reader/pdf/GfxState;->curY:F

    .line 1348
    return-void
.end method

.method textTransform(FF)Lcom/cerience/reader/pdf/FPoint;
    .locals 5
    .param p1, "x1"    # F
    .param p2, "y1"    # F

    .prologue
    .line 839
    new-instance v0, Lcom/cerience/reader/pdf/FPoint;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float/2addr v1, p1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x4

    aget v2, v2, v3

    add-float/2addr v1, v2

    .line 840
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v4, 0x5

    aget v3, v3, v4

    add-float/2addr v2, v3

    .line 839
    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/FPoint;-><init>(FF)V

    return-object v0
.end method

.method textTransformDelta(FF)Lcom/cerience/reader/pdf/FPoint;
    .locals 5
    .param p1, "x1"    # F
    .param p2, "y1"    # F

    .prologue
    .line 858
    new-instance v0, Lcom/cerience/reader/pdf/FPoint;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float/2addr v1, p1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 859
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    .line 858
    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/FPoint;-><init>(FF)V

    return-object v0
.end method

.method textTransformDelta(II)Lcom/cerience/reader/pdf/IPoint;
    .locals 5
    .param p1, "x1"    # I
    .param p2, "y1"    # I

    .prologue
    .line 848
    new-instance v0, Lcom/cerience/reader/pdf/IPoint;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v2, p1

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    int-to-float v3, p2

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 849
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    int-to-float v3, p1

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    int-to-float v4, p2

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 848
    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/IPoint;-><init>(II)V

    return-object v0
.end method

.method textTransformDeltaX(F)F
    .locals 2
    .param p1, "x1"    # F

    .prologue
    .line 866
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    mul-float/2addr v0, p1

    return v0
.end method

.method textTransformDeltaY(F)F
    .locals 2
    .param p1, "y1"    # F

    .prologue
    .line 873
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->textMat:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    mul-float/2addr v0, p1

    return v0
.end method

.method transform(FF)Lcom/cerience/reader/pdf/IPoint;
    .locals 5
    .param p1, "x1"    # F
    .param p2, "y1"    # F

    .prologue
    .line 807
    new-instance v0, Lcom/cerience/reader/pdf/IPoint;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float/2addr v1, p1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x4

    aget v2, v2, v3

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 808
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x5

    aget v3, v3, v4

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 807
    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/IPoint;-><init>(II)V

    return-object v0
.end method

.method transform(II)Lcom/cerience/reader/pdf/IPoint;
    .locals 5
    .param p1, "x1"    # I
    .param p2, "y1"    # I

    .prologue
    .line 802
    new-instance v0, Lcom/cerience/reader/pdf/IPoint;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-int/2addr v1, p1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x2

    aget v2, v2, v3

    mul-int/2addr v2, p2

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x32

    div-int/lit8 v1, v1, 0x64

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x4

    aget v2, v2, v3

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x64

    .line 803
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-int/2addr v2, p1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v4, 0x3

    aget v3, v3, v4

    mul-int/2addr v3, p2

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x32

    div-int/lit8 v2, v2, 0x64

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v4, 0x5

    aget v3, v3, v4

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x64

    .line 802
    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/IPoint;-><init>(II)V

    return-object v0
.end method

.method transformDelta(FF)Lcom/cerience/reader/pdf/IPoint;
    .locals 5
    .param p1, "x1"    # F
    .param p2, "y1"    # F

    .prologue
    .line 830
    new-instance v0, Lcom/cerience/reader/pdf/IPoint;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    mul-float/2addr v1, p1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x2

    aget v2, v2, v3

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 831
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v3, 0x1

    aget v2, v2, v3

    mul-float/2addr v2, p1

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v4, 0x3

    aget v3, v3, v4

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 830
    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/IPoint;-><init>(II)V

    return-object v0
.end method

.method transformWidth(F)F
    .locals 8
    .param p1, "w"    # F

    .prologue
    const/high16 v5, 0x42c80000    # 100.0f

    .line 896
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    add-int/2addr v2, v3

    int-to-float v2, v2

    div-float v0, v2, v5

    .line 897
    .local v0, "x":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v4, 0x3

    aget v3, v3, v4

    add-int/2addr v2, v3

    int-to-float v2, v2

    div-float v1, v2, v5

    .line 898
    .local v1, "y":F
    float-to-double v2, p1

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-float v6, v0, v0

    mul-float v7, v1, v1

    add-float/2addr v6, v7

    float-to-double v6, v6

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4049000000000000L    # 50.0

    add-double/2addr v2, v4

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    double-to-float v2, v2

    return v2
.end method

.method transformWidth(I)I
    .locals 14
    .param p1, "w"    # I

    .prologue
    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    .line 883
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v5, 0x0

    aget v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    add-int/2addr v4, v5

    int-to-double v4, v4

    div-double v0, v4, v12

    .line 884
    .local v0, "x":D
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxState;->ctm:[I

    const/4 v6, 0x3

    aget v5, v5, v6

    add-int/2addr v4, v5

    int-to-double v4, v4

    div-double v2, v4, v12

    .line 885
    .local v2, "y":D
    int-to-double v4, p1

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double v8, v0, v0

    mul-double v10, v2, v2

    add-double/2addr v8, v10

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x4049000000000000L    # 50.0

    add-double/2addr v4, v6

    div-double/2addr v4, v12

    double-to-int v4, v4

    return v4
.end method

.method transformXLocRot0(F)I
    .locals 3
    .param p1, "x1"    # F

    .prologue
    .line 815
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    mul-float/2addr v0, p1

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x4

    aget v1, v1, v2

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method transformYLocRot0(F)I
    .locals 3
    .param p1, "y1"    # F

    .prologue
    .line 822
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v1, 0x3

    aget v0, v0, v1

    mul-float/2addr v0, p1

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxState;->float_ctm:[F

    const/4 v2, 0x5

    aget v1, v1, v2

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method
