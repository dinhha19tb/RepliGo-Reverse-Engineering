.class public Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;
.super Lcom/cerience/reader/render/PathObj;
.source "PdfAnnot.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfAnnot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "DebugPathObj"
.end annotation


# static fields
.field protected static final TYPE_CLIP_BOX:I = 0x1

.field protected static final TYPE_OBJECT_RECT:I = 0x2

.field private static displayPath:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 1218
    const/4 v0, 0x0

    sput-boolean v0, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->displayPath:Z

    return-void
.end method

.method constructor <init>(ILcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;II)V
    .locals 10
    .param p1, "typeA"    # I
    .param p2, "bboxA"    # Lcom/cerience/reader/render/XYRect;
    .param p3, "colorA"    # I
    .param p4, "lineWidthA"    # F
    .param p5, "pathA"    # Landroid/graphics/Path;
    .param p6, "pathFlagsA"    # I
    .param p7, "numSegmentsA"    # I

    .prologue
    .line 1222
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p2

    move v2, p3

    move v3, p4

    move-object v4, p5

    move/from16 v5, p6

    move/from16 v6, p7

    invoke-direct/range {v0 .. v9}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 1224
    return-void
.end method

.method static addClipBox(Ljava/util/Vector;Lcom/cerience/reader/render/XYRect;)V
    .locals 8
    .param p1, "bbox"    # Lcom/cerience/reader/render/XYRect;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;",
            "Lcom/cerience/reader/render/XYRect;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1227
    .local p0, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    sget-boolean v1, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->displayPath:Z

    if-eqz v1, :cond_0

    .line 1228
    invoke-static {p1}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->createPath(Lcom/cerience/reader/render/XYRect;)Landroid/graphics/Path;

    move-result-object v5

    .line 1229
    .local v5, "path":Landroid/graphics/Path;
    new-instance v0, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;

    const/4 v1, 0x1

    const v3, -0x777778

    const v4, 0x40055555

    const/4 v6, 0x2

    const/4 v7, 0x3

    move-object v2, p1

    invoke-direct/range {v0 .. v7}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;-><init>(ILcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;II)V

    .line 1230
    .local v0, "pathObj":Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;
    const-wide/high16 v1, 0x3fd0000000000000L    # 0.25

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->setFillOpacity(D)V

    .line 1231
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;->setBlendMode(I)V

    .line 1232
    invoke-virtual {p0, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    .line 1234
    .end local v0    # "pathObj":Lcom/cerience/reader/cpdf/PdfAnnot$DebugPathObj;
    .end local v5    # "path":Landroid/graphics/Path;
    :cond_0
    return-void
.end method

.method static addObjectRect(Ljava/util/Vector;Lcom/cerience/reader/cpdf/PdfAnnot;)V
    .locals 0
    .param p1, "annotObj"    # Lcom/cerience/reader/cpdf/PdfAnnot;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;",
            "Lcom/cerience/reader/cpdf/PdfAnnot;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1253
    .local p0, "renderObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    return-void
.end method

.method private static createPath(Lcom/cerience/reader/render/XYRect;)Landroid/graphics/Path;
    .locals 4
    .param p0, "bbox"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1273
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 1274
    .local v0, "path":Landroid/graphics/Path;
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v1

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1275
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1276
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1277
    iget v1, p0, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v1, v1

    iget v2, p0, Lcom/cerience/reader/render/XYRect;->y:I

    iget v3, p0, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1278
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 1279
    return-object v0
.end method


# virtual methods
.method updateWidth(Lcom/cerience/reader/cpdf/PdfAnnot;Lcom/cerience/reader/render/XYRect;)V
    .locals 0
    .param p1, "annotObj"    # Lcom/cerience/reader/cpdf/PdfAnnot;
    .param p2, "bbox"    # Lcom/cerience/reader/render/XYRect;

    .prologue
    .line 1270
    return-void
.end method
