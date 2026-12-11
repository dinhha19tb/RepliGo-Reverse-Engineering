.class public Lcom/cerience/reader/pdf/Gfx;
.super Ljava/lang/Object;
.source "Gfx.java"


# static fields
.field public static final SCALE:I = 0x64

.field private static final TEXTBUFFERSIZE:I = 0x3e8

.field private static final axialColorDelta:I

.field private static final axialMaxSplits:I = 0x100

.field private static final clipEO:I = 0x2

.field private static final clipNone:I = 0x0

.field private static final clipNormal:I = 0x1

.field private static final functionColorDelta:I

.field private static final functionMaxDepth:I = 0x5

.field private static final gouraudColorDelta:I

.field private static final gouraudMaxDepth:I = 0x5

.field private static final maxArgs:I = 0x21

.field private static final patchColorDelta:I

.field private static final patchMaxDepth:I = 0x5

.field private static final radialColorDelta:I

.field private static final radialMaxSplits:I = 0x40

.field private static final resProgAmount:I = 0xf


# instance fields
.field private baseMatrix:[F

.field private clip:I

.field private fontChanged:Z

.field private formDepth:I

.field private gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

.field private glyphBuffer:[C

.field private ignoreUndef:I

.field private out:Lcom/cerience/reader/pdf/OutputDev;

.field private parser:Lcom/cerience/reader/pdf/Parser;

.field private res:Lcom/cerience/reader/pdf/GfxResources;

.field private state:Lcom/cerience/reader/pdf/GfxState;

.field private subPage:Z

.field private textBuffer:[C

.field private xPtsBuffer:[F

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const-wide/high16 v1, 0x3f90000000000000L    # 0.015625

    .line 51
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v0

    sput v0, Lcom/cerience/reader/pdf/Gfx;->functionColorDelta:I

    .line 59
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v0

    sput v0, Lcom/cerience/reader/pdf/Gfx;->axialColorDelta:I

    .line 67
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v0

    sput v0, Lcom/cerience/reader/pdf/Gfx;->radialColorDelta:I

    .line 76
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v0

    sput v0, Lcom/cerience/reader/pdf/Gfx;->gouraudColorDelta:I

    .line 85
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v0

    sput v0, Lcom/cerience/reader/pdf/Gfx;->patchColorDelta:I

    .line 118
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/OutputDev;ILcom/cerience/reader/pdf/PDFDict;IILcom/cerience/reader/pdf/PDFRectangle;Lcom/cerience/reader/pdf/PDFRectangle;I)V
    .locals 11
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "outA"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p3, "pageNum"    # I
    .param p4, "resDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p5, "hDPI"    # I
    .param p6, "vDPI"    # I
    .param p7, "box"    # Lcom/cerience/reader/pdf/PDFRectangle;
    .param p8, "cropBox"    # Lcom/cerience/reader/pdf/PDFRectangle;
    .param p9, "rotate"    # I

    .prologue
    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const/4 v1, 0x6

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    .line 132
    const/16 v1, 0x3e8

    new-array v1, v1, [C

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->textBuffer:[C

    .line 133
    const/16 v1, 0x3e8

    new-array v1, v1, [C

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->glyphBuffer:[C

    .line 134
    const/16 v1, 0x3e8

    new-array v1, v1, [F

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->xPtsBuffer:[F

    .line 136
    new-instance v1, Lcom/cerience/reader/pdf/GfxFontChar;

    invoke-direct {v1}, Lcom/cerience/reader/pdf/GfxFontChar;-><init>()V

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    .line 148
    iput-object p1, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 149
    iput-object p2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    .line 150
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/pdf/Gfx;->subPage:Z

    .line 154
    new-instance v1, Lcom/cerience/reader/pdf/GfxResources;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    const/4 v6, 0x0

    const/16 v7, 0xf

    move-object v3, p4

    invoke-direct/range {v1 .. v7}, Lcom/cerience/reader/pdf/GfxResources;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/GfxResources;Lcom/cerience/reader/pdf/OutputDev;II)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    .line 158
    new-instance v1, Lcom/cerience/reader/pdf/GfxState;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v6

    move/from16 v2, p5

    move/from16 v3, p6

    move-object/from16 v4, p7

    move/from16 v5, p9

    invoke-direct/range {v1 .. v6}, Lcom/cerience/reader/pdf/GfxState;-><init>(IILcom/cerience/reader/pdf/PDFRectangle;IZ)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    .line 159
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 160
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    .line 161
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    .line 162
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, p3, v2}, Lcom/cerience/reader/pdf/OutputDev;->startPage(ILcom/cerience/reader/pdf/GfxState;)V

    .line 163
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->setDefaultCTM([F)V

    .line 164
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getCTM()[I

    move-result-object v10

    .line 165
    .local v10, "tempCTM":[I
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    aget v3, v10, v3

    int-to-float v3, v3

    const/4 v4, 0x1

    aget v4, v10, v4

    int-to-float v4, v4

    const/4 v5, 0x2

    aget v5, v10, v5

    int-to-float v5, v5

    const/4 v6, 0x3

    aget v6, v10, v6

    int-to-float v6, v6

    const/4 v7, 0x4

    aget v7, v10, v7

    int-to-float v7, v7

    const/4 v8, 0x5

    aget v8, v10, v8

    int-to-float v8, v8

    invoke-virtual/range {v1 .. v8}, Lcom/cerience/reader/pdf/OutputDev;->updateCTM(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V

    .line 166
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->updateAll(Lcom/cerience/reader/pdf/GfxState;)V

    .line 167
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_0
    const/4 v1, 0x6

    if-lt v9, v1, :cond_1

    .line 170
    const/4 v1, 0x0

    iput v1, p0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    .line 173
    if-eqz p8, :cond_0

    .line 174
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p8

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    move-object/from16 v0, p8

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    div-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 175
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p8

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    move-object/from16 v0, p8

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    div-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 176
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p8

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    move-object/from16 v0, p8

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    div-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 177
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p8

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    move-object/from16 v0, p8

    iget v3, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    div-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 178
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 179
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 180
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    .line 181
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 183
    :cond_0
    return-void

    .line 168
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v2

    aget v2, v2, v9

    aput v2, v1, v9

    .line 167
    add-int/lit8 v9, v9, 0x1

    goto :goto_0
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/OutputDev;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRectangle;Lcom/cerience/reader/pdf/PDFRectangle;)V
    .locals 10
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "outA"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p3, "resDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p4, "box"    # Lcom/cerience/reader/pdf/PDFRectangle;
    .param p5, "cropBox"    # Lcom/cerience/reader/pdf/PDFRectangle;

    .prologue
    const/4 v3, 0x0

    const/16 v9, 0x48

    const/4 v8, 0x6

    const/16 v1, 0x3e8

    const/4 v5, 0x0

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    new-array v0, v8, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    .line 132
    new-array v0, v1, [C

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->textBuffer:[C

    .line 133
    new-array v0, v1, [C

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->glyphBuffer:[C

    .line 134
    new-array v0, v1, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->xPtsBuffer:[F

    .line 136
    new-instance v0, Lcom/cerience/reader/pdf/GfxFontChar;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxFontChar;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    .line 192
    iput-object p1, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 193
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx;->subPage:Z

    .line 196
    new-instance v0, Lcom/cerience/reader/pdf/GfxResources;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object v2, p3

    move-object v4, v3

    move v6, v5

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxResources;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/GfxResources;Lcom/cerience/reader/pdf/OutputDev;II)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    .line 199
    iput-object p2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    .line 201
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/OutputDev;->cancelled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 224
    :cond_0
    :goto_0
    return-void

    .line 204
    :cond_1
    new-instance v1, Lcom/cerience/reader/pdf/GfxState;

    move v2, v9

    move v3, v9

    move-object v4, p4

    move v6, v5

    invoke-direct/range {v1 .. v6}, Lcom/cerience/reader/pdf/GfxState;-><init>(IILcom/cerience/reader/pdf/PDFRectangle;IZ)V

    iput-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    .line 205
    iput-boolean v5, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 206
    iput v5, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    .line 207
    iput v5, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    .line 208
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    if-lt v7, v8, :cond_2

    .line 211
    iput v5, p0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    .line 214
    if-eqz p5, :cond_0

    .line 215
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v1, p5, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    iget v2, p5, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 216
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v1, p5, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    iget v2, p5, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 217
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v1, p5, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    iget v2, p5, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 218
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v1, p5, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    div-int/lit8 v1, v1, 0x64

    int-to-float v1, v1

    iget v2, p5, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    div-int/lit8 v2, v2, 0x64

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 219
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 220
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 221
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    .line 222
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    goto :goto_0

    .line 209
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v1

    aget v1, v1, v7

    aput v1, v0, v7

    .line 208
    add-int/lit8 v7, v7, 0x1

    goto :goto_1
.end method

.method private buildImageStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 14

    .prologue
    .line 4505
    new-instance v6, Lcom/cerience/reader/pdf/PDFDict;

    iget-object v12, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v6, v12}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 4506
    .local v6, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v10, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v10}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 4507
    .local v10, "obj":Lcom/cerience/reader/pdf/PDFObject;
    iget-object v12, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v12, v10}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 4508
    :goto_0
    iget v12, v10, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v13, 0x5

    if-ne v12, v13, :cond_0

    iget-object v12, v10, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    const-string v13, "ID"

    if-eq v12, v13, :cond_1

    :cond_0
    iget v12, v10, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v13, 0xc

    if-ne v12, v13, :cond_2

    .line 4521
    :cond_1
    iget v12, v10, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v13, 0xc

    if-ne v12, v13, :cond_4

    .line 4522
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v12

    const-string v13, "End of file in inline image"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4523
    const/4 v11, 0x0

    .line 4571
    :goto_1
    return-object v11

    .line 4509
    :cond_2
    iget v12, v10, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v13, 0x4

    if-eq v12, v13, :cond_3

    .line 4510
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v12

    const-string v13, "Inline image dictionary key must be a name object"

    invoke-static {v12, v13}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4519
    :goto_2
    iget-object v12, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v12, v10}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    goto :goto_0

    .line 4512
    :cond_3
    iget-object v7, v10, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    .line 4513
    .local v7, "key":Ljava/lang/String;
    iget-object v12, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v12, v10}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 4514
    iget v12, v10, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v13, 0xc

    if-eq v12, v13, :cond_1

    iget v12, v10, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v13, 0xd

    if-eq v12, v13, :cond_1

    .line 4517
    invoke-virtual {v6, v7, v10}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    goto :goto_2

    .line 4529
    .end local v7    # "key":Ljava/lang/String;
    :cond_4
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v12, 0x400

    invoke-direct {v0, v12}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 4531
    .local v0, "bos":Ljava/io/ByteArrayOutputStream;
    iget-object v12, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v12}, Lcom/cerience/reader/pdf/Parser;->getLexer()Lcom/cerience/reader/pdf/Lexer;

    move-result-object v9

    .line 4532
    .local v9, "lex":Lcom/cerience/reader/pdf/Lexer;
    const/4 v2, 0x0

    .line 4533
    .local v2, "c0":I
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/Lexer;->getRawChar()I

    move-result v3

    .line 4534
    .local v3, "c1":I
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/Lexer;->getRawChar()I

    move-result v4

    .line 4535
    .local v4, "c2":I
    const/4 v8, 0x0

    .line 4536
    .local v8, "length":I
    :goto_3
    const/4 v12, -0x1

    if-ne v4, v12, :cond_6

    .line 4568
    :cond_5
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 4569
    .local v1, "buf":[B
    new-instance v11, Lcom/cerience/reader/pdf/MemStream;

    const/4 v12, 0x0

    add-int/lit8 v13, v8, -0x1

    invoke-direct {v11, v1, v12, v13, v6}, Lcom/cerience/reader/pdf/MemStream;-><init>([BIILcom/cerience/reader/pdf/PDFDict;)V

    .line 4570
    .local v11, "str":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual {v11, v6}, Lcom/cerience/reader/pdf/PDFStream;->addFilters(Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v11

    .line 4571
    goto :goto_1

    .line 4537
    .end local v1    # "buf":[B
    .end local v11    # "str":Lcom/cerience/reader/pdf/PDFStream;
    :cond_6
    const/16 v12, 0x45

    if-ne v3, v12, :cond_8

    const/16 v12, 0x49

    if-ne v4, v12, :cond_8

    .line 4538
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/Lexer;->lookRawChar()I

    move-result v5

    .line 4539
    .local v5, "c3":I
    invoke-static {v5}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v12

    if-eqz v12, :cond_8

    .line 4540
    invoke-static {v2}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v12

    if-nez v12, :cond_5

    .line 4549
    move v3, v4

    .line 4550
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/Lexer;->getRawChar()I

    move-result v4

    .line 4551
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/Lexer;->lookRawChar()I

    move-result v5

    .line 4552
    invoke-static {v5}, Lcom/cerience/reader/pdf/Lexer;->isSpace(I)Z

    move-result v12

    if-eqz v12, :cond_7

    if-nez v5, :cond_5

    :cond_7
    const/16 v12, 0x51

    if-eq v5, v12, :cond_5

    .line 4556
    const/16 v12, 0x45

    invoke-virtual {v0, v12}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4557
    add-int/lit8 v8, v8, 0x1

    .line 4562
    .end local v5    # "c3":I
    :cond_8
    int-to-byte v12, v3

    invoke-virtual {v0, v12}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 4563
    add-int/lit8 v8, v8, 0x1

    .line 4564
    move v2, v3

    .line 4565
    move v3, v4

    .line 4566
    invoke-virtual {v9}, Lcom/cerience/reader/pdf/Lexer;->getRawChar()I

    move-result v4

    goto :goto_3
.end method

.method private doAxialShFill(Lcom/cerience/reader/pdf/GfxAxialShading;)V
    .locals 45
    .param p1, "shading"    # Lcom/cerience/reader/pdf/GfxAxialShading;

    .prologue
    .line 2549
    const/16 v41, 0x4

    move/from16 v0, v41

    new-array v0, v0, [F

    move-object/from16 v16, v0

    .line 2553
    .local v16, "s":[F
    const/16 v41, 0x101

    move/from16 v0, v41

    new-array v0, v0, [F

    move-object/from16 v24, v0

    .line 2554
    .local v24, "ta":[F
    const/16 v41, 0x101

    move/from16 v0, v41

    new-array v15, v0, [I

    .line 2559
    .local v15, "next":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v41, v0

    invoke-virtual/range {v41 .. v41}, Lcom/cerience/reader/pdf/OutputDev;->useShadedFills()Z

    move-result v41

    if-eqz v41, :cond_1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v41, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v42, v0

    move-object/from16 v0, v41

    move-object/from16 v1, v42

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->axialShadedFill(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxAxialShading;)Z

    move-result v41

    if-eqz v41, :cond_1

    .line 2765
    :cond_0
    return-void

    .line 2564
    :cond_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    invoke-virtual/range {v41 .. v41}, Lcom/cerience/reader/pdf/GfxState;->getUserClipBBox()Lcom/cerience/reader/pdf/GfxBBox;

    move-result-object v3

    .line 2568
    .local v3, "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getCoordX0()F

    move-result v37

    .line 2569
    .local v37, "x0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getCoordY0()F

    move-result v39

    .line 2570
    .local v39, "y0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getCoordX1()F

    move-result v38

    .line 2571
    .local v38, "x1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getCoordY1()F

    move-result v40

    .line 2572
    .local v40, "y1":F
    sub-float v6, v38, v37

    .line 2573
    .local v6, "dx":F
    sub-float v8, v40, v39

    .line 2574
    .local v8, "dy":F
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v41

    move/from16 v0, v41

    float-to-double v0, v0

    move-wide/from16 v41, v0

    const-wide v43, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v41, v41, v43

    if-gez v41, :cond_6

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v41

    move/from16 v0, v41

    float-to-double v0, v0

    move-wide/from16 v41, v0

    const-wide v43, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v41, v41, v43

    if-gez v41, :cond_6

    const/4 v7, 0x1

    .line 2575
    .local v7, "dxdyZero":Z
    :goto_0
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v41

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v42

    cmpg-float v41, v41, v42

    if-gez v41, :cond_7

    const/4 v9, 0x1

    .line 2576
    .local v9, "horiz":Z
    :goto_1
    if-eqz v7, :cond_8

    .line 2577
    const/16 v22, 0x0

    .local v22, "tMax":F
    move/from16 v23, v22

    .line 2608
    .local v23, "tMin":F
    :cond_2
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getDomain0()F

    move-result v20

    .line 2609
    .local v20, "t0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getDomain1()F

    move-result v21

    .line 2639
    .local v21, "t1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v41

    invoke-virtual/range {v41 .. v41}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v14

    .line 2640
    .local v14, "nComps":I
    const/16 v41, 0x0

    aput v23, v24, v41

    .line 2641
    const/16 v41, 0x0

    const/16 v42, 0x100

    aput v42, v15, v41

    .line 2642
    const/16 v41, 0x100

    aput v22, v24, v41

    .line 2645
    const/16 v41, 0x0

    cmpg-float v41, v23, v41

    if-gez v41, :cond_10

    .line 2646
    move/from16 v26, v20

    .line 2652
    .local v26, "tt":F
    :goto_3
    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v41

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxAxialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v4

    .line 2657
    .local v4, "color0":Lcom/cerience/reader/pdf/GfxColor;
    mul-float v41, v23, v6

    add-float v27, v37, v41

    .line 2658
    .local v27, "tx":F
    mul-float v41, v23, v8

    add-float v28, v39, v41

    .line 2659
    .local v28, "ty":F
    if-eqz v7, :cond_12

    .line 2660
    const/16 v17, 0x0

    .local v17, "sMax":F
    move/from16 v18, v17

    .line 2673
    .local v18, "sMin":F
    :cond_3
    :goto_4
    mul-float v41, v18, v8

    sub-float v29, v27, v41

    .line 2674
    .local v29, "ux0":F
    mul-float v41, v18, v6

    add-float v31, v28, v41

    .line 2675
    .local v31, "uy0":F
    mul-float v41, v17, v8

    sub-float v33, v27, v41

    .line 2676
    .local v33, "vx0":F
    mul-float v41, v17, v6

    add-float v35, v28, v41

    .line 2678
    .local v35, "vy0":F
    const/4 v5, 0x0

    .line 2679
    .local v5, "color1":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v10, 0x0

    .line 2680
    .local v10, "i":I
    :goto_5
    const/16 v41, 0x100

    move/from16 v0, v41

    if-ge v10, v0, :cond_0

    .line 2684
    aget v11, v15, v10

    .line 2685
    .local v11, "j":I
    :goto_6
    add-int/lit8 v41, v10, 0x1

    move/from16 v0, v41

    if-gt v11, v0, :cond_14

    .line 2714
    :cond_4
    const/4 v12, 0x0

    .local v12, "k":I
    :goto_7
    if-lt v12, v14, :cond_1a

    .line 2721
    aget v41, v24, v11

    mul-float v41, v41, v6

    add-float v27, v37, v41

    .line 2722
    aget v41, v24, v11

    mul-float v41, v41, v8

    add-float v28, v39, v41

    .line 2723
    if-eqz v7, :cond_1b

    .line 2724
    const/16 v17, 0x0

    move/from16 v18, v17

    .line 2739
    :cond_5
    :goto_8
    mul-float v41, v18, v8

    sub-float v30, v27, v41

    .line 2740
    .local v30, "ux1":F
    mul-float v41, v18, v6

    add-float v32, v28, v41

    .line 2741
    .local v32, "uy1":F
    mul-float v41, v17, v8

    sub-float v34, v27, v41

    .line 2742
    .local v34, "vx1":F
    mul-float v41, v17, v6

    add-float v36, v28, v41

    .line 2745
    .local v36, "vy1":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    move-object/from16 v0, v41

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 2746
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v41, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v42, v0

    invoke-virtual/range {v41 .. v42}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2749
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    move-object/from16 v0, v41

    move/from16 v1, v29

    move/from16 v2, v31

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 2750
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    move-object/from16 v0, v41

    move/from16 v1, v33

    move/from16 v2, v35

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2751
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    move-object/from16 v0, v41

    move/from16 v1, v34

    move/from16 v2, v36

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2752
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    move-object/from16 v0, v41

    move/from16 v1, v30

    move/from16 v2, v32

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2753
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    invoke-virtual/range {v41 .. v41}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 2754
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v41, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v42, v0

    const/16 v43, 0x0

    invoke-virtual/range {v41 .. v43}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 2755
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    invoke-virtual/range {v41 .. v41}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 2758
    move/from16 v29, v30

    .line 2759
    move/from16 v31, v32

    .line 2760
    move/from16 v33, v34

    .line 2761
    move/from16 v35, v36

    .line 2762
    move-object v4, v5

    .line 2763
    aget v10, v15, v10

    goto/16 :goto_5

    .line 2574
    .end local v4    # "color0":Lcom/cerience/reader/pdf/GfxColor;
    .end local v5    # "color1":Lcom/cerience/reader/pdf/GfxColor;
    .end local v7    # "dxdyZero":Z
    .end local v9    # "horiz":Z
    .end local v10    # "i":I
    .end local v11    # "j":I
    .end local v12    # "k":I
    .end local v14    # "nComps":I
    .end local v17    # "sMax":F
    .end local v18    # "sMin":F
    .end local v20    # "t0":F
    .end local v21    # "t1":F
    .end local v22    # "tMax":F
    .end local v23    # "tMin":F
    .end local v26    # "tt":F
    .end local v27    # "tx":F
    .end local v28    # "ty":F
    .end local v29    # "ux0":F
    .end local v30    # "ux1":F
    .end local v31    # "uy0":F
    .end local v32    # "uy1":F
    .end local v33    # "vx0":F
    .end local v34    # "vx1":F
    .end local v35    # "vy0":F
    .end local v36    # "vy1":F
    :cond_6
    const/4 v7, 0x0

    goto/16 :goto_0

    .line 2575
    .restart local v7    # "dxdyZero":Z
    :cond_7
    const/4 v9, 0x0

    goto/16 :goto_1

    .line 2579
    .restart local v9    # "horiz":Z
    :cond_8
    const/high16 v41, 0x3f800000    # 1.0f

    mul-float v42, v6, v6

    mul-float v43, v8, v8

    add-float v42, v42, v43

    div-float v13, v41, v42

    .line 2580
    .local v13, "mul":F
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v41, v0

    sub-float v41, v41, v37

    mul-float v41, v41, v6

    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v42, v0

    sub-float v42, v42, v39

    mul-float v42, v42, v8

    add-float v41, v41, v42

    mul-float v22, v41, v13

    .restart local v22    # "tMax":F
    move/from16 v23, v22

    .line 2581
    .restart local v23    # "tMin":F
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v41, v0

    sub-float v41, v41, v37

    mul-float v41, v41, v6

    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v42, v0

    sub-float v42, v42, v39

    mul-float v42, v42, v8

    add-float v41, v41, v42

    mul-float v19, v41, v13

    .line 2582
    .local v19, "t":F
    cmpg-float v41, v19, v23

    if-gez v41, :cond_d

    .line 2583
    move/from16 v23, v19

    .line 2587
    :cond_9
    :goto_9
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v41, v0

    sub-float v41, v41, v37

    mul-float v41, v41, v6

    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v42, v0

    sub-float v42, v42, v39

    mul-float v42, v42, v8

    add-float v41, v41, v42

    mul-float v19, v41, v13

    .line 2588
    cmpg-float v41, v19, v23

    if-gez v41, :cond_e

    .line 2589
    move/from16 v23, v19

    .line 2593
    :cond_a
    :goto_a
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v41, v0

    sub-float v41, v41, v37

    mul-float v41, v41, v6

    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v42, v0

    sub-float v42, v42, v39

    mul-float v42, v42, v8

    add-float v41, v41, v42

    mul-float v19, v41, v13

    .line 2594
    cmpg-float v41, v19, v23

    if-gez v41, :cond_f

    .line 2595
    move/from16 v23, v19

    .line 2599
    :cond_b
    :goto_b
    const/16 v41, 0x0

    cmpg-float v41, v23, v41

    if-gez v41, :cond_c

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getExtend0()Z

    move-result v41

    if-nez v41, :cond_c

    .line 2600
    const/16 v23, 0x0

    .line 2602
    :cond_c
    const/high16 v41, 0x3f800000    # 1.0f

    cmpl-float v41, v22, v41

    if-lez v41, :cond_2

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxAxialShading;->getExtend1()Z

    move-result v41

    if-nez v41, :cond_2

    .line 2603
    const/high16 v22, 0x3f800000    # 1.0f

    goto/16 :goto_2

    .line 2584
    :cond_d
    cmpl-float v41, v19, v22

    if-lez v41, :cond_9

    .line 2585
    move/from16 v22, v19

    goto :goto_9

    .line 2590
    :cond_e
    cmpl-float v41, v19, v22

    if-lez v41, :cond_a

    .line 2591
    move/from16 v22, v19

    goto :goto_a

    .line 2596
    :cond_f
    cmpl-float v41, v19, v22

    if-lez v41, :cond_b

    .line 2597
    move/from16 v22, v19

    goto :goto_b

    .line 2647
    .end local v13    # "mul":F
    .end local v19    # "t":F
    .restart local v14    # "nComps":I
    .restart local v20    # "t0":F
    .restart local v21    # "t1":F
    :cond_10
    const/high16 v41, 0x3f800000    # 1.0f

    cmpl-float v41, v23, v41

    if-lez v41, :cond_11

    .line 2648
    move/from16 v26, v21

    .line 2649
    .restart local v26    # "tt":F
    goto/16 :goto_3

    .line 2650
    .end local v26    # "tt":F
    :cond_11
    sub-float v41, v21, v20

    mul-float v41, v41, v23

    add-float v26, v20, v41

    .restart local v26    # "tt":F
    goto/16 :goto_3

    .line 2662
    .restart local v4    # "color0":Lcom/cerience/reader/pdf/GfxColor;
    .restart local v27    # "tx":F
    .restart local v28    # "ty":F
    :cond_12
    if-eqz v9, :cond_13

    .line 2663
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v41, v0

    sub-float v41, v41, v28

    div-float v18, v41, v6

    .line 2664
    .restart local v18    # "sMin":F
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v41, v0

    sub-float v41, v41, v28

    div-float v17, v41, v6

    .line 2669
    .restart local v17    # "sMax":F
    :goto_c
    cmpl-float v41, v18, v17

    if-lez v41, :cond_3

    .line 2670
    move/from16 v25, v18

    .local v25, "tmp":F
    move/from16 v18, v17

    move/from16 v17, v25

    goto/16 :goto_4

    .line 2666
    .end local v17    # "sMax":F
    .end local v18    # "sMin":F
    .end local v25    # "tmp":F
    :cond_13
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v41, v0

    sub-float v41, v41, v27

    neg-float v0, v8

    move/from16 v42, v0

    div-float v18, v41, v42

    .line 2667
    .restart local v18    # "sMin":F
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v41, v0

    sub-float v41, v41, v27

    neg-float v0, v8

    move/from16 v42, v0

    div-float v17, v41, v42

    .restart local v17    # "sMax":F
    goto :goto_c

    .line 2686
    .restart local v5    # "color1":Lcom/cerience/reader/pdf/GfxColor;
    .restart local v10    # "i":I
    .restart local v11    # "j":I
    .restart local v29    # "ux0":F
    .restart local v31    # "uy0":F
    .restart local v33    # "vx0":F
    .restart local v35    # "vy0":F
    :cond_14
    aget v41, v24, v11

    const/16 v42, 0x0

    cmpg-float v41, v41, v42

    if-gez v41, :cond_17

    .line 2687
    move/from16 v26, v20

    .line 2695
    :goto_d
    sub-int v41, v11, v10

    const/16 v42, 0x40

    move/from16 v0, v41

    move/from16 v1, v42

    if-gt v0, v1, :cond_16

    .line 2696
    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v41

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxAxialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v5

    .line 2697
    const/4 v12, 0x0

    .restart local v12    # "k":I
    :goto_e
    if-lt v12, v14, :cond_19

    .line 2702
    :cond_15
    if-eq v12, v14, :cond_4

    .line 2706
    .end local v12    # "k":I
    :cond_16
    add-int v41, v10, v11

    div-int/lit8 v12, v41, 0x2

    .line 2707
    .restart local v12    # "k":I
    const/high16 v41, 0x3f000000    # 0.5f

    aget v42, v24, v10

    aget v43, v24, v11

    add-float v42, v42, v43

    mul-float v41, v41, v42

    aput v41, v24, v12

    .line 2708
    aput v12, v15, v10

    .line 2709
    aput v11, v15, v12

    .line 2710
    move v11, v12

    goto/16 :goto_6

    .line 2688
    .end local v12    # "k":I
    :cond_17
    aget v41, v24, v11

    const/high16 v42, 0x3f800000    # 1.0f

    cmpl-float v41, v41, v42

    if-lez v41, :cond_18

    .line 2689
    move/from16 v26, v21

    .line 2690
    goto :goto_d

    .line 2691
    :cond_18
    sub-float v41, v21, v20

    aget v42, v24, v11

    mul-float v41, v41, v42

    add-float v26, v20, v41

    goto :goto_d

    .line 2698
    .restart local v12    # "k":I
    :cond_19
    iget-object v0, v5, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v41, v0

    aget v41, v41, v12

    iget-object v0, v4, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v42, v0

    aget v42, v42, v12

    sub-int v41, v41, v42

    invoke-static/range {v41 .. v41}, Ljava/lang/Math;->abs(I)I

    move-result v41

    sget v42, Lcom/cerience/reader/pdf/Gfx;->axialColorDelta:I

    move/from16 v0, v41

    move/from16 v1, v42

    if-gt v0, v1, :cond_15

    .line 2697
    add-int/lit8 v12, v12, 0x1

    goto :goto_e

    .line 2715
    :cond_1a
    iget-object v0, v4, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v41, v0

    iget-object v0, v4, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v42, v0

    aget v42, v42, v12

    iget-object v0, v5, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v43, v0

    aget v43, v43, v12

    add-int v42, v42, v43

    div-int/lit8 v42, v42, 0x2

    aput v42, v41, v12

    .line 2714
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_7

    .line 2726
    :cond_1b
    if-eqz v9, :cond_1c

    .line 2727
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v41, v0

    sub-float v41, v41, v28

    div-float v18, v41, v6

    .line 2728
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v41, v0

    sub-float v41, v41, v28

    div-float v17, v41, v6

    .line 2733
    :goto_f
    cmpl-float v41, v18, v17

    if-lez v41, :cond_5

    .line 2734
    move/from16 v25, v18

    .line 2735
    .restart local v25    # "tmp":F
    move/from16 v18, v17

    .line 2736
    move/from16 v17, v25

    goto/16 :goto_8

    .line 2730
    .end local v25    # "tmp":F
    :cond_1c
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v41, v0

    sub-float v41, v41, v27

    neg-float v0, v8

    move/from16 v42, v0

    div-float v18, v41, v42

    .line 2731
    iget v0, v3, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v41, v0

    sub-float v41, v41, v27

    neg-float v0, v8

    move/from16 v42, v0

    div-float v17, v41, v42

    goto :goto_f
.end method

.method private doEndPath()V
    .locals 2

    .prologue
    .line 3355
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    if-eqz v0, :cond_0

    .line 3356
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 3357
    iget v0, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 3358
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3363
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    .line 3364
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 3365
    return-void

    .line 3359
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 3360
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->eoClip(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0
.end method

.method private doForm(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 21
    .param p1, "str"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    .line 4282
    const/4 v2, 0x6

    new-array v5, v2, [F

    .line 4283
    .local v5, "m":[F
    const/4 v2, 0x4

    new-array v6, v2, [F

    .line 4290
    .local v6, "bbox":[F
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    const/16 v3, 0x14

    if-le v2, v3, :cond_0

    .line 4371
    :goto_0
    return-void

    .line 4295
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v16

    .line 4298
    .local v16, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v2, "/FormType"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    .line 4299
    .local v19, "obj1":Ljava/lang/Object;
    if-eqz v19, :cond_3

    .line 4300
    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_1

    move-object/from16 v2, v19

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    float-to-double v2, v2

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v2, v12

    if-eqz v2, :cond_3

    .line 4301
    :cond_1
    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_2

    check-cast v19, Ljava/lang/Integer;

    .end local v19    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    .line 4302
    :cond_2
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "Unknown form type"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 4307
    :cond_3
    const-string v2, "/BBox"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    .restart local v19    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v19

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_4

    move-object/from16 v2, v19

    .line 4308
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_5

    .line 4309
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "Bad form bounding box"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    :cond_5
    move-object/from16 v15, v19

    .line 4312
    check-cast v15, Lcom/cerience/reader/pdf/PDFArray;

    .line 4313
    .local v15, "bboxArray":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v17, 0x0

    .local v17, "i":I
    :goto_1
    const/4 v2, 0x4

    move/from16 v0, v17

    if-lt v0, v2, :cond_9

    .line 4322
    const-string v2, "/Matrix"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, v19

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_d

    move-object/from16 v2, v19

    .line 4323
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_d

    move-object/from16 v18, v19

    .line 4324
    check-cast v18, Lcom/cerience/reader/pdf/PDFArray;

    .line 4325
    .local v18, "matrix":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v17, 0x0

    :goto_2
    const/4 v2, 0x6

    move/from16 v0, v17

    if-lt v0, v2, :cond_b

    .line 4339
    .end local v18    # "matrix":Lcom/cerience/reader/pdf/PDFArray;
    :goto_3
    const-string v2, "/Resources"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, v19

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_e

    move-object/from16 v4, v19

    .line 4340
    check-cast v4, Lcom/cerience/reader/pdf/PDFDict;

    .line 4346
    .local v4, "resDict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_4
    const/4 v11, 0x0

    .local v11, "knockout":Z
    move v10, v11

    .local v10, "isolated":I
    move v7, v11

    .line 4347
    .local v7, "transpGroup":I
    const/4 v9, 0x0

    .line 4348
    .local v9, "blendingColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    const-string v2, "/Group"

    move-object/from16 v0, v16

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, v19

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_8

    move-object/from16 v2, v19

    .line 4349
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v3, "/S"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "/Transparency"

    if-ne v2, v3, :cond_8

    .line 4350
    const/4 v7, 0x1

    .local v7, "transpGroup":Z
    move-object/from16 v2, v19

    .line 4351
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v3, "/CS"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .local v20, "obj3":Ljava/lang/Object;
    if-eqz v20, :cond_6

    .line 4352
    invoke-static/range {v20 .. v20}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v9

    :cond_6
    move-object/from16 v2, v19

    .line 4354
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v3, "/I"

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v0, v20

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_7

    .line 4355
    check-cast v20, Ljava/lang/Boolean;

    .end local v20    # "obj3":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    .line 4357
    .end local v10    # "isolated":I
    :cond_7
    check-cast v19, Lcom/cerience/reader/pdf/PDFDict;

    .end local v19    # "obj1":Ljava/lang/Object;
    const-string v2, "/K"

    move-object/from16 v0, v19

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v20

    .restart local v20    # "obj3":Ljava/lang/Object;
    move-object/from16 v0, v20

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_8

    .line 4358
    check-cast v20, Ljava/lang/Boolean;

    .end local v20    # "obj3":Ljava/lang/Object;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    .line 4364
    .end local v7    # "transpGroup":Z
    :cond_8
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    .line 4365
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/cerience/reader/pdf/Gfx;->opBeginMarkedContent([Lcom/cerience/reader/pdf/PDFObject;I)V

    .line 4367
    const/4 v8, 0x0

    .line 4368
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    .line 4366
    invoke-virtual/range {v2 .. v14}, Lcom/cerience/reader/pdf/Gfx;->doForm1(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFDict;[F[FZZLcom/cerience/reader/pdf/GfxColorSpace;ZZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    .line 4369
    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v3}, Lcom/cerience/reader/pdf/Gfx;->opEndMarkedContent([Lcom/cerience/reader/pdf/PDFObject;I)V

    .line 4370
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    add-int/lit8 v2, v2, -0x1

    move-object/from16 v0, p0

    iput v2, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    goto/16 :goto_0

    .line 4314
    .end local v4    # "resDict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v9    # "blendingColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v11    # "knockout":Z
    .restart local v19    # "obj1":Ljava/lang/Object;
    :cond_9
    move/from16 v0, v17

    invoke-virtual {v15, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Number;

    if-nez v2, :cond_a

    .line 4315
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "Bad form bounding box"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    :cond_a
    move-object/from16 v2, v19

    .line 4318
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    aput v2, v6, v17

    .line 4313
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_1

    .line 4326
    .restart local v18    # "matrix":Lcom/cerience/reader/pdf/PDFArray;
    :cond_b
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Number;

    if-nez v2, :cond_c

    .line 4327
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "Bad form bounding box"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    :cond_c
    move-object/from16 v2, v19

    .line 4330
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    aput v2, v5, v17

    .line 4325
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_2

    .line 4333
    .end local v18    # "matrix":Lcom/cerience/reader/pdf/PDFArray;
    :cond_d
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v5, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, v5, v2

    .line 4334
    const/4 v2, 0x2

    const/4 v3, 0x0

    aput v3, v5, v2

    const/4 v2, 0x3

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v5, v2

    .line 4335
    const/4 v2, 0x4

    const/4 v3, 0x0

    aput v3, v5, v2

    const/4 v2, 0x5

    const/4 v3, 0x0

    aput v3, v5, v2

    goto/16 :goto_3

    .line 4342
    :cond_e
    const/4 v4, 0x0

    .restart local v4    # "resDict":Lcom/cerience/reader/pdf/PDFDict;
    goto/16 :goto_4
.end method

.method private doFunctionShFill(Lcom/cerience/reader/pdf/GfxFunctionShading;)V
    .locals 27
    .param p1, "shading"    # Lcom/cerience/reader/pdf/GfxFunctionShading;

    .prologue
    .line 2354
    const/4 v5, 0x4

    new-array v11, v5, [Lcom/cerience/reader/pdf/GfxColor;

    .line 2356
    .local v11, "colors":[Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/OutputDev;->useShadedFills()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2357
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    invoke-virtual {v5, v6, v0}, Lcom/cerience/reader/pdf/OutputDev;->functionShadedFill(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxFunctionShading;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2430
    :goto_0
    return-void

    .line 2361
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getDomainX0()F

    move-result v7

    .line 2362
    .local v7, "x0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getDomainY0()F

    move-result v8

    .line 2363
    .local v8, "y0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getDomainX1()F

    move-result v9

    .line 2364
    .local v9, "x1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getDomainY1()F

    move-result v10

    .line 2366
    .local v10, "y1":F
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v14

    .line 2367
    .local v14, "ctm":[F
    const/4 v5, 0x6

    new-array v0, v5, [F

    move-object/from16 v16, v0

    .line 2369
    .local v16, "ictm":[F
    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    aget v6, v14, v6

    const/4 v12, 0x3

    aget v12, v14, v12

    mul-float/2addr v6, v12

    const/4 v12, 0x1

    aget v12, v14, v12

    const/16 v23, 0x2

    aget v23, v14, v23

    mul-float v12, v12, v23

    sub-float/2addr v6, v12

    div-float v15, v5, v6

    .line 2370
    .local v15, "det":F
    const/4 v5, 0x0

    const/4 v6, 0x3

    aget v6, v14, v6

    mul-float/2addr v6, v15

    aput v6, v16, v5

    .line 2371
    const/4 v5, 0x1

    const/4 v6, 0x1

    aget v6, v14, v6

    neg-float v6, v6

    mul-float/2addr v6, v15

    aput v6, v16, v5

    .line 2372
    const/4 v5, 0x2

    const/4 v6, 0x2

    aget v6, v14, v6

    neg-float v6, v6

    mul-float/2addr v6, v15

    aput v6, v16, v5

    .line 2373
    const/4 v5, 0x3

    const/4 v6, 0x0

    aget v6, v14, v6

    mul-float/2addr v6, v15

    aput v6, v16, v5

    .line 2374
    const/4 v5, 0x4

    const/4 v6, 0x2

    aget v6, v14, v6

    const/4 v12, 0x5

    aget v12, v14, v12

    mul-float/2addr v6, v12

    const/4 v12, 0x3

    aget v12, v14, v12

    const/16 v23, 0x4

    aget v23, v14, v23

    mul-float v12, v12, v23

    sub-float/2addr v6, v12

    mul-float/2addr v6, v15

    aput v6, v16, v5

    .line 2375
    const/4 v5, 0x5

    const/4 v6, 0x1

    aget v6, v14, v6

    const/4 v12, 0x4

    aget v12, v14, v12

    mul-float/2addr v6, v12

    const/4 v12, 0x0

    aget v12, v14, v12

    const/16 v23, 0x5

    aget v23, v14, v23

    mul-float v12, v12, v23

    sub-float/2addr v6, v12

    mul-float/2addr v6, v15

    aput v6, v16, v5

    .line 2377
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getClipBBox()Lcom/cerience/reader/pdf/GfxBBox;

    move-result-object v13

    .line 2380
    .local v13, "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v6, 0x0

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v12, 0x2

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v16, v6

    add-float v17, v5, v6

    .local v17, "xMax":F
    move/from16 v18, v17

    .line 2381
    .local v18, "xMin":F
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v6, 0x1

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v12, 0x3

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x5

    aget v6, v16, v6

    add-float v20, v5, v6

    .local v20, "yMax":F
    move/from16 v21, v20

    .line 2382
    .local v21, "yMin":F
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v6, 0x0

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v12, 0x2

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v16, v6

    add-float v19, v5, v6

    .line 2383
    .local v19, "xx":F
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v6, 0x1

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v12, 0x3

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x5

    aget v6, v16, v6

    add-float v22, v5, v6

    .line 2384
    .local v22, "yy":F
    cmpg-float v5, v19, v18

    if-gez v5, :cond_b

    .line 2385
    move/from16 v18, v19

    .line 2389
    :cond_1
    :goto_1
    cmpg-float v5, v22, v21

    if-gez v5, :cond_c

    .line 2390
    move/from16 v21, v22

    .line 2394
    :cond_2
    :goto_2
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v6, 0x0

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v12, 0x2

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v16, v6

    add-float v19, v5, v6

    .line 2395
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v6, 0x1

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v12, 0x3

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x5

    aget v6, v16, v6

    add-float v22, v5, v6

    .line 2396
    cmpg-float v5, v19, v18

    if-gez v5, :cond_d

    .line 2397
    move/from16 v18, v19

    .line 2401
    :cond_3
    :goto_3
    cmpg-float v5, v22, v21

    if-gez v5, :cond_e

    .line 2402
    move/from16 v21, v22

    .line 2406
    :cond_4
    :goto_4
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v6, 0x0

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v12, 0x2

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v16, v6

    add-float v19, v5, v6

    .line 2407
    iget v5, v13, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v6, 0x1

    aget v6, v16, v6

    mul-float/2addr v5, v6

    iget v6, v13, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v12, 0x3

    aget v12, v16, v12

    mul-float/2addr v6, v12

    add-float/2addr v5, v6

    const/4 v6, 0x5

    aget v6, v16, v6

    add-float v22, v5, v6

    .line 2408
    cmpg-float v5, v19, v18

    if-gez v5, :cond_f

    .line 2409
    move/from16 v18, v19

    .line 2413
    :cond_5
    :goto_5
    cmpg-float v5, v22, v21

    if-gez v5, :cond_10

    .line 2414
    move/from16 v21, v22

    .line 2420
    :cond_6
    :goto_6
    cmpg-float v5, v7, v18

    if-gez v5, :cond_7

    move/from16 v7, v18

    .line 2421
    :cond_7
    cmpl-float v5, v9, v17

    if-lez v5, :cond_8

    move/from16 v9, v17

    .line 2422
    :cond_8
    cmpg-float v5, v8, v21

    if-gez v5, :cond_9

    move/from16 v8, v21

    .line 2423
    :cond_9
    cmpl-float v5, v10, v20

    if-lez v5, :cond_a

    move/from16 v10, v20

    .line 2425
    :cond_a
    const/4 v5, 0x0

    float-to-double v0, v7

    move-wide/from16 v23, v0

    float-to-double v0, v8

    move-wide/from16 v25, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v23

    move-wide/from16 v3, v25

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    aput-object v6, v11, v5

    .line 2426
    const/4 v5, 0x1

    float-to-double v0, v7

    move-wide/from16 v23, v0

    float-to-double v0, v10

    move-wide/from16 v25, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v23

    move-wide/from16 v3, v25

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    aput-object v6, v11, v5

    .line 2427
    const/4 v5, 0x2

    float-to-double v0, v9

    move-wide/from16 v23, v0

    float-to-double v0, v8

    move-wide/from16 v25, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v23

    move-wide/from16 v3, v25

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    aput-object v6, v11, v5

    .line 2428
    const/4 v5, 0x3

    float-to-double v0, v9

    move-wide/from16 v23, v0

    float-to-double v0, v10

    move-wide/from16 v25, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v23

    move-wide/from16 v3, v25

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    aput-object v6, v11, v5

    .line 2429
    const/4 v12, 0x0

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    invoke-direct/range {v5 .. v12}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill1(Lcom/cerience/reader/pdf/GfxFunctionShading;FFFF[Lcom/cerience/reader/pdf/GfxColor;I)V

    goto/16 :goto_0

    .line 2386
    :cond_b
    cmpl-float v5, v19, v17

    if-lez v5, :cond_1

    .line 2387
    move/from16 v17, v19

    goto/16 :goto_1

    .line 2391
    :cond_c
    cmpl-float v5, v22, v20

    if-lez v5, :cond_2

    .line 2392
    move/from16 v20, v22

    goto/16 :goto_2

    .line 2398
    :cond_d
    cmpl-float v5, v19, v17

    if-lez v5, :cond_3

    .line 2399
    move/from16 v17, v19

    goto/16 :goto_3

    .line 2403
    :cond_e
    cmpl-float v5, v22, v20

    if-lez v5, :cond_4

    .line 2404
    move/from16 v20, v22

    goto/16 :goto_4

    .line 2410
    :cond_f
    cmpl-float v5, v19, v17

    if-lez v5, :cond_5

    .line 2411
    move/from16 v17, v19

    goto/16 :goto_5

    .line 2415
    :cond_10
    cmpl-float v5, v22, v20

    if-lez v5, :cond_6

    .line 2416
    move/from16 v20, v22

    goto/16 :goto_6
.end method

.method private doFunctionShFill1(Lcom/cerience/reader/pdf/GfxFunctionShading;FFFF[Lcom/cerience/reader/pdf/GfxColor;I)V
    .locals 27
    .param p1, "shading"    # Lcom/cerience/reader/pdf/GfxFunctionShading;
    .param p2, "x0"    # F
    .param p3, "y0"    # F
    .param p4, "x1"    # F
    .param p5, "y1"    # F
    .param p6, "colors"    # [Lcom/cerience/reader/pdf/GfxColor;
    .param p7, "depth"    # I

    .prologue
    .line 2438
    const/4 v2, 0x4

    new-array v8, v2, [Lcom/cerience/reader/pdf/GfxColor;

    .line 2443
    .local v8, "colors2":[Lcom/cerience/reader/pdf/GfxColor;
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v26

    .line 2444
    .local v26, "nComps":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getMatrix()[F

    move-result-object v25

    .line 2447
    .local v25, "matrix":[F
    const/16 v23, 0x0

    .local v23, "i":I
    :goto_0
    const/4 v2, 0x4

    move/from16 v0, v23

    if-lt v0, v2, :cond_3

    .line 2460
    :cond_0
    add-float v2, p2, p4

    const/high16 v3, 0x40000000    # 2.0f

    div-float v6, v2, v3

    .line 2461
    .local v6, "xM":F
    add-float v2, p3, p5

    const/high16 v3, 0x40000000    # 2.0f

    div-float v7, v2, v3

    .line 2469
    .local v7, "yM":F
    const/4 v2, 0x4

    move/from16 v0, v23

    if-ne v0, v2, :cond_1

    if-gtz p7, :cond_2

    :cond_1
    const/4 v2, 0x5

    move/from16 v0, p7

    if-ne v0, v2, :cond_6

    .line 2472
    :cond_2
    float-to-double v2, v6

    float-to-double v4, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v22

    .line 2473
    .local v22, "fillColor":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v22

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 2474
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2477
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    aget v3, v25, v3

    mul-float v3, v3, p2

    const/4 v4, 0x2

    aget v4, v25, v4

    mul-float v4, v4, p3

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v25, v4

    add-float/2addr v3, v4

    .line 2478
    const/4 v4, 0x1

    aget v4, v25, v4

    mul-float v4, v4, p2

    const/4 v5, 0x3

    aget v5, v25, v5

    mul-float v5, v5, p3

    add-float/2addr v4, v5

    const/4 v5, 0x5

    aget v5, v25, v5

    add-float/2addr v4, v5

    .line 2477
    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 2479
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    aget v3, v25, v3

    mul-float v3, v3, p4

    const/4 v4, 0x2

    aget v4, v25, v4

    mul-float v4, v4, p3

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v25, v4

    add-float/2addr v3, v4

    .line 2480
    const/4 v4, 0x1

    aget v4, v25, v4

    mul-float v4, v4, p4

    const/4 v5, 0x3

    aget v5, v25, v5

    mul-float v5, v5, p3

    add-float/2addr v4, v5

    const/4 v5, 0x5

    aget v5, v25, v5

    add-float/2addr v4, v5

    .line 2479
    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2481
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    aget v3, v25, v3

    mul-float v3, v3, p4

    const/4 v4, 0x2

    aget v4, v25, v4

    mul-float v4, v4, p5

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v25, v4

    add-float/2addr v3, v4

    .line 2482
    const/4 v4, 0x1

    aget v4, v25, v4

    mul-float v4, v4, p4

    const/4 v5, 0x3

    aget v5, v25, v5

    mul-float v5, v5, p5

    add-float/2addr v4, v5

    const/4 v5, 0x5

    aget v5, v25, v5

    add-float/2addr v4, v5

    .line 2481
    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2483
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    aget v3, v25, v3

    mul-float v3, v3, p2

    const/4 v4, 0x2

    aget v4, v25, v4

    mul-float v4, v4, p5

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v25, v4

    add-float/2addr v3, v4

    .line 2484
    const/4 v4, 0x1

    aget v4, v25, v4

    mul-float v4, v4, p2

    const/4 v5, 0x3

    aget v5, v25, v5

    mul-float v5, v5, p5

    add-float/2addr v4, v5

    const/4 v5, 0x5

    aget v5, v25, v5

    add-float/2addr v4, v5

    .line 2483
    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2485
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 2486
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 2487
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 2541
    .end local v22    # "fillColor":Lcom/cerience/reader/pdf/GfxColor;
    :goto_1
    return-void

    .line 2448
    .end local v6    # "xM":F
    .end local v7    # "yM":F
    :cond_3
    const/16 v24, 0x0

    .local v24, "j":I
    :goto_2
    move/from16 v0, v24

    move/from16 v1, v26

    if-lt v0, v1, :cond_5

    .line 2454
    :cond_4
    move/from16 v0, v24

    move/from16 v1, v26

    if-lt v0, v1, :cond_0

    .line 2447
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_0

    .line 2449
    :cond_5
    aget-object v2, p6, v23

    iget-object v2, v2, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v2, v2, v24

    add-int/lit8 v3, v23, 0x1

    and-int/lit8 v3, v3, 0x3

    aget-object v3, p6, v3

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v24

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 2450
    sget v3, Lcom/cerience/reader/pdf/Gfx;->functionColorDelta:I

    if-gt v2, v3, :cond_4

    .line 2448
    add-int/lit8 v24, v24, 0x1

    goto :goto_2

    .line 2507
    .end local v24    # "j":I
    .restart local v6    # "xM":F
    .restart local v7    # "yM":F
    :cond_6
    move/from16 v0, p2

    float-to-double v2, v0

    float-to-double v4, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v17

    .line 2508
    .local v17, "color0M":Lcom/cerience/reader/pdf/GfxColor;
    move/from16 v0, p4

    float-to-double v2, v0

    float-to-double v4, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v18

    .line 2509
    .local v18, "color1M":Lcom/cerience/reader/pdf/GfxColor;
    float-to-double v2, v6

    move/from16 v0, p3

    float-to-double v4, v0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v19

    .line 2510
    .local v19, "colorM0":Lcom/cerience/reader/pdf/GfxColor;
    float-to-double v2, v6

    move/from16 v0, p5

    float-to-double v4, v0

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v20

    .line 2511
    .local v20, "colorM1":Lcom/cerience/reader/pdf/GfxColor;
    float-to-double v2, v6

    float-to-double v4, v7

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/cerience/reader/pdf/GfxFunctionShading;->getColor(DD)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v21

    .line 2514
    .local v21, "colorMM":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v2, 0x0

    const/4 v3, 0x0

    aget-object v3, p6, v3

    aput-object v3, v8, v2

    .line 2515
    const/4 v2, 0x1

    aput-object v17, v8, v2

    .line 2516
    const/4 v2, 0x2

    aput-object v19, v8, v2

    .line 2517
    const/4 v2, 0x3

    aput-object v21, v8, v2

    .line 2518
    add-int/lit8 v9, p7, 0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-direct/range {v2 .. v9}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill1(Lcom/cerience/reader/pdf/GfxFunctionShading;FFFF[Lcom/cerience/reader/pdf/GfxColor;I)V

    .line 2521
    const/4 v2, 0x0

    aput-object v17, v8, v2

    .line 2522
    const/4 v2, 0x1

    const/4 v3, 0x1

    aget-object v3, p6, v3

    aput-object v3, v8, v2

    .line 2523
    const/4 v2, 0x2

    aput-object v21, v8, v2

    .line 2524
    const/4 v2, 0x3

    aput-object v20, v8, v2

    .line 2525
    add-int/lit8 v16, p7, 0x1

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    move v12, v7

    move v13, v6

    move/from16 v14, p5

    move-object v15, v8

    invoke-direct/range {v9 .. v16}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill1(Lcom/cerience/reader/pdf/GfxFunctionShading;FFFF[Lcom/cerience/reader/pdf/GfxColor;I)V

    .line 2528
    const/4 v2, 0x0

    aput-object v19, v8, v2

    .line 2529
    const/4 v2, 0x1

    aput-object v21, v8, v2

    .line 2530
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget-object v3, p6, v3

    aput-object v3, v8, v2

    .line 2531
    const/4 v2, 0x3

    aput-object v18, v8, v2

    .line 2532
    add-int/lit8 v16, p7, 0x1

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v11, v6

    move/from16 v12, p3

    move/from16 v13, p4

    move v14, v7

    move-object v15, v8

    invoke-direct/range {v9 .. v16}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill1(Lcom/cerience/reader/pdf/GfxFunctionShading;FFFF[Lcom/cerience/reader/pdf/GfxColor;I)V

    .line 2535
    const/4 v2, 0x0

    aput-object v21, v8, v2

    .line 2536
    const/4 v2, 0x1

    aput-object v20, v8, v2

    .line 2537
    const/4 v2, 0x2

    aput-object v18, v8, v2

    .line 2538
    const/4 v2, 0x3

    const/4 v3, 0x3

    aget-object v3, p6, v3

    aput-object v3, v8, v2

    .line 2539
    add-int/lit8 v16, p7, 0x1

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move v11, v6

    move v12, v7

    move/from16 v13, p4

    move/from16 v14, p5

    move-object v15, v8

    invoke-direct/range {v9 .. v16}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill1(Lcom/cerience/reader/pdf/GfxFunctionShading;FFFF[Lcom/cerience/reader/pdf/GfxColor;I)V

    goto/16 :goto_1
.end method

.method private doImage(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;ZZ)Lcom/cerience/reader/render/ImageObj;
    .locals 57
    .param p1, "ref"    # Ljava/lang/Object;
    .param p2, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p3, "inlineImg"    # Z
    .param p4, "bAddToList"    # Z

    .prologue
    .line 3966
    const/16 v4, 0x40

    new-array v0, v4, [I

    move-object/from16 v51, v0

    .line 3974
    .local v51, "maskColors":[I
    const/16 v45, 0x0

    .line 3976
    .local v45, "imgObj":Lcom/cerience/reader/render/ImageObj;
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/PDFStream;->getImageParams()Lcom/cerience/reader/pdf/PDFStream$ImageParams;

    move-result-object v46

    .line 3977
    .local v46, "imgParams":Lcom/cerience/reader/pdf/PDFStream$ImageParams;
    move-object/from16 v0, v46

    iget v0, v0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->bits:I

    move/from16 v36, v0

    .line 3980
    .local v36, "bits":I
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v38

    .line 3983
    .local v38, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/Width"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .local v54, "obj1":Ljava/lang/Object;
    if-nez v54, :cond_0

    .line 3984
    const-string v4, "/W"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 3986
    :cond_0
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_1

    .line 3987
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 3988
    const/4 v4, 0x0

    .line 4270
    :goto_0
    return-object v4

    .line 3990
    :cond_1
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 3991
    .local v8, "width":I
    const-string v4, "/Height"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_2

    .line 3992
    const-string v4, "/H"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 3994
    :cond_2
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_3

    .line 3995
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 3996
    const/4 v4, 0x0

    goto :goto_0

    .line 3998
    :cond_3
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 4001
    .local v9, "height":I
    const-string v4, "/ImageMask"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_4

    .line 4002
    const-string v4, "/IM"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4004
    :cond_4
    const/16 v47, 0x0

    .line 4005
    .local v47, "mask":Z
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Boolean;

    if-eqz v4, :cond_8

    move-object/from16 v4, v54

    .line 4006
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v47

    .line 4013
    :cond_5
    if-nez v36, :cond_7

    .line 4014
    const-string v4, "/BitsPerComponent"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    if-nez v54, :cond_6

    .line 4015
    const-string v4, "/BPC"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4017
    :cond_6
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-eqz v4, :cond_9

    move-object/from16 v4, v54

    .line 4018
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v36

    .line 4028
    :cond_7
    :goto_1
    if-eqz v47, :cond_10

    .line 4031
    const/4 v4, 0x1

    move/from16 v0, v36

    if-eq v0, v4, :cond_b

    .line 4032
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4033
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4007
    :cond_8
    if-eqz v54, :cond_5

    .line 4008
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4009
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4019
    :cond_9
    if-eqz v47, :cond_a

    .line 4020
    const/16 v36, 0x1

    .line 4021
    goto :goto_1

    .line 4022
    :cond_a
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4023
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4035
    :cond_b
    const/4 v10, 0x0

    .line 4036
    .local v10, "invert":Z
    const-string v4, "/Decode"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    if-nez v54, :cond_c

    .line 4037
    const-string v4, "/D"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4039
    :cond_c
    move-object/from16 v0, v54

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_f

    move-object/from16 v4, v54

    .line 4040
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v55

    .line 4041
    .local v55, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v55

    instance-of v4, v0, Ljava/lang/Integer;

    if-eqz v4, :cond_d

    check-cast v55, Ljava/lang/Integer;

    .end local v55    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v55 .. v55}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_d

    .line 4042
    const/4 v10, 0x1

    .line 4050
    :cond_d
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move/from16 v11, p3

    move/from16 v12, p4

    invoke-virtual/range {v4 .. v12}, Lcom/cerience/reader/pdf/OutputDev;->drawImageMask(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IIZZZ)Lcom/cerience/reader/render/ImageObj;

    move-result-object v45

    .line 4267
    .end local v10    # "invert":Z
    :goto_2
    mul-int v44, v8, v9

    .local v44, "i":I
    const/16 v4, 0x3e8

    move/from16 v0, v44

    if-le v0, v4, :cond_e

    .line 4268
    const/16 v44, 0x3e8

    :cond_e
    move-object/from16 v4, v45

    .line 4270
    goto/16 :goto_0

    .line 4044
    .end local v44    # "i":I
    .restart local v10    # "invert":Z
    :cond_f
    if-eqz v54, :cond_d

    .line 4045
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4046
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4056
    .end local v10    # "invert":Z
    :cond_10
    const-string v4, "/ColorSpace"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    if-nez v54, :cond_11

    .line 4057
    const-string v4, "/CS"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4059
    :cond_11
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/String;

    if-eqz v4, :cond_12

    move-object/from16 v4, v54

    check-cast v4, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 4060
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v4, v54

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5, v4}, Lcom/cerience/reader/pdf/GfxResources;->lookupColorSpaceNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v55

    .restart local v55    # "obj2":Ljava/lang/Object;
    if-eqz v55, :cond_12

    .line 4061
    move-object/from16 v54, v55

    .line 4064
    .end local v55    # "obj2":Ljava/lang/Object;
    :cond_12
    move-object/from16 v0, v54

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_13

    .line 4065
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v4, v54

    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v5, v4}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaRefCache(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v37

    .line 4078
    .local v37, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_3
    if-nez v37, :cond_18

    .line 4079
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4080
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4067
    .end local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_13
    if-eqz v54, :cond_14

    .line 4068
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v0, v54

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaNameCache(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v37

    .line 4069
    .restart local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_3

    .end local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_14
    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_15

    .line 4070
    new-instance v37, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct/range {v37 .. v37}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    .line 4071
    .restart local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_3

    .end local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_15
    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_16

    .line 4072
    new-instance v37, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct/range {v37 .. v37}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    .line 4073
    .restart local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_3

    .end local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_16
    move-object/from16 v0, v46

    iget v4, v0, Lcom/cerience/reader/pdf/PDFStream$ImageParams;->csMode:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_17

    .line 4074
    new-instance v37, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    invoke-direct/range {v37 .. v37}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    .line 4075
    .restart local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_3

    .line 4076
    .end local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_17
    const/16 v37, 0x0

    .restart local v37    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_3

    .line 4082
    :cond_18
    const-string v4, "/Decode"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    if-nez v54, :cond_19

    .line 4083
    const-string v4, "/D"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4087
    :cond_19
    :try_start_0
    move/from16 v0, v36

    move-object/from16 v1, v54

    move-object/from16 v2, v37

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxImageColorMap;->makeHashCode(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)I

    move-result v40

    .line 4088
    .local v40, "hash":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    move/from16 v0, v40

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/XRef;->colorMapCacheGet(I)Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-result-object v18

    .local v18, "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    if-nez v18, :cond_1a

    .line 4089
    new-instance v18, Lcom/cerience/reader/pdf/GfxImageColorMap;

    .end local v18    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    move-object/from16 v0, v18

    move/from16 v1, v36

    move-object/from16 v2, v54

    move-object/from16 v3, v37

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxImageColorMap;-><init>(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 4090
    .restart local v18    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    move/from16 v0, v40

    move-object/from16 v1, v18

    invoke-virtual {v4, v0, v1}, Lcom/cerience/reader/pdf/XRef;->colorMapCachePut(ILcom/cerience/reader/pdf/GfxImageColorMap;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4098
    :cond_1a
    const/16 v43, 0x0

    .local v43, "haveSoftMask":Z
    move/from16 v42, v43

    .local v42, "haveExplicitMask":I
    move/from16 v41, v43

    .line 4099
    .local v41, "haveColorKeyMask":I
    const/16 v19, 0x0

    .line 4100
    .local v19, "maskStr":Lcom/cerience/reader/pdf/PDFStream;
    const/16 v21, 0x0

    .local v21, "maskHeight":I
    move/from16 v20, v21

    .line 4101
    .local v20, "maskWidth":I
    const/16 v33, 0x0

    .line 4102
    .local v33, "maskInvert":Z
    const/16 v22, 0x0

    .line 4103
    .local v22, "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    const-string v4, "/Mask"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v53

    .line 4104
    .local v53, "maskObj":Ljava/lang/Object;
    const-string v4, "/SMask"

    move-object/from16 v0, v38

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v56

    .line 4105
    .local v56, "smaskObj":Ljava/lang/Object;
    move-object/from16 v0, v56

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_2a

    .line 4107
    if-eqz p3, :cond_1b

    .line 4108
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4109
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4092
    .end local v18    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .end local v19    # "maskStr":Lcom/cerience/reader/pdf/PDFStream;
    .end local v20    # "maskWidth":I
    .end local v21    # "maskHeight":I
    .end local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .end local v33    # "maskInvert":Z
    .end local v40    # "hash":I
    .end local v41    # "haveColorKeyMask":I
    .end local v42    # "haveExplicitMask":I
    .end local v43    # "haveSoftMask":Z
    .end local v53    # "maskObj":Ljava/lang/Object;
    .end local v56    # "smaskObj":Ljava/lang/Object;
    :catch_0
    move-exception v39

    .line 4093
    .local v39, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    invoke-virtual/range {v39 .. v39}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4094
    const/4 v4, 0x0

    goto/16 :goto_0

    .end local v39    # "exc":Lcom/cerience/reader/pdf/SyntaxException;
    .restart local v18    # "colorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v19    # "maskStr":Lcom/cerience/reader/pdf/PDFStream;
    .restart local v20    # "maskWidth":I
    .restart local v21    # "maskHeight":I
    .restart local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v33    # "maskInvert":Z
    .restart local v40    # "hash":I
    .restart local v41    # "haveColorKeyMask":I
    .restart local v42    # "haveExplicitMask":I
    .restart local v43    # "haveSoftMask":Z
    .restart local v53    # "maskObj":Ljava/lang/Object;
    .restart local v56    # "smaskObj":Ljava/lang/Object;
    :cond_1b
    move-object/from16 v19, v56

    .line 4111
    check-cast v19, Lcom/cerience/reader/pdf/PDFStream;

    .line 4112
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v52

    .line 4113
    .local v52, "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/Width"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4114
    if-nez v54, :cond_1c

    .line 4115
    const-string v4, "/W"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4117
    :cond_1c
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_1d

    .line 4118
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4119
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4121
    :cond_1d
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v20

    .line 4122
    const-string v4, "/Height"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4123
    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_1e

    .line 4124
    const-string v4, "/H"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4126
    :cond_1e
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_1f

    .line 4127
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4128
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4130
    :cond_1f
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v21

    .line 4131
    const-string v4, "/BitsPerComponent"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4132
    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_20

    .line 4133
    const-string v4, "/BPC"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4135
    :cond_20
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_21

    .line 4136
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4137
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4139
    :cond_21
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v48

    .line 4140
    .local v48, "maskBits":I
    const-string v4, "/ColorSpace"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4141
    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_22

    .line 4142
    const-string v4, "/CS"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4144
    :cond_22
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/String;

    if-eqz v4, :cond_23

    move-object/from16 v4, v54

    check-cast v4, Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 4145
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v4, v54

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v5, v4}, Lcom/cerience/reader/pdf/GfxResources;->lookupColorSpaceNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v55

    .restart local v55    # "obj2":Ljava/lang/Object;
    if-eqz v55, :cond_23

    .line 4146
    move-object/from16 v54, v55

    .line 4149
    .end local v55    # "obj2":Ljava/lang/Object;
    :cond_23
    move-object/from16 v0, v54

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_25

    .line 4150
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v4, v54

    check-cast v4, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v5, v4}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaRefCache(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v50

    .line 4155
    .local v50, "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_4
    if-eqz v50, :cond_24

    invoke-virtual/range {v50 .. v50}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v4

    if-eqz v4, :cond_26

    .line 4156
    :cond_24
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4157
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4153
    .end local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_25
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v0, v54

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaNameCache(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v50

    .restart local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_4

    .line 4159
    :cond_26
    const-string v4, "/Decode"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4160
    if-nez v54, :cond_27

    .line 4161
    const-string v4, "/D"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4165
    :cond_27
    :try_start_1
    move/from16 v0, v48

    move-object/from16 v1, v54

    move-object/from16 v2, v50

    invoke-static {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxImageColorMap;->makeHashCode(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)I

    move-result v40

    .line 4166
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    move/from16 v0, v40

    invoke-virtual {v4, v0}, Lcom/cerience/reader/pdf/XRef;->colorMapCacheGet(I)Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-result-object v22

    if-nez v22, :cond_28

    .line 4167
    new-instance v49, Lcom/cerience/reader/pdf/GfxImageColorMap;

    move-object/from16 v0, v49

    move/from16 v1, v48

    move-object/from16 v2, v54

    move-object/from16 v3, v50

    invoke-direct {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxImageColorMap;-><init>(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)V
    :try_end_1
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_1 .. :try_end_1} :catch_1

    .line 4168
    .end local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .local v49, "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :try_start_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    move/from16 v0, v40

    move-object/from16 v1, v49

    invoke-virtual {v4, v0, v1}, Lcom/cerience/reader/pdf/XRef;->colorMapCachePut(ILcom/cerience/reader/pdf/GfxImageColorMap;)V
    :try_end_2
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_2 .. :try_end_2} :catch_4

    move-object/from16 v22, v49

    .line 4175
    .end local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :cond_28
    const/16 v43, 0x1

    .line 4251
    .end local v41    # "haveColorKeyMask":I
    .end local v42    # "haveExplicitMask":I
    .end local v48    # "maskBits":I
    .end local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v52    # "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_29
    :goto_5
    if-eqz v43, :cond_3a

    .line 4252
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v12, v4, Lcom/cerience/reader/pdf/OutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    move/from16 v16, v8

    move/from16 v17, v9

    move/from16 v23, p4

    invoke-virtual/range {v11 .. v23}, Lcom/cerience/reader/pdf/OutputDev;->drawSoftMaskedImage(Lcom/cerience/reader/render/PDFObserver;Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Z)Lcom/cerience/reader/render/ImageObj;

    move-result-object v45

    .line 4253
    goto/16 :goto_2

    .line 4170
    .restart local v41    # "haveColorKeyMask":I
    .restart local v42    # "haveExplicitMask":I
    .restart local v48    # "maskBits":I
    .restart local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v52    # "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    :catch_1
    move-exception v39

    .line 4171
    .restart local v39    # "exc":Lcom/cerience/reader/pdf/SyntaxException;
    :goto_6
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    invoke-virtual/range {v39 .. v39}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4172
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4176
    .end local v39    # "exc":Lcom/cerience/reader/pdf/SyntaxException;
    .end local v48    # "maskBits":I
    .end local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v52    # "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_2a
    move-object/from16 v0, v53

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_2e

    move-object/from16 v35, v53

    .line 4178
    check-cast v35, Lcom/cerience/reader/pdf/PDFArray;

    .line 4179
    .local v35, "a":Lcom/cerience/reader/pdf/PDFArray;
    const/16 v44, 0x0

    .restart local v44    # "i":I
    :goto_7
    invoke-virtual/range {v35 .. v35}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    move/from16 v0, v44

    if-ge v0, v4, :cond_2b

    const/16 v4, 0x40

    move/from16 v0, v44

    if-lt v0, v4, :cond_2c

    .line 4186
    :cond_2b
    const/16 v41, 0x1

    .line 4187
    .local v41, "haveColorKeyMask":Z
    goto :goto_5

    .line 4180
    .local v41, "haveColorKeyMask":I
    :cond_2c
    move-object/from16 v0, v35

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v54

    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-eqz v4, :cond_2d

    move-object/from16 v4, v54

    .line 4181
    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v51, v44

    .line 4179
    :goto_8
    add-int/lit8 v44, v44, 0x1

    goto :goto_7

    .line 4183
    :cond_2d
    const/4 v4, 0x0

    aput v4, v51, v44

    goto :goto_8

    .line 4187
    .end local v35    # "a":Lcom/cerience/reader/pdf/PDFArray;
    .end local v44    # "i":I
    :cond_2e
    move-object/from16 v0, v53

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_29

    .line 4189
    if-eqz p3, :cond_2f

    .line 4190
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4191
    const/4 v4, 0x0

    goto/16 :goto_0

    :cond_2f
    move-object/from16 v19, v53

    .line 4193
    check-cast v19, Lcom/cerience/reader/pdf/PDFStream;

    .line 4194
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v52

    .line 4195
    .restart local v52    # "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/Width"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4196
    if-nez v54, :cond_30

    .line 4197
    const-string v4, "/W"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4199
    :cond_30
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_31

    .line 4200
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4201
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4203
    :cond_31
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v20

    .line 4204
    const-string v4, "/Height"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4205
    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_32

    .line 4206
    const-string v4, "/H"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4208
    :cond_32
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Integer;

    if-nez v4, :cond_33

    .line 4209
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4210
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4212
    :cond_33
    check-cast v54, Ljava/lang/Integer;

    .end local v54    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v54 .. v54}, Ljava/lang/Integer;->intValue()I

    move-result v21

    .line 4213
    const-string v4, "/ImageMask"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4214
    .restart local v54    # "obj1":Ljava/lang/Object;
    if-nez v54, :cond_34

    .line 4215
    const-string v4, "/IM"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4217
    :cond_34
    move-object/from16 v0, v54

    instance-of v4, v0, Ljava/lang/Boolean;

    if-eqz v4, :cond_35

    move-object/from16 v4, v54

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_36

    .line 4218
    :cond_35
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4219
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4221
    :cond_36
    const/16 v33, 0x0

    .line 4222
    const-string v4, "/Decode"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4223
    if-nez v54, :cond_37

    .line 4224
    const-string v4, "/D"

    move-object/from16 v0, v52

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v54

    .line 4226
    :cond_37
    move-object/from16 v0, v54

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v4, :cond_39

    move-object/from16 v4, v54

    .line 4227
    check-cast v4, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v55

    .line 4228
    .restart local v55    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v55

    instance-of v4, v0, Ljava/lang/Integer;

    if-eqz v4, :cond_38

    check-cast v55, Ljava/lang/Integer;

    .end local v55    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v55 .. v55}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_38

    .line 4229
    const/16 v33, 0x1

    .line 4236
    :cond_38
    new-instance v50, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct/range {v50 .. v50}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    .line 4238
    .restart local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :try_start_3
    new-instance v49, Lcom/cerience/reader/pdf/GfxImageColorMap;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object/from16 v0, v49

    move-object/from16 v1, v50

    invoke-direct {v0, v4, v5, v1}, Lcom/cerience/reader/pdf/GfxImageColorMap;-><init>(ILjava/lang/Object;Lcom/cerience/reader/pdf/GfxColorSpace;)V
    :try_end_3
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_3 .. :try_end_3} :catch_2

    .line 4240
    .end local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :try_start_4
    move-object/from16 v0, v49

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeLow:[D

    const/4 v5, 0x0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    aput-wide v6, v4, v5

    .line 4241
    move-object/from16 v0, v49

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->decodeRange:[D

    const/4 v5, 0x0

    const-wide/high16 v6, -0x4010000000000000L    # -1.0

    aput-wide v6, v4, v5

    .line 4242
    move-object/from16 v0, v49

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v6

    aput v6, v4, v5

    .line 4243
    move-object/from16 v0, v49

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxImageColorMap;->lookup:[[I

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v6

    aput v6, v4, v5
    :try_end_4
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_4 .. :try_end_4} :catch_3

    move-object/from16 v22, v49

    .line 4247
    .end local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :goto_9
    const/16 v42, 0x1

    .local v42, "haveExplicitMask":Z
    goto/16 :goto_5

    .line 4231
    .end local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .local v42, "haveExplicitMask":I
    :cond_39
    if-eqz v54, :cond_38

    .line 4232
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v4

    const-string v5, "Bad image parameters"

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4233
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 4253
    .end local v41    # "haveColorKeyMask":I
    .end local v42    # "haveExplicitMask":I
    .end local v52    # "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_3a
    if-eqz v42, :cond_3c

    .line 4254
    move/from16 v0, v20

    if-ne v8, v0, :cond_3b

    move/from16 v0, v21

    if-ne v9, v0, :cond_3b

    .line 4255
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v24, v0

    move-object/from16 v25, p1

    move-object/from16 v26, p2

    move/from16 v27, v8

    move/from16 v28, v9

    move-object/from16 v29, v18

    move-object/from16 v30, v19

    move/from16 v31, v20

    move/from16 v32, v21

    move/from16 v34, p4

    invoke-virtual/range {v23 .. v34}, Lcom/cerience/reader/pdf/OutputDev;->drawMaskedImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IIZZ)Lcom/cerience/reader/render/ImageObj;

    move-result-object v45

    .line 4256
    goto/16 :goto_2

    .line 4257
    :cond_3b
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v12, v4, Lcom/cerience/reader/pdf/OutputDev;->pdfObserver:Lcom/cerience/reader/render/PDFObserver;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    move/from16 v16, v8

    move/from16 v17, v9

    move/from16 v23, p4

    invoke-virtual/range {v11 .. v23}, Lcom/cerience/reader/pdf/OutputDev;->drawSoftMaskedImage(Lcom/cerience/reader/render/PDFObserver;Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;Z)Lcom/cerience/reader/render/ImageObj;

    move-result-object v45

    .line 4259
    goto/16 :goto_2

    .line 4260
    :cond_3c
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v4

    if-eqz v4, :cond_3d

    .line 4261
    const/16 v41, 0x0

    .line 4263
    :cond_3d
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v23, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v24, v0

    if-eqz v41, :cond_3e

    move-object/from16 v30, v51

    :goto_a
    move-object/from16 v25, p1

    move-object/from16 v26, p2

    move/from16 v27, v8

    move/from16 v28, v9

    move-object/from16 v29, v18

    move/from16 v31, p3

    move/from16 v32, p4

    invoke-virtual/range {v23 .. v32}, Lcom/cerience/reader/pdf/OutputDev;->drawImage(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;IILcom/cerience/reader/pdf/GfxImageColorMap;[IZZ)Lcom/cerience/reader/render/ImageObj;

    move-result-object v45

    goto/16 :goto_2

    :cond_3e
    const/16 v30, 0x0

    goto :goto_a

    .line 4244
    .restart local v41    # "haveColorKeyMask":I
    .restart local v42    # "haveExplicitMask":I
    .restart local v50    # "maskColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v52    # "maskDict":Lcom/cerience/reader/pdf/PDFDict;
    :catch_2
    move-exception v4

    goto/16 :goto_9

    .end local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :catch_3
    move-exception v4

    move-object/from16 v22, v49

    .end local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    goto/16 :goto_9

    .line 4170
    .end local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v48    # "maskBits":I
    .restart local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    :catch_4
    move-exception v39

    move-object/from16 v22, v49

    .end local v49    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    .restart local v22    # "maskColorMap":Lcom/cerience/reader/pdf/GfxImageColorMap;
    goto/16 :goto_6
.end method

.method private doPatternFill(Z)V
    .locals 4
    .param p1, "eoFill"    # Z

    .prologue
    const/4 v2, 0x0

    .line 1837
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/OutputDev;->needNonText()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1856
    :cond_0
    :goto_0
    return-void

    .line 1841
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getFillPattern()Lcom/cerience/reader/pdf/GfxPattern;

    move-result-object v0

    .local v0, "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    if-eqz v0, :cond_0

    .line 1844
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPattern;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 1852
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unimplemented pattern type ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1853
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPattern;->getType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") in fill"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1852
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1846
    :pswitch_0
    check-cast v0, Lcom/cerience/reader/pdf/GfxTilingPattern;

    .end local v0    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    invoke-virtual {p0, v0, v2, p1}, Lcom/cerience/reader/pdf/Gfx;->doTilingPatternFill(Lcom/cerience/reader/pdf/GfxTilingPattern;ZZ)V

    goto :goto_0

    .line 1849
    .restart local v0    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    :pswitch_1
    check-cast v0, Lcom/cerience/reader/pdf/GfxShadingPattern;

    .end local v0    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    invoke-virtual {p0, v0, v2, p1}, Lcom/cerience/reader/pdf/Gfx;->doShadingPatternFill(Lcom/cerience/reader/pdf/GfxShadingPattern;ZZ)V

    goto :goto_0

    .line 1844
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private doRadialShFill(Lcom/cerience/reader/pdf/GfxRadialShading;)V
    .locals 50
    .param p1, "shading"    # Lcom/cerience/reader/pdf/GfxRadialShading;

    .prologue
    .line 2780
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/OutputDev;->useShadedFills()Z

    move-result v40

    if-eqz v40, :cond_1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    move-object/from16 v0, v40

    move-object/from16 v1, v41

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->radialShadedFill(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxRadialShading;)Z

    move-result v40

    if-eqz v40, :cond_1

    .line 3102
    :cond_0
    :goto_0
    return-void

    .line 2785
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getCoordX0()F

    move-result v30

    .line 2786
    .local v30, "x0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getCoordY0()F

    move-result v35

    .line 2787
    .local v35, "y0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getCoordR0()F

    move-result v15

    .line 2788
    .local v15, "r0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getCoordX1()F

    move-result v31

    .line 2789
    .local v31, "x1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getCoordY1()F

    move-result v36

    .line 2790
    .local v36, "y1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getCoordR1()F

    move-result v16

    .line 2791
    .local v16, "r1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getDomain0()F

    move-result v25

    .line 2792
    .local v25, "t0":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getDomain1()F

    move-result v26

    .line 2793
    .local v26, "t1":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v40

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v14

    .line 2797
    .local v14, "nComps":I
    cmpl-float v40, v30, v31

    if-nez v40, :cond_d

    cmpl-float v40, v35, v36

    if-nez v40, :cond_d

    .line 2798
    const/4 v9, 0x1

    .line 2799
    .local v9, "enclosed":Z
    const/16 v29, 0x0

    .line 2800
    .local v29, "theta":F
    const/16 v23, 0x0

    .line 2815
    .local v23, "sz":F
    :cond_2
    :goto_1
    if-eqz v9, :cond_10

    .line 2816
    const/4 v3, 0x0

    .line 2822
    .local v3, "alpha":F
    :goto_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->getUserClipBBox()Lcom/cerience/reader/pdf/GfxBBox;

    move-result-object v5

    .line 2823
    .local v5, "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    if-eqz v9, :cond_11

    .line 2824
    const/16 v20, 0x0

    .line 2825
    .local v20, "sMin":F
    const/high16 v19, 0x3f800000    # 1.0f

    .line 2888
    .local v19, "sMax":F
    :cond_3
    :goto_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v8

    .line 2889
    .local v8, "ctm":[F
    const/16 v40, 0x0

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v24

    .line 2890
    .local v24, "t":F
    const/16 v40, 0x1

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v40

    cmpl-float v40, v40, v24

    if-lez v40, :cond_4

    .line 2891
    const/16 v40, 0x1

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v24

    .line 2893
    :cond_4
    const/16 v40, 0x2

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v40

    cmpl-float v40, v40, v24

    if-lez v40, :cond_5

    .line 2894
    const/16 v40, 0x2

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v24

    .line 2896
    :cond_5
    const/16 v40, 0x3

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v40

    cmpl-float v40, v40, v24

    if-lez v40, :cond_6

    .line 2897
    const/16 v40, 0x3

    aget v40, v8, v40

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(F)F

    move-result v24

    .line 2899
    :cond_6
    cmpl-float v40, v15, v16

    if-lez v40, :cond_1d

    .line 2900
    mul-float v24, v24, v15

    .line 2904
    :goto_4
    const/high16 v40, 0x3f800000    # 1.0f

    cmpg-float v40, v24, v40

    if-gez v40, :cond_1e

    .line 2905
    const/4 v13, 0x3

    .line 2916
    .local v13, "n":I
    :cond_7
    :goto_5
    const/4 v10, 0x0

    .line 2917
    .local v10, "ia":I
    move/from16 v21, v20

    .line 2918
    .local v21, "sa":F
    sub-float v40, v26, v25

    mul-float v40, v40, v21

    add-float v27, v25, v40

    .line 2919
    .local v27, "ta":F
    sub-float v40, v31, v30

    mul-float v40, v40, v21

    add-float v32, v30, v40

    .line 2920
    .local v32, "xa":F
    sub-float v40, v36, v35

    mul-float v40, v40, v21

    add-float v37, v35, v40

    .line 2921
    .local v37, "ya":F
    sub-float v40, v16, v15

    mul-float v40, v40, v21

    add-float v17, v15, v40

    .line 2922
    .local v17, "ra":F
    cmpg-float v40, v27, v25

    if-gez v40, :cond_20

    .line 2923
    move/from16 v0, v25

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    .line 2931
    .local v6, "colorA":Lcom/cerience/reader/pdf/GfxColor;
    :goto_6
    const/16 v40, 0x40

    move/from16 v0, v40

    if-lt v10, v0, :cond_22

    .line 3044
    if-eqz v9, :cond_0

    .line 3046
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getExtend0()Z

    move-result v40

    if-eqz v40, :cond_8

    cmpg-float v40, v15, v16

    if-lez v40, :cond_9

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getExtend1()Z

    move-result v40

    if-eqz v40, :cond_a

    cmpg-float v40, v16, v15

    if-gez v40, :cond_a

    .line 3047
    :cond_9
    cmpg-float v40, v15, v16

    if-gtz v40, :cond_34

    .line 3048
    move/from16 v27, v25

    .line 3049
    move/from16 v17, v15

    .line 3050
    move/from16 v32, v30

    .line 3051
    move/from16 v37, v35

    .line 3058
    :goto_7
    move/from16 v0, v27

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    .line 3059
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move-object/from16 v0, v40

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 3060
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    invoke-virtual/range {v40 .. v41}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3061
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    add-float v41, v32, v17

    move-object/from16 v0, v40

    move/from16 v1, v41

    move/from16 v2, v37

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3062
    const/4 v12, 0x1

    .local v12, "k":I
    :goto_8
    if-lt v12, v13, :cond_35

    .line 3066
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3067
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    const/16 v42, 0x0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 3068
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 3072
    .end local v12    # "k":I
    :cond_a
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getExtend0()Z

    move-result v40

    if-eqz v40, :cond_b

    cmpl-float v40, v15, v16

    if-gtz v40, :cond_c

    :cond_b
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getExtend1()Z

    move-result v40

    if-eqz v40, :cond_0

    cmpl-float v40, v16, v15

    if-ltz v40, :cond_0

    .line 3073
    :cond_c
    cmpl-float v40, v15, v16

    if-lez v40, :cond_36

    .line 3074
    move/from16 v27, v25

    .line 3075
    move/from16 v17, v15

    .line 3076
    move/from16 v32, v30

    .line 3077
    move/from16 v37, v35

    .line 3084
    :goto_9
    move/from16 v0, v27

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    .line 3085
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move-object/from16 v0, v40

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 3086
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    invoke-virtual/range {v40 .. v41}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3087
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v41, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3088
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v41, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3089
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v41, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3090
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v41, v0

    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3091
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3092
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    add-float v41, v32, v17

    move-object/from16 v0, v40

    move/from16 v1, v41

    move/from16 v2, v37

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3093
    const/4 v12, 0x1

    .restart local v12    # "k":I
    :goto_a
    if-lt v12, v13, :cond_37

    .line 3097
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3098
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    const/16 v42, 0x0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 3099
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    goto/16 :goto_0

    .line 2801
    .end local v3    # "alpha":F
    .end local v5    # "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    .end local v6    # "colorA":Lcom/cerience/reader/pdf/GfxColor;
    .end local v8    # "ctm":[F
    .end local v9    # "enclosed":Z
    .end local v10    # "ia":I
    .end local v12    # "k":I
    .end local v13    # "n":I
    .end local v17    # "ra":F
    .end local v19    # "sMax":F
    .end local v20    # "sMin":F
    .end local v21    # "sa":F
    .end local v23    # "sz":F
    .end local v24    # "t":F
    .end local v27    # "ta":F
    .end local v29    # "theta":F
    .end local v32    # "xa":F
    .end local v37    # "ya":F
    :cond_d
    cmpl-float v40, v15, v16

    if-nez v40, :cond_e

    .line 2802
    const/4 v9, 0x0

    .line 2803
    .restart local v9    # "enclosed":Z
    const/16 v29, 0x0

    .line 2804
    .restart local v29    # "theta":F
    const/16 v23, 0x0

    .line 2805
    .restart local v23    # "sz":F
    goto/16 :goto_1

    .line 2806
    .end local v9    # "enclosed":Z
    .end local v23    # "sz":F
    .end local v29    # "theta":F
    :cond_e
    neg-float v0, v15

    move/from16 v40, v0

    sub-float v41, v16, v15

    div-float v23, v40, v41

    .line 2807
    .restart local v23    # "sz":F
    sub-float v40, v31, v30

    mul-float v40, v40, v23

    add-float v34, v30, v40

    .line 2808
    .local v34, "xz":F
    sub-float v40, v36, v35

    mul-float v40, v40, v23

    add-float v39, v35, v40

    .line 2809
    .local v39, "yz":F
    sub-float v40, v34, v30

    sub-float v41, v34, v30

    mul-float v40, v40, v41

    sub-float v41, v39, v35

    sub-float v42, v39, v35

    mul-float v41, v41, v42

    add-float v40, v40, v41

    mul-float v41, v15, v15

    cmpg-float v40, v40, v41

    if-gtz v40, :cond_f

    const/4 v9, 0x1

    .line 2810
    .restart local v9    # "enclosed":Z
    :goto_b
    float-to-double v0, v15

    move-wide/from16 v40, v0

    sub-float v42, v30, v34

    sub-float v43, v30, v34

    mul-float v42, v42, v43

    sub-float v43, v35, v39

    sub-float v44, v35, v39

    mul-float v43, v43, v44

    add-float v42, v42, v43

    move/from16 v0, v42

    float-to-double v0, v0

    move-wide/from16 v42, v0

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v42

    div-double v40, v40, v42

    invoke-static/range {v40 .. v41}, Ljava/lang/Math;->asin(D)D

    move-result-wide v40

    move-wide/from16 v0, v40

    double-to-float v0, v0

    move/from16 v29, v0

    .line 2811
    .restart local v29    # "theta":F
    cmpl-float v40, v15, v16

    if-lez v40, :cond_2

    .line 2812
    move/from16 v0, v29

    neg-float v0, v0

    move/from16 v29, v0

    goto/16 :goto_1

    .line 2809
    .end local v9    # "enclosed":Z
    .end local v29    # "theta":F
    :cond_f
    const/4 v9, 0x0

    goto :goto_b

    .line 2818
    .end local v34    # "xz":F
    .end local v39    # "yz":F
    .restart local v9    # "enclosed":Z
    .restart local v29    # "theta":F
    :cond_10
    sub-float v40, v36, v35

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    sub-float v42, v31, v30

    move/from16 v0, v42

    float-to-double v0, v0

    move-wide/from16 v42, v0

    invoke-static/range {v40 .. v43}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v40

    move-wide/from16 v0, v40

    double-to-float v3, v0

    .restart local v3    # "alpha":F
    goto/16 :goto_2

    .line 2827
    .restart local v5    # "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    :cond_11
    const/high16 v20, 0x3f800000    # 1.0f

    .line 2828
    .restart local v20    # "sMin":F
    const/16 v19, 0x0

    .line 2830
    .restart local v19    # "sMax":F
    add-float v40, v31, v16

    add-float v41, v30, v15

    sub-float v40, v40, v41

    const/16 v41, 0x0

    cmpl-float v40, v40, v41

    if-eqz v40, :cond_12

    .line 2831
    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move/from16 v40, v0

    add-float v41, v30, v15

    sub-float v40, v40, v41

    add-float v41, v31, v16

    add-float v42, v30, v15

    sub-float v41, v41, v42

    div-float v21, v40, v41

    .line 2832
    .restart local v21    # "sa":F
    cmpg-float v40, v21, v20

    if-gez v40, :cond_18

    .line 2833
    move/from16 v20, v21

    .line 2839
    .end local v21    # "sa":F
    :cond_12
    :goto_c
    sub-float v40, v31, v16

    sub-float v41, v30, v15

    sub-float v40, v40, v41

    const/16 v41, 0x0

    cmpl-float v40, v40, v41

    if-eqz v40, :cond_13

    .line 2840
    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    move/from16 v40, v0

    sub-float v41, v30, v15

    sub-float v40, v40, v41

    sub-float v41, v31, v16

    sub-float v42, v30, v15

    sub-float v41, v41, v42

    div-float v21, v40, v41

    .line 2841
    .restart local v21    # "sa":F
    cmpg-float v40, v21, v20

    if-gez v40, :cond_19

    .line 2842
    move/from16 v20, v21

    .line 2848
    .end local v21    # "sa":F
    :cond_13
    :goto_d
    add-float v40, v36, v16

    add-float v41, v35, v15

    sub-float v40, v40, v41

    const/16 v41, 0x0

    cmpl-float v40, v40, v41

    if-eqz v40, :cond_14

    .line 2849
    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move/from16 v40, v0

    add-float v41, v35, v15

    sub-float v40, v40, v41

    add-float v41, v36, v16

    add-float v42, v35, v15

    sub-float v41, v41, v42

    div-float v21, v40, v41

    .line 2850
    .restart local v21    # "sa":F
    cmpg-float v40, v21, v20

    if-gez v40, :cond_1a

    .line 2851
    move/from16 v20, v21

    .line 2857
    .end local v21    # "sa":F
    :cond_14
    :goto_e
    sub-float v40, v36, v16

    sub-float v41, v35, v15

    sub-float v40, v40, v41

    const/16 v41, 0x0

    cmpl-float v40, v40, v41

    if-eqz v40, :cond_15

    .line 2858
    iget v0, v5, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    move/from16 v40, v0

    sub-float v41, v35, v15

    sub-float v40, v40, v41

    sub-float v41, v36, v16

    sub-float v42, v35, v15

    sub-float v41, v41, v42

    div-float v21, v40, v41

    .line 2859
    .restart local v21    # "sa":F
    cmpg-float v40, v21, v20

    if-gez v40, :cond_1b

    .line 2860
    move/from16 v20, v21

    .line 2866
    .end local v21    # "sa":F
    :cond_15
    :goto_f
    cmpg-float v40, v15, v16

    if-gez v40, :cond_1c

    .line 2867
    cmpg-float v40, v20, v23

    if-gez v40, :cond_16

    .line 2868
    move/from16 v20, v23

    .line 2876
    :cond_16
    :goto_10
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getExtend0()Z

    move-result v40

    if-nez v40, :cond_17

    const/16 v40, 0x0

    cmpg-float v40, v20, v40

    if-gez v40, :cond_17

    .line 2877
    const/16 v20, 0x0

    .line 2879
    :cond_17
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxRadialShading;->getExtend1()Z

    move-result v40

    if-nez v40, :cond_3

    const/high16 v40, 0x3f800000    # 1.0f

    cmpl-float v40, v19, v40

    if-lez v40, :cond_3

    .line 2880
    const/high16 v19, 0x3f800000    # 1.0f

    goto/16 :goto_3

    .line 2834
    .restart local v21    # "sa":F
    :cond_18
    cmpl-float v40, v21, v19

    if-lez v40, :cond_12

    .line 2835
    move/from16 v19, v21

    goto/16 :goto_c

    .line 2843
    :cond_19
    cmpl-float v40, v21, v19

    if-lez v40, :cond_13

    .line 2844
    move/from16 v19, v21

    goto :goto_d

    .line 2852
    :cond_1a
    cmpl-float v40, v21, v19

    if-lez v40, :cond_14

    .line 2853
    move/from16 v19, v21

    goto :goto_e

    .line 2861
    :cond_1b
    cmpl-float v40, v21, v19

    if-lez v40, :cond_15

    .line 2862
    move/from16 v19, v21

    goto :goto_f

    .line 2870
    .end local v21    # "sa":F
    :cond_1c
    cmpl-float v40, v15, v16

    if-lez v40, :cond_16

    .line 2871
    cmpl-float v40, v19, v23

    if-lez v40, :cond_16

    .line 2872
    move/from16 v19, v23

    goto :goto_10

    .line 2902
    .restart local v8    # "ctm":[F
    .restart local v24    # "t":F
    :cond_1d
    mul-float v24, v24, v16

    goto/16 :goto_4

    .line 2907
    :cond_1e
    const-wide v40, 0x400921fb54442d18L    # Math.PI

    const-wide/high16 v42, 0x3ff0000000000000L    # 1.0

    const-wide v44, 0x3fb999999999999aL    # 0.1

    move/from16 v0, v24

    float-to-double v0, v0

    move-wide/from16 v46, v0

    div-double v44, v44, v46

    sub-double v42, v42, v44

    invoke-static/range {v42 .. v43}, Ljava/lang/Math;->acos(D)D

    move-result-wide v42

    div-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-int v13, v0

    .line 2908
    .restart local v13    # "n":I
    const/16 v40, 0x3

    move/from16 v0, v40

    if-ge v13, v0, :cond_1f

    .line 2909
    const/4 v13, 0x3

    .line 2910
    goto/16 :goto_5

    :cond_1f
    const/16 v40, 0xc8

    move/from16 v0, v40

    if-le v13, v0, :cond_7

    .line 2911
    const/16 v13, 0xc8

    goto/16 :goto_5

    .line 2924
    .restart local v10    # "ia":I
    .restart local v17    # "ra":F
    .restart local v21    # "sa":F
    .restart local v27    # "ta":F
    .restart local v32    # "xa":F
    .restart local v37    # "ya":F
    :cond_20
    cmpl-float v40, v27, v26

    if-lez v40, :cond_21

    .line 2925
    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    .line 2926
    .restart local v6    # "colorA":Lcom/cerience/reader/pdf/GfxColor;
    goto/16 :goto_6

    .line 2927
    .end local v6    # "colorA":Lcom/cerience/reader/pdf/GfxColor;
    :cond_21
    move/from16 v0, v27

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    .line 2931
    .restart local v6    # "colorA":Lcom/cerience/reader/pdf/GfxColor;
    goto/16 :goto_6

    .line 2939
    :cond_22
    const/16 v11, 0x40

    .line 2940
    .local v11, "ib":I
    move/from16 v22, v19

    .line 2941
    .local v22, "sb":F
    sub-float v40, v26, v25

    mul-float v40, v40, v22

    add-float v28, v25, v40

    .line 2942
    .local v28, "tb":F
    cmpg-float v40, v28, v25

    if-gez v40, :cond_24

    .line 2943
    move/from16 v0, v25

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v7

    .line 2949
    .local v7, "colorB":Lcom/cerience/reader/pdf/GfxColor;
    :goto_11
    sub-int v40, v11, v10

    const/16 v41, 0x1

    move/from16 v0, v40

    move/from16 v1, v41

    if-gt v0, v1, :cond_26

    .line 2972
    :cond_23
    sub-float v40, v31, v30

    mul-float v40, v40, v22

    add-float v33, v30, v40

    .line 2973
    .local v33, "xb":F
    sub-float v40, v36, v35

    mul-float v40, v40, v22

    add-float v38, v35, v40

    .line 2974
    .local v38, "yb":F
    sub-float v40, v16, v15

    mul-float v40, v40, v22

    add-float v18, v15, v40

    .line 2977
    .local v18, "rb":F
    const/4 v12, 0x0

    .restart local v12    # "k":I
    :goto_12
    if-lt v12, v14, :cond_2c

    .line 2980
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move-object/from16 v0, v40

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 2981
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    invoke-virtual/range {v40 .. v41}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2983
    if-eqz v9, :cond_2f

    .line 2986
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    add-float v41, v32, v17

    move-object/from16 v0, v40

    move/from16 v1, v41

    move/from16 v2, v37

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 2987
    const/4 v12, 0x1

    :goto_13
    if-lt v12, v13, :cond_2d

    .line 2991
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 2994
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    add-float v41, v33, v18

    move-object/from16 v0, v40

    move/from16 v1, v41

    move/from16 v2, v38

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 2995
    const/4 v12, 0x1

    :goto_14
    if-lt v12, v13, :cond_2e

    .line 2999
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3031
    :goto_15
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v40, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v41, v0

    const/16 v42, 0x0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 3032
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 3035
    move v10, v11

    .line 3036
    move/from16 v21, v22

    .line 3037
    move/from16 v27, v28

    .line 3038
    move/from16 v32, v33

    .line 3039
    move/from16 v37, v38

    .line 3040
    move/from16 v17, v18

    .line 3041
    move-object v6, v7

    goto/16 :goto_6

    .line 2944
    .end local v7    # "colorB":Lcom/cerience/reader/pdf/GfxColor;
    .end local v12    # "k":I
    .end local v18    # "rb":F
    .end local v33    # "xb":F
    .end local v38    # "yb":F
    :cond_24
    cmpl-float v40, v28, v26

    if-lez v40, :cond_25

    .line 2945
    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v7

    .line 2946
    .restart local v7    # "colorB":Lcom/cerience/reader/pdf/GfxColor;
    goto/16 :goto_11

    .line 2947
    .end local v7    # "colorB":Lcom/cerience/reader/pdf/GfxColor;
    :cond_25
    move/from16 v0, v28

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v7

    .line 2949
    .restart local v7    # "colorB":Lcom/cerience/reader/pdf/GfxColor;
    goto/16 :goto_11

    .line 2950
    :cond_26
    const/4 v12, 0x0

    .restart local v12    # "k":I
    :goto_16
    if-lt v12, v14, :cond_29

    .line 2955
    :cond_27
    if-ne v12, v14, :cond_28

    const/16 v40, 0x40

    move/from16 v0, v40

    if-lt v11, v0, :cond_23

    .line 2958
    :cond_28
    add-int v40, v10, v11

    div-int/lit8 v11, v40, 0x2

    .line 2959
    int-to-float v0, v11

    move/from16 v40, v0

    const/high16 v41, 0x42800000    # 64.0f

    div-float v40, v40, v41

    sub-float v41, v19, v20

    mul-float v40, v40, v41

    add-float v22, v20, v40

    .line 2960
    sub-float v40, v26, v25

    mul-float v40, v40, v22

    add-float v28, v25, v40

    .line 2961
    cmpg-float v40, v28, v25

    if-gez v40, :cond_2a

    .line 2962
    move/from16 v0, v25

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v7

    .line 2963
    goto/16 :goto_11

    .line 2951
    :cond_29
    iget-object v0, v7, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v40, v0

    aget v40, v40, v12

    iget-object v0, v6, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v41, v0

    aget v41, v41, v12

    sub-int v40, v40, v41

    invoke-static/range {v40 .. v40}, Ljava/lang/Math;->abs(I)I

    move-result v40

    sget v41, Lcom/cerience/reader/pdf/Gfx;->radialColorDelta:I

    move/from16 v0, v40

    move/from16 v1, v41

    if-gt v0, v1, :cond_27

    .line 2950
    add-int/lit8 v12, v12, 0x1

    goto :goto_16

    .line 2963
    :cond_2a
    cmpl-float v40, v28, v26

    if-lez v40, :cond_2b

    .line 2964
    move/from16 v0, v26

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v7

    .line 2965
    goto/16 :goto_11

    .line 2967
    :cond_2b
    move/from16 v0, v28

    float-to-double v0, v0

    move-wide/from16 v40, v0

    move-object/from16 v0, p1

    move-wide/from16 v1, v40

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxRadialShading;->getColor(D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v7

    goto/16 :goto_11

    .line 2978
    .restart local v18    # "rb":F
    .restart local v33    # "xb":F
    .restart local v38    # "yb":F
    :cond_2c
    iget-object v0, v6, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v40, v0

    iget-object v0, v6, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v41, v0

    aget v41, v41, v12

    iget-object v0, v7, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v42, v0

    aget v42, v42, v12

    add-int v41, v41, v42

    div-int/lit8 v41, v41, 0x2

    aput v41, v40, v12

    .line 2977
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_12

    .line 2988
    :cond_2d
    int-to-float v0, v12

    move/from16 v40, v0

    int-to-float v0, v13

    move/from16 v41, v0

    div-float v40, v40, v41

    const/high16 v41, 0x40000000    # 2.0f

    mul-float v40, v40, v41

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x400921fb54442d18L    # Math.PI

    mul-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 2989
    .local v4, "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2987
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_13

    .line 2996
    .end local v4    # "angle":F
    :cond_2e
    int-to-float v0, v12

    move/from16 v40, v0

    int-to-float v0, v13

    move/from16 v41, v0

    div-float v40, v40, v41

    move/from16 v0, v40

    neg-float v0, v0

    move/from16 v40, v0

    const/high16 v41, 0x40000000    # 2.0f

    mul-float v40, v40, v41

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x400921fb54442d18L    # Math.PI

    mul-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 2997
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v33

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v18

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v38

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v18

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2995
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_14

    .line 3004
    .end local v4    # "angle":F
    :cond_2f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    add-float v45, v3, v29

    move/from16 v0, v45

    float-to-double v0, v0

    move-wide/from16 v45, v0

    const-wide v47, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v45, v45, v47

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    .line 3005
    add-float v46, v3, v29

    move/from16 v0, v46

    float-to-double v0, v0

    move-wide/from16 v46, v0

    const-wide v48, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v46, v46, v48

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    .line 3004
    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3006
    const/4 v12, 0x0

    :goto_17
    if-lt v12, v13, :cond_30

    .line 3010
    const/4 v12, 0x0

    :goto_18
    if-lt v12, v13, :cond_31

    .line 3014
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3017
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    add-float v45, v3, v29

    move/from16 v0, v45

    float-to-double v0, v0

    move-wide/from16 v45, v0

    const-wide v47, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v45, v45, v47

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    .line 3018
    add-float v46, v3, v29

    move/from16 v0, v46

    float-to-double v0, v0

    move-wide/from16 v46, v0

    const-wide v48, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v46, v46, v48

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    .line 3017
    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3019
    const/4 v12, 0x0

    :goto_19
    if-lt v12, v13, :cond_32

    .line 3023
    const/4 v12, 0x0

    :goto_1a
    if-lt v12, v13, :cond_33

    .line 3027
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    invoke-virtual/range {v40 .. v40}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    goto/16 :goto_15

    .line 3007
    :cond_30
    add-float v40, v3, v29

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v40, v40, v42

    int-to-float v0, v12

    move/from16 v42, v0

    int-to-float v0, v13

    move/from16 v43, v0

    div-float v42, v42, v43

    move/from16 v0, v42

    float-to-double v0, v0

    move-wide/from16 v42, v0

    const/high16 v44, 0x40000000    # 2.0f

    mul-float v44, v44, v29

    move/from16 v0, v44

    float-to-double v0, v0

    move-wide/from16 v44, v0

    const-wide v46, 0x400921fb54442d18L    # Math.PI

    add-double v44, v44, v46

    mul-double v42, v42, v44

    sub-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 3008
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v33

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v18

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v38

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v18

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3006
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_17

    .line 3011
    .end local v4    # "angle":F
    :cond_31
    sub-float v40, v3, v29

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v40, v40, v42

    int-to-double v0, v12

    move-wide/from16 v42, v0

    int-to-double v0, v13

    move-wide/from16 v44, v0

    div-double v42, v42, v44

    const/high16 v44, 0x40000000    # 2.0f

    mul-float v44, v44, v29

    move/from16 v0, v44

    float-to-double v0, v0

    move-wide/from16 v44, v0

    const-wide v46, 0x400921fb54442d18L    # Math.PI

    sub-double v44, v44, v46

    mul-double v42, v42, v44

    add-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 3012
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3010
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_18

    .line 3020
    .end local v4    # "angle":F
    :cond_32
    add-float v40, v3, v29

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v40, v40, v42

    int-to-float v0, v12

    move/from16 v42, v0

    int-to-float v0, v13

    move/from16 v43, v0

    div-float v42, v42, v43

    move/from16 v0, v42

    float-to-double v0, v0

    move-wide/from16 v42, v0

    const/high16 v44, -0x40000000    # -2.0f

    mul-float v44, v44, v29

    move/from16 v0, v44

    float-to-double v0, v0

    move-wide/from16 v44, v0

    const-wide v46, 0x400921fb54442d18L    # Math.PI

    add-double v44, v44, v46

    mul-double v42, v42, v44

    add-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 3021
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v33

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v18

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v38

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v18

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3019
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_19

    .line 3024
    .end local v4    # "angle":F
    :cond_33
    sub-float v40, v3, v29

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double v40, v40, v42

    int-to-double v0, v12

    move-wide/from16 v42, v0

    int-to-double v0, v13

    move-wide/from16 v44, v0

    div-double v42, v42, v44

    const/high16 v44, 0x40000000    # 2.0f

    mul-float v44, v44, v29

    move/from16 v0, v44

    float-to-double v0, v0

    move-wide/from16 v44, v0

    const-wide v46, 0x400921fb54442d18L    # Math.PI

    add-double v44, v44, v46

    mul-double v42, v42, v44

    add-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 3025
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3023
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_1a

    .line 3053
    .end local v4    # "angle":F
    .end local v7    # "colorB":Lcom/cerience/reader/pdf/GfxColor;
    .end local v11    # "ib":I
    .end local v12    # "k":I
    .end local v18    # "rb":F
    .end local v22    # "sb":F
    .end local v28    # "tb":F
    .end local v33    # "xb":F
    .end local v38    # "yb":F
    :cond_34
    move/from16 v27, v26

    .line 3054
    move/from16 v17, v16

    .line 3055
    move/from16 v32, v31

    .line 3056
    move/from16 v37, v36

    goto/16 :goto_7

    .line 3063
    .restart local v12    # "k":I
    :cond_35
    int-to-float v0, v12

    move/from16 v40, v0

    int-to-float v0, v13

    move/from16 v41, v0

    div-float v40, v40, v41

    const/high16 v41, 0x40000000    # 2.0f

    mul-float v40, v40, v41

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x400921fb54442d18L    # Math.PI

    mul-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 3064
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3062
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_8

    .line 3079
    .end local v4    # "angle":F
    .end local v12    # "k":I
    :cond_36
    move/from16 v27, v26

    .line 3080
    move/from16 v17, v16

    .line 3081
    move/from16 v32, v31

    .line 3082
    move/from16 v37, v36

    goto/16 :goto_9

    .line 3094
    .restart local v12    # "k":I
    :cond_37
    int-to-float v0, v12

    move/from16 v40, v0

    int-to-float v0, v13

    move/from16 v41, v0

    div-float v40, v40, v41

    const/high16 v41, 0x40000000    # 2.0f

    mul-float v40, v40, v41

    move/from16 v0, v40

    float-to-double v0, v0

    move-wide/from16 v40, v0

    const-wide v42, 0x400921fb54442d18L    # Math.PI

    mul-double v40, v40, v42

    move-wide/from16 v0, v40

    double-to-float v4, v0

    .line 3095
    .restart local v4    # "angle":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v40, v0

    move/from16 v0, v32

    float-to-double v0, v0

    move-wide/from16 v41, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v43, v0

    float-to-double v0, v4

    move-wide/from16 v45, v0

    invoke-static/range {v45 .. v46}, Ljava/lang/Math;->cos(D)D

    move-result-wide v45

    mul-double v43, v43, v45

    add-double v41, v41, v43

    move-wide/from16 v0, v41

    double-to-float v0, v0

    move/from16 v41, v0

    move/from16 v0, v37

    float-to-double v0, v0

    move-wide/from16 v42, v0

    move/from16 v0, v17

    float-to-double v0, v0

    move-wide/from16 v44, v0

    float-to-double v0, v4

    move-wide/from16 v46, v0

    invoke-static/range {v46 .. v47}, Ljava/lang/Math;->sin(D)D

    move-result-wide v46

    mul-double v44, v44, v46

    add-double v42, v42, v44

    move-wide/from16 v0, v42

    double-to-float v0, v0

    move/from16 v42, v0

    invoke-virtual/range {v40 .. v42}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3093
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_a
.end method

.method private doShowText(Ljava/lang/String;)V
    .locals 33
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 3703
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v17

    .line 3704
    .local v17, "font":Lcom/cerience/reader/pdf/GfxFont;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v18

    .line 3705
    .local v18, "fontSize":F
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/GfxFont;->getWMode()I

    move-result v31

    .line 3707
    .local v31, "wMode":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/OutputDev;->useDrawChar()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 3708
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    invoke-virtual {v4, v5, v0}, Lcom/cerience/reader/pdf/OutputDev;->beginString(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/String;)V

    .line 3712
    :cond_0
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/GfxFont;->getType()I

    move-result v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_3

    .line 3713
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/Gfx;->doShowTextType3(Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFont;)V

    .line 3764
    :cond_1
    :goto_0
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/OutputDev;->useDrawChar()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 3765
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->endString(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3767
    :cond_2
    return-void

    .line 3715
    :cond_3
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/OutputDev;->useDrawChar()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 3716
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getRise()F

    move-result v25

    .line 3717
    .local v25, "riseY":F
    const/16 v19, 0x0

    .line 3718
    .local v19, "i":I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v20

    .line 3719
    .local v20, "len":I
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getCurX()F

    move-result v26

    .line 3720
    .local v26, "startPointX":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getCurY()F

    move-result v27

    .line 3721
    .local v27, "startPointY":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getTextMat()[F

    move-result-object v30

    .line 3722
    .local v30, "textMat":[F
    const/16 v22, 0x0

    .local v22, "offsetY":F
    move/from16 v21, v22

    .line 3723
    .local v21, "offsetX":F
    :goto_1
    if-gtz v20, :cond_4

    .line 3758
    const/4 v4, 0x0

    aget v4, v30, v4

    mul-float v4, v4, v21

    const/4 v5, 0x2

    aget v5, v30, v5

    mul-float v5, v5, v22

    add-float v28, v4, v5

    .line 3759
    .local v28, "tOffsetX":F
    const/4 v4, 0x1

    aget v4, v30, v4

    mul-float v4, v4, v21

    const/4 v5, 0x3

    aget v5, v30, v5

    mul-float v5, v5, v22

    add-float v29, v4, v5

    .line 3760
    .local v29, "tOffsetY":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v28

    move/from16 v1, v29

    invoke-virtual {v4, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->shift(FF)V

    goto :goto_0

    .line 3724
    .end local v28    # "tOffsetX":F
    .end local v29    # "tOffsetY":F
    :cond_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    move/from16 v2, v19

    move/from16 v3, v20

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxFont;->getNextChar(Lcom/cerience/reader/pdf/GfxFontChar;Ljava/lang/String;II)V

    .line 3725
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->uLen:I

    if-nez v4, :cond_5

    .line 3726
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget-object v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    const/4 v5, 0x0

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v6, v6, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    aput v6, v4, v5

    .line 3727
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    const/4 v5, 0x1

    iput v5, v4, Lcom/cerience/reader/pdf/GfxFontChar;->uLen:I

    .line 3729
    :cond_5
    if-eqz v31, :cond_7

    .line 3730
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->dx:I

    int-to-float v4, v4

    mul-float v4, v4, v18

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v15, v4, v5

    .line 3731
    .local v15, "dx":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->dy:I

    int-to-float v4, v4

    mul-float v4, v4, v18

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getCharSpace()F

    move-result v5

    add-float v16, v4, v5

    .line 3732
    .local v16, "dy":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_6

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_6

    .line 3733
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getWordSpace()F

    move-result v4

    add-float v16, v16, v4

    .line 3743
    :cond_6
    :goto_2
    const/4 v4, 0x0

    aget v4, v30, v4

    mul-float/2addr v4, v15

    const/4 v5, 0x2

    aget v5, v30, v5

    mul-float v5, v5, v16

    add-float v8, v4, v5

    .line 3744
    .local v8, "tdX":F
    const/4 v4, 0x1

    aget v4, v30, v4

    mul-float/2addr v4, v15

    const/4 v5, 0x3

    aget v5, v30, v5

    mul-float v5, v5, v16

    add-float v9, v4, v5

    .line 3745
    .local v9, "tdY":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->originX:I

    int-to-float v4, v4

    mul-float v4, v4, v18

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v23, v4, v5

    .line 3746
    .local v23, "originX":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->originY:I

    int-to-float v4, v4

    mul-float v4, v4, v18

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v24, v4, v5

    .line 3747
    .local v24, "originY":F
    const/4 v4, 0x0

    aget v4, v30, v4

    mul-float v4, v4, v23

    const/4 v5, 0x2

    aget v5, v30, v5

    mul-float v5, v5, v24

    add-float v10, v4, v5

    .line 3748
    .local v10, "tOriginX":F
    const/4 v4, 0x1

    aget v4, v30, v4

    mul-float v4, v4, v23

    const/4 v5, 0x3

    aget v5, v30, v5

    mul-float v5, v5, v24

    add-float v11, v4, v5

    .line 3749
    .local v11, "tOriginY":F
    const/4 v4, 0x0

    aget v4, v30, v4

    mul-float v4, v4, v21

    const/4 v5, 0x2

    aget v5, v30, v5

    add-float v6, v22, v25

    mul-float/2addr v5, v6

    add-float v28, v4, v5

    .line 3750
    .restart local v28    # "tOffsetX":F
    const/4 v4, 0x1

    aget v4, v30, v4

    mul-float v4, v4, v21

    const/4 v5, 0x3

    aget v5, v30, v5

    add-float v6, v22, v25

    mul-float/2addr v5, v6

    add-float v29, v4, v5

    .line 3752
    .restart local v29    # "tOffsetY":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    add-float v6, v26, v28

    add-float v7, v27, v29

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v12, v12, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    int-to-char v12, v12

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v13, v13, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget-object v14, v14, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    const/16 v32, 0x0

    aget v14, v14, v32

    int-to-char v14, v14

    invoke-virtual/range {v4 .. v14}, Lcom/cerience/reader/pdf/OutputDev;->drawChar(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC)V

    .line 3753
    add-float v21, v21, v15

    .line 3754
    add-float v22, v22, v16

    .line 3755
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    add-int v19, v19, v4

    .line 3756
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    sub-int v20, v20, v4

    goto/16 :goto_1

    .line 3736
    .end local v8    # "tdX":F
    .end local v9    # "tdY":F
    .end local v10    # "tOriginX":F
    .end local v11    # "tOriginY":F
    .end local v15    # "dx":F
    .end local v16    # "dy":F
    .end local v23    # "originX":F
    .end local v24    # "originY":F
    .end local v28    # "tOffsetX":F
    .end local v29    # "tOffsetY":F
    :cond_7
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->dx:I

    int-to-float v4, v4

    mul-float v4, v4, v18

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getCharSpace()F

    move-result v5

    add-float v15, v4, v5

    .line 3737
    .restart local v15    # "dx":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_8

    move-object/from16 v0, p1

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_8

    .line 3738
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getWordSpace()F

    move-result v4

    add-float/2addr v15, v4

    .line 3740
    :cond_8
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getHorizScaling()F

    move-result v4

    mul-float/2addr v15, v4

    .line 3741
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->dy:I

    int-to-float v4, v4

    mul-float v4, v4, v18

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v16, v4, v5

    .restart local v16    # "dy":F
    goto/16 :goto_2
.end method

.method private doShowTextType3(Ljava/lang/String;Lcom/cerience/reader/pdf/GfxFont;)V
    .locals 28
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "font"    # Lcom/cerience/reader/pdf/GfxFont;

    .prologue
    .line 3777
    const/4 v4, 0x6

    new-array v0, v4, [F

    move-object/from16 v25, v0

    .line 3778
    .local v25, "oldCTM":[F
    const/4 v4, 0x6

    new-array v15, v4, [F

    .line 3785
    .local v15, "newCTM":[F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v19

    .line 3786
    .local v19, "fontSize":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v24

    .line 3787
    .local v24, "mat":[F
    const/16 v20, 0x0

    .local v20, "i":I
    :goto_0
    const/4 v4, 0x6

    move/from16 v0, v20

    if-lt v0, v4, :cond_0

    .line 3791
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getTextMat()[F

    move-result-object v24

    .line 3792
    const/4 v4, 0x0

    const/4 v5, 0x0

    aget v5, v24, v5

    const/4 v8, 0x0

    aget v8, v25, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x1

    aget v8, v24, v8

    const/4 v9, 0x2

    aget v9, v25, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3793
    const/4 v4, 0x1

    const/4 v5, 0x0

    aget v5, v24, v5

    const/4 v8, 0x1

    aget v8, v25, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x1

    aget v8, v24, v8

    const/4 v9, 0x3

    aget v9, v25, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3794
    const/4 v4, 0x2

    const/4 v5, 0x2

    aget v5, v24, v5

    const/4 v8, 0x0

    aget v8, v25, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x3

    aget v8, v24, v8

    const/4 v9, 0x2

    aget v9, v25, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3795
    const/4 v4, 0x3

    const/4 v5, 0x2

    aget v5, v24, v5

    const/4 v8, 0x1

    aget v8, v25, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x3

    aget v8, v24, v8

    const/4 v9, 0x3

    aget v9, v25, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3797
    const/4 v4, 0x0

    const/4 v5, 0x0

    aget v5, v15, v5

    mul-float v5, v5, v19

    aput v5, v15, v4

    .line 3798
    const/4 v4, 0x1

    const/4 v5, 0x1

    aget v5, v15, v5

    mul-float v5, v5, v19

    aput v5, v15, v4

    .line 3799
    const/4 v4, 0x2

    const/4 v5, 0x2

    aget v5, v15, v5

    mul-float v5, v5, v19

    aput v5, v15, v4

    .line 3800
    const/4 v4, 0x3

    const/4 v5, 0x3

    aget v5, v15, v5

    mul-float v5, v5, v19

    aput v5, v15, v4

    .line 3801
    const/4 v4, 0x0

    const/4 v5, 0x0

    aget v5, v15, v5

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxState;->getHorizScaling()F

    move-result v8

    mul-float/2addr v5, v8

    aput v5, v15, v4

    .line 3802
    const/4 v4, 0x2

    const/4 v5, 0x2

    aget v5, v15, v5

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxState;->getHorizScaling()F

    move-result v8

    mul-float/2addr v5, v8

    aput v5, v15, v4

    .line 3804
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/GfxFont;->getFontMatrix()[F

    move-result-object v18

    .line 3805
    .local v18, "fmat":[F
    const/4 v4, 0x0

    const/4 v5, 0x0

    aget v5, v18, v5

    const/4 v8, 0x0

    aget v8, v15, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x1

    aget v8, v18, v8

    const/4 v9, 0x2

    aget v9, v15, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3806
    const/4 v4, 0x1

    const/4 v5, 0x0

    aget v5, v18, v5

    const/4 v8, 0x1

    aget v8, v15, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x1

    aget v8, v18, v8

    const/4 v9, 0x3

    aget v9, v15, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3807
    const/4 v4, 0x2

    const/4 v5, 0x2

    aget v5, v18, v5

    const/4 v8, 0x0

    aget v8, v15, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x3

    aget v8, v18, v8

    const/4 v9, 0x2

    aget v9, v15, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3808
    const/4 v4, 0x3

    const/4 v5, 0x2

    aget v5, v18, v5

    const/4 v8, 0x1

    aget v8, v15, v8

    mul-float/2addr v5, v8

    const/4 v8, 0x3

    aget v8, v18, v8

    const/4 v9, 0x3

    aget v9, v15, v9

    mul-float/2addr v8, v9

    add-float/2addr v5, v8

    aput v5, v15, v4

    .line 3810
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    invoke-virtual {v4, v5, v0}, Lcom/cerience/reader/pdf/OutputDev;->beginString(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/String;)V

    .line 3811
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getCurX()F

    move-result v6

    .line 3812
    .local v6, "curX":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getCurY()F

    move-result v7

    .line 3813
    .local v7, "curY":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getLineX()F

    move-result v22

    .line 3814
    .local v22, "lineX":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getLineY()F

    move-result v23

    .line 3815
    .local v23, "lineY":F
    const/16 v20, 0x0

    .line 3816
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v21

    .line 3817
    .local v21, "len":I
    :goto_1
    if-gtz v21, :cond_1

    .line 3835
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->endString(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3836
    return-void

    .line 3788
    .end local v6    # "curX":F
    .end local v7    # "curY":F
    .end local v18    # "fmat":[F
    .end local v21    # "len":I
    .end local v22    # "lineX":F
    .end local v23    # "lineY":F
    :cond_0
    aget v4, v24, v20

    aput v4, v25, v20

    .line 3787
    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_0

    .line 3818
    .restart local v6    # "curX":F
    .restart local v7    # "curY":F
    .restart local v18    # "fmat":[F
    .restart local v21    # "len":I
    .restart local v22    # "lineX":F
    .restart local v23    # "lineY":F
    :cond_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    move-object/from16 v0, p2

    move-object/from16 v1, p1

    move/from16 v2, v20

    move/from16 v3, v21

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/cerience/reader/pdf/GfxFont;->getNextChar(Lcom/cerience/reader/pdf/GfxFontChar;Ljava/lang/String;II)V

    .line 3819
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->dx:I

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v5

    mul-float/2addr v4, v5

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getCharSpace()F

    move-result v5

    add-float v16, v4, v5

    .line 3820
    .local v16, "dx":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    move-object/from16 v0, p1

    move/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-ne v4, v5, :cond_2

    .line 3821
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getWordSpace()F

    move-result v4

    add-float v16, v16, v4

    .line 3823
    :cond_2
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getHorizScaling()F

    move-result v4

    mul-float v16, v16, v4

    .line 3824
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->dy:I

    int-to-float v4, v4

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v5

    mul-float/2addr v4, v5

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float v17, v4, v5

    .line 3825
    .local v17, "dy":F
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v4, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textTransformDelta(FF)Lcom/cerience/reader/pdf/FPoint;

    move-result-object v26

    .line 3827
    .local v26, "td":Lcom/cerience/reader/pdf/FPoint;
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v26

    iget v8, v0, Lcom/cerience/reader/pdf/FPoint;->x:F

    move-object/from16 v0, v26

    iget v9, v0, Lcom/cerience/reader/pdf/FPoint;->y:F

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v12, v12, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    int-to-char v12, v12

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v13, v13, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget-object v14, v14, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    const/16 v27, 0x0

    aget v14, v14, v27

    int-to-char v14, v14

    invoke-virtual/range {v4 .. v15}, Lcom/cerience/reader/pdf/OutputDev;->drawCharType3(Lcom/cerience/reader/pdf/GfxState;FFFFFFCIC[F)V

    .line 3828
    move-object/from16 v0, v26

    iget v4, v0, Lcom/cerience/reader/pdf/FPoint;->x:F

    add-float/2addr v6, v4

    .line 3829
    move-object/from16 v0, v26

    iget v4, v0, Lcom/cerience/reader/pdf/FPoint;->y:F

    add-float/2addr v7, v4

    .line 3830
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v6, v7}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3831
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v22

    move/from16 v1, v23

    invoke-virtual {v4, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textSetPos(FF)V

    .line 3832
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    add-int v20, v20, v4

    .line 3833
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->gfxFontChar:Lcom/cerience/reader/pdf/GfxFontChar;

    iget v4, v4, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    sub-int v21, v21, v4

    goto/16 :goto_1
.end method

.method private doSoftMask(Ljava/lang/Object;ZLcom/cerience/reader/pdf/GfxColorSpace;ZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 18
    .param p1, "str"    # Ljava/lang/Object;
    .param p2, "alpha"    # Z
    .param p3, "blendingColorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p4, "isolated"    # Z
    .param p5, "knockout"    # Z
    .param p6, "transferFunc"    # Lcom/cerience/reader/pdf/Function;
    .param p7, "backdropColor"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 1228
    const/4 v1, 0x6

    new-array v4, v1, [F

    .line 1229
    .local v4, "m":[F
    const/4 v1, 0x4

    new-array v5, v1, [F

    .line 1234
    .local v5, "bbox":[F
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    const/16 v2, 0x14

    if-le v1, v2, :cond_0

    .line 1287
    :goto_0
    return-void

    :cond_0
    move-object/from16 v1, p1

    .line 1239
    check-cast v1, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v14

    .line 1242
    .local v14, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v1, "/FormType"

    invoke-virtual {v14, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 1243
    .local v16, "obj1":Ljava/lang/Object;
    if-eqz v16, :cond_2

    .line 1244
    move-object/from16 v0, v16

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    check-cast v16, Ljava/lang/Integer;

    .end local v16    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    .line 1245
    :cond_1
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v1

    const-string v2, "Unknown form type"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1249
    :cond_2
    const-string v1, "/BBox"

    invoke-virtual {v14, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 1250
    .restart local v16    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v16

    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v1, :cond_3

    .line 1251
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v1

    const-string v2, "Bad form bounding box"

    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1254
    :cond_3
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_1
    const/4 v1, 0x4

    if-lt v15, v1, :cond_4

    .line 1263
    const-string v1, "/Matrix"

    invoke-virtual {v14, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 1264
    move-object/from16 v0, v16

    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v1, :cond_8

    .line 1265
    const/4 v15, 0x0

    :goto_2
    const/4 v1, 0x6

    if-lt v15, v1, :cond_6

    .line 1278
    :goto_3
    const-string v1, "/Resources"

    invoke-virtual {v14, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .line 1279
    move-object/from16 v0, v16

    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v1, :cond_9

    check-cast v16, Lcom/cerience/reader/pdf/PDFDict;

    .end local v16    # "obj1":Ljava/lang/Object;
    move-object/from16 v3, v16

    .line 1282
    .local v3, "resDict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_4
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    move-object/from16 v2, p1

    .line 1283
    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move-object/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p2

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    invoke-virtual/range {v1 .. v13}, Lcom/cerience/reader/pdf/Gfx;->doForm1(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFDict;[F[FZZLcom/cerience/reader/pdf/GfxColorSpace;ZZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1286
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    add-int/lit8 v1, v1, -0x1

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    goto/16 :goto_0

    .end local v3    # "resDict":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v16    # "obj1":Ljava/lang/Object;
    :cond_4
    move-object/from16 v1, v16

    .line 1255
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v1, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .line 1256
    .local v17, "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_5

    .line 1257
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v1

    aput v1, v5, v15

    .line 1254
    :cond_5
    add-int/lit8 v15, v15, 0x1

    goto :goto_1

    :cond_6
    move-object/from16 v1, v16

    .line 1266
    check-cast v1, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v1, v15}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v17

    .line 1267
    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_7

    .line 1268
    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v1

    aput v1, v4, v15

    .line 1265
    :cond_7
    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 1272
    :cond_8
    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v4, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput v2, v4, v1

    .line 1273
    const/4 v1, 0x2

    const/4 v2, 0x0

    aput v2, v4, v1

    const/4 v1, 0x3

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v4, v1

    .line 1274
    const/4 v1, 0x4

    const/4 v2, 0x0

    aput v2, v4, v1

    const/4 v1, 0x5

    const/4 v2, 0x0

    aput v2, v4, v1

    goto/16 :goto_3

    .line 1279
    :cond_9
    const/4 v3, 0x0

    goto :goto_4
.end method

.method private execOp(Ljava/lang/String;[Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 9
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p3, "numArgs"    # I

    .prologue
    const/16 v8, 0x2a

    const/4 v7, 0x4

    const/4 v6, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 505
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 506
    .local v0, "ch":I
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 952
    :cond_0
    :goto_0
    :sswitch_0
    return-void

    .line 509
    :pswitch_0
    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 512
    :sswitch_1
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opMoveSetShowText([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 516
    :sswitch_2
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x6

    if-ne v3, v4, :cond_0

    .line 519
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opMoveShowText([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 523
    :sswitch_3
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 530
    :sswitch_4
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_1

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 533
    :cond_1
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetStrokeGray([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 537
    :sswitch_5
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v5, :cond_0

    .line 540
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetLineCap([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 544
    :sswitch_6
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetStrokeCMYKColor([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 548
    :sswitch_7
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_2

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 551
    :cond_2
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetMiterLimit([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 555
    :sswitch_8
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opRestore([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 559
    :sswitch_9
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opStroke([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 563
    :sswitch_a
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opClip([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 567
    :sswitch_b
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opCloseFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 571
    :sswitch_c
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opCurveTo([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 575
    :sswitch_d
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x7

    if-ne v3, v4, :cond_0

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_3

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 578
    :cond_3
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetDash([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 582
    :sswitch_e
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opFill([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 586
    :sswitch_f
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_4

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 589
    :cond_4
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFillGray([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 593
    :sswitch_10
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opClosePath([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 597
    :sswitch_11
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_5

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 600
    :cond_5
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFlat([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 604
    :sswitch_12
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_6

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 607
    :cond_6
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetLineJoin([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 611
    :sswitch_13
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFillCMYKColor([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 615
    :sswitch_14
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_7

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    :cond_7
    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_8

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 618
    :cond_8
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opLineTo([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 622
    :sswitch_15
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_9

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    :cond_9
    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_a

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 625
    :cond_a
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opMoveTo([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 629
    :sswitch_16
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEndPath([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 633
    :sswitch_17
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSave([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 637
    :sswitch_18
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opCloseStroke([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 641
    :sswitch_19
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opCurveTo1([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 645
    :sswitch_1a
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_b

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 648
    :cond_b
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetLineWidth([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 652
    :sswitch_1b
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opCurveTo2([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 660
    :pswitch_1
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 661
    .local v1, "ch1":I
    sparse-switch v0, :sswitch_data_1

    goto/16 :goto_0

    .line 663
    :sswitch_1c
    const/16 v3, 0x54

    if-ne v1, v3, :cond_c

    .line 665
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opBeginText([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 666
    :cond_c
    if-ne v1, v8, :cond_d

    .line 668
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEOFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 669
    :cond_d
    const/16 v3, 0x49

    if-ne v1, v3, :cond_e

    .line 671
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opBeginImage([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 672
    :cond_e
    const/16 v3, 0x58

    if-ne v1, v3, :cond_0

    .line 674
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opBeginIgnoreUndef([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 678
    :sswitch_1d
    const/16 v3, 0x53

    if-ne v1, v3, :cond_0

    .line 680
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 683
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetStrokeColorSpace([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 687
    :sswitch_1e
    const/16 v3, 0x6f

    if-ne v1, v3, :cond_f

    .line 689
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 692
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opXObject([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 693
    :cond_f
    const/16 v3, 0x50

    if-ne v1, v3, :cond_0

    .line 695
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 698
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opMarkPoint([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 702
    :sswitch_1f
    const/16 v3, 0x54

    if-ne v1, v3, :cond_10

    .line 704
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEndText([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 705
    :cond_10
    const/16 v3, 0x49

    if-ne v1, v3, :cond_11

    .line 707
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEndImage([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 708
    :cond_11
    const/16 v3, 0x58

    if-ne v1, v3, :cond_0

    .line 710
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEndIgnoreUndef([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 714
    :sswitch_20
    const/16 v3, 0x44

    if-ne v1, v3, :cond_0

    .line 716
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opImageData([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 720
    :sswitch_21
    const/16 v3, 0x50

    if-ne v1, v3, :cond_0

    .line 722
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opMarkPoint([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 726
    :sswitch_22
    const/16 v3, 0x47

    if-ne v1, v3, :cond_0

    .line 728
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetStrokeRGBColor([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 732
    :sswitch_23
    const/16 v3, 0x43

    if-ne v1, v3, :cond_0

    .line 734
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetStrokeColor([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 738
    :sswitch_24
    sparse-switch v1, :sswitch_data_2

    goto/16 :goto_0

    .line 741
    :sswitch_25
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opTextNextLine([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 745
    :sswitch_26
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_12

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    :cond_12
    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_13

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 748
    :cond_13
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opTextMoveSet([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 752
    :sswitch_27
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x7

    if-ne v3, v4, :cond_0

    .line 755
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opShowSpaceText([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 759
    :sswitch_28
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_14

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 762
    :cond_14
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetTextLeading([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 766
    :sswitch_29
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_15

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 769
    :cond_15
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetCharSpacing([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 773
    :sswitch_2a
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_16

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    :cond_16
    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_17

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 776
    :cond_17
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opTextMove([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 780
    :sswitch_2b
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_18

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 783
    :cond_18
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFont([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 787
    :sswitch_2c
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x6

    if-ne v3, v4, :cond_0

    .line 790
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opShowText([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 794
    :sswitch_2d
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetTextMatrix([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 798
    :sswitch_2e
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v5, :cond_0

    .line 801
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetTextRender([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 805
    :sswitch_2f
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_19

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 808
    :cond_19
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetTextRise([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 812
    :sswitch_30
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_1a

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 815
    :cond_1a
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetWordSpacing([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 819
    :sswitch_31
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_1b

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 822
    :cond_1b
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetHorizScaling([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 829
    :sswitch_32
    if-ne v1, v8, :cond_0

    .line 831
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEOClip([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 835
    :sswitch_33
    if-ne v1, v8, :cond_0

    .line 837
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opCloseEOFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 841
    :sswitch_34
    const/16 v3, 0x6d

    if-ne v1, v3, :cond_1c

    .line 843
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opConcat([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 844
    :cond_1c
    const/16 v3, 0x73

    if-ne v1, v3, :cond_0

    .line 846
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 849
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFillColorSpace([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 853
    :sswitch_35
    const/16 v3, 0x30

    if-ne v1, v3, :cond_1f

    .line 855
    if-ne p3, v6, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_1d

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    :cond_1d
    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v5, :cond_1e

    aget-object v3, p2, v5

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v6, :cond_0

    .line 858
    :cond_1e
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetCharWidth([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 859
    :cond_1f
    const/16 v3, 0x31

    if-ne v1, v3, :cond_0

    .line 861
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetCacheDevice([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 865
    :sswitch_36
    if-ne v1, v8, :cond_0

    .line 867
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opEOFill([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 871
    :sswitch_37
    const/16 v3, 0x73

    if-ne v1, v3, :cond_0

    .line 873
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 876
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetExtGState([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 880
    :sswitch_38
    const/16 v3, 0x65

    if-ne v1, v3, :cond_20

    .line 882
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opRectangle([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 883
    :cond_20
    const/16 v3, 0x67

    if-ne v1, v3, :cond_21

    .line 885
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFillRGBColor([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 886
    :cond_21
    const/16 v3, 0x69

    if-ne v1, v3, :cond_0

    .line 888
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 891
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetRenderingIntent([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 895
    :sswitch_39
    const/16 v3, 0x63

    if-ne v1, v3, :cond_22

    .line 897
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFillColor([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 898
    :cond_22
    const/16 v3, 0x68

    if-ne v1, v3, :cond_0

    .line 900
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-ne v3, v7, :cond_0

    .line 903
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opShFill([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 912
    .end local v1    # "ch1":I
    :pswitch_2
    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 913
    .restart local v1    # "ch1":I
    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 914
    .local v2, "ch2":I
    sparse-switch v0, :sswitch_data_3

    goto/16 :goto_0

    .line 916
    :sswitch_3a
    const/16 v3, 0x44

    if-ne v1, v3, :cond_23

    const/16 v3, 0x43

    if-ne v2, v3, :cond_23

    .line 918
    if-ne p3, v5, :cond_0

    aget-object v3, p2, v4

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    if-eq v3, v7, :cond_0

    goto/16 :goto_0

    .line 922
    :cond_23
    const/16 v3, 0x4d

    if-ne v1, v3, :cond_0

    goto/16 :goto_0

    .line 928
    :sswitch_3b
    const/16 v3, 0x4d

    if-ne v1, v3, :cond_0

    goto/16 :goto_0

    .line 934
    :sswitch_3c
    const/16 v3, 0x43

    if-ne v1, v3, :cond_0

    const/16 v3, 0x4e

    if-ne v2, v3, :cond_0

    .line 936
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetStrokeColorN([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 940
    :sswitch_3d
    const/16 v3, 0x63

    if-ne v1, v3, :cond_0

    const/16 v3, 0x6e

    if-ne v2, v3, :cond_0

    .line 942
    invoke-direct {p0, p2, p3}, Lcom/cerience/reader/pdf/Gfx;->opSetFillColorN([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto/16 :goto_0

    .line 506
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    .line 509
    :sswitch_data_0
    .sparse-switch
        0x22 -> :sswitch_1
        0x27 -> :sswitch_2
        0x42 -> :sswitch_3
        0x46 -> :sswitch_0
        0x47 -> :sswitch_4
        0x4a -> :sswitch_5
        0x4b -> :sswitch_6
        0x4d -> :sswitch_7
        0x51 -> :sswitch_8
        0x53 -> :sswitch_9
        0x57 -> :sswitch_a
        0x62 -> :sswitch_b
        0x63 -> :sswitch_c
        0x64 -> :sswitch_d
        0x66 -> :sswitch_e
        0x67 -> :sswitch_f
        0x68 -> :sswitch_10
        0x69 -> :sswitch_11
        0x6a -> :sswitch_12
        0x6b -> :sswitch_13
        0x6c -> :sswitch_14
        0x6d -> :sswitch_15
        0x6e -> :sswitch_16
        0x71 -> :sswitch_17
        0x73 -> :sswitch_18
        0x76 -> :sswitch_19
        0x77 -> :sswitch_1a
        0x79 -> :sswitch_1b
    .end sparse-switch

    .line 661
    :sswitch_data_1
    .sparse-switch
        0x42 -> :sswitch_1c
        0x43 -> :sswitch_1d
        0x44 -> :sswitch_1e
        0x45 -> :sswitch_1f
        0x49 -> :sswitch_20
        0x4d -> :sswitch_21
        0x52 -> :sswitch_22
        0x53 -> :sswitch_23
        0x54 -> :sswitch_24
        0x57 -> :sswitch_32
        0x62 -> :sswitch_33
        0x63 -> :sswitch_34
        0x64 -> :sswitch_35
        0x66 -> :sswitch_36
        0x67 -> :sswitch_37
        0x72 -> :sswitch_38
        0x73 -> :sswitch_39
    .end sparse-switch

    .line 738
    :sswitch_data_2
    .sparse-switch
        0x2a -> :sswitch_25
        0x44 -> :sswitch_26
        0x4a -> :sswitch_27
        0x4c -> :sswitch_28
        0x63 -> :sswitch_29
        0x64 -> :sswitch_2a
        0x66 -> :sswitch_2b
        0x6a -> :sswitch_2c
        0x6d -> :sswitch_2d
        0x72 -> :sswitch_2e
        0x73 -> :sswitch_2f
        0x77 -> :sswitch_30
        0x7a -> :sswitch_31
    .end sparse-switch

    .line 914
    :sswitch_data_3
    .sparse-switch
        0x42 -> :sswitch_3a
        0x45 -> :sswitch_3b
        0x53 -> :sswitch_3c
        0x73 -> :sswitch_3d
    .end sparse-switch
.end method

.method private getPos()I
    .locals 1

    .prologue
    .line 955
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Parser;->getPos()I

    move-result v0

    goto :goto_0
.end method

.method private go(Z)V
    .locals 25
    .param p1, "topLevel"    # Z

    .prologue
    .line 279
    const/16 v2, 0x21

    new-array v11, v2, [Lcom/cerience/reader/pdf/PDFObject;

    .line 281
    .local v11, "args":[Lcom/cerience/reader/pdf/PDFObject;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    const/16 v2, 0x21

    if-lt v13, v2, :cond_2

    .line 287
    const/4 v14, 0x0

    .line 288
    .local v14, "numArgs":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    aget-object v4, v11, v14

    invoke-virtual {v2, v4}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;)V

    .line 289
    aget-object v16, v11, v14

    .line 290
    .local v16, "pdfObj":Lcom/cerience/reader/pdf/PDFObject;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v22, v0

    check-cast v22, Lcom/cerience/reader/pdf/RenderOutputDev;

    .line 291
    .local v22, "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/cerience/reader/pdf/RenderOutputDev;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v17, v0

    .line 292
    .local v17, "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    const/4 v3, 0x0

    .line 293
    .local v3, "pageNum":I
    const/4 v15, 0x0

    .line 294
    .local v15, "numPages":I
    const/4 v12, 0x0

    .line 295
    .local v12, "drawWithBitmap":Z
    const/16 v24, 0x0

    .line 296
    .local v24, "useBitmapForProgress":Z
    if-eqz v17, :cond_0

    .line 297
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getLoadingPageNum()I

    move-result v3

    .line 298
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getCachedNumPages()I

    move-result v15

    .line 299
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->getDrawWithBitmap(I)Z

    move-result v12

    .line 300
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getUseBitmapForProgress()Z

    move-result v24

    .line 302
    :cond_0
    if-eqz p1, :cond_6

    .line 305
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->isFocusPage(I)Z

    move-result v2

    if-nez v2, :cond_3

    if-eqz v12, :cond_3

    .line 306
    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->clearObjs()V

    .line 307
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->setLoadPageCancelled(I)V

    .line 391
    :cond_1
    :goto_1
    return-void

    .line 282
    .end local v3    # "pageNum":I
    .end local v12    # "drawWithBitmap":Z
    .end local v14    # "numArgs":I
    .end local v15    # "numPages":I
    .end local v16    # "pdfObj":Lcom/cerience/reader/pdf/PDFObject;
    .end local v17    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    .end local v22    # "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    .end local v24    # "useBitmapForProgress":Z
    :cond_2
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    aput-object v2, v11, v13

    .line 281
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 313
    .restart local v3    # "pageNum":I
    .restart local v12    # "drawWithBitmap":Z
    .restart local v14    # "numArgs":I
    .restart local v15    # "numPages":I
    .restart local v16    # "pdfObj":Lcom/cerience/reader/pdf/PDFObject;
    .restart local v17    # "pdfRender":Lcom/cerience/reader/pdf/CpdfRender;
    .restart local v22    # "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    .restart local v24    # "useBitmapForProgress":Z
    :cond_3
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->isFocusPage(I)Z

    move-result v2

    if-eqz v2, :cond_4

    if-nez v12, :cond_4

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->isBitmapCacheEnabled()Z

    move-result v2

    if-nez v2, :cond_4

    .line 314
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmapObj()Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/render/PageBitmapObj;->getRenderComps()Lcom/cerience/reader/render/RenderComps;

    move-result-object v21

    .line 315
    .local v21, "renderComps":Lcom/cerience/reader/render/RenderComps;
    if-eqz v21, :cond_4

    .line 316
    invoke-virtual/range {v21 .. v21}, Lcom/cerience/reader/render/RenderComps;->recycleObjs()V

    .line 320
    .end local v21    # "renderComps":Lcom/cerience/reader/render/RenderComps;
    :cond_4
    if-nez v12, :cond_5

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->isFocusPage(I)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->isLoadingTextOnly()Z

    move-result v2

    if-nez v2, :cond_6

    if-eqz v24, :cond_6

    .line 321
    :cond_5
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmapObj()Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    .line 322
    if-eqz v12, :cond_9

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmapSize()I

    move-result v4

    .line 323
    :goto_2
    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageWidth()I

    move-result v5

    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->getPageHeight()I

    move-result v6

    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getColorMode()Lcom/cerience/reader/render/ColorMode;

    move-result-object v7

    .line 321
    invoke-virtual/range {v2 .. v7}, Lcom/cerience/reader/render/PageBitmapObj;->adjustBitmapSize(IIIILcom/cerience/reader/render/ColorMode;)V

    .line 327
    :cond_6
    const/16 v20, 0x0

    .line 328
    .local v20, "progressCount":I
    const/16 v18, 0x0

    .line 329
    .local v18, "prevProgress":I
    :goto_3
    move-object/from16 v0, v16

    iget v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/16 v4, 0xc

    if-ne v2, v4, :cond_a

    .line 381
    if-lez v14, :cond_7

    .line 382
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v4, "Leftover args in content stream"

    invoke-static {v2, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 384
    :cond_7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v2, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 385
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->dump()V

    .line 387
    if-eqz v17, :cond_1

    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->isFocusPage(I)Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v12, :cond_8

    if-eqz v24, :cond_1

    .line 389
    :cond_8
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getPageBitmapObj()Lcom/cerience/reader/render/PageBitmapObj;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lcom/cerience/reader/render/PageBitmapObj;->setFinished(Z)V

    goto/16 :goto_1

    .line 322
    .end local v18    # "prevProgress":I
    .end local v20    # "progressCount":I
    :cond_9
    invoke-virtual/range {v17 .. v17}, Lcom/cerience/reader/pdf/CpdfRender;->getPreviewBitmapSize()I

    move-result v4

    goto :goto_2

    .line 331
    .restart local v18    # "prevProgress":I
    .restart local v20    # "progressCount":I
    :cond_a
    move-object/from16 v0, v16

    iget v2, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x5

    if-ne v2, v4, :cond_e

    .line 332
    move-object/from16 v0, v16

    iget-object v2, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v0, p0

    invoke-direct {v0, v2, v11, v14}, Lcom/cerience/reader/pdf/Gfx;->execOp(Ljava/lang/String;[Lcom/cerience/reader/pdf/PDFObject;I)V

    .line 333
    const/4 v14, 0x0

    .line 336
    add-int/lit8 v20, v20, 0x1

    .line 337
    rem-int/lit8 v2, v20, 0x14

    if-nez v2, :cond_d

    .line 339
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->cancelled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 342
    if-eqz p1, :cond_d

    .line 343
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Parser;->getProgress()I

    move-result v2

    mul-int/lit8 v2, v2, 0x55

    div-int/lit8 v2, v2, 0x64

    add-int/lit8 v19, v2, 0xf

    .line 345
    .local v19, "progress":I
    add-int/lit8 v2, v18, 0x3

    move/from16 v0, v19

    if-lt v0, v2, :cond_b

    .line 346
    move/from16 v18, v19

    .line 347
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    const/4 v4, 0x6

    const/16 v5, 0x64

    move/from16 v0, v19

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->updateProgress(II)V

    .line 350
    :cond_b
    const/4 v2, 0x1

    if-le v15, v2, :cond_c

    const/16 v2, 0x4e20

    move/from16 v0, v20

    if-le v0, v2, :cond_c

    rem-int/lit8 v2, v20, 0x64

    if-nez v2, :cond_c

    if-nez v12, :cond_c

    .line 351
    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjsSize()I

    move-result v23

    .line 352
    .local v23, "size":I
    const v2, 0x1e8480

    move/from16 v0, v23

    if-le v0, v2, :cond_c

    if-eqz v17, :cond_c

    .line 354
    move-object/from16 v0, v17

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/CpdfRender;->optimizeCache(I)Z

    move-result v2

    if-nez v2, :cond_c

    .line 355
    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->clearObjs()V

    .line 356
    move-object/from16 v0, v17

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/CpdfRender;->setLoadPageCancelled(I)V

    goto/16 :goto_1

    .line 361
    .end local v23    # "size":I
    :cond_c
    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    invoke-virtual/range {v22 .. v22}, Lcom/cerience/reader/pdf/RenderOutputDev;->getNumObjsRendered()I

    move-result v4

    sub-int/2addr v2, v4

    const/16 v4, 0x32

    if-le v2, v4, :cond_d

    .line 362
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->dump()V

    .line 376
    .end local v19    # "progress":I
    :cond_d
    :goto_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    aget-object v5, v11, v14

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Lcom/cerience/reader/pdf/Parser;->getObj(Lcom/cerience/reader/pdf/PDFObject;[BIIII)V

    .line 377
    aget-object v16, v11, v14

    goto/16 :goto_3

    .line 368
    :cond_e
    const/16 v2, 0x21

    if-ge v14, v2, :cond_f

    .line 369
    add-int/lit8 v14, v14, 0x1

    .line 371
    goto :goto_4

    .line 372
    :cond_f
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v4, "Too many args in content stream"

    invoke-static {v2, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_4
.end method

.method private opBeginIgnoreUndef([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 1
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4605
    iget v0, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    .line 4606
    return-void
.end method

.method private opBeginImage([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v3, 0x1

    .line 4475
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->buildImageStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v0

    .local v0, "str":Lcom/cerience/reader/pdf/PDFStream;
    if-eqz v0, :cond_1

    .line 4478
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->isSmallTransform(Lcom/cerience/reader/pdf/GfxState;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4479
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/OutputDev;->incNumSmallImages()V

    .line 4488
    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0, v1, v0, v3, v3}, Lcom/cerience/reader/pdf/Gfx;->doImage(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;ZZ)Lcom/cerience/reader/render/ImageObj;

    .line 4490
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 4492
    :cond_1
    return-void
.end method

.method private opBeginMarkedContent([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const v4, 0x30d40

    const v3, -0x186a0

    .line 4619
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v2, Lcom/cerience/reader/pdf/RenderOutputDev;

    .line 4620
    .local v2, "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v3, v3, v4, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 4621
    .local v0, "largeUserBBox":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Lcom/cerience/reader/render/MarkObj;

    const/4 v3, 0x1

    iget v4, p0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    invoke-direct {v1, v0, v3, v4}, Lcom/cerience/reader/render/MarkObj;-><init>(Lcom/cerience/reader/render/XYRect;ZI)V

    .line 4622
    .local v1, "newMarkObj":Lcom/cerience/reader/render/MarkObj;
    invoke-virtual {v2, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 4623
    return-void
.end method

.method private opBeginText([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 7
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    .line 3384
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move v3, v2

    move v4, v1

    move v5, v2

    move v6, v2

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->setTextMat(FFFFFF)V

    .line 3385
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v2, v2}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3386
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateTextMat(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3387
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3388
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3389
    return-void
.end method

.method private opClip([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 1
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3372
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    .line 3373
    return-void
.end method

.method private opCloseEOFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v5, 0x0

    const/16 v7, 0xa

    const/4 v4, 0x1

    .line 1803
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v6

    if-nez v6, :cond_0

    .line 1829
    :goto_0
    return-void

    .line 1807
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1808
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1809
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_2

    move v0, v4

    .line 1810
    .local v0, "bFillPattern":Z
    :goto_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_3

    move v1, v4

    .line 1811
    .local v1, "bStrokePattern":Z
    :goto_2
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    .line 1812
    .local v2, "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    .line 1813
    .local v3, "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    if-nez v0, :cond_4

    if-nez v1, :cond_4

    iget v5, v2, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    iget v6, v3, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    if-ne v5, v6, :cond_4

    iget v5, v2, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    iget v6, v3, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    if-ne v5, v6, :cond_4

    iget v5, v2, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    iget v6, v3, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    if-ne v5, v6, :cond_4

    .line 1814
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->eoFillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 1828
    .end local v0    # "bFillPattern":Z
    .end local v1    # "bStrokePattern":Z
    .end local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_1
    :goto_3
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    :cond_2
    move v0, v5

    .line 1809
    goto :goto_1

    .restart local v0    # "bFillPattern":Z
    :cond_3
    move v1, v5

    .line 1810
    goto :goto_2

    .line 1816
    .restart local v1    # "bStrokePattern":Z
    .restart local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .restart local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_4
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v5

    if-ne v5, v7, :cond_5

    .line 1817
    invoke-direct {p0, v4}, Lcom/cerience/reader/pdf/Gfx;->doPatternFill(Z)V

    .line 1821
    :goto_4
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v4

    if-ne v4, v7, :cond_6

    .line 1822
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->doPatternStroke()V

    goto :goto_3

    .line 1819
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->eoFill(Lcom/cerience/reader/pdf/GfxState;Z)V

    goto :goto_4

    .line 1824
    :cond_6
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_3
.end method

.method private opCloseFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/16 v7, 0xa

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 1746
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v6

    if-nez v6, :cond_0

    .line 1772
    :goto_0
    return-void

    .line 1750
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1751
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1752
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_2

    move v0, v4

    .line 1753
    .local v0, "bFillPattern":Z
    :goto_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_3

    move v1, v4

    .line 1754
    .local v1, "bStrokePattern":Z
    :goto_2
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    .line 1755
    .local v2, "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    .line 1756
    .local v3, "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    if-nez v0, :cond_4

    if-nez v1, :cond_4

    iget v6, v2, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    iget v7, v3, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    if-ne v6, v7, :cond_4

    iget v6, v2, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    iget v7, v3, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    if-ne v6, v7, :cond_4

    iget v6, v2, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    iget v7, v3, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    if-ne v6, v7, :cond_4

    .line 1757
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->fillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 1771
    .end local v0    # "bFillPattern":Z
    .end local v1    # "bStrokePattern":Z
    .end local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_1
    :goto_3
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    :cond_2
    move v0, v5

    .line 1752
    goto :goto_1

    .restart local v0    # "bFillPattern":Z
    :cond_3
    move v1, v5

    .line 1753
    goto :goto_2

    .line 1759
    .restart local v1    # "bStrokePattern":Z
    .restart local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .restart local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_4
    if-eqz v0, :cond_5

    .line 1760
    invoke-direct {p0, v5}, Lcom/cerience/reader/pdf/Gfx;->doPatternFill(Z)V

    .line 1764
    :goto_4
    if-eqz v1, :cond_6

    .line 1765
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->doPatternStroke()V

    goto :goto_3

    .line 1762
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    goto :goto_4

    .line 1767
    :cond_6
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_3
.end method

.method private opClosePath([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1638
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1639
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v1, "No current point in closepath"

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1643
    :goto_0
    return-void

    .line 1642
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    goto :goto_0
.end method

.method private opCloseStroke([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1670
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1683
    :goto_0
    return-void

    .line 1674
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1675
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1676
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 1677
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->doPatternStroke()V

    .line 1682
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    .line 1679
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_1
.end method

.method private opConcat([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 15
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 973
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    .line 974
    .local v1, "a11":F
    const/4 v0, 0x1

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v2

    .line 975
    .local v2, "a12":F
    const/4 v0, 0x2

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    .line 976
    .local v3, "a21":F
    const/4 v0, 0x3

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v4

    .line 977
    .local v4, "a22":F
    const/4 v0, 0x4

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v5

    .line 978
    .local v5, "a31":F
    const/4 v0, 0x5

    aget-object v0, p1, v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v6

    .line 979
    .local v6, "a32":F
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->concatCTM(FFFFFF)V

    .line 980
    iget-object v7, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move v9, v1

    move v10, v2

    move v11, v3

    move v12, v4

    move v13, v5

    move v14, v6

    invoke-virtual/range {v7 .. v14}, Lcom/cerience/reader/pdf/OutputDev;->updateCTM(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V

    .line 981
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 982
    return-void
.end method

.method private opCurveTo([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1577
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1578
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v7, "No current point in curveto"

    invoke-static {v0, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1588
    :goto_0
    return-void

    .line 1581
    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iget v1, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1582
    .local v1, "x1":F
    const/4 v0, 0x1

    aget-object v0, p1, v0

    iget v2, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1583
    .local v2, "y1":F
    const/4 v0, 0x2

    aget-object v0, p1, v0

    iget v3, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1584
    .local v3, "x2":F
    const/4 v0, 0x3

    aget-object v0, p1, v0

    iget v4, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1585
    .local v4, "y2":F
    const/4 v0, 0x4

    aget-object v0, p1, v0

    iget v5, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1586
    .local v5, "x3":F
    const/4 v0, 0x5

    aget-object v0, p1, v0

    iget v6, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1587
    .local v6, "y3":F
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    goto :goto_0
.end method

.method private opCurveTo1([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1593
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1594
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v7, "No current point in curveto1"

    invoke-static {v0, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1604
    :goto_0
    return-void

    .line 1597
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getCurX()F

    move-result v1

    .line 1598
    .local v1, "x1":F
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getCurY()F

    move-result v2

    .line 1599
    .local v2, "y1":F
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iget v3, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1600
    .local v3, "x2":F
    const/4 v0, 0x1

    aget-object v0, p1, v0

    iget v4, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1601
    .local v4, "y2":F
    const/4 v0, 0x2

    aget-object v0, p1, v0

    iget v5, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1602
    .local v5, "x3":F
    const/4 v0, 0x3

    aget-object v0, p1, v0

    iget v6, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1603
    .local v6, "y3":F
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    goto :goto_0
.end method

.method private opCurveTo2([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1609
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1610
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v7, "No current point in curveto2"

    invoke-static {v0, v7}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1620
    :goto_0
    return-void

    .line 1613
    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    iget v1, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1614
    .local v1, "x1":F
    const/4 v0, 0x1

    aget-object v0, p1, v0

    iget v2, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1615
    .local v2, "y1":F
    const/4 v0, 0x2

    aget-object v0, p1, v0

    iget v3, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1616
    .local v3, "x2":F
    const/4 v0, 0x3

    aget-object v0, p1, v0

    iget v4, v0, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    .line 1617
    .local v4, "y2":F
    move v5, v3

    .line 1618
    .local v5, "x3":F
    move v6, v4

    .line 1619
    .local v6, "y3":F
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    goto :goto_0
.end method

.method private opEOClip([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 1
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3376
    const/4 v0, 0x2

    iput v0, p0, Lcom/cerience/reader/pdf/Gfx;->clip:I

    .line 3377
    return-void
.end method

.method private opEOFill([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 3
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v2, 0x1

    .line 1702
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1715
    :goto_0
    return-void

    .line 1706
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1707
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1708
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 1709
    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doPatternFill(Z)V

    .line 1714
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    .line 1711
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->eoFill(Lcom/cerience/reader/pdf/GfxState;Z)V

    goto :goto_1
.end method

.method private opEOFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v5, 0x0

    const/16 v7, 0xa

    const/4 v4, 0x1

    .line 1775
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v6

    if-nez v6, :cond_0

    .line 1800
    :goto_0
    return-void

    .line 1779
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1780
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_2

    move v0, v4

    .line 1781
    .local v0, "bFillPattern":Z
    :goto_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_3

    move v1, v4

    .line 1782
    .local v1, "bStrokePattern":Z
    :goto_2
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    .line 1783
    .local v2, "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    .line 1784
    .local v3, "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    if-nez v0, :cond_4

    if-nez v1, :cond_4

    iget v5, v2, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    iget v6, v3, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    if-ne v5, v6, :cond_4

    iget v5, v2, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    iget v6, v3, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    if-ne v5, v6, :cond_4

    iget v5, v2, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    iget v6, v3, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    if-ne v5, v6, :cond_4

    .line 1785
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->eoFillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 1799
    .end local v0    # "bFillPattern":Z
    .end local v1    # "bStrokePattern":Z
    .end local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_1
    :goto_3
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    :cond_2
    move v0, v5

    .line 1780
    goto :goto_1

    .restart local v0    # "bFillPattern":Z
    :cond_3
    move v1, v5

    .line 1781
    goto :goto_2

    .line 1787
    .restart local v1    # "bStrokePattern":Z
    .restart local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .restart local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_4
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v5

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v5

    if-ne v5, v7, :cond_5

    .line 1788
    invoke-direct {p0, v4}, Lcom/cerience/reader/pdf/Gfx;->doPatternFill(Z)V

    .line 1792
    :goto_4
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v4

    if-ne v4, v7, :cond_6

    .line 1793
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->doPatternStroke()V

    goto :goto_3

    .line 1790
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->eoFill(Lcom/cerience/reader/pdf/GfxState;Z)V

    goto :goto_4

    .line 1795
    :cond_6
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_3
.end method

.method private opEndIgnoreUndef([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 1
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4609
    iget v0, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    if-lez v0, :cond_0

    .line 4610
    iget v0, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/cerience/reader/pdf/Gfx;->ignoreUndef:I

    .line 4612
    :cond_0
    return-void
.end method

.method private opEndImage([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4579
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v1, "Internal: got \'EI\' operator"

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4580
    return-void
.end method

.method private opEndMarkedContent([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const v4, 0x30d40

    const v3, -0x186a0

    .line 4626
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v2, Lcom/cerience/reader/pdf/RenderOutputDev;

    .line 4627
    .local v2, "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    new-instance v0, Lcom/cerience/reader/render/XYRect;

    invoke-direct {v0, v3, v3, v4, v4}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 4628
    .local v0, "largeUserBBox":Lcom/cerience/reader/render/XYRect;
    new-instance v1, Lcom/cerience/reader/render/MarkObj;

    const/4 v3, 0x0

    iget v4, p0, Lcom/cerience/reader/pdf/Gfx;->formDepth:I

    invoke-direct {v1, v0, v3, v4}, Lcom/cerience/reader/render/MarkObj;-><init>(Lcom/cerience/reader/render/XYRect;ZI)V

    .line 4629
    .local v1, "newMarkObj":Lcom/cerience/reader/render/MarkObj;
    invoke-virtual {v2, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    .line 4630
    return-void
.end method

.method private opEndPath([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 0
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1650
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    .line 1651
    return-void
.end method

.method private opEndText([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3392
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->endTextObject(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3393
    return-void
.end method

.method private opFill([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 3
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1686
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1699
    :goto_0
    return-void

    .line 1690
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1691
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1692
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 1693
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/Gfx;->doPatternFill(Z)V

    .line 1698
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    .line 1695
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    goto :goto_1
.end method

.method private opFillStroke([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/16 v7, 0xa

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 1718
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v6

    if-nez v6, :cond_0

    .line 1743
    :goto_0
    return-void

    .line 1722
    :cond_0
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1723
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_2

    move v0, v4

    .line 1724
    .local v0, "bFillPattern":Z
    :goto_1
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v6

    if-ne v6, v7, :cond_3

    move v1, v4

    .line 1725
    .local v1, "bStrokePattern":Z
    :goto_2
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getFillRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v2

    .line 1726
    .local v2, "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/GfxState;->getStrokeRGB()Lcom/cerience/reader/pdf/GfxRGB;

    move-result-object v3

    .line 1727
    .local v3, "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    if-nez v0, :cond_4

    if-nez v1, :cond_4

    iget v6, v2, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    iget v7, v3, Lcom/cerience/reader/pdf/GfxRGB;->r:I

    if-ne v6, v7, :cond_4

    iget v6, v2, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    iget v7, v3, Lcom/cerience/reader/pdf/GfxRGB;->g:I

    if-ne v6, v7, :cond_4

    iget v6, v2, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    iget v7, v3, Lcom/cerience/reader/pdf/GfxRGB;->b:I

    if-ne v6, v7, :cond_4

    .line 1728
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->fillStroke(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 1742
    .end local v0    # "bFillPattern":Z
    .end local v1    # "bStrokePattern":Z
    .end local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .end local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_1
    :goto_3
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    :cond_2
    move v0, v5

    .line 1723
    goto :goto_1

    .restart local v0    # "bFillPattern":Z
    :cond_3
    move v1, v5

    .line 1724
    goto :goto_2

    .line 1730
    .restart local v1    # "bStrokePattern":Z
    .restart local v2    # "fillRGB":Lcom/cerience/reader/pdf/GfxRGB;
    .restart local v3    # "strokeRGB":Lcom/cerience/reader/pdf/GfxRGB;
    :cond_4
    if-eqz v0, :cond_5

    .line 1731
    invoke-direct {p0, v5}, Lcom/cerience/reader/pdf/Gfx;->doPatternFill(Z)V

    .line 1735
    :goto_4
    if-eqz v1, :cond_6

    .line 1736
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->doPatternStroke()V

    goto :goto_3

    .line 1733
    :cond_5
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6, v4}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    goto :goto_4

    .line 1738
    :cond_6
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_3
.end method

.method private opImageData([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4575
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v1, "Internal: got \'ID\' operator"

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 4576
    return-void
.end method

.method private opLineTo([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 3
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1567
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1568
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v1, "No current point in lineto"

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1572
    :goto_0
    return-void

    .line 1571
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    const/4 v2, 0x1

    aget-object v2, p1, v2

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    goto :goto_0
.end method

.method private opMarkPoint([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 0
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4633
    return-void
.end method

.method private opMoveSetShowText([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v4, 0x0

    .line 3544
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v2

    if-nez v2, :cond_0

    .line 3545
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "No font in move/set/show"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 3565
    :goto_0
    return-void

    .line 3548
    :cond_0
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    if-eqz v2, :cond_1

    .line 3549
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFont(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3550
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3552
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    aget-object v3, p1, v4

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setWordSpace(F)V

    .line 3554
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x1

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setCharSpace(F)V

    .line 3556
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineX()F

    move-result v0

    .line 3557
    .local v0, "tx":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineY()F

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getLeading()F

    move-result v3

    sub-float v1, v2, v3

    .line 3558
    .local v1, "ty":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3559
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateWordSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3560
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateCharSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3561
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3562
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->beginStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3563
    const/4 v2, 0x2

    aget-object v2, p1, v2

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doShowText(Ljava/lang/String;)V

    .line 3564
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->endStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0
.end method

.method private opMoveShowText([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v4, 0x0

    .line 3523
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v2

    if-nez v2, :cond_0

    .line 3524
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "No font in move/show"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 3538
    :goto_0
    return-void

    .line 3527
    :cond_0
    iget-boolean v2, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    if-eqz v2, :cond_1

    .line 3528
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFont(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3529
    iput-boolean v4, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3531
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineX()F

    move-result v0

    .line 3532
    .local v0, "tx":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineY()F

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getLeading()F

    move-result v3

    sub-float v1, v2, v3

    .line 3533
    .local v1, "ty":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3534
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3535
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->beginStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3536
    aget-object v2, p1, v4

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doShowText(Ljava/lang/String;)V

    .line 3537
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->endStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0
.end method

.method private opMoveTo([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 3
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1563
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    const/4 v2, 0x1

    aget-object v2, p1, v2

    iget v2, v2, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 1564
    return-void
.end method

.method private opRectangle([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 7
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1626
    const/4 v4, 0x0

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v2

    .line 1627
    .local v2, "x":F
    const/4 v4, 0x1

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    .line 1628
    .local v3, "y":F
    const/4 v4, 0x2

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    .line 1629
    .local v1, "w":F
    const/4 v4, 0x3

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v0

    .line 1630
    .local v0, "h":F
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4, v2, v3}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 1631
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    add-float v5, v2, v1

    invoke-virtual {v4, v5, v3}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 1632
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    add-float v5, v2, v1

    add-float v6, v3, v0

    invoke-virtual {v4, v5, v6}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 1633
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    add-float v5, v3, v0

    invoke-virtual {v4, v2, v5}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 1634
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 1635
    return-void
.end method

.method private opRestore([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 0
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 967
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 968
    return-void
.end method

.method private opSave([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 0
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 963
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->saveState()V

    .line 964
    return-void
.end method

.method private opSetCacheDevice([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4592
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v2

    .line 4593
    const/4 v3, 0x1

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    .line 4594
    const/4 v4, 0x2

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v4

    .line 4595
    const/4 v5, 0x3

    aget-object v5, p1, v5

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v5

    .line 4596
    const/4 v6, 0x4

    aget-object v6, p1, v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v6

    .line 4597
    const/4 v7, 0x5

    aget-object v7, p1, v7

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v7

    .line 4592
    invoke-virtual/range {v0 .. v7}, Lcom/cerience/reader/pdf/OutputDev;->type3D1(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V

    .line 4598
    return-void
.end method

.method private opSetCharSpacing([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3400
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setCharSpace(F)V

    .line 3402
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateCharSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3403
    return-void
.end method

.method private opSetCharWidth([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 4587
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v2

    .line 4588
    const/4 v3, 0x1

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    .line 4587
    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->type3D0(Lcom/cerience/reader/pdf/GfxState;FF)V

    .line 4589
    return-void
.end method

.method private opSetDash([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 8
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/high16 v7, 0x42c80000    # 100.0f

    .line 992
    const/4 v5, 0x0

    aget-object v5, p1, v5

    iget-object v0, v5, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 993
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v3

    .line 994
    .local v3, "length":I
    if-nez v3, :cond_1

    .line 995
    const/4 v1, 0x0

    .line 1008
    .local v1, "dash":[F
    :cond_0
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v6, 0x1

    aget-object v6, p1, v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v6

    mul-float/2addr v6, v7

    invoke-virtual {v5, v1, v6}, Lcom/cerience/reader/pdf/GfxState;->setLineDash([FF)V

    .line 1009
    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v6, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/OutputDev;->updateLineDash(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1010
    return-void

    .line 997
    .end local v1    # "dash":[F
    :cond_1
    new-array v1, v3, [F

    .line 999
    .restart local v1    # "dash":[F
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v3, :cond_0

    .line 1000
    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj":Ljava/lang/Object;
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_2

    .line 1001
    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v5

    mul-float/2addr v5, v7

    aput v5, v1, v2

    .line 999
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1003
    .restart local v4    # "obj":Ljava/lang/Object;
    :cond_2
    const/4 v5, 0x0

    aput v5, v1, v2

    .line 1004
    const/4 v5, -0x1

    const-string v6, "Bad dash array element"

    invoke-static {v5, v6}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method

.method private opSetExtGState([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 23
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1042
    const/4 v2, 0x4

    new-array v11, v2, [Lcom/cerience/reader/pdf/Function;

    .line 1049
    .local v11, "funcs":[Lcom/cerience/reader/pdf/Function;
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v8, v2}, Lcom/cerience/reader/pdf/GfxResources;->lookupGState(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v16

    .local v16, "obj1":Ljava/lang/Object;
    if-nez v16, :cond_1

    .line 1221
    :cond_0
    :goto_0
    return-void

    .line 1052
    :cond_1
    move-object/from16 v0, v16

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v2, :cond_2

    .line 1053
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v8

    new-instance v20, Ljava/lang/StringBuilder;

    const-string v2, "ExtGState \'"

    move-object/from16 v0, v20

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    aget-object v2, p1, v2

    iget-object v2, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    move-object/from16 v0, v20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1054
    const-string v20, "\' is wrong type"

    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1053
    invoke-static {v8, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object/from16 v10, v16

    .line 1057
    check-cast v10, Lcom/cerience/reader/pdf/PDFDict;

    .line 1060
    .local v10, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v2, "/BM"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .local v17, "obj2":Ljava/lang/Object;
    if-eqz v17, :cond_3

    .line 1061
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v17

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->parseBlendMode(Ljava/lang/Object;)Ljava/lang/Integer;

    move-result-object v15

    .local v15, "mode":Ljava/lang/Integer;
    if-eqz v15, :cond_f

    .line 1062
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setBlendMode(I)V

    .line 1063
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateBlendMode(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1068
    .end local v15    # "mode":Ljava/lang/Integer;
    :cond_3
    :goto_1
    const-string v2, "/ca"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_4

    .line 1069
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v8

    float-to-double v0, v8

    move-wide/from16 v20, v0

    move-wide/from16 v0, v20

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setFillOpacity(D)V

    .line 1070
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateFillOpacity(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1072
    :cond_4
    const-string v2, "/CA"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_5

    .line 1073
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v8

    float-to-double v0, v8

    move-wide/from16 v20, v0

    move-wide/from16 v0, v20

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setStrokeOpacity(D)V

    .line 1074
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeOpacity(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1078
    :cond_5
    const-string v2, "/LW"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_6

    .line 1079
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v8

    const/high16 v20, 0x42c80000    # 100.0f

    mul-float v8, v8, v20

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setLineWidth(F)V

    .line 1080
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateLineWidth(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1083
    :cond_6
    const-string v2, "/LJ"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_7

    .line 1084
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setLineJoin(I)V

    .line 1085
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateLineJoin(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1088
    :cond_7
    const-string v2, "/LC"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_8

    .line 1089
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Number;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setLineCap(I)V

    .line 1090
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateLineCap(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1094
    :cond_8
    const-string v2, "/SA"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_9

    .line 1095
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Boolean;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setStrokeAdjust(Z)V

    .line 1096
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeAdjust(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1100
    :cond_9
    const-string v2, "/op"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v13, v0, Ljava/lang/Boolean;

    .local v13, "haveFillOP":Z
    if-eqz v13, :cond_a

    .line 1101
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Boolean;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setFillOverprint(Z)V

    .line 1102
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateFillOverprint(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1104
    :cond_a
    const-string v2, "/OP"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_b

    .line 1105
    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v2, v17

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v8, v2}, Lcom/cerience/reader/pdf/GfxState;->setStrokeOverprint(Z)V

    .line 1106
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeOverprint(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1107
    if-nez v13, :cond_b

    .line 1108
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    check-cast v17, Ljava/lang/Boolean;

    .end local v17    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/GfxState;->setFillOverprint(Z)V

    .line 1109
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateFillOverprint(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1114
    :cond_b
    const-string v2, "/TR2"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .restart local v17    # "obj2":Ljava/lang/Object;
    if-nez v17, :cond_c

    .line 1115
    const-string v2, "/TR"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    .line 1117
    :cond_c
    const-string v2, "/Default"

    move-object/from16 v0, v17

    if-eq v0, v2, :cond_d

    .line 1118
    const-string v2, "/Identity"

    move-object/from16 v0, v17

    if-ne v0, v2, :cond_10

    .line 1119
    :cond_d
    const/4 v2, 0x0

    const/4 v8, 0x1

    const/16 v20, 0x2

    const/16 v21, 0x3

    const/16 v22, 0x0

    aput-object v22, v11, v21

    aput-object v22, v11, v20

    aput-object v22, v11, v8

    aput-object v22, v11, v2

    .line 1120
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v11}, Lcom/cerience/reader/pdf/GfxState;->setTransfer([Lcom/cerience/reader/pdf/Function;)V

    .line 1121
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateTransfer(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1148
    :cond_e
    :goto_2
    const-string v2, "/SMask"

    invoke-virtual {v10, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v17

    if-eqz v17, :cond_0

    .line 1149
    const-string v2, "/None"

    move-object/from16 v0, v17

    if-ne v0, v2, :cond_17

    .line 1150
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->clearSoftMask(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_0

    .line 1065
    .end local v13    # "haveFillOP":Z
    .restart local v15    # "mode":Ljava/lang/Integer;
    :cond_f
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v8, "Invalid blend mode in ExtGState"

    invoke-static {v2, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 1122
    .end local v15    # "mode":Ljava/lang/Integer;
    .restart local v13    # "haveFillOP":Z
    :cond_10
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_13

    move-object/from16 v2, v17

    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    const/4 v8, 0x4

    if-ne v2, v8, :cond_13

    .line 1123
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_3
    const/4 v2, 0x4

    if-lt v14, v2, :cond_12

    .line 1130
    :cond_11
    const/4 v2, 0x4

    if-ne v14, v2, :cond_e

    .line 1131
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v11}, Lcom/cerience/reader/pdf/GfxState;->setTransfer([Lcom/cerience/reader/pdf/Function;)V

    .line 1132
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateTransfer(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_2

    :cond_12
    move-object/from16 v2, v17

    .line 1124
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v2, v14}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 1125
    .local v3, "obj3":Ljava/lang/Object;
    invoke-static {v3}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v2

    aput-object v2, v11, v14

    .line 1126
    aget-object v2, v11, v14

    if-eqz v2, :cond_11

    .line 1123
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    .line 1134
    .end local v3    # "obj3":Ljava/lang/Object;
    .end local v14    # "i":I
    :cond_13
    move-object/from16 v0, v17

    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_14

    move-object/from16 v2, v17

    .line 1135
    check-cast v2, Ljava/lang/String;

    const-string v8, "/"

    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 1136
    :cond_14
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-nez v2, :cond_15

    .line 1137
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_16

    .line 1138
    :cond_15
    const/4 v2, 0x0

    invoke-static/range {v17 .. v17}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v8

    aput-object v8, v11, v2

    if-eqz v8, :cond_e

    .line 1139
    const/4 v2, 0x1

    const/4 v8, 0x2

    const/16 v20, 0x3

    const/16 v21, 0x0

    aput-object v21, v11, v20

    aput-object v21, v11, v8

    aput-object v21, v11, v2

    .line 1140
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v11}, Lcom/cerience/reader/pdf/GfxState;->setTransfer([Lcom/cerience/reader/pdf/Function;)V

    .line 1141
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/OutputDev;->updateTransfer(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_2

    .line 1143
    :cond_16
    if-eqz v17, :cond_e

    .line 1144
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v8, "Invalid transfer function in ExtGState"

    invoke-static {v2, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_2

    .line 1151
    :cond_17
    move-object/from16 v0, v17

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_26

    move-object/from16 v2, v17

    .line 1152
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v8, "/S"

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj3":Ljava/lang/Object;
    const-string v2, "/Alpha"

    if-ne v3, v2, :cond_1f

    .line 1153
    const/4 v4, 0x1

    .line 1157
    .local v4, "alpha":Z
    :goto_4
    const/4 v2, 0x0

    const/4 v8, 0x0

    aput-object v8, v11, v2

    move-object/from16 v2, v17

    .line 1158
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v8, "/TR"

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_19

    .line 1159
    const/4 v2, 0x0

    invoke-static {v3}, Lcom/cerience/reader/pdf/Function;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/Function;

    move-result-object v8

    aput-object v8, v11, v2

    .line 1160
    const/4 v2, 0x0

    aget-object v2, v11, v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Function;->getInputSize()I

    move-result v2

    const/4 v8, 0x1

    if-ne v2, v8, :cond_18

    .line 1161
    const/4 v2, 0x0

    aget-object v2, v11, v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Function;->getOutputSize()I

    move-result v2

    const/4 v8, 0x1

    if-eq v2, v8, :cond_19

    .line 1162
    :cond_18
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    .line 1163
    const-string v8, "Invalid transfer function in soft mask in ExtGState"

    .line 1162
    invoke-static {v2, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1164
    const/4 v2, 0x0

    const/4 v8, 0x0

    aput-object v8, v11, v2

    .line 1167
    :cond_19
    new-instance v9, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v9}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .local v9, "backdropColor":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v2, v17

    .line 1168
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v8, "/BC"

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1169
    instance-of v12, v3, Lcom/cerience/reader/pdf/PDFArray;

    .local v12, "haveBackdropColor":Z
    if-eqz v12, :cond_1a

    .line 1170
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_5
    const/16 v2, 0x20

    if-lt v14, v2, :cond_20

    .line 1173
    const/4 v14, 0x0

    :goto_6
    move-object v2, v3

    .line 1174
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-ge v14, v2, :cond_1a

    const/16 v2, 0x20

    .line 1173
    if-lt v14, v2, :cond_21

    .line 1183
    .end local v14    # "i":I
    :cond_1a
    check-cast v17, Lcom/cerience/reader/pdf/PDFDict;

    .end local v17    # "obj2":Ljava/lang/Object;
    const-string v2, "/G"

    move-object/from16 v0, v17

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v2, v3, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_25

    move-object v2, v3

    .line 1184
    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v2

    const-string v8, "/Group"

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v18

    .line 1185
    .local v18, "obj4":Ljava/lang/Object;
    move-object/from16 v0, v18

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_24

    .line 1186
    const/4 v5, 0x0

    .line 1187
    .local v5, "blendingColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    const/4 v7, 0x0

    .local v7, "knockout":Z
    move v6, v7

    .local v6, "isolated":I
    move-object/from16 v2, v18

    .line 1188
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v8, "/CS"

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    .local v19, "obj5":Ljava/lang/Object;
    if-eqz v19, :cond_1b

    .line 1189
    invoke-static/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v5

    :cond_1b
    move-object/from16 v2, v18

    .line 1191
    check-cast v2, Lcom/cerience/reader/pdf/PDFDict;

    const-string v8, "/I"

    invoke-virtual {v2, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1c

    .line 1192
    check-cast v19, Ljava/lang/Boolean;

    .end local v19    # "obj5":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 1194
    .end local v6    # "isolated":I
    :cond_1c
    check-cast v18, Lcom/cerience/reader/pdf/PDFDict;

    .end local v18    # "obj4":Ljava/lang/Object;
    const-string v2, "/K"

    move-object/from16 v0, v18

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v19

    .restart local v19    # "obj5":Ljava/lang/Object;
    move-object/from16 v0, v19

    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_1d

    .line 1195
    check-cast v19, Ljava/lang/Boolean;

    .end local v19    # "obj5":Ljava/lang/Object;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 1197
    :cond_1d
    if-nez v12, :cond_1e

    .line 1198
    if-eqz v5, :cond_23

    .line 1199
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v9

    .line 1208
    :cond_1e
    const/4 v2, 0x0

    aget-object v8, v11, v2

    move-object/from16 v2, p0

    .line 1207
    invoke-direct/range {v2 .. v9}, Lcom/cerience/reader/pdf/Gfx;->doSoftMask(Ljava/lang/Object;ZLcom/cerience/reader/pdf/GfxColorSpace;ZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    goto/16 :goto_0

    .line 1155
    .end local v4    # "alpha":Z
    .end local v5    # "blendingColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v7    # "knockout":Z
    .end local v9    # "backdropColor":Lcom/cerience/reader/pdf/GfxColor;
    .end local v12    # "haveBackdropColor":Z
    .restart local v17    # "obj2":Ljava/lang/Object;
    :cond_1f
    const/4 v4, 0x0

    .restart local v4    # "alpha":Z
    goto/16 :goto_4

    .line 1171
    .restart local v9    # "backdropColor":Lcom/cerience/reader/pdf/GfxColor;
    .restart local v12    # "haveBackdropColor":Z
    .restart local v14    # "i":I
    :cond_20
    iget-object v2, v9, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v8, 0x0

    aput v8, v2, v14

    .line 1170
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_5

    :cond_21
    move-object v2, v3

    .line 1176
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v2, v14}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v18

    .line 1177
    .restart local v18    # "obj4":Ljava/lang/Object;
    move-object/from16 v0, v18

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_22

    .line 1178
    iget-object v2, v9, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    .line 1179
    check-cast v18, Ljava/lang/Number;

    .end local v18    # "obj4":Ljava/lang/Object;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v8

    .line 1178
    aput v8, v2, v14

    .line 1175
    :cond_22
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_6

    .line 1202
    .end local v14    # "i":I
    .end local v17    # "obj2":Ljava/lang/Object;
    .restart local v5    # "blendingColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v7    # "knockout":Z
    :cond_23
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_7
    const/16 v2, 0x20

    if-ge v14, v2, :cond_1e

    .line 1203
    iget-object v2, v9, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v8, 0x0

    aput v8, v2, v14

    .line 1202
    add-int/lit8 v14, v14, 0x1

    goto :goto_7

    .line 1210
    .end local v5    # "blendingColorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .end local v7    # "knockout":Z
    .end local v14    # "i":I
    .restart local v18    # "obj4":Ljava/lang/Object;
    :cond_24
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    .line 1211
    const-string v8, "Invalid soft mask in ExtGState - missing group"

    .line 1210
    invoke-static {v2, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 1214
    .end local v18    # "obj4":Ljava/lang/Object;
    :cond_25
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    .line 1215
    const-string v8, "Invalid soft mask in ExtGState - missing group"

    .line 1214
    invoke-static {v2, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 1217
    .end local v3    # "obj3":Ljava/lang/Object;
    .end local v4    # "alpha":Z
    .end local v9    # "backdropColor":Lcom/cerience/reader/pdf/GfxColor;
    .end local v12    # "haveBackdropColor":Z
    .restart local v17    # "obj2":Ljava/lang/Object;
    :cond_26
    if-eqz v17, :cond_0

    .line 1218
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v8, "Invalid soft mask in ExtGState"

    invoke-static {v2, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0
.end method

.method private opSetFillCMYKColor([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1324
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1325
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1326
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1327
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1328
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 1331
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1332
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1333
    return-void

    .line 1329
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 1328
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private opSetFillColor([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1434
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v2

    if-eq p2, v2, :cond_0

    .line 1435
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    .line 1436
    const-string v3, "Incorrect number of arguments in \'sc\' command"

    .line 1435
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1446
    :goto_0
    return-void

    .line 1439
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1440
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1441
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, p2, :cond_1

    .line 1444
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1445
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0

    .line 1442
    :cond_1
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 1441
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private opSetFillColorN([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 7
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/16 v6, 0x20

    .line 1471
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1472
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_7

    .line 1473
    const/4 v3, 0x1

    if-le p2, v3, :cond_4

    .line 1474
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->getUnder()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1476
    add-int/lit8 v4, p2, -0x1

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    .line 1477
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->getUnder()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v3

    .line 1476
    if-eq v4, v3, :cond_2

    .line 1478
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    .line 1479
    const-string v4, "Incorrect number of arguments in \'scn\' command"

    .line 1478
    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1510
    :cond_1
    :goto_0
    return-void

    .line 1482
    :cond_2
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    add-int/lit8 v3, p2, -0x1

    if-ge v1, v3, :cond_3

    if-lt v1, v6, :cond_5

    .line 1487
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1488
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1490
    .end local v1    # "i":I
    :cond_4
    add-int/lit8 v3, p2, -0x1

    aget-object v3, p1, v3

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_1

    .line 1491
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    add-int/lit8 v3, p2, -0x1

    aget-object v3, p1, v3

    iget-object v3, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/pdf/GfxResources;->lookupPattern(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxPattern;

    move-result-object v2

    .local v2, "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    if-eqz v2, :cond_1

    .line 1492
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    goto :goto_0

    .line 1483
    .end local v2    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    .restart local v1    # "i":I
    :cond_5
    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->isNumber()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1484
    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v4, p1, v1

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    aput v4, v3, v1

    .line 1482
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1496
    .end local v1    # "i":I
    :cond_7
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v3

    if-eq p2, v3, :cond_8

    .line 1497
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    .line 1498
    const-string v4, "Incorrect number of arguments in \'scn\' command"

    .line 1497
    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1501
    :cond_8
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1502
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, p2, :cond_9

    if-lt v1, v6, :cond_a

    .line 1507
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1508
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0

    .line 1503
    :cond_a
    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->isNumber()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 1504
    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v4, p1, v1

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    aput v4, v3, v1

    .line 1502
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private opSetFillColorSpace([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 6
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v5, 0x0

    .line 1385
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1386
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    aget-object v3, p1, v5

    iget-object v3, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/pdf/GfxResources;->lookupColorSpaceNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1387
    .local v2, "obj":Ljava/lang/Object;
    if-nez v2, :cond_0

    .line 1388
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    aget-object v4, p1, v5

    iget-object v4, v4, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaNameCache(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 1394
    .end local v2    # "obj":Ljava/lang/Object;
    .local v1, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_0
    if-eqz v1, :cond_2

    .line 1395
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1396
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1397
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v0

    .line 1398
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1399
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1403
    .end local v0    # "color":Lcom/cerience/reader/pdf/GfxColor;
    :goto_1
    return-void

    .line 1389
    .end local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v2    # "obj":Ljava/lang/Object;
    :cond_0
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v3, :cond_1

    .line 1390
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaRefCache(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 1391
    .restart local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    .line 1392
    .end local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v2    # "obj":Ljava/lang/Object;
    :cond_1
    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .restart local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    .line 1401
    .end local v2    # "obj":Ljava/lang/Object;
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    const-string v4, "Bad color space (fill)"

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method

.method private opSetFillGray([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v4, 0x0

    .line 1299
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1300
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v2, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1301
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1302
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1303
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v2, p1, v4

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v2

    aput v2, v1, v4

    .line 1304
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1305
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1306
    return-void
.end method

.method private opSetFillRGBColor([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1354
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1355
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1356
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1357
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1358
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    .line 1361
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1362
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1363
    return-void

    .line 1359
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 1358
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private opSetFlat([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1013
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setFlatness(I)V

    .line 1014
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateFlatness(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1015
    return-void
.end method

.method private opSetFont([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v3, 0x1

    .line 3408
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    iget-object v1, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/cerience/reader/pdf/GfxResources;->lookupFont(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v0

    .local v0, "font":Lcom/cerience/reader/pdf/GfxFont;
    if-nez v0, :cond_0

    .line 3414
    :goto_0
    return-void

    .line 3411
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    aget-object v2, p1, v3

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/cerience/reader/pdf/GfxState;->setFont(Lcom/cerience/reader/pdf/GfxFont;F)V

    .line 3413
    iput-boolean v3, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    goto :goto_0
.end method

.method private opSetHorizScaling([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3438
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setHorizScaling(F)V

    .line 3440
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateHorizScaling(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3441
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3442
    return-void
.end method

.method private opSetLineCap([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1023
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setLineCap(I)V

    .line 1024
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineCap(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1025
    return-void
.end method

.method private opSetLineJoin([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1018
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setLineJoin(I)V

    .line 1019
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineJoin(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1020
    return-void
.end method

.method private opSetLineWidth([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 3
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1033
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    iget v1, v1, Lcom/cerience/reader/pdf/PDFObject;->floatNum:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setLineWidth(F)V

    .line 1034
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateLineWidth(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1035
    return-void
.end method

.method private opSetMiterLimit([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1028
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setMiterLimit(F)V

    .line 1029
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateMiterLimit(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1030
    return-void
.end method

.method private opSetRenderingIntent([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 0
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1290
    return-void
.end method

.method private opSetStrokeCMYKColor([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1339
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1340
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1341
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1342
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1343
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 1346
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1347
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1348
    return-void

    .line 1344
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 1343
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private opSetStrokeColor([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1452
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v2

    if-eq p2, v2, :cond_0

    .line 1453
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    .line 1454
    const-string v3, "Incorrect number of arguments in \'SC\' command"

    .line 1453
    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1464
    :goto_0
    return-void

    .line 1457
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1458
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1459
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    if-lt v1, p2, :cond_1

    .line 1462
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1463
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0

    .line 1460
    :cond_1
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 1459
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method private opSetStrokeColorN([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 7
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/16 v6, 0x20

    .line 1517
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1518
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_7

    .line 1519
    const/4 v3, 0x1

    if-le p2, v3, :cond_4

    .line 1520
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->getUnder()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1522
    add-int/lit8 v4, p2, -0x1

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    check-cast v3, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    .line 1523
    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->getUnder()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v3

    .line 1522
    if-eq v4, v3, :cond_2

    .line 1524
    :cond_0
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    .line 1525
    const-string v4, "Incorrect number of arguments in \'SCN\' command"

    .line 1524
    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 1556
    :cond_1
    :goto_0
    return-void

    .line 1528
    :cond_2
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_1
    add-int/lit8 v3, p2, -0x1

    if-ge v1, v3, :cond_3

    if-lt v1, v6, :cond_5

    .line 1533
    :cond_3
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1534
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1536
    .end local v1    # "i":I
    :cond_4
    add-int/lit8 v3, p2, -0x1

    aget-object v3, p1, v3

    iget v3, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_1

    .line 1537
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    add-int/lit8 v3, p2, -0x1

    aget-object v3, p1, v3

    iget-object v3, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/pdf/GfxResources;->lookupPattern(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxPattern;

    move-result-object v2

    .local v2, "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    if-eqz v2, :cond_1

    .line 1538
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    goto :goto_0

    .line 1529
    .end local v2    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    .restart local v1    # "i":I
    :cond_5
    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->isNumber()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1530
    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v4, p1, v1

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    aput v4, v3, v1

    .line 1528
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1542
    .end local v1    # "i":I
    :cond_7
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v3

    if-eq p2, v3, :cond_8

    .line 1543
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    .line 1544
    const-string v4, "Incorrect number of arguments in \'SCN\' command"

    .line 1543
    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1547
    :cond_8
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1548
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_2
    if-ge v1, p2, :cond_9

    if-lt v1, v6, :cond_a

    .line 1553
    :cond_9
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1554
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0

    .line 1549
    :cond_a
    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->isNumber()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 1550
    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v4, p1, v1

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v4

    aput v4, v3, v1

    .line 1548
    :cond_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2
.end method

.method private opSetStrokeColorSpace([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 6
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v5, 0x0

    .line 1410
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1411
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    aget-object v3, p1, v5

    iget-object v3, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/pdf/GfxResources;->lookupColorSpaceNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1412
    .local v2, "obj":Ljava/lang/Object;
    if-nez v2, :cond_0

    .line 1413
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    aget-object v4, p1, v5

    iget-object v4, v4, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaNameCache(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 1419
    .end local v2    # "obj":Ljava/lang/Object;
    .local v1, "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_0
    if-eqz v1, :cond_2

    .line 1420
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v1}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1421
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1422
    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxColorSpace;->getDefaultColor()Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v0

    .line 1423
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1424
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1428
    .end local v0    # "color":Lcom/cerience/reader/pdf/GfxColor;
    :goto_1
    return-void

    .line 1414
    .end local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v2    # "obj":Ljava/lang/Object;
    :cond_0
    instance-of v3, v2, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v3, :cond_1

    .line 1415
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .end local v2    # "obj":Ljava/lang/Object;
    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/GfxResources;->getColorSpaceViaRefCache(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .line 1416
    .restart local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    .line 1417
    .end local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v2    # "obj":Ljava/lang/Object;
    :cond_1
    invoke-static {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v1

    .restart local v1    # "colorSpace":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_0

    .line 1426
    .end local v2    # "obj":Ljava/lang/Object;
    :cond_2
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    const-string v4, "Bad color space (fill)"

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method

.method private opSetStrokeGray([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v4, 0x0

    .line 1311
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1312
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v2, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1313
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1314
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1315
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    iget-object v1, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v2, p1, v4

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v2

    aput v2, v1, v4

    .line 1316
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1317
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1318
    return-void
.end method

.method private opSetStrokeRGBColor([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 5
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 1369
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1370
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1371
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1372
    new-instance v0, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 1373
    .local v0, "color":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    .line 1376
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1377
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1378
    return-void

    .line 1374
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget-object v3, p1, v1

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v3

    aput v3, v2, v1

    .line 1373
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private opSetTextLeading([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3417
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setLeading(F)V

    .line 3419
    return-void
.end method

.method private opSetTextMatrix([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 9
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 3473
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    .line 3474
    aget-object v2, p1, v8

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v2

    .line 3475
    const/4 v3, 0x2

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    .line 3476
    const/4 v4, 0x3

    aget-object v4, p1, v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v4

    .line 3477
    const/4 v5, 0x4

    aget-object v5, p1, v5

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v5

    .line 3478
    const/4 v6, 0x5

    aget-object v6, p1, v6

    invoke-virtual {v6}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v6

    .line 3473
    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->setTextMat(FFFFFF)V

    .line 3485
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v7, v7}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3486
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateTextMat(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3487
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3488
    iput-boolean v8, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3489
    return-void
.end method

.method private opSetTextRender([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3422
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setRender(I)V

    .line 3423
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateRender(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3424
    return-void
.end method

.method private opSetTextRise([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3427
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setRise(F)V

    .line 3428
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateRise(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3429
    return-void
.end method

.method private opSetWordSpacing([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 2
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3432
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setWordSpace(F)V

    .line 3434
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateWordSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3435
    return-void
.end method

.method private opShFill([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 6
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 2294
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/OutputDev;->needNonText()Z

    move-result v3

    if-nez v3, :cond_1

    .line 2347
    :cond_0
    :goto_0
    return-void

    .line 2298
    :cond_1
    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    const/4 v3, 0x0

    aget-object v3, p1, v3

    iget-object v3, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lcom/cerience/reader/pdf/GfxResources;->lookupShading(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxShading;

    move-result-object v2

    .local v2, "shading":Lcom/cerience/reader/pdf/GfxShading;
    if-eqz v2, :cond_0

    .line 2303
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxPath;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/GfxPath;

    .line 2304
    .local v0, "savedPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->saveState()V

    .line 2307
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxShading;->getHasBBox()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2308
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxShading;->getBBox()Lcom/cerience/reader/pdf/GfxBBox;

    move-result-object v1

    .line 2309
    .local v1, "sbb":Lcom/cerience/reader/pdf/GfxBBox;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v4, v1, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    iget v5, v1, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 2310
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v4, v1, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    iget v5, v1, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2311
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v4, v1, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    iget v5, v1, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2312
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v4, v1, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    iget v5, v1, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2313
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 2314
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 2315
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2316
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 2320
    .end local v1    # "sbb":Lcom/cerience/reader/pdf/GfxBBox;
    :cond_2
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 2321
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2324
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxShading;->getType()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 2345
    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 2346
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxState;->setPath(Lcom/cerience/reader/pdf/GfxPath;)V

    goto/16 :goto_0

    .line 2326
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_0
    check-cast v2, Lcom/cerience/reader/pdf/GfxFunctionShading;

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill(Lcom/cerience/reader/pdf/GfxFunctionShading;)V

    goto :goto_1

    .line 2329
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_1
    check-cast v2, Lcom/cerience/reader/pdf/GfxAxialShading;

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doAxialShFill(Lcom/cerience/reader/pdf/GfxAxialShading;)V

    goto :goto_1

    .line 2332
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_2
    check-cast v2, Lcom/cerience/reader/pdf/GfxRadialShading;

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    invoke-direct {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doRadialShFill(Lcom/cerience/reader/pdf/GfxRadialShading;)V

    goto :goto_1

    .line 2336
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_3
    check-cast v2, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doGouraudTriangleShFill(Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;)V

    goto :goto_1

    .line 2340
    .restart local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_4
    check-cast v2, Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    .end local v2    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/Gfx;->doPatchMeshShFill(Lcom/cerience/reader/pdf/GfxPatchMeshShading;)V

    goto :goto_1

    .line 2324
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method private opShowSpaceText([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 13
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v12, 0x0

    const/high16 v11, 0x447a0000    # 1000.0f

    const/4 v10, 0x0

    .line 3577
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v1

    .line 3578
    .local v1, "font":Lcom/cerience/reader/pdf/GfxFont;
    if-nez v1, :cond_0

    .line 3580
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v8

    const-string v9, "No font in show/space"

    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 3621
    :goto_0
    return-void

    .line 3583
    :cond_0
    iget-boolean v8, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    if-eqz v8, :cond_1

    .line 3584
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v9, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/OutputDev;->updateFont(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3585
    iput-boolean v12, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3588
    :cond_1
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v9, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/OutputDev;->beginStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3589
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/OutputDev;->fastText()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 3590
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/pdf/Gfx;->showSpaceTextStringFast([Lcom/cerience/reader/pdf/PDFObject;I)V

    goto :goto_0

    .line 3594
    :cond_2
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v8

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxFont;->getWMode()I

    move-result v7

    .line 3595
    .local v7, "wMode":I
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 3596
    .local v2, "fontSize":F
    aget-object v8, p1, v12

    iget-object v0, v8, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 3597
    .local v0, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v4

    .line 3598
    .local v4, "len":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-lt v3, v4, :cond_3

    .line 3620
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v9, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v8, v9}, Lcom/cerience/reader/pdf/OutputDev;->endStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0

    .line 3599
    :cond_3
    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 3600
    .local v5, "obj":Ljava/lang/Object;
    instance-of v8, v5, Ljava/lang/Number;

    if-eqz v8, :cond_5

    .line 3603
    check-cast v5, Ljava/lang/Number;

    .end local v5    # "obj":Ljava/lang/Object;
    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 3605
    .local v6, "shift":F
    if-eqz v7, :cond_4

    .line 3606
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    neg-float v9, v6

    mul-float/2addr v9, v2

    div-float/2addr v9, v11

    invoke-virtual {v8, v10, v9}, Lcom/cerience/reader/pdf/GfxState;->textShift(FF)V

    .line 3598
    .end local v6    # "shift":F
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 3609
    .restart local v6    # "shift":F
    :cond_4
    iget-object v8, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    neg-float v9, v6

    mul-float/2addr v9, v2

    div-float/2addr v9, v11

    invoke-virtual {v8, v9, v10}, Lcom/cerience/reader/pdf/GfxState;->textShift(FF)V

    goto :goto_2

    .line 3613
    .end local v6    # "shift":F
    .restart local v5    # "obj":Ljava/lang/Object;
    :cond_5
    instance-of v8, v5, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v8, :cond_6

    .line 3614
    check-cast v5, Lcom/cerience/reader/pdf/PDFString;

    .end local v5    # "obj":Ljava/lang/Object;
    invoke-virtual {v5}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/cerience/reader/pdf/Gfx;->doShowText(Ljava/lang/String;)V

    goto :goto_2

    .line 3616
    .restart local v5    # "obj":Ljava/lang/Object;
    :cond_6
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v8

    .line 3617
    const-string v9, "Element of show/space array must be number or string"

    .line 3616
    invoke-static {v8, v9}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_2
.end method

.method private opShowText([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 3
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v2, 0x0

    .line 3506
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v0

    if-nez v0, :cond_0

    .line 3507
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v0

    const-string v1, "No font in show"

    invoke-static {v0, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 3517
    :goto_0
    return-void

    .line 3510
    :cond_0
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    if-eqz v0, :cond_1

    .line 3511
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateFont(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3512
    iput-boolean v2, p0, Lcom/cerience/reader/pdf/Gfx;->fontChanged:Z

    .line 3514
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->beginStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3515
    aget-object v0, p1, v2

    iget-object v0, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/cerience/reader/pdf/PDFString;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cerience/reader/pdf/Gfx;->doShowText(Ljava/lang/String;)V

    .line 3516
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->endStringOp(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_0
.end method

.method private opStroke([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    const/4 v3, 0x0

    .line 1654
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isCurPt()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1667
    :goto_0
    return-void

    .line 1658
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->isPath()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1659
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 1661
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v2, Lcom/cerience/reader/pdf/GfxRGB;

    invoke-direct {v2, v3, v3, v3}, Lcom/cerience/reader/pdf/GfxRGB;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;Lcom/cerience/reader/pdf/GfxRGB;)V

    .line 1666
    :cond_1
    :goto_1
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->doEndPath()V

    goto :goto_0

    .line 1663
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto :goto_1
.end method

.method private opTextMove([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3452
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineX()F

    move-result v2

    const/4 v3, 0x0

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    add-float v0, v2, v3

    .line 3453
    .local v0, "tx":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineY()F

    move-result v2

    const/4 v3, 0x1

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    add-float v1, v2, v3

    .line 3456
    .local v1, "ty":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3457
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3458
    return-void
.end method

.method private opTextMoveSet([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3464
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineX()F

    move-result v2

    const/4 v3, 0x0

    aget-object v3, p1, v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v3

    add-float v0, v2, v3

    .line 3465
    .local v0, "tx":F
    const/4 v2, 0x1

    aget-object v2, p1, v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFObject;->floatValue()F

    move-result v1

    .line 3466
    .local v1, "ty":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    neg-float v3, v1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setLeading(F)V

    .line 3467
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineY()F

    move-result v2

    add-float/2addr v1, v2

    .line 3468
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3469
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3470
    return-void
.end method

.method private opTextNextLine([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 4
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3495
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineX()F

    move-result v0

    .line 3496
    .local v0, "tx":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getLineY()F

    move-result v2

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getLeading()F

    move-result v3

    sub-float v1, v2, v3

    .line 3497
    .local v1, "ty":F
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->textMoveTo(FF)V

    .line 3498
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateTextPos(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3499
    return-void
.end method

.method private opXObject([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 32
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3849
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->isSmallTransform(Lcom/cerience/reader/pdf/GfxState;)Z

    move-result v11

    .line 3857
    .local v11, "bSmallTransform":Z
    const/4 v3, 0x0

    aget-object v3, p1, v3

    iget-object v0, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    move-object/from16 v20, v0

    check-cast v20, Ljava/lang/String;

    .line 3858
    .local v20, "name":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v0, v20

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxResources;->lookupXObject(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v21

    .local v21, "obj1":Ljava/lang/Object;
    if-nez v21, :cond_1

    .line 3950
    :cond_0
    :goto_0
    return-void

    .line 3861
    :cond_1
    move-object/from16 v0, v21

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v3, :cond_2

    .line 3862
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "XObject \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v20

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' is wrong type"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object/from16 v28, v21

    .line 3865
    check-cast v28, Lcom/cerience/reader/pdf/PDFStream;

    .line 3866
    .local v28, "str":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    const-string v4, "/Subtype"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v22

    .line 3867
    .local v22, "obj2":Ljava/lang/Object;
    const-string v3, "/Image"

    move-object/from16 v0, v22

    if-ne v0, v3, :cond_9

    .line 3868
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/OutputDev;->needNonText()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3869
    if-eqz v11, :cond_3

    .line 3870
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/OutputDev;->incNumSmallImages()V

    .line 3872
    :cond_3
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v0, v20

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxResources;->lookupXObjectNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v26

    .line 3873
    .local v26, "refObj":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getRender()I

    move-result v3

    const/4 v4, 0x4

    if-ge v3, v4, :cond_4

    .line 3874
    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    move-object/from16 v2, v28

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx;->doImage(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;ZZ)Lcom/cerience/reader/render/ImageObj;

    goto :goto_0

    .line 3878
    :cond_4
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    move-object/from16 v2, v28

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx;->doImage(Ljava/lang/Object;Lcom/cerience/reader/pdf/PDFStream;ZZ)Lcom/cerience/reader/render/ImageObj;

    move-result-object v19

    .line 3879
    .local v19, "imgObj":Lcom/cerience/reader/render/ImageObj;
    if-eqz v19, :cond_0

    .line 3881
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v3, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 3882
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v3, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v29

    .line 3883
    .local v29, "tempObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/4 v12, 0x0

    .line 3884
    .local v12, "bbox":Lcom/cerience/reader/render/XYRect;
    invoke-virtual/range {v29 .. v29}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v15

    .local v15, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_5
    :goto_1
    invoke-interface {v15}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-nez v3, :cond_7

    .line 3894
    if-eqz v12, :cond_0

    .line 3896
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    if-eqz v3, :cond_0

    .line 3897
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_0

    .line 3899
    :try_start_0
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v4, 0x0

    move-object/from16 v0, v19

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v19

    iget-object v6, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v6, v6, Lcom/cerience/reader/render/XYRect;->height:I

    const/16 v7, 0x8

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v3 .. v10}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v16

    .line 3900
    .local v16, "encImg":Lcom/cerience/reader/render/EncodedImage;
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v0, v16

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 3902
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, v12, Lcom/cerience/reader/render/XYRect;->width:I

    div-int/lit8 v4, v4, 0x2

    add-int v30, v3, v4

    .line 3903
    .local v30, "textX":I
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v12, Lcom/cerience/reader/render/XYRect;->height:I

    div-int/lit8 v4, v4, 0x2

    add-int v31, v3, v4

    .line 3904
    .local v31, "textY":I
    move/from16 v0, v30

    int-to-float v3, v0

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->width:I

    int-to-float v4, v4

    div-float v17, v3, v4

    .line 3905
    .local v17, "imageXPct":F
    move/from16 v0, v31

    int-to-float v3, v0

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    int-to-float v4, v4

    div-float v18, v3, v4

    .line 3906
    .local v18, "imageYPct":F
    const/4 v3, 0x0

    move/from16 v0, v17

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x3f7d70a4    # 0.99f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v17

    .line 3907
    const/4 v3, 0x0

    move/from16 v0, v18

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v4, 0x3f7d70a4    # 0.99f

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v18

    .line 3908
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    move-object/from16 v0, v19

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_0

    iget v3, v12, Lcom/cerience/reader/render/XYRect;->x:I

    iget v4, v12, Lcom/cerience/reader/render/XYRect;->width:I

    add-int/2addr v3, v4

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->x:I

    if-le v3, v4, :cond_0

    .line 3909
    iget v3, v12, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    move-object/from16 v0, v19

    iget-object v5, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v5, v5, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v4, v5

    if-ge v3, v4, :cond_0

    iget v3, v12, Lcom/cerience/reader/render/XYRect;->y:I

    iget v4, v12, Lcom/cerience/reader/render/XYRect;->height:I

    add-int/2addr v3, v4

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->y:I

    if-le v3, v4, :cond_0

    .line 3911
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/EncImageObj;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v13

    .line 3912
    .local v13, "bm":Landroid/graphics/Bitmap;
    if-eqz v13, :cond_0

    .line 3914
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v17

    float-to-int v0, v3

    move/from16 v24, v0

    .line 3915
    .local v24, "pixelX":I
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v18

    float-to-int v0, v3

    move/from16 v25, v0

    .line 3916
    .local v25, "pixelY":I
    move/from16 v0, v24

    move/from16 v1, v25

    invoke-virtual {v13, v0, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v3

    const v4, 0xffffff

    and-int v14, v3, v4

    .line 3918
    .local v14, "color":I
    invoke-virtual/range {v29 .. v29}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v15

    :cond_6
    :goto_2
    invoke-interface {v15}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3919
    invoke-interface {v15}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v27

    check-cast v27, Lcom/cerience/reader/render/RenderObj;

    .line 3920
    .local v27, "ro":Lcom/cerience/reader/render/RenderObj;
    const/4 v3, 0x2

    move-object/from16 v0, v27

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/RenderObj;->getFlag(C)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 3921
    const/4 v3, 0x2

    move-object/from16 v0, v27

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/RenderObj;->clearFlag(C)V

    .line 3922
    move-object/from16 v0, v27

    iput v14, v0, Lcom/cerience/reader/render/RenderObj;->color:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 3927
    .end local v13    # "bm":Landroid/graphics/Bitmap;
    .end local v14    # "color":I
    .end local v16    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v17    # "imageXPct":F
    .end local v18    # "imageYPct":F
    .end local v24    # "pixelX":I
    .end local v25    # "pixelY":I
    .end local v27    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v30    # "textX":I
    .end local v31    # "textY":I
    :catch_0
    move-exception v3

    goto/16 :goto_0

    .line 3885
    :cond_7
    invoke-interface {v15}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v27

    check-cast v27, Lcom/cerience/reader/render/RenderObj;

    .line 3886
    .restart local v27    # "ro":Lcom/cerience/reader/render/RenderObj;
    const/4 v3, 0x2

    move-object/from16 v0, v27

    invoke-virtual {v0, v3}, Lcom/cerience/reader/render/RenderObj;->getFlag(C)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 3887
    if-nez v12, :cond_8

    .line 3888
    new-instance v12, Lcom/cerience/reader/render/XYRect;

    .end local v12    # "bbox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v27

    iget-object v3, v0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v12, v3}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 3889
    .restart local v12    # "bbox":Lcom/cerience/reader/render/XYRect;
    goto/16 :goto_1

    .line 3890
    :cond_8
    move-object/from16 v0, v27

    iget-object v3, v0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-virtual {v12, v3}, Lcom/cerience/reader/render/XYRect;->union(Lcom/cerience/reader/render/XYRect;)V

    goto/16 :goto_1

    .line 3935
    .end local v12    # "bbox":Lcom/cerience/reader/render/XYRect;
    .end local v15    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "imgObj":Lcom/cerience/reader/render/ImageObj;
    .end local v26    # "refObj":Ljava/lang/Object;
    .end local v27    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v29    # "tempObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_9
    const-string v3, "/Form"

    move-object/from16 v0, v22

    if-ne v0, v3, :cond_b

    .line 3936
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    move-object/from16 v0, v20

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/GfxResources;->lookupXObjectNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v26

    .line 3937
    .restart local v26    # "refObj":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/OutputDev;->useDrawForm()Z

    move-result v3

    if-eqz v3, :cond_a

    move-object/from16 v0, v26

    instance-of v3, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v3, :cond_a

    .line 3938
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v26, Lcom/cerience/reader/pdf/PDFRef;

    .end local v26    # "refObj":Ljava/lang/Object;
    move-object/from16 v0, v26

    invoke-virtual {v3, v0}, Lcom/cerience/reader/pdf/OutputDev;->drawForm(Lcom/cerience/reader/pdf/PDFRef;)V

    goto/16 :goto_0

    .line 3940
    .restart local v26    # "refObj":Ljava/lang/Object;
    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v1, v28

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Gfx;->doForm(Lcom/cerience/reader/pdf/PDFStream;)V

    goto/16 :goto_0

    .line 3942
    .end local v26    # "refObj":Ljava/lang/Object;
    :cond_b
    const-string v3, "/PS"

    move-object/from16 v0, v22

    if-ne v0, v3, :cond_d

    .line 3943
    invoke-virtual/range {v28 .. v28}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v3

    const-string v4, "/Level1"

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v23

    .line 3944
    .local v23, "obj3":Ljava/lang/Object;
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, v23

    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v4, :cond_c

    check-cast v23, Lcom/cerience/reader/pdf/PDFStream;

    .end local v23    # "obj3":Ljava/lang/Object;
    :goto_3
    move-object/from16 v0, v28

    move-object/from16 v1, v23

    invoke-virtual {v3, v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->psXObject(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFStream;)V

    goto/16 :goto_0

    .restart local v23    # "obj3":Ljava/lang/Object;
    :cond_c
    const/16 v23, 0x0

    goto :goto_3

    .line 3945
    .end local v23    # "obj3":Ljava/lang/Object;
    :cond_d
    move-object/from16 v0, v22

    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_e

    move-object/from16 v3, v22

    check-cast v3, Ljava/lang/String;

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 3946
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unknown XObject subtype \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v22, Ljava/lang/String;

    .end local v22    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v22

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 3948
    .restart local v22    # "obj2":Ljava/lang/Object;
    :cond_e
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v3

    const-string v4, "XObject subtype is missing or wrong type"

    invoke-static {v3, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_0
.end method

.method private showSpaceTextStringFast([Lcom/cerience/reader/pdf/PDFObject;I)V
    .locals 25
    .param p1, "args"    # [Lcom/cerience/reader/pdf/PDFObject;
    .param p2, "numArgs"    # I

    .prologue
    .line 3640
    const/16 v1, 0x8

    new-array v0, v1, [I

    move-object/from16 v24, v0

    .line 3642
    .local v24, "u":[I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->beginString(Lcom/cerience/reader/pdf/GfxState;Ljava/lang/String;)V

    .line 3644
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getFont()Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v9

    check-cast v9, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .line 3645
    .local v9, "font":Lcom/cerience/reader/pdf/Gfx8BitFont;
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getFontSize()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v10

    .line 3646
    .local v10, "fontSize":F
    const/4 v1, 0x0

    aget-object v1, p1, v1

    iget-object v8, v1, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    check-cast v8, Lcom/cerience/reader/pdf/PDFArray;

    .line 3647
    .local v8, "a":Lcom/cerience/reader/pdf/PDFArray;
    invoke-virtual {v8}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v15

    .line 3649
    .local v15, "len":I
    new-instance v21, Lcom/cerience/reader/pdf/FPoint;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getCurX()F

    move-result v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getCurY()F

    move-result v2

    move-object/from16 v0, v21

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/FPoint;-><init>(FF)V

    .line 3650
    .local v21, "startPoint":Lcom/cerience/reader/pdf/FPoint;
    const/4 v7, 0x0

    .line 3651
    .local v7, "totalNumChars":I
    const/16 v16, 0x0

    .local v16, "maxTdx":F
    move/from16 v22, v16

    .line 3652
    .local v22, "tdx":F
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_0
    if-lt v13, v15, :cond_0

    .line 3681
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->xPtsBuffer:[F

    move-object/from16 v0, v21

    iget v2, v0, Lcom/cerience/reader/pdf/FPoint;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float v4, v16, v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->textTransformDeltaX(F)F

    move-result v3

    add-float/2addr v2, v3

    aput v2, v1, v7

    .line 3682
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->textBuffer:[C

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->glyphBuffer:[C

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/pdf/Gfx;->xPtsBuffer:[F

    move-object/from16 v0, v21

    iget v6, v0, Lcom/cerience/reader/pdf/FPoint;->y:F

    invoke-virtual/range {v1 .. v7}, Lcom/cerience/reader/pdf/OutputDev;->drawStringFast(Lcom/cerience/reader/pdf/GfxState;[C[C[FFI)V

    .line 3684
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float v3, v22, v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->textTransformDeltaX(F)F

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/cerience/reader/pdf/GfxState;->shift(FF)V

    .line 3685
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/OutputDev;->endString(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3686
    return-void

    .line 3653
    :cond_0
    invoke-virtual {v8, v13}, Lcom/cerience/reader/pdf/PDFArray;->getFast(I)Ljava/lang/Object;

    move-result-object v18

    .line 3654
    .local v18, "obj":Ljava/lang/Object;
    move-object/from16 v0, v18

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_1

    .line 3657
    check-cast v18, Ljava/lang/Number;

    .end local v18    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->intValue()I

    move-result v20

    .line 3658
    .local v20, "shift":I
    move/from16 v0, v20

    int-to-float v1, v0

    mul-float/2addr v1, v10

    sub-float v22, v22, v1

    .line 3652
    .end local v20    # "shift":I
    :goto_1
    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 3659
    .restart local v18    # "obj":Ljava/lang/Object;
    :cond_1
    move-object/from16 v0, v18

    instance-of v1, v0, Lcom/cerience/reader/pdf/PDFString;

    if-eqz v1, :cond_3

    .line 3661
    check-cast v18, Lcom/cerience/reader/pdf/PDFString;

    .end local v18    # "obj":Ljava/lang/Object;
    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/PDFString;->getString()Ljava/lang/String;

    move-result-object v19

    .line 3662
    .local v19, "s":Ljava/lang/String;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v17

    .line 3663
    .local v17, "numChars":I
    const/4 v14, 0x0

    .local v14, "j":I
    move/from16 v23, v7

    .end local v7    # "totalNumChars":I
    .local v23, "totalNumChars":I
    :goto_2
    move/from16 v0, v17

    if-lt v14, v0, :cond_2

    move/from16 v7, v23

    .line 3675
    .end local v23    # "totalNumChars":I
    .restart local v7    # "totalNumChars":I
    goto :goto_1

    .line 3664
    .end local v7    # "totalNumChars":I
    .restart local v23    # "totalNumChars":I
    :cond_2
    move-object/from16 v0, v19

    invoke-virtual {v0, v14}, Ljava/lang/String;->charAt(I)C

    move-result v1

    and-int/lit16 v11, v1, 0xff

    .line 3665
    .local v11, "glyph":I
    move-object/from16 v0, v24

    invoke-virtual {v9, v11, v0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getCharUnicode(I[I)I

    .line 3668
    invoke-virtual {v9, v11}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getWidth(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v10

    float-to-int v12, v1

    .line 3669
    .local v12, "glyphWidth":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->textBuffer:[C

    const/4 v2, 0x0

    aget v2, v24, v2

    int-to-char v2, v2

    aput-char v2, v1, v23

    .line 3670
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->glyphBuffer:[C

    int-to-char v2, v11

    aput-char v2, v1, v23

    .line 3671
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx;->xPtsBuffer:[F

    add-int/lit8 v7, v23, 0x1

    .end local v23    # "totalNumChars":I
    .restart local v7    # "totalNumChars":I
    move-object/from16 v0, v21

    iget v2, v0, Lcom/cerience/reader/pdf/FPoint;->x:F

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float v4, v22, v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/GfxState;->textTransformDeltaX(F)F

    move-result v3

    add-float/2addr v2, v3

    aput v2, v1, v23

    .line 3672
    int-to-float v1, v12

    add-float v22, v22, v1

    .line 3673
    move/from16 v16, v22

    .line 3663
    add-int/lit8 v14, v14, 0x1

    move/from16 v23, v7

    .end local v7    # "totalNumChars":I
    .restart local v23    # "totalNumChars":I
    goto :goto_2

    .line 3676
    .end local v11    # "glyph":I
    .end local v12    # "glyphWidth":I
    .end local v14    # "j":I
    .end local v17    # "numChars":I
    .end local v19    # "s":Ljava/lang/String;
    .end local v23    # "totalNumChars":I
    .restart local v7    # "totalNumChars":I
    .restart local v18    # "obj":Ljava/lang/Object;
    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v1

    .line 3677
    const-string v2, "Element of show/space array must be number or string"

    .line 3676
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method


# virtual methods
.method display(Ljava/lang/Object;)V
    .locals 1
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    .line 230
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/Gfx;->display(Ljava/lang/Object;Z)V

    .line 231
    return-void
.end method

.method display(Ljava/lang/Object;Z)V
    .locals 6
    .param p1, "obj"    # Ljava/lang/Object;
    .param p2, "topLevel"    # Z

    .prologue
    const/4 v3, -0x1

    .line 240
    instance-of v2, p1, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_3

    move-object v0, p1

    .line 241
    check-cast v0, Lcom/cerience/reader/pdf/PDFArray;

    .line 242
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 252
    .end local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    :cond_0
    new-instance v2, Lcom/cerience/reader/pdf/Parser;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    new-instance v4, Lcom/cerience/reader/pdf/Lexer;

    iget-object v5, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-direct {v4, v5, p1}, Lcom/cerience/reader/pdf/Lexer;-><init>(Lcom/cerience/reader/pdf/XRef;Ljava/lang/Object;)V

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/cerience/reader/pdf/Parser;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/Lexer;Z)V

    iput-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    .line 255
    invoke-direct {p0, p2}, Lcom/cerience/reader/pdf/Gfx;->go(Z)V

    .line 258
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/Parser;->close()V

    .line 259
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    .line 260
    :goto_1
    return-void

    .line 243
    .restart local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .restart local v1    # "i":I
    :cond_1
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v2, :cond_2

    .line 244
    const-string v2, "Weird page contents"

    invoke-static {v3, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1

    .line 242
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 248
    .end local v0    # "array":Lcom/cerience/reader/pdf/PDFArray;
    .end local v1    # "i":I
    :cond_3
    instance-of v2, p1, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v2, :cond_0

    .line 249
    const-string v2, "Weird page contents"

    invoke-static {v3, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1
.end method

.method doForm1(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFDict;[F[FZZLcom/cerience/reader/pdf/GfxColorSpace;ZZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V
    .locals 11
    .param p1, "str"    # Lcom/cerience/reader/pdf/PDFStream;
    .param p2, "resDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "matrix"    # [F
    .param p4, "bbox"    # [F
    .param p5, "transpGroup"    # Z
    .param p6, "softMask"    # Z
    .param p7, "blendingColorSpace"    # Lcom/cerience/reader/pdf/GfxColorSpace;
    .param p8, "isolated"    # Z
    .param p9, "knockout"    # Z
    .param p10, "alpha"    # Z
    .param p11, "transferFunc"    # Lcom/cerience/reader/pdf/Function;
    .param p12, "backdropColor"    # Lcom/cerience/reader/pdf/GfxColor;

    .prologue
    .line 4381
    const/4 v0, 0x6

    new-array v9, v0, [F

    .line 4385
    .local v9, "oldBaseMatrix":[F
    invoke-virtual {p0, p2}, Lcom/cerience/reader/pdf/Gfx;->pushResources(Lcom/cerience/reader/pdf/PDFDict;)V

    .line 4388
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->saveState()V

    .line 4391
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 4394
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v0, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 4397
    iget-object v10, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    .line 4400
    .local v10, "oldParser":Lcom/cerience/reader/pdf/Parser;
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget v1, p3, v1

    const/4 v2, 0x1

    aget v2, p3, v2

    const/4 v3, 0x2

    aget v3, p3, v3

    .line 4401
    const/4 v4, 0x3

    aget v4, p3, v4

    const/4 v5, 0x4

    aget v5, p3, v5

    const/4 v6, 0x5

    aget v6, p3, v6

    .line 4400
    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxState;->concatCTM(FFFFFF)V

    .line 4402
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v2, 0x0

    aget v2, p3, v2

    const/4 v3, 0x1

    aget v3, p3, v3

    const/4 v4, 0x2

    aget v4, p3, v4

    .line 4403
    const/4 v5, 0x3

    aget v5, p3, v5

    const/4 v6, 0x4

    aget v6, p3, v6

    const/4 v7, 0x5

    aget v7, p3, v7

    .line 4402
    invoke-virtual/range {v0 .. v7}, Lcom/cerience/reader/pdf/OutputDev;->updateCTM(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V

    .line 4406
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget v1, p4, v1

    const/4 v2, 0x1

    aget v2, p4, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 4407
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x2

    aget v1, p4, v1

    const/4 v2, 0x1

    aget v2, p4, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4408
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x2

    aget v1, p4, v1

    const/4 v2, 0x3

    aget v2, p4, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4409
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    aget v1, p4, v1

    const/4 v2, 0x3

    aget v2, p4, v2

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4410
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 4411
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 4412
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4413
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 4415
    if-nez p6, :cond_0

    if-eqz p5, :cond_4

    .line 4416
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getBlendMode()I

    move-result v0

    if-eqz v0, :cond_1

    .line 4417
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/GfxState;->setBlendMode(I)V

    .line 4418
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateBlendMode(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4420
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_2

    .line 4421
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->setFillOpacity(D)V

    .line 4422
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateFillOpacity(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4424
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->getStrokeOpacity()D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_3

    .line 4425
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxState;->setStrokeOpacity(D)V

    .line 4426
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeOpacity(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4428
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->clearSoftMask(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4429
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object v2, p4

    move-object/from16 v3, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p6

    invoke-virtual/range {v0 .. v6}, Lcom/cerience/reader/pdf/OutputDev;->beginTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;[FLcom/cerience/reader/pdf/GfxColorSpace;ZZZ)V

    .line 4434
    :cond_4
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_0
    const/4 v0, 0x6

    if-lt v8, v0, :cond_8

    .line 4440
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/cerience/reader/pdf/Gfx;->display(Ljava/lang/Object;Z)V

    .line 4442
    if-nez p6, :cond_5

    if-eqz p5, :cond_6

    .line 4443
    :cond_5
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->endTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4447
    :cond_6
    const/4 v8, 0x0

    :goto_1
    const/4 v0, 0x6

    if-lt v8, v0, :cond_9

    .line 4452
    iput-object v10, p0, Lcom/cerience/reader/pdf/Gfx;->parser:Lcom/cerience/reader/pdf/Parser;

    .line 4455
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 4458
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->popResources()V

    .line 4460
    if-eqz p6, :cond_a

    .line 4461
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object v2, p4

    move/from16 v3, p10

    move-object/from16 v4, p11

    move-object/from16 v5, p12

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/pdf/OutputDev;->setSoftMask(Lcom/cerience/reader/pdf/GfxState;[FZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    .line 4465
    :cond_7
    :goto_2
    return-void

    .line 4435
    :cond_8
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    aget v0, v0, v8

    aput v0, v9, v8

    .line 4436
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v1

    aget v1, v1, v8

    aput v1, v0, v8

    .line 4434
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 4448
    :cond_9
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    aget v1, v9, v8

    aput v1, v0, v8

    .line 4447
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 4462
    :cond_a
    if-eqz p5, :cond_7

    .line 4463
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1, p4}, Lcom/cerience/reader/pdf/OutputDev;->paintTransparencyGroup(Lcom/cerience/reader/pdf/GfxState;[F)V

    goto :goto_2
.end method

.method doGouraudTriangleShFill(Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;)V
    .locals 13
    .param p1, "shading"    # Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    .prologue
    .line 3109
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_0
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getNTriangles()I

    move-result v0

    if-lt v12, v0, :cond_1

    .line 3123
    :cond_0
    return-void

    .line 3110
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/OutputDev;->cancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3111
    const/4 v0, 0x0

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleX(II)F

    move-result v1

    .line 3112
    .local v1, "x0":F
    const/4 v0, 0x0

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleY(II)F

    move-result v2

    .line 3113
    .local v2, "y0":F
    const/4 v0, 0x0

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleColor(II)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v3

    .line 3114
    .local v3, "color0":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v0, 0x1

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleX(II)F

    move-result v4

    .line 3115
    .local v4, "x1":F
    const/4 v0, 0x1

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleY(II)F

    move-result v5

    .line 3116
    .local v5, "y1":F
    const/4 v0, 0x1

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleColor(II)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v6

    .line 3117
    .local v6, "color1":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v0, 0x2

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleX(II)F

    move-result v7

    .line 3118
    .local v7, "x2":F
    const/4 v0, 0x2

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleY(II)F

    move-result v8

    .line 3119
    .local v8, "y2":F
    const/4 v0, 0x2

    invoke-virtual {p1, v12, v0}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getTriangleColor(II)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v9

    .line 3121
    .local v9, "color2":Lcom/cerience/reader/pdf/GfxColor;
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v10

    const/4 v11, 0x0

    move-object v0, p0

    .line 3120
    invoke-virtual/range {v0 .. v11}, Lcom/cerience/reader/pdf/Gfx;->gouraudFillTriangle(FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;II)V

    .line 3109
    add-int/lit8 v12, v12, 0x1

    goto :goto_0
.end method

.method doPatchMeshShFill(Lcom/cerience/reader/pdf/GfxPatchMeshShading;)V
    .locals 4
    .param p1, "shading"    # Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    .prologue
    .line 3181
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getNPatches()I

    move-result v2

    const/16 v3, 0x100

    if-lt v2, v3, :cond_1

    .line 3182
    const/4 v1, 0x4

    .line 3204
    .local v1, "start":I
    :goto_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getNPatches()I

    move-result v2

    if-lt v0, v2, :cond_5

    .line 3208
    :cond_0
    return-void

    .line 3183
    .end local v0    # "i":I
    .end local v1    # "start":I
    :cond_1
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getNPatches()I

    move-result v2

    const/16 v3, 0x40

    if-lt v2, v3, :cond_2

    .line 3184
    const/4 v1, 0x3

    .line 3185
    .restart local v1    # "start":I
    goto :goto_0

    .end local v1    # "start":I
    :cond_2
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getNPatches()I

    move-result v2

    const/16 v3, 0x10

    if-lt v2, v3, :cond_3

    .line 3186
    const/4 v1, 0x2

    .line 3187
    .restart local v1    # "start":I
    goto :goto_0

    .end local v1    # "start":I
    :cond_3
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getNPatches()I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_4

    .line 3188
    const/4 v1, 0x1

    .line 3189
    .restart local v1    # "start":I
    goto :goto_0

    .line 3190
    .end local v1    # "start":I
    :cond_4
    const/4 v1, 0x0

    .restart local v1    # "start":I
    goto :goto_0

    .line 3205
    .restart local v0    # "i":I
    :cond_5
    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->cancelled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 3206
    invoke-virtual {p1, v0}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getPatch(I)Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    move-result-object v2

    invoke-virtual {p0, v2, p1, v1}, Lcom/cerience/reader/pdf/Gfx;->fillPatch(Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;Lcom/cerience/reader/pdf/GfxPatchMeshShading;I)V

    .line 3204
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method doPatternStroke()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1864
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/OutputDev;->needNonText()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1883
    :cond_0
    :goto_0
    return-void

    .line 1868
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxState;->getStrokePattern()Lcom/cerience/reader/pdf/GfxPattern;

    move-result-object v0

    .local v0, "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    if-eqz v0, :cond_0

    .line 1871
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPattern;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 1879
    invoke-direct {p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unimplemented pattern type ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1880
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxPattern;->getType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") in stroke"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1879
    invoke-static {v1, v2}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0

    .line 1873
    :pswitch_0
    check-cast v0, Lcom/cerience/reader/pdf/GfxTilingPattern;

    .end local v0    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    invoke-virtual {p0, v0, v3, v2}, Lcom/cerience/reader/pdf/Gfx;->doTilingPatternFill(Lcom/cerience/reader/pdf/GfxTilingPattern;ZZ)V

    goto :goto_0

    .line 1876
    .restart local v0    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    :pswitch_1
    check-cast v0, Lcom/cerience/reader/pdf/GfxShadingPattern;

    .end local v0    # "pattern":Lcom/cerience/reader/pdf/GfxPattern;
    invoke-virtual {p0, v0, v3, v2}, Lcom/cerience/reader/pdf/Gfx;->doShadingPatternFill(Lcom/cerience/reader/pdf/GfxShadingPattern;ZZ)V

    goto :goto_0

    .line 1871
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method doShadingPatternFill(Lcom/cerience/reader/pdf/GfxShadingPattern;ZZ)V
    .locals 20
    .param p1, "sPat"    # Lcom/cerience/reader/pdf/GfxShadingPattern;
    .param p2, "stroke"    # Z
    .param p3, "eoFill"    # Z

    .prologue
    .line 2178
    const/4 v2, 0x6

    new-array v15, v2, [F

    .line 2179
    .local v15, "m":[F
    const/4 v2, 0x6

    new-array v14, v2, [F

    .line 2180
    .local v14, "ictm":[F
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v16, v0

    .line 2184
    .local v16, "m1":[F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxShadingPattern;->getShading()Lcom/cerience/reader/pdf/GfxShading;

    move-result-object v19

    .line 2187
    .local v19, "shading":Lcom/cerience/reader/pdf/GfxShading;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxPath;->clone()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/cerience/reader/pdf/GfxPath;

    .line 2188
    .local v18, "savedPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->saveState()V

    .line 2191
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxShading;->getHasBBox()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2192
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxShading;->getBBox()Lcom/cerience/reader/pdf/GfxBBox;

    move-result-object v10

    .line 2193
    .local v10, "bbox":Lcom/cerience/reader/pdf/GfxBBox;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v3, v10, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    iget v4, v10, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 2194
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v3, v10, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    iget v4, v10, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2195
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v3, v10, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    iget v4, v10, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2196
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    iget v3, v10, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    iget v4, v10, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 2197
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 2198
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 2199
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2200
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxPath;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/pdf/GfxPath;

    invoke-virtual {v3, v2}, Lcom/cerience/reader/pdf/GfxState;->setPath(Lcom/cerience/reader/pdf/GfxPath;)V

    .line 2204
    .end local v10    # "bbox":Lcom/cerience/reader/pdf/GfxBBox;
    :cond_0
    if-eqz p2, :cond_2

    .line 2205
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clipToStrokePath()V

    .line 2206
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->clipToStrokePath(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2217
    :goto_0
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 2218
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2221
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxShading;->getHasBackground()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2222
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxShading;->getBackground()Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 2223
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 2224
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 2226
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 2229
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v12

    .line 2230
    .local v12, "ctm":[F
    move-object/from16 v0, p0

    iget-object v11, v0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    .line 2231
    .local v11, "btm":[F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxShadingPattern;->getMatrix()[F

    move-result-object v17

    .line 2234
    .local v17, "ptm":[F
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    aget v3, v12, v3

    const/4 v4, 0x3

    aget v4, v12, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v12, v4

    const/4 v5, 0x2

    aget v5, v12, v5

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    div-float v13, v2, v3

    .line 2235
    .local v13, "det":F
    const/4 v2, 0x0

    const/4 v3, 0x3

    aget v3, v12, v3

    mul-float/2addr v3, v13

    aput v3, v14, v2

    .line 2236
    const/4 v2, 0x1

    const/4 v3, 0x1

    aget v3, v12, v3

    neg-float v3, v3

    mul-float/2addr v3, v13

    aput v3, v14, v2

    .line 2237
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v12, v3

    neg-float v3, v3

    mul-float/2addr v3, v13

    aput v3, v14, v2

    .line 2238
    const/4 v2, 0x3

    const/4 v3, 0x0

    aget v3, v12, v3

    mul-float/2addr v3, v13

    aput v3, v14, v2

    .line 2239
    const/4 v2, 0x4

    const/4 v3, 0x2

    aget v3, v12, v3

    const/4 v4, 0x5

    aget v4, v12, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v12, v4

    const/4 v5, 0x4

    aget v5, v12, v5

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v3, v13

    aput v3, v14, v2

    .line 2240
    const/4 v2, 0x5

    const/4 v3, 0x1

    aget v3, v12, v3

    const/4 v4, 0x4

    aget v4, v12, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x0

    aget v4, v12, v4

    const/4 v5, 0x5

    aget v5, v12, v5

    mul-float/2addr v4, v5

    sub-float/2addr v3, v4

    mul-float/2addr v3, v13

    aput v3, v14, v2

    .line 2242
    const/4 v2, 0x0

    const/4 v3, 0x0

    aget v3, v17, v3

    const/4 v4, 0x0

    aget v4, v11, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v17, v4

    const/4 v5, 0x2

    aget v5, v11, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v16, v2

    .line 2243
    const/4 v2, 0x1

    const/4 v3, 0x0

    aget v3, v17, v3

    const/4 v4, 0x1

    aget v4, v11, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v17, v4

    const/4 v5, 0x3

    aget v5, v11, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v16, v2

    .line 2244
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v17, v3

    const/4 v4, 0x0

    aget v4, v11, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v17, v4

    const/4 v5, 0x2

    aget v5, v11, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v16, v2

    .line 2245
    const/4 v2, 0x3

    const/4 v3, 0x2

    aget v3, v17, v3

    const/4 v4, 0x1

    aget v4, v11, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v17, v4

    const/4 v5, 0x3

    aget v5, v11, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v16, v2

    .line 2246
    const/4 v2, 0x4

    const/4 v3, 0x4

    aget v3, v17, v3

    const/4 v4, 0x0

    aget v4, v11, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v17, v4

    const/4 v5, 0x2

    aget v5, v11, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v11, v4

    add-float/2addr v3, v4

    aput v3, v16, v2

    .line 2247
    const/4 v2, 0x5

    const/4 v3, 0x4

    aget v3, v17, v3

    const/4 v4, 0x1

    aget v4, v11, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v17, v4

    const/4 v5, 0x3

    aget v5, v11, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v11, v4

    add-float/2addr v3, v4

    aput v3, v16, v2

    .line 2249
    const/4 v2, 0x0

    const/4 v3, 0x0

    aget v3, v16, v3

    const/4 v4, 0x0

    aget v4, v14, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v16, v4

    const/4 v5, 0x2

    aget v5, v14, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v15, v2

    .line 2250
    const/4 v2, 0x1

    const/4 v3, 0x0

    aget v3, v16, v3

    const/4 v4, 0x1

    aget v4, v14, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v16, v4

    const/4 v5, 0x3

    aget v5, v14, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v15, v2

    .line 2251
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v16, v3

    const/4 v4, 0x0

    aget v4, v14, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v16, v4

    const/4 v5, 0x2

    aget v5, v14, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v15, v2

    .line 2252
    const/4 v2, 0x3

    const/4 v3, 0x2

    aget v3, v16, v3

    const/4 v4, 0x1

    aget v4, v14, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v16, v4

    const/4 v5, 0x3

    aget v5, v14, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    aput v3, v15, v2

    .line 2253
    const/4 v2, 0x4

    const/4 v3, 0x4

    aget v3, v16, v3

    const/4 v4, 0x0

    aget v4, v14, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v16, v4

    const/4 v5, 0x2

    aget v5, v14, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v14, v4

    add-float/2addr v3, v4

    aput v3, v15, v2

    .line 2254
    const/4 v2, 0x5

    const/4 v3, 0x4

    aget v3, v16, v3

    const/4 v4, 0x1

    aget v4, v14, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v16, v4

    const/4 v5, 0x3

    aget v5, v14, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v14, v4

    add-float/2addr v3, v4

    aput v3, v15, v2

    .line 2257
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    aget v3, v15, v3

    const/4 v4, 0x1

    aget v4, v15, v4

    const/4 v5, 0x2

    aget v5, v15, v5

    const/4 v6, 0x3

    aget v6, v15, v6

    const/4 v7, 0x4

    aget v7, v15, v7

    const/4 v8, 0x5

    aget v8, v15, v8

    invoke-virtual/range {v2 .. v8}, Lcom/cerience/reader/pdf/GfxState;->concatCTM(FFFFFF)V

    .line 2258
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x0

    aget v4, v15, v4

    const/4 v5, 0x1

    aget v5, v15, v5

    const/4 v6, 0x2

    aget v6, v15, v6

    const/4 v7, 0x3

    aget v7, v15, v7

    const/4 v8, 0x4

    aget v8, v15, v8

    const/4 v9, 0x5

    aget v9, v15, v9

    invoke-virtual/range {v2 .. v9}, Lcom/cerience/reader/pdf/OutputDev;->updateCTM(Lcom/cerience/reader/pdf/GfxState;FFFFFF)V

    .line 2261
    invoke-virtual/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxShading;->getType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 2282
    .end local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 2283
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v18

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setPath(Lcom/cerience/reader/pdf/GfxPath;)V

    .line 2284
    return-void

    .line 2208
    .end local v11    # "btm":[F
    .end local v12    # "ctm":[F
    .end local v13    # "det":F
    .end local v17    # "ptm":[F
    .restart local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 2209
    if-eqz p3, :cond_3

    .line 2210
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->eoClip(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_0

    .line 2212
    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_0

    .line 2263
    .restart local v11    # "btm":[F
    .restart local v12    # "ctm":[F
    .restart local v13    # "det":F
    .restart local v17    # "ptm":[F
    :pswitch_0
    check-cast v19, Lcom/cerience/reader/pdf/GfxFunctionShading;

    .end local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Gfx;->doFunctionShFill(Lcom/cerience/reader/pdf/GfxFunctionShading;)V

    goto :goto_1

    .line 2266
    .restart local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_1
    check-cast v19, Lcom/cerience/reader/pdf/GfxAxialShading;

    .end local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Gfx;->doAxialShFill(Lcom/cerience/reader/pdf/GfxAxialShading;)V

    goto :goto_1

    .line 2269
    .restart local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_2
    check-cast v19, Lcom/cerience/reader/pdf/GfxRadialShading;

    .end local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/cerience/reader/pdf/Gfx;->doRadialShFill(Lcom/cerience/reader/pdf/GfxRadialShading;)V

    goto :goto_1

    .line 2273
    .restart local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_3
    check-cast v19, Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;

    .end local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx;->doGouraudTriangleShFill(Lcom/cerience/reader/pdf/GfxGouraudTriangleShading;)V

    goto :goto_1

    .line 2277
    .restart local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    :pswitch_4
    check-cast v19, Lcom/cerience/reader/pdf/GfxPatchMeshShading;

    .end local v19    # "shading":Lcom/cerience/reader/pdf/GfxShading;
    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx;->doPatchMeshShFill(Lcom/cerience/reader/pdf/GfxPatchMeshShading;)V

    goto :goto_1

    .line 2261
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method doTilingPatternFill(Lcom/cerience/reader/pdf/GfxTilingPattern;ZZ)V
    .locals 86
    .param p1, "tPat"    # Lcom/cerience/reader/pdf/GfxTilingPattern;
    .param p2, "stroke"    # Z
    .param p3, "eoFill"    # Z

    .prologue
    .line 1894
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v48, v0

    .line 1895
    .local v48, "m":[F
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v43, v0

    .line 1896
    .local v43, "ictm":[F
    const/4 v2, 0x6

    new-array v5, v2, [F

    .line 1897
    .local v5, "m1":[F
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v58, v0

    .line 1898
    .local v58, "pbm":[F
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v44, v0

    .line 1904
    .local v44, "imb":[F
    if-eqz p2, :cond_2

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v54

    :goto_0
    check-cast v54, Lcom/cerience/reader/pdf/GfxPatternColorSpace;

    .line 1908
    .local v54, "patCS":Lcom/cerience/reader/pdf/GfxPatternColorSpace;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v37

    .line 1909
    .local v37, "ctm":[F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    move-object/from16 v34, v0

    .line 1910
    .local v34, "btm":[F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getMatrix()[F

    move-result-object v60

    .line 1913
    .local v60, "ptm":[F
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    aget v3, v37, v3

    const/4 v4, 0x3

    aget v4, v37, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v37, v4

    const/4 v8, 0x2

    aget v8, v37, v8

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    div-float v38, v2, v3

    .line 1914
    .local v38, "det":F
    const/4 v2, 0x0

    const/4 v3, 0x3

    aget v3, v37, v3

    mul-float v3, v3, v38

    aput v3, v43, v2

    .line 1915
    const/4 v2, 0x1

    const/4 v3, 0x1

    aget v3, v37, v3

    neg-float v3, v3

    mul-float v3, v3, v38

    aput v3, v43, v2

    .line 1916
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v37, v3

    neg-float v3, v3

    mul-float v3, v3, v38

    aput v3, v43, v2

    .line 1917
    const/4 v2, 0x3

    const/4 v3, 0x0

    aget v3, v37, v3

    mul-float v3, v3, v38

    aput v3, v43, v2

    .line 1918
    const/4 v2, 0x4

    const/4 v3, 0x2

    aget v3, v37, v3

    const/4 v4, 0x5

    aget v4, v37, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v37, v4

    const/4 v8, 0x4

    aget v8, v37, v8

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v38

    aput v3, v43, v2

    .line 1919
    const/4 v2, 0x5

    const/4 v3, 0x1

    aget v3, v37, v3

    const/4 v4, 0x4

    aget v4, v37, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x0

    aget v4, v37, v4

    const/4 v8, 0x5

    aget v8, v37, v8

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v38

    aput v3, v43, v2

    .line 1921
    const/4 v2, 0x0

    const/4 v3, 0x0

    aget v3, v60, v3

    const/4 v4, 0x0

    aget v4, v34, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v60, v4

    const/4 v8, 0x2

    aget v8, v34, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 1922
    const/4 v2, 0x1

    const/4 v3, 0x0

    aget v3, v60, v3

    const/4 v4, 0x1

    aget v4, v34, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v60, v4

    const/4 v8, 0x3

    aget v8, v34, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 1923
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v60, v3

    const/4 v4, 0x0

    aget v4, v34, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v60, v4

    const/4 v8, 0x2

    aget v8, v34, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 1924
    const/4 v2, 0x3

    const/4 v3, 0x2

    aget v3, v60, v3

    const/4 v4, 0x1

    aget v4, v34, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v60, v4

    const/4 v8, 0x3

    aget v8, v34, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 1925
    const/4 v2, 0x4

    const/4 v3, 0x4

    aget v3, v60, v3

    const/4 v4, 0x0

    aget v4, v34, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v60, v4

    const/4 v8, 0x2

    aget v8, v34, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v34, v4

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 1926
    const/4 v2, 0x5

    const/4 v3, 0x4

    aget v3, v60, v3

    const/4 v4, 0x1

    aget v4, v34, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v60, v4

    const/4 v8, 0x3

    aget v8, v34, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v34, v4

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 1928
    const/4 v2, 0x0

    const/4 v3, 0x0

    aget v3, v5, v3

    const/4 v4, 0x0

    aget v4, v43, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v5, v4

    const/4 v8, 0x2

    aget v8, v43, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v48, v2

    .line 1929
    const/4 v2, 0x1

    const/4 v3, 0x0

    aget v3, v5, v3

    const/4 v4, 0x1

    aget v4, v43, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v5, v4

    const/4 v8, 0x3

    aget v8, v43, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v48, v2

    .line 1930
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v5, v3

    const/4 v4, 0x0

    aget v4, v43, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v5, v4

    const/4 v8, 0x2

    aget v8, v43, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v48, v2

    .line 1931
    const/4 v2, 0x3

    const/4 v3, 0x2

    aget v3, v5, v3

    const/4 v4, 0x1

    aget v4, v43, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v5, v4

    const/4 v8, 0x3

    aget v8, v43, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    aput v3, v48, v2

    .line 1932
    const/4 v2, 0x4

    const/4 v3, 0x4

    aget v3, v5, v3

    const/4 v4, 0x0

    aget v4, v43, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v5, v4

    const/4 v8, 0x2

    aget v8, v43, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v43, v4

    add-float/2addr v3, v4

    aput v3, v48, v2

    .line 1933
    const/4 v2, 0x5

    const/4 v3, 0x4

    aget v3, v5, v3

    const/4 v4, 0x1

    aget v4, v43, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v5, v4

    const/4 v8, 0x3

    aget v8, v43, v8

    mul-float/2addr v4, v8

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v43, v4

    add-float/2addr v3, v4

    aput v3, v48, v2

    .line 1936
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    aget v3, v5, v3

    const/4 v4, 0x3

    aget v4, v5, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v5, v4

    const/4 v8, 0x2

    aget v8, v5, v8

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    div-float v38, v2, v3

    .line 1937
    const/4 v2, 0x0

    const/4 v3, 0x3

    aget v3, v5, v3

    mul-float v3, v3, v38

    aput v3, v44, v2

    .line 1938
    const/4 v2, 0x1

    const/4 v3, 0x1

    aget v3, v5, v3

    neg-float v3, v3

    mul-float v3, v3, v38

    aput v3, v44, v2

    .line 1939
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v5, v3

    neg-float v3, v3

    mul-float v3, v3, v38

    aput v3, v44, v2

    .line 1940
    const/4 v2, 0x3

    const/4 v3, 0x0

    aget v3, v5, v3

    mul-float v3, v3, v38

    aput v3, v44, v2

    .line 1941
    const/4 v2, 0x4

    const/4 v3, 0x2

    aget v3, v5, v3

    const/4 v4, 0x5

    aget v4, v5, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x3

    aget v4, v5, v4

    const/4 v8, 0x4

    aget v8, v5, v8

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v38

    aput v3, v44, v2

    .line 1942
    const/4 v2, 0x5

    const/4 v3, 0x1

    aget v3, v5, v3

    const/4 v4, 0x4

    aget v4, v5, v4

    mul-float/2addr v3, v4

    const/4 v4, 0x0

    aget v4, v5, v4

    const/4 v8, 0x5

    aget v8, v5, v8

    mul-float/2addr v4, v8

    sub-float/2addr v3, v4

    mul-float v3, v3, v38

    aput v3, v44, v2

    .line 1945
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getPath()Lcom/cerience/reader/pdf/GfxPath;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxPath;->clone()Ljava/lang/Object;

    move-result-object v63

    check-cast v63, Lcom/cerience/reader/pdf/GfxPath;

    .line 1946
    .local v63, "savedPath":Lcom/cerience/reader/pdf/GfxPath;
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->saveState()V

    .line 1951
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getPaintType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    invoke-virtual/range {v54 .. v54}, Lcom/cerience/reader/pdf/GfxPatternColorSpace;->getUnder()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v36

    .local v36, "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    if-eqz v36, :cond_3

    .line 1952
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v36

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1953
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1954
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v36

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1955
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1956
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->getFillColor()Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 1963
    .end local v36    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1964
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1965
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 1966
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1967
    if-nez p2, :cond_0

    .line 1968
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setLineWidth(F)V

    .line 1969
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateLineWidth(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1973
    :cond_0
    if-eqz p2, :cond_4

    .line 1974
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clipToStrokePath()V

    .line 1975
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->clipToStrokePath(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1984
    :goto_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 1987
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getClipBBox()Lcom/cerience/reader/pdf/GfxBBox;

    move-result-object v35

    .line 1988
    .local v35, "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_1

    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    .line 1989
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 1990
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v63

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setPath(Lcom/cerience/reader/pdf/GfxPath;)V

    .line 2171
    :goto_3
    return-void

    .line 1905
    .end local v34    # "btm":[F
    .end local v35    # "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    .end local v37    # "ctm":[F
    .end local v38    # "det":F
    .end local v54    # "patCS":Lcom/cerience/reader/pdf/GfxPatternColorSpace;
    .end local v60    # "ptm":[F
    .end local v63    # "savedPath":Lcom/cerience/reader/pdf/GfxPath;
    :cond_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v54

    goto/16 :goto_0

    .line 1958
    .restart local v34    # "btm":[F
    .restart local v37    # "ctm":[F
    .restart local v38    # "det":F
    .restart local v54    # "patCS":Lcom/cerience/reader/pdf/GfxPatternColorSpace;
    .restart local v60    # "ptm":[F
    .restart local v63    # "savedPath":Lcom/cerience/reader/pdf/GfxPath;
    :cond_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1959
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1960
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 1961
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_1

    .line 1977
    :cond_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clip()V

    .line 1978
    if-eqz p3, :cond_5

    .line 1979
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->eoClip(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_2

    .line 1981
    :cond_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->clip(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_2

    .line 1995
    .restart local v35    # "cbb":Lcom/cerience/reader/pdf/GfxBBox;
    :cond_6
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v3, 0x0

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v4, 0x2

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v44, v3

    add-float v70, v2, v3

    .local v70, "xMax":F
    move/from16 v71, v70

    .line 1996
    .local v71, "xMin":F
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v3, 0x1

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v4, 0x3

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v44, v3

    add-float v80, v2, v3

    .local v80, "yMax":F
    move/from16 v81, v80

    .line 1997
    .local v81, "yMin":F
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v3, 0x0

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v4, 0x2

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v44, v3

    add-float v68, v2, v3

    .line 1998
    .local v68, "x1":F
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMin:F

    const/4 v3, 0x1

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v4, 0x3

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v44, v3

    add-float v78, v2, v3

    .line 1999
    .local v78, "y1":F
    cmpg-float v2, v68, v71

    if-gez v2, :cond_e

    .line 2000
    move/from16 v71, v68

    .line 2004
    :cond_7
    :goto_4
    cmpg-float v2, v78, v81

    if-gez v2, :cond_f

    .line 2005
    move/from16 v81, v78

    .line 2009
    :cond_8
    :goto_5
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v3, 0x0

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v4, 0x2

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v44, v3

    add-float v68, v2, v3

    .line 2010
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v3, 0x1

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMin:F

    const/4 v4, 0x3

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v44, v3

    add-float v78, v2, v3

    .line 2011
    cmpg-float v2, v68, v71

    if-gez v2, :cond_10

    .line 2012
    move/from16 v71, v68

    .line 2016
    :cond_9
    :goto_6
    cmpg-float v2, v78, v81

    if-gez v2, :cond_11

    .line 2017
    move/from16 v81, v78

    .line 2021
    :cond_a
    :goto_7
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v3, 0x0

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v4, 0x2

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v44, v3

    add-float v68, v2, v3

    .line 2022
    move-object/from16 v0, v35

    iget v2, v0, Lcom/cerience/reader/pdf/GfxBBox;->xMax:F

    const/4 v3, 0x1

    aget v3, v44, v3

    mul-float/2addr v2, v3

    move-object/from16 v0, v35

    iget v3, v0, Lcom/cerience/reader/pdf/GfxBBox;->yMax:F

    const/4 v4, 0x3

    aget v4, v44, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v44, v3

    add-float v78, v2, v3

    .line 2023
    cmpg-float v2, v68, v71

    if-gez v2, :cond_12

    .line 2024
    move/from16 v71, v68

    .line 2028
    :cond_b
    :goto_8
    cmpg-float v2, v78, v81

    if-gez v2, :cond_13

    .line 2029
    move/from16 v81, v78

    .line 2037
    :cond_c
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getXStep()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v75

    .line 2038
    .local v75, "xstep":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getYStep()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v85

    .line 2042
    .local v85, "ystep":F
    move/from16 v0, v75

    float-to-double v2, v0

    const-wide v8, 0x3f8eb851eb851eb8L    # 0.015

    mul-double/2addr v2, v8

    double-to-float v0, v2

    move/from16 v69, v0

    .line 2043
    .local v69, "xErrorTolerance":F
    move/from16 v0, v85

    float-to-double v2, v0

    const-wide v8, 0x3f8eb851eb851eb8L    # 0.015

    mul-double/2addr v2, v8

    double-to-float v0, v2

    move/from16 v79, v0

    .line 2044
    .local v79, "yErrorTolerance":F
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getBBox()[F

    move-result-object v2

    const/4 v3, 0x2

    aget v2, v2, v3

    sub-float v2, v71, v2

    add-float v2, v2, v69

    div-float v2, v2, v75

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    move/from16 v73, v0

    .line 2045
    .local v73, "xi0":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getBBox()[F

    move-result-object v2

    const/4 v3, 0x0

    aget v2, v2, v3

    sub-float v2, v70, v2

    sub-float v2, v2, v69

    div-float v2, v2, v75

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    add-int/lit8 v74, v2, 0x1

    .line 2046
    .local v74, "xi1":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getBBox()[F

    move-result-object v2

    const/4 v3, 0x3

    aget v2, v2, v3

    sub-float v2, v81, v2

    add-float v2, v2, v79

    div-float v2, v2, v85

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    move/from16 v83, v0

    .line 2047
    .local v83, "yi0":I
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getBBox()[F

    move-result-object v2

    const/4 v3, 0x1

    aget v2, v2, v3

    sub-float v2, v80, v2

    sub-float v2, v2, v79

    div-float v2, v2, v85

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    add-int/lit8 v84, v2, 0x1

    .line 2049
    .local v84, "yi1":I
    const/16 v42, 0x0

    .local v42, "i":I
    :goto_a
    const/4 v2, 0x6

    move/from16 v0, v42

    if-lt v0, v2, :cond_14

    .line 2052
    const/16 v42, 0x0

    :goto_b
    const/4 v2, 0x4

    move/from16 v0, v42

    if-lt v0, v2, :cond_15

    .line 2056
    sub-int v2, v74, v73

    sub-int v3, v84, v83

    mul-int v50, v2, v3

    .line 2057
    .local v50, "numberTiles":I
    const/16 v2, 0x19

    move/from16 v0, v50

    if-le v0, v2, :cond_22

    .line 2058
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v61, v0

    check-cast v61, Lcom/cerience/reader/pdf/RenderOutputDev;

    .line 2059
    .local v61, "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 2060
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/RenderOutputDev;->getLoadingObjs()Ljava/util/Vector;

    move-result-object v53

    .line 2061
    .local v53, "originalObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    new-instance v57, Ljava/util/Vector;

    const/4 v2, 0x5

    move-object/from16 v0, v57

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    .line 2062
    .local v57, "patternObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    move-object/from16 v0, v61

    move-object/from16 v1, v57

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->setLoadingObjs(Ljava/util/Vector;)V

    .line 2064
    new-instance v47, Lcom/cerience/reader/render/XYRect;

    const v2, -0x186a0

    const v3, -0x186a0

    const v4, 0x30d40

    const v8, 0x30d40

    move-object/from16 v0, v47

    invoke-direct {v0, v2, v3, v4, v8}, Lcom/cerience/reader/render/XYRect;-><init>(IIII)V

    .line 2065
    .local v47, "largeClipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v61

    move-object/from16 v1, v47

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v51

    .line 2066
    .local v51, "originalClipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v61

    move-object/from16 v1, v47

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->setClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 2067
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipPaths()[Landroid/graphics/Path;

    move-result-object v52

    .line 2068
    .local v52, "originalClipPaths":[Landroid/graphics/Path;
    const/4 v2, 0x0

    move-object/from16 v0, v61

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->setClipPaths([Landroid/graphics/Path;)V

    .line 2070
    const/4 v2, 0x4

    const/4 v3, 0x4

    aget v3, v48, v3

    aput v3, v5, v2

    .line 2071
    const/4 v2, 0x5

    const/4 v3, 0x5

    aget v3, v48, v3

    aput v3, v5, v2

    .line 2072
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getContentStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getResDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getBBox()[F

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v14}, Lcom/cerience/reader/pdf/Gfx;->doForm1(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFDict;[F[FZZLcom/cerience/reader/pdf/GfxColorSpace;ZZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    .line 2073
    invoke-virtual/range {v61 .. v61}, Lcom/cerience/reader/pdf/RenderOutputDev;->finalizeLoadingObjs()V

    .line 2074
    move-object/from16 v0, v61

    move-object/from16 v1, v53

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->setLoadingObjs(Ljava/util/Vector;)V

    .line 2076
    move-object/from16 v0, v61

    move-object/from16 v1, v51

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->setClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 2077
    move-object/from16 v0, v61

    move-object/from16 v1, v52

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->setClipPaths([Landroid/graphics/Path;)V

    .line 2079
    move/from16 v82, v83

    .local v82, "yi":I
    :goto_c
    move/from16 v0, v82

    move/from16 v1, v84

    if-lt v0, v1, :cond_16

    .line 2169
    .end local v47    # "largeClipBox":Lcom/cerience/reader/render/XYRect;
    .end local v51    # "originalClipBox":Lcom/cerience/reader/render/XYRect;
    .end local v52    # "originalClipPaths":[Landroid/graphics/Path;
    .end local v53    # "originalObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v57    # "patternObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v61    # "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    .line 2170
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v63

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setPath(Lcom/cerience/reader/pdf/GfxPath;)V

    goto/16 :goto_3

    .line 2001
    .end local v42    # "i":I
    .end local v50    # "numberTiles":I
    .end local v69    # "xErrorTolerance":F
    .end local v73    # "xi0":I
    .end local v74    # "xi1":I
    .end local v75    # "xstep":F
    .end local v79    # "yErrorTolerance":F
    .end local v82    # "yi":I
    .end local v83    # "yi0":I
    .end local v84    # "yi1":I
    .end local v85    # "ystep":F
    :cond_e
    cmpl-float v2, v68, v70

    if-lez v2, :cond_7

    .line 2002
    move/from16 v70, v68

    goto/16 :goto_4

    .line 2006
    :cond_f
    cmpl-float v2, v78, v80

    if-lez v2, :cond_8

    .line 2007
    move/from16 v80, v78

    goto/16 :goto_5

    .line 2013
    :cond_10
    cmpl-float v2, v68, v70

    if-lez v2, :cond_9

    .line 2014
    move/from16 v70, v68

    goto/16 :goto_6

    .line 2018
    :cond_11
    cmpl-float v2, v78, v80

    if-lez v2, :cond_a

    .line 2019
    move/from16 v80, v78

    goto/16 :goto_7

    .line 2025
    :cond_12
    cmpl-float v2, v68, v70

    if-lez v2, :cond_b

    .line 2026
    move/from16 v70, v68

    goto/16 :goto_8

    .line 2030
    :cond_13
    cmpl-float v2, v78, v80

    if-lez v2, :cond_c

    .line 2031
    move/from16 v80, v78

    goto/16 :goto_9

    .line 2050
    .restart local v42    # "i":I
    .restart local v69    # "xErrorTolerance":F
    .restart local v73    # "xi0":I
    .restart local v74    # "xi1":I
    .restart local v75    # "xstep":F
    .restart local v79    # "yErrorTolerance":F
    .restart local v83    # "yi0":I
    .restart local v84    # "yi1":I
    .restart local v85    # "ystep":F
    :cond_14
    aget v2, v5, v42

    aput v2, v58, v42

    .line 2049
    add-int/lit8 v42, v42, 0x1

    goto/16 :goto_a

    .line 2053
    :cond_15
    aget v2, v48, v42

    aput v2, v5, v42

    .line 2052
    add-int/lit8 v42, v42, 0x1

    goto/16 :goto_b

    .line 2080
    .restart local v47    # "largeClipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v50    # "numberTiles":I
    .restart local v51    # "originalClipBox":Lcom/cerience/reader/render/XYRect;
    .restart local v52    # "originalClipPaths":[Landroid/graphics/Path;
    .restart local v53    # "originalObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v57    # "patternObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v61    # "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    .restart local v82    # "yi":I
    :cond_16
    move/from16 v72, v73

    .local v72, "xi":I
    :goto_d
    move/from16 v0, v72

    move/from16 v1, v74

    if-lt v0, v1, :cond_17

    .line 2079
    add-int/lit8 v82, v82, 0x1

    goto :goto_c

    .line 2081
    :cond_17
    move/from16 v0, v72

    int-to-float v2, v0

    mul-float v67, v2, v75

    .line 2082
    .local v67, "x":F
    move/from16 v0, v82

    int-to-float v2, v0

    mul-float v77, v2, v85

    .line 2083
    .local v77, "y":F
    const/4 v2, 0x0

    aget v2, v58, v2

    mul-float v2, v2, v67

    const/4 v3, 0x2

    aget v3, v58, v3

    mul-float v3, v3, v77

    add-float/2addr v2, v3

    float-to-int v0, v2

    move/from16 v39, v0

    .line 2084
    .local v39, "dx":I
    const/4 v2, 0x1

    aget v2, v58, v2

    mul-float v2, v2, v67

    const/4 v3, 0x3

    aget v3, v58, v3

    mul-float v3, v3, v77

    add-float/2addr v2, v3

    float-to-int v0, v2

    move/from16 v40, v0

    .line 2085
    .local v40, "dy":I
    invoke-virtual/range {v57 .. v57}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v41

    .local v41, "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_18
    :goto_e
    invoke-interface/range {v41 .. v41}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-nez v2, :cond_19

    .line 2080
    add-int/lit8 v72, v72, 0x1

    goto :goto_d

    .line 2086
    :cond_19
    invoke-interface/range {v41 .. v41}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v62

    check-cast v62, Lcom/cerience/reader/render/RenderObj;

    .line 2089
    .local v62, "ro":Lcom/cerience/reader/render/RenderObj;
    new-instance v7, Lcom/cerience/reader/render/XYRect;

    move-object/from16 v0, v62

    iget-object v2, v0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v7, v2}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 2090
    .local v7, "newUserBBox":Lcom/cerience/reader/render/XYRect;
    move/from16 v0, v39

    move/from16 v1, v40

    invoke-virtual {v7, v0, v1}, Lcom/cerience/reader/render/XYRect;->translate(II)V

    .line 2092
    const/4 v13, 0x0

    .line 2093
    .local v13, "newClipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v62

    iget-object v2, v0, Lcom/cerience/reader/render/RenderObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    if-eqz v2, :cond_1b

    .line 2094
    new-instance v13, Lcom/cerience/reader/render/XYRect;

    .end local v13    # "newClipBox":Lcom/cerience/reader/render/XYRect;
    move-object/from16 v0, v62

    iget-object v2, v0, Lcom/cerience/reader/render/RenderObj;->userClipBox:Lcom/cerience/reader/render/XYRect;

    invoke-direct {v13, v2}, Lcom/cerience/reader/render/XYRect;-><init>(Lcom/cerience/reader/render/XYRect;)V

    .line 2095
    .restart local v13    # "newClipBox":Lcom/cerience/reader/render/XYRect;
    move/from16 v0, v39

    move/from16 v1, v40

    invoke-virtual {v13, v0, v1}, Lcom/cerience/reader/render/XYRect;->translate(II)V

    .line 2096
    move-object/from16 v0, v61

    invoke-virtual {v0, v13}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v13

    .line 2101
    :goto_f
    const/4 v14, 0x0

    .line 2102
    .local v14, "newClipPaths":[Landroid/graphics/Path;
    invoke-virtual/range {v62 .. v62}, Lcom/cerience/reader/render/RenderObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v2

    if-eqz v2, :cond_1d

    .line 2103
    invoke-virtual/range {v62 .. v62}, Lcom/cerience/reader/render/RenderObj;->getUserClipPaths()[Landroid/graphics/Path;

    move-result-object v56

    .line 2104
    .local v56, "paths":[Landroid/graphics/Path;
    move-object/from16 v0, v56

    array-length v0, v0

    move/from16 v49, v0

    .line 2105
    .local v49, "numPaths":I
    move/from16 v0, v49

    new-array v14, v0, [Landroid/graphics/Path;

    .line 2106
    const/16 v55, 0x0

    .local v55, "pathCount":I
    :goto_10
    move/from16 v0, v55

    move/from16 v1, v49

    if-lt v0, v1, :cond_1c

    .line 2113
    .end local v49    # "numPaths":I
    .end local v55    # "pathCount":I
    .end local v56    # "paths":[Landroid/graphics/Path;
    :cond_1a
    :goto_11
    move-object/from16 v0, v62

    instance-of v2, v0, Lcom/cerience/reader/render/TextObj;

    if-eqz v2, :cond_1f

    move-object/from16 v66, v62

    .line 2114
    check-cast v66, Lcom/cerience/reader/render/TextObj;

    .line 2116
    .local v66, "to":Lcom/cerience/reader/render/TextObj;
    new-instance v65, Lcom/cerience/reader/render/TextObj;

    move-object/from16 v0, v66

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->fontObj:Lcom/cerience/reader/render/FontObj;

    move-object/from16 v0, v65

    invoke-direct {v0, v7, v2}, Lcom/cerience/reader/render/TextObj;-><init>(Lcom/cerience/reader/render/XYRect;Lcom/cerience/reader/render/FontObj;)V

    .line 2117
    .local v65, "textObj":Lcom/cerience/reader/render/TextObj;
    move-object/from16 v0, v65

    invoke-virtual {v0, v13}, Lcom/cerience/reader/render/TextObj;->setUserClipBox(Lcom/cerience/reader/render/XYRect;)V

    .line 2118
    move-object/from16 v0, v65

    invoke-virtual {v0, v14}, Lcom/cerience/reader/render/TextObj;->setUserClipPaths([Landroid/graphics/Path;)V

    .line 2119
    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    mul-int/lit8 v64, v2, 0x2

    .line 2120
    .local v64, "size":I
    move-object/from16 v0, v66

    iget-char v2, v0, Lcom/cerience/reader/render/TextObj;->direction:C

    move-object/from16 v0, v65

    iput-char v2, v0, Lcom/cerience/reader/render/TextObj;->direction:C

    .line 2121
    move-object/from16 v0, v66

    iget-char v2, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    move-object/from16 v0, v65

    iput-char v2, v0, Lcom/cerience/reader/render/TextObj;->wMode:C

    .line 2122
    move-object/from16 v0, v66

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    move-object/from16 v0, v65

    iput-object v2, v0, Lcom/cerience/reader/render/TextObj;->text:[C

    .line 2123
    move-object/from16 v0, v66

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    move-object/from16 v0, v65

    iput-object v2, v0, Lcom/cerience/reader/render/TextObj;->glyphBuf:[C

    .line 2124
    move/from16 v0, v64

    new-array v0, v0, [I

    move-object/from16 v76, v0

    .line 2125
    .local v76, "xyUserPts":[I
    move-object/from16 v0, v76

    move-object/from16 v1, v65

    iput-object v0, v1, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    .line 2126
    const/16 v46, 0x0

    .local v46, "k":I
    :goto_12
    move/from16 v0, v46

    move/from16 v1, v64

    if-lt v0, v1, :cond_1e

    .line 2130
    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    move-object/from16 v0, v65

    iput v2, v0, Lcom/cerience/reader/render/TextObj;->textArraySize:I

    .line 2131
    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    move-object/from16 v0, v65

    iput v2, v0, Lcom/cerience/reader/render/TextObj;->glyphArraySize:I

    .line 2132
    move-object/from16 v0, v66

    iget v2, v0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    move-object/from16 v0, v65

    iput v2, v0, Lcom/cerience/reader/render/TextObj;->arrayCapacity:I

    .line 2133
    move-object/from16 v0, v61

    move-object/from16 v1, v65

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    goto/16 :goto_e

    .line 2098
    .end local v14    # "newClipPaths":[Landroid/graphics/Path;
    .end local v46    # "k":I
    .end local v64    # "size":I
    .end local v65    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v66    # "to":Lcom/cerience/reader/render/TextObj;
    .end local v76    # "xyUserPts":[I
    :cond_1b
    move-object/from16 v0, v61

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/RenderOutputDev;->getClipBox(Lcom/cerience/reader/render/XYRect;)Lcom/cerience/reader/render/XYRect;

    move-result-object v13

    goto/16 :goto_f

    .line 2107
    .restart local v14    # "newClipPaths":[Landroid/graphics/Path;
    .restart local v49    # "numPaths":I
    .restart local v55    # "pathCount":I
    .restart local v56    # "paths":[Landroid/graphics/Path;
    :cond_1c
    new-instance v2, Landroid/graphics/Path;

    aget-object v3, v56, v55

    invoke-direct {v2, v3}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    aput-object v2, v14, v55

    .line 2108
    aget-object v2, v14, v55

    move/from16 v0, v39

    int-to-float v3, v0

    move/from16 v0, v40

    int-to-float v4, v0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->offset(FF)V

    .line 2106
    add-int/lit8 v55, v55, 0x1

    goto/16 :goto_10

    .line 2110
    .end local v49    # "numPaths":I
    .end local v55    # "pathCount":I
    .end local v56    # "paths":[Landroid/graphics/Path;
    :cond_1d
    if-eqz v52, :cond_1a

    .line 2111
    move-object/from16 v14, v52

    goto/16 :goto_11

    .line 2127
    .restart local v46    # "k":I
    .restart local v64    # "size":I
    .restart local v65    # "textObj":Lcom/cerience/reader/render/TextObj;
    .restart local v66    # "to":Lcom/cerience/reader/render/TextObj;
    .restart local v76    # "xyUserPts":[I
    :cond_1e
    move-object/from16 v0, v65

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    move-object/from16 v0, v66

    iget-object v3, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    aget v3, v3, v46

    add-int v3, v3, v39

    aput v3, v2, v46

    .line 2128
    move-object/from16 v0, v65

    iget-object v2, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v3, v46, 0x1

    move-object/from16 v0, v66

    iget-object v4, v0, Lcom/cerience/reader/render/TextObj;->xyUserPts:[I

    add-int/lit8 v8, v46, 0x1

    aget v4, v4, v8

    add-int v4, v4, v40

    aput v4, v2, v3

    .line 2126
    add-int/lit8 v46, v46, 0x2

    goto :goto_12

    .line 2134
    .end local v46    # "k":I
    .end local v64    # "size":I
    .end local v65    # "textObj":Lcom/cerience/reader/render/TextObj;
    .end local v66    # "to":Lcom/cerience/reader/render/TextObj;
    .end local v76    # "xyUserPts":[I
    :cond_1f
    move-object/from16 v0, v62

    instance-of v2, v0, Lcom/cerience/reader/render/PathObj;

    if-eqz v2, :cond_20

    move-object/from16 v59, v62

    .line 2135
    check-cast v59, Lcom/cerience/reader/render/PathObj;

    .line 2137
    .local v59, "po":Lcom/cerience/reader/render/PathObj;
    new-instance v10, Landroid/graphics/Path;

    move-object/from16 v0, v59

    iget-object v2, v0, Lcom/cerience/reader/render/PathObj;->userPath:Landroid/graphics/Path;

    invoke-direct {v10, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    .line 2138
    .local v10, "newPath":Landroid/graphics/Path;
    move/from16 v0, v39

    int-to-float v2, v0

    move/from16 v0, v40

    int-to-float v3, v0

    invoke-virtual {v10, v2, v3}, Landroid/graphics/Path;->offset(FF)V

    .line 2140
    new-instance v6, Lcom/cerience/reader/render/PathObj;

    move-object/from16 v0, v59

    iget v8, v0, Lcom/cerience/reader/render/PathObj;->color:I

    move-object/from16 v0, v59

    iget v9, v0, Lcom/cerience/reader/render/PathObj;->userLineWidth:F

    move-object/from16 v0, v59

    iget-short v11, v0, Lcom/cerience/reader/render/PathObj;->pathFlags:S

    move-object/from16 v0, v59

    iget-short v12, v0, Lcom/cerience/reader/render/PathObj;->numSegments:S

    const/4 v15, 0x0

    invoke-direct/range {v6 .. v15}, Lcom/cerience/reader/render/PathObj;-><init>(Lcom/cerience/reader/render/XYRect;IFLandroid/graphics/Path;IILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 2141
    .local v6, "newPathObj":Lcom/cerience/reader/render/PathObj;
    move-object/from16 v0, v61

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    goto/16 :goto_e

    .line 2142
    .end local v6    # "newPathObj":Lcom/cerience/reader/render/PathObj;
    .end local v10    # "newPath":Landroid/graphics/Path;
    .end local v59    # "po":Lcom/cerience/reader/render/PathObj;
    :cond_20
    move-object/from16 v0, v62

    instance-of v2, v0, Lcom/cerience/reader/render/ImageObj;

    if-eqz v2, :cond_18

    move-object/from16 v45, v62

    .line 2143
    check-cast v45, Lcom/cerience/reader/render/ImageObj;

    .line 2145
    .local v45, "io":Lcom/cerience/reader/render/ImageObj;
    const/4 v2, 0x6

    new-array v0, v2, [I

    move-object/from16 v20, v0

    .line 2146
    .local v20, "newTransform":[I
    new-instance v15, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v0, v45

    iget v2, v0, Lcom/cerience/reader/render/ImageObj;->ulx:F

    move/from16 v0, v39

    int-to-float v3, v0

    add-float v17, v2, v3

    move-object/from16 v0, v45

    iget v2, v0, Lcom/cerience/reader/render/ImageObj;->uly:F

    move/from16 v0, v40

    int-to-float v3, v0

    add-float v18, v2, v3

    move-object/from16 v0, v45

    iget-object v0, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    move-object/from16 v19, v0

    invoke-virtual/range {v45 .. v45}, Lcom/cerience/reader/render/ImageObj;->getSoftMaskObjs()Ljava/util/Vector;

    move-result-object v23

    move-object/from16 v16, v7

    move-object/from16 v21, v13

    move-object/from16 v22, v14

    invoke-direct/range {v15 .. v23}, Lcom/cerience/reader/render/ImageObj;-><init>(Lcom/cerience/reader/render/XYRect;FFLcom/cerience/reader/pdf/EncImageObj;[ILcom/cerience/reader/render/XYRect;[Landroid/graphics/Path;Ljava/util/Vector;)V

    .line 2147
    .local v15, "imageObj":Lcom/cerience/reader/render/ImageObj;
    const/16 v42, 0x0

    :goto_13
    const/4 v2, 0x6

    move/from16 v0, v42

    if-lt v0, v2, :cond_21

    .line 2150
    move-object/from16 v0, v45

    iget-byte v2, v0, Lcom/cerience/reader/render/ImageObj;->flags:B

    iput-byte v2, v15, Lcom/cerience/reader/render/ImageObj;->flags:B

    .line 2151
    move-object/from16 v0, v61

    invoke-virtual {v0, v15}, Lcom/cerience/reader/pdf/RenderOutputDev;->addLoadingObj(Lcom/cerience/reader/render/RenderObj;)V

    goto/16 :goto_e

    .line 2148
    :cond_21
    iget-object v2, v15, Lcom/cerience/reader/render/ImageObj;->transform:[F

    move-object/from16 v0, v45

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->transform:[F

    aget v3, v3, v42

    float-to-int v3, v3

    int-to-float v3, v3

    aput v3, v2, v42

    .line 2147
    add-int/lit8 v42, v42, 0x1

    goto :goto_13

    .line 2157
    .end local v7    # "newUserBBox":Lcom/cerience/reader/render/XYRect;
    .end local v13    # "newClipBox":Lcom/cerience/reader/render/XYRect;
    .end local v14    # "newClipPaths":[Landroid/graphics/Path;
    .end local v15    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    .end local v20    # "newTransform":[I
    .end local v39    # "dx":I
    .end local v40    # "dy":I
    .end local v41    # "en":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v45    # "io":Lcom/cerience/reader/render/ImageObj;
    .end local v47    # "largeClipBox":Lcom/cerience/reader/render/XYRect;
    .end local v51    # "originalClipBox":Lcom/cerience/reader/render/XYRect;
    .end local v52    # "originalClipPaths":[Landroid/graphics/Path;
    .end local v53    # "originalObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v57    # "patternObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v61    # "renderOut":Lcom/cerience/reader/pdf/RenderOutputDev;
    .end local v62    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v67    # "x":F
    .end local v72    # "xi":I
    .end local v77    # "y":F
    .end local v82    # "yi":I
    :cond_22
    move/from16 v82, v83

    .restart local v82    # "yi":I
    :goto_14
    move/from16 v0, v82

    move/from16 v1, v84

    if-ge v0, v1, :cond_d

    .line 2158
    move/from16 v72, v73

    .restart local v72    # "xi":I
    :goto_15
    move/from16 v0, v72

    move/from16 v1, v74

    if-lt v0, v1, :cond_23

    .line 2157
    add-int/lit8 v82, v82, 0x1

    goto :goto_14

    .line 2159
    :cond_23
    move/from16 v0, v72

    int-to-float v2, v0

    mul-float v67, v2, v75

    .line 2160
    .restart local v67    # "x":F
    move/from16 v0, v82

    int-to-float v2, v0

    mul-float v77, v2, v85

    .line 2161
    .restart local v77    # "y":F
    const/4 v2, 0x4

    const/4 v3, 0x0

    aget v3, v48, v3

    mul-float v3, v3, v67

    const/4 v4, 0x2

    aget v4, v48, v4

    mul-float v4, v4, v77

    add-float/2addr v3, v4

    const/4 v4, 0x4

    aget v4, v48, v4

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 2162
    const/4 v2, 0x5

    const/4 v3, 0x1

    aget v3, v48, v3

    mul-float v3, v3, v67

    const/4 v4, 0x3

    aget v4, v48, v4

    mul-float v4, v4, v77

    add-float/2addr v3, v4

    const/4 v4, 0x5

    aget v4, v48, v4

    add-float/2addr v3, v4

    aput v3, v5, v2

    .line 2163
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getContentStream()Lcom/cerience/reader/pdf/PDFStream;

    move-result-object v22

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getResDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v23

    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/pdf/GfxTilingPattern;->getBBox()[F

    move-result-object v25

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object/from16 v21, p0

    move-object/from16 v24, v5

    invoke-virtual/range {v21 .. v33}, Lcom/cerience/reader/pdf/Gfx;->doForm1(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFDict;[F[FZZLcom/cerience/reader/pdf/GfxColorSpace;ZZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    .line 2158
    add-int/lit8 v72, v72, 0x1

    goto :goto_15
.end method

.method done()V
    .locals 1

    .prologue
    .line 266
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->hasSaves()Z

    move-result v0

    if-nez v0, :cond_1

    .line 269
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx;->subPage:Z

    if-nez v0, :cond_0

    .line 270
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/OutputDev;->endPage()V

    .line 272
    :cond_0
    return-void

    .line 267
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx;->restoreState()V

    goto :goto_0
.end method

.method drawAnnot(Ljava/lang/Object;Ljava/lang/String;Lcom/cerience/reader/pdf/AnnotBorderStyle;FFFFI)V
    .locals 59
    .param p1, "str"    # Ljava/lang/Object;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "borderStyle"    # Lcom/cerience/reader/pdf/AnnotBorderStyle;
    .param p4, "xMin"    # F
    .param p5, "yMin"    # F
    .param p6, "xMax"    # F
    .param p7, "yMax"    # F
    .param p8, "groupNum"    # I

    .prologue
    .line 4648
    const/4 v2, 0x6

    new-array v5, v2, [F

    .line 4649
    .local v5, "m":[F
    const/4 v2, 0x4

    new-array v6, v2, [F

    .line 4650
    .local v6, "bbox":[F
    const/4 v2, 0x6

    new-array v0, v2, [F

    move-object/from16 v39, v0

    .line 4663
    .local v39, "ictm":[F
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v2, Lcom/cerience/reader/pdf/RenderOutputDev;

    const/4 v3, 0x1

    move/from16 v0, p8

    invoke-virtual {v2, v3, v0}, Lcom/cerience/reader/pdf/RenderOutputDev;->beginRenderGroup(II)V

    .line 4667
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getfloatCTM()[F

    move-result-object v28

    .line 4668
    .local v28, "ctm":[F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx;->baseMatrix:[F

    move-object/from16 v26, v0

    .line 4669
    .local v26, "btm":[F
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    aget v3, v28, v3

    const/4 v7, 0x3

    aget v7, v28, v7

    mul-float/2addr v3, v7

    const/4 v7, 0x1

    aget v7, v28, v7

    const/4 v8, 0x2

    aget v8, v28, v8

    mul-float/2addr v7, v8

    sub-float/2addr v3, v7

    div-float v31, v2, v3

    .line 4670
    .local v31, "det":F
    const/4 v2, 0x0

    const/4 v3, 0x3

    aget v3, v28, v3

    mul-float v3, v3, v31

    aput v3, v39, v2

    .line 4671
    const/4 v2, 0x1

    const/4 v3, 0x1

    aget v3, v28, v3

    neg-float v3, v3

    mul-float v3, v3, v31

    aput v3, v39, v2

    .line 4672
    const/4 v2, 0x2

    const/4 v3, 0x2

    aget v3, v28, v3

    neg-float v3, v3

    mul-float v3, v3, v31

    aput v3, v39, v2

    .line 4673
    const/4 v2, 0x3

    const/4 v3, 0x0

    aget v3, v28, v3

    mul-float v3, v3, v31

    aput v3, v39, v2

    .line 4674
    const/4 v2, 0x4

    const/4 v3, 0x2

    aget v3, v28, v3

    const/4 v7, 0x5

    aget v7, v28, v7

    mul-float/2addr v3, v7

    const/4 v7, 0x3

    aget v7, v28, v7

    const/4 v8, 0x4

    aget v8, v28, v8

    mul-float/2addr v7, v8

    sub-float/2addr v3, v7

    mul-float v3, v3, v31

    aput v3, v39, v2

    .line 4675
    const/4 v2, 0x5

    const/4 v3, 0x1

    aget v3, v28, v3

    const/4 v7, 0x4

    aget v7, v28, v7

    mul-float/2addr v3, v7

    const/4 v7, 0x0

    aget v7, v28, v7

    const/4 v8, 0x5

    aget v8, v28, v8

    mul-float/2addr v7, v8

    sub-float/2addr v3, v7

    mul-float v3, v3, v31

    aput v3, v39, v2

    .line 4676
    const/4 v2, 0x0

    aget v2, v26, v2

    mul-float v2, v2, p4

    const/4 v3, 0x2

    aget v3, v26, v3

    mul-float v3, v3, p5

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v26, v3

    add-float v55, v2, v3

    .line 4677
    .local v55, "x":F
    const/4 v2, 0x1

    aget v2, v26, v2

    mul-float v2, v2, p4

    const/4 v3, 0x3

    aget v3, v26, v3

    mul-float v3, v3, p5

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v26, v3

    add-float v57, v2, v3

    .line 4678
    .local v57, "y":F
    const/4 v2, 0x0

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x2

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v39, v3

    add-float v21, v2, v3

    .line 4679
    .local v21, "annotX0":F
    const/4 v2, 0x1

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x3

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v39, v3

    add-float v20, v2, v3

    .line 4680
    .local v20, "annotY0":F
    const/4 v2, 0x0

    aget v2, v26, v2

    mul-float v2, v2, p6

    const/4 v3, 0x2

    aget v3, v26, v3

    mul-float v3, v3, p7

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v26, v3

    add-float v55, v2, v3

    .line 4681
    const/4 v2, 0x1

    aget v2, v26, v2

    mul-float v2, v2, p6

    const/4 v3, 0x3

    aget v3, v26, v3

    mul-float v3, v3, p7

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v26, v3

    add-float v57, v2, v3

    .line 4682
    const/4 v2, 0x0

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x2

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v39, v3

    add-float v22, v2, v3

    .line 4683
    .local v22, "annotX1":F
    const/4 v2, 0x1

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x3

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v39, v3

    add-float v13, v2, v3

    .line 4684
    .local v13, "annotY1":F
    cmpl-float v2, v21, v22

    if-lez v2, :cond_0

    .line 4685
    move/from16 v55, v21

    move/from16 v21, v22

    move/from16 v22, v55

    .line 4687
    :cond_0
    cmpl-float v2, v20, v13

    if-lez v2, :cond_23

    .line 4688
    move/from16 v57, v20

    move/from16 v20, v13

    move/from16 v13, v57

    move/from16 v24, v13

    .line 4692
    .end local v13    # "annotY1":F
    .local v24, "annotY1":F
    :goto_0
    move-object/from16 v0, p1

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_11

    move-object/from16 v2, p1

    .line 4695
    check-cast v2, Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v32

    .line 4698
    .local v32, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v2, "/BBox"

    move-object/from16 v0, v32

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v25

    .line 4699
    .local v25, "bboxObj":Ljava/lang/Object;
    move-object/from16 v0, v25

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-nez v2, :cond_1

    .line 4700
    invoke-direct/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx;->getPos()I

    move-result v2

    const-string v3, "Bad form bounding box"

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move/from16 v13, v24

    .line 4903
    .end local v24    # "annotY1":F
    .end local v25    # "bboxObj":Ljava/lang/Object;
    .end local v32    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v13    # "annotY1":F
    :goto_1
    return-void

    .line 4703
    .end local v13    # "annotY1":F
    .restart local v24    # "annotY1":F
    .restart local v25    # "bboxObj":Ljava/lang/Object;
    .restart local v32    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_1
    const/16 v38, 0x0

    .local v38, "i":I
    :goto_2
    const/4 v2, 0x4

    move/from16 v0, v38

    if-lt v0, v2, :cond_9

    .line 4712
    const-string v2, "/Matrix"

    move-object/from16 v0, v32

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v43

    .line 4713
    .local v43, "matrixObj":Ljava/lang/Object;
    move-object/from16 v0, v43

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v2, :cond_d

    .line 4714
    const/16 v38, 0x0

    :goto_3
    const/4 v2, 0x6

    move/from16 v0, v38

    if-lt v0, v2, :cond_b

    .line 4728
    :goto_4
    const/4 v2, 0x0

    aget v2, v6, v2

    const/4 v3, 0x0

    aget v3, v5, v3

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v6, v3

    const/4 v7, 0x2

    aget v7, v5, v7

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v5, v3

    add-float v33, v2, v3

    .line 4729
    .local v33, "formX0":F
    const/4 v2, 0x0

    aget v2, v6, v2

    const/4 v3, 0x1

    aget v3, v5, v3

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v6, v3

    const/4 v7, 0x3

    aget v7, v5, v7

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v5, v3

    add-float v35, v2, v3

    .line 4730
    .local v35, "formY0":F
    const/4 v2, 0x2

    aget v2, v6, v2

    const/4 v3, 0x0

    aget v3, v5, v3

    mul-float/2addr v2, v3

    const/4 v3, 0x3

    aget v3, v6, v3

    const/4 v7, 0x2

    aget v7, v5, v7

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v5, v3

    add-float v34, v2, v3

    .line 4731
    .local v34, "formX1":F
    const/4 v2, 0x2

    aget v2, v6, v2

    const/4 v3, 0x1

    aget v3, v5, v3

    mul-float/2addr v2, v3

    const/4 v3, 0x3

    aget v3, v6, v3

    const/4 v7, 0x3

    aget v7, v5, v7

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v5, v3

    add-float v36, v2, v3

    .line 4732
    .local v36, "formY1":F
    cmpl-float v2, v33, v34

    if-lez v2, :cond_2

    .line 4733
    move/from16 v55, v33

    move/from16 v33, v34

    move/from16 v34, v55

    .line 4735
    :cond_2
    cmpl-float v2, v35, v36

    if-lez v2, :cond_3

    .line 4736
    move/from16 v57, v35

    move/from16 v35, v36

    move/from16 v36, v57

    .line 4740
    :cond_3
    cmpl-float v2, v34, v33

    if-nez v2, :cond_e

    .line 4742
    const/high16 v53, 0x3f800000    # 1.0f

    .line 4746
    .local v53, "sx":F
    :goto_5
    cmpl-float v2, v36, v35

    if-nez v2, :cond_f

    .line 4748
    const/high16 v54, 0x3f800000    # 1.0f

    .line 4752
    .local v54, "sy":F
    :goto_6
    const/4 v2, 0x0

    aget v3, v5, v2

    mul-float v3, v3, v53

    aput v3, v5, v2

    .line 4753
    const/4 v2, 0x2

    aget v3, v5, v2

    mul-float v3, v3, v53

    aput v3, v5, v2

    .line 4754
    const/4 v2, 0x4

    const/4 v3, 0x4

    aget v3, v5, v3

    sub-float v3, v3, v33

    mul-float v3, v3, v53

    add-float v3, v3, v21

    aput v3, v5, v2

    .line 4755
    const/4 v2, 0x1

    aget v3, v5, v2

    mul-float v3, v3, v54

    aput v3, v5, v2

    .line 4756
    const/4 v2, 0x3

    aget v3, v5, v2

    mul-float v3, v3, v54

    aput v3, v5, v2

    .line 4757
    const/4 v2, 0x5

    const/4 v3, 0x5

    aget v3, v5, v3

    sub-float v3, v3, v35

    mul-float v3, v3, v54

    add-float v3, v3, v20

    aput v3, v5, v2

    .line 4760
    const-string v2, "/Resources"

    move-object/from16 v0, v32

    invoke-virtual {v0, v2}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v52

    .line 4761
    .local v52, "resObj":Ljava/lang/Object;
    move-object/from16 v0, v52

    instance-of v2, v0, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_10

    check-cast v52, Lcom/cerience/reader/pdf/PDFDict;

    .end local v52    # "resObj":Ljava/lang/Object;
    move-object/from16 v4, v52

    .local v4, "resDict":Lcom/cerience/reader/pdf/PDFDict;
    :goto_7
    move-object/from16 v3, p1

    .line 4764
    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v14}, Lcom/cerience/reader/pdf/Gfx;->doForm1(Lcom/cerience/reader/pdf/PDFStream;Lcom/cerience/reader/pdf/PDFDict;[F[FZZLcom/cerience/reader/pdf/GfxColorSpace;ZZZLcom/cerience/reader/pdf/Function;Lcom/cerience/reader/pdf/GfxColor;)V

    move/from16 v13, v24

    .line 4858
    .end local v4    # "resDict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v24    # "annotY1":F
    .end local v25    # "bboxObj":Ljava/lang/Object;
    .end local v32    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v33    # "formX0":F
    .end local v34    # "formX1":F
    .end local v35    # "formY0":F
    .end local v36    # "formY1":F
    .end local v38    # "i":I
    .end local v43    # "matrixObj":Ljava/lang/Object;
    .end local v53    # "sx":F
    .end local v54    # "sy":F
    .restart local v13    # "annotY1":F
    :cond_4
    :goto_8
    const-string v2, "/Link"

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 4861
    if-eqz p3, :cond_8

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getWidth()D

    move-result-wide v2

    const-wide/16 v7, 0x0

    cmpl-double v2, v2, v7

    if-lez v2, :cond_8

    .line 4862
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_5

    .line 4863
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 4864
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 4865
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4867
    :cond_5
    new-instance v27, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct/range {v27 .. v27}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 4868
    .local v27, "color":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, v27

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x0

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getColorR()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v2, v3

    .line 4869
    move-object/from16 v0, v27

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x1

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getColorG()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v2, v3

    .line 4870
    move-object/from16 v0, v27

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x2

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getColorB()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v2, v3

    .line 4871
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v27

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 4872
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4875
    const/4 v2, 0x0

    aget v2, v26, v2

    const/4 v3, 0x2

    aget v3, v26, v3

    add-float/2addr v2, v3

    const/4 v3, 0x0

    aget v3, v39, v3

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v26, v3

    const/4 v7, 0x3

    aget v7, v26, v7

    add-float/2addr v3, v7

    const/4 v7, 0x2

    aget v7, v39, v7

    mul-float/2addr v3, v7

    add-float v55, v2, v3

    .line 4876
    const/4 v2, 0x0

    aget v2, v26, v2

    const/4 v3, 0x2

    aget v3, v26, v3

    add-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v39, v3

    mul-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v26, v3

    const/4 v7, 0x3

    aget v7, v26, v7

    add-float/2addr v3, v7

    const/4 v7, 0x3

    aget v7, v39, v7

    mul-float/2addr v3, v7

    add-float v57, v2, v3

    .line 4877
    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-float v7, v55, v55

    mul-float v8, v57, v57

    add-float/2addr v7, v8

    float-to-double v7, v7

    mul-double/2addr v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v0, v2

    move/from16 v55, v0

    .line 4878
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v55

    float-to-double v7, v0

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getWidth()D

    move-result-wide v9

    mul-double/2addr v7, v9

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    mul-double/2addr v7, v9

    double-to-float v3, v7

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setLineWidth(F)V

    .line 4880
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateLineWidth(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4881
    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getDash()[D

    move-result-object v29

    .line 4882
    .local v29, "dash":[D
    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_6

    move-object/from16 v0, v29

    array-length v2, v0

    if-lez v2, :cond_6

    .line 4883
    move-object/from16 v0, v29

    array-length v2, v0

    new-array v0, v2, [F

    move-object/from16 v30, v0

    .line 4884
    .local v30, "dash2":[F
    const/16 v38, 0x0

    .restart local v38    # "i":I
    :goto_9
    move-object/from16 v0, v29

    array-length v2, v0

    move/from16 v0, v38

    if-lt v0, v2, :cond_1d

    .line 4887
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    move-object/from16 v0, v30

    invoke-virtual {v2, v0, v3}, Lcom/cerience/reader/pdf/GfxState;->setLineDash([FF)V

    .line 4888
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateLineDash(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4891
    .end local v30    # "dash2":[F
    .end local v38    # "i":I
    :cond_6
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 4892
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v2

    if-eqz v2, :cond_1e

    move v2, v13

    :goto_a
    move/from16 v0, v21

    invoke-virtual {v3, v0, v2}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 4893
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v2

    if-eqz v2, :cond_1f

    move v2, v13

    :goto_b
    move/from16 v0, v22

    invoke-virtual {v3, v0, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4894
    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getType()I

    move-result v2

    const/4 v3, 0x5

    if-eq v2, v3, :cond_7

    .line 4895
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v2

    if-eqz v2, :cond_20

    move/from16 v2, v20

    :goto_c
    move/from16 v0, v22

    invoke-virtual {v3, v0, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4896
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v2

    if-eqz v2, :cond_21

    move/from16 v2, v20

    :goto_d
    move/from16 v0, v21

    invoke-virtual {v3, v0, v2}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4897
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 4899
    :cond_7
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4902
    .end local v27    # "color":Lcom/cerience/reader/pdf/GfxColor;
    .end local v29    # "dash":[D
    :cond_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    check-cast v2, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->endRenderGroup()V

    goto/16 :goto_1

    .end local v13    # "annotY1":F
    .restart local v24    # "annotY1":F
    .restart local v25    # "bboxObj":Ljava/lang/Object;
    .restart local v32    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v38    # "i":I
    :cond_9
    move-object/from16 v2, v25

    .line 4704
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v0, v38

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v45

    .local v45, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v45

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_a

    .line 4705
    check-cast v45, Ljava/lang/Number;

    .end local v45    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v45 .. v45}, Ljava/lang/Number;->floatValue()F

    move-result v2

    aput v2, v6, v38

    .line 4703
    :goto_e
    add-int/lit8 v38, v38, 0x1

    goto/16 :goto_2

    .line 4707
    .restart local v45    # "obj1":Ljava/lang/Object;
    :cond_a
    const/4 v2, 0x0

    aput v2, v6, v38

    goto :goto_e

    .end local v45    # "obj1":Ljava/lang/Object;
    .restart local v43    # "matrixObj":Ljava/lang/Object;
    :cond_b
    move-object/from16 v2, v43

    .line 4715
    check-cast v2, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v0, v38

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v45

    .restart local v45    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v45

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_c

    .line 4716
    check-cast v45, Ljava/lang/Number;

    .end local v45    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v45 .. v45}, Ljava/lang/Number;->floatValue()F

    move-result v2

    aput v2, v5, v38

    .line 4714
    :goto_f
    add-int/lit8 v38, v38, 0x1

    goto/16 :goto_3

    .line 4718
    .restart local v45    # "obj1":Ljava/lang/Object;
    :cond_c
    const/4 v2, 0x0

    aput v2, v5, v38

    goto :goto_f

    .line 4722
    .end local v45    # "obj1":Ljava/lang/Object;
    :cond_d
    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v5, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput v3, v5, v2

    .line 4723
    const/4 v2, 0x2

    const/4 v3, 0x0

    aput v3, v5, v2

    const/4 v2, 0x3

    const/high16 v3, 0x3f800000    # 1.0f

    aput v3, v5, v2

    .line 4724
    const/4 v2, 0x4

    const/4 v3, 0x0

    aput v3, v5, v2

    const/4 v2, 0x5

    const/4 v3, 0x0

    aput v3, v5, v2

    goto/16 :goto_4

    .line 4744
    .restart local v33    # "formX0":F
    .restart local v34    # "formX1":F
    .restart local v35    # "formY0":F
    .restart local v36    # "formY1":F
    :cond_e
    sub-float v2, v22, v21

    sub-float v3, v34, v33

    div-float v53, v2, v3

    .restart local v53    # "sx":F
    goto/16 :goto_5

    .line 4750
    :cond_f
    sub-float v2, v24, v20

    sub-float v3, v36, v35

    div-float v54, v2, v3

    .restart local v54    # "sy":F
    goto/16 :goto_6

    .line 4761
    .restart local v52    # "resObj":Ljava/lang/Object;
    :cond_10
    const/4 v4, 0x0

    goto/16 :goto_7

    .line 4767
    .end local v25    # "bboxObj":Ljava/lang/Object;
    .end local v32    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v33    # "formX0":F
    .end local v34    # "formX1":F
    .end local v35    # "formY0":F
    .end local v36    # "formY1":F
    .end local v38    # "i":I
    .end local v43    # "matrixObj":Ljava/lang/Object;
    .end local v52    # "resObj":Ljava/lang/Object;
    .end local v53    # "sx":F
    .end local v54    # "sy":F
    :cond_11
    move-object/from16 v0, p1

    instance-of v2, v0, Ljava/util/Vector;

    if-eqz v2, :cond_22

    .line 4769
    const-string v2, "/Highlight"

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v40

    .line 4770
    .local v40, "isHighlight":Z
    const-string v2, "/Underline"

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    const-string v2, "/Squiggly"

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    const/16 v42, 0x0

    .line 4771
    .local v42, "isUnderline":Z
    :goto_10
    const-string v2, "/StrikeOut"

    move-object/from16 v0, p2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v41

    .line 4772
    .local v41, "isStrikeOut":Z
    if-nez v40, :cond_12

    if-nez v42, :cond_12

    if-eqz v41, :cond_22

    .line 4773
    :cond_12
    if-eqz p3, :cond_22

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getWidth()D

    move-result-wide v2

    const-wide/16 v7, 0x0

    cmpl-double v2, v2, v7

    if-lez v2, :cond_22

    .line 4774
    if-eqz v40, :cond_19

    .line 4775
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getFillColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_13

    .line 4776
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillPattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 4777
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setFillColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 4778
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4787
    :cond_13
    :goto_11
    new-instance v27, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct/range {v27 .. v27}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 4788
    .restart local v27    # "color":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, v27

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x0

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getColorR()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v2, v3

    .line 4789
    move-object/from16 v0, v27

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x1

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getColorG()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v2, v3

    .line 4790
    move-object/from16 v0, v27

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    const/4 v3, 0x2

    invoke-virtual/range {p3 .. p3}, Lcom/cerience/reader/pdf/AnnotBorderStyle;->getColorB()D

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/GfxColor;->dblToCol(D)I

    move-result v7

    aput v7, v2, v3

    .line 4791
    if-eqz v40, :cond_1a

    .line 4792
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v27

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 4793
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4795
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getFillOpacity()D

    move-result-wide v2

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v2, v7

    if-nez v2, :cond_14

    .line 4796
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setBlendMode(I)V

    :cond_14
    :goto_12
    move-object/from16 v46, p1

    .line 4802
    check-cast v46, Ljava/util/Vector;

    .line 4803
    .local v46, "quadPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/PDFRectangle;>;"
    invoke-virtual/range {v46 .. v46}, Ljava/util/Vector;->size()I

    move-result v44

    .line 4804
    .local v44, "numPoints":I
    const/16 v38, 0x0

    .restart local v38    # "i":I
    move/from16 v13, v24

    .end local v24    # "annotY1":F
    .restart local v13    # "annotY1":F
    :goto_13
    move/from16 v0, v38

    move/from16 v1, v44

    if-ge v0, v1, :cond_4

    .line 4805
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 4807
    move-object/from16 v0, v46

    move/from16 v1, v38

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v51

    check-cast v51, Lcom/cerience/reader/pdf/PDFRectangle;

    .line 4808
    .local v51, "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    move-object/from16 v0, v51

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x1:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v48, v2, v3

    .line 4809
    .local v48, "quadXMin":F
    move-object/from16 v0, v51

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y1:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v50, v2, v3

    .line 4810
    .local v50, "quadYMin":F
    move-object/from16 v0, v51

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->x2:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v47, v2, v3

    .line 4811
    .local v47, "quadXMax":F
    move-object/from16 v0, v51

    iget v2, v0, Lcom/cerience/reader/pdf/PDFRectangle;->y2:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v49, v2, v3

    .line 4813
    .local v49, "quadYMax":F
    const/4 v2, 0x0

    aget v2, v26, v2

    mul-float v2, v2, v48

    const/4 v3, 0x2

    aget v3, v26, v3

    mul-float v3, v3, v50

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v26, v3

    add-float v55, v2, v3

    .line 4814
    const/4 v2, 0x1

    aget v2, v26, v2

    mul-float v2, v2, v48

    const/4 v3, 0x3

    aget v3, v26, v3

    mul-float v3, v3, v50

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v26, v3

    add-float v57, v2, v3

    .line 4815
    const/4 v2, 0x0

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x2

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v39, v3

    add-float v21, v2, v3

    .line 4816
    const/4 v2, 0x1

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x3

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v39, v3

    add-float v20, v2, v3

    .line 4817
    const/4 v2, 0x0

    aget v2, v26, v2

    mul-float v2, v2, v47

    const/4 v3, 0x2

    aget v3, v26, v3

    mul-float v3, v3, v49

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v26, v3

    add-float v55, v2, v3

    .line 4818
    const/4 v2, 0x1

    aget v2, v26, v2

    mul-float v2, v2, v47

    const/4 v3, 0x3

    aget v3, v26, v3

    mul-float v3, v3, v49

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v26, v3

    add-float v57, v2, v3

    .line 4819
    const/4 v2, 0x0

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x2

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x4

    aget v3, v39, v3

    add-float v22, v2, v3

    .line 4820
    const/4 v2, 0x1

    aget v2, v39, v2

    mul-float v2, v2, v55

    const/4 v3, 0x3

    aget v3, v39, v3

    mul-float v3, v3, v57

    add-float/2addr v2, v3

    const/4 v3, 0x5

    aget v3, v39, v3

    add-float v13, v2, v3

    .line 4821
    cmpl-float v2, v21, v22

    if-lez v2, :cond_15

    .line 4822
    move/from16 v55, v21

    move/from16 v21, v22

    move/from16 v22, v55

    .line 4824
    :cond_15
    cmpl-float v2, v20, v13

    if-lez v2, :cond_16

    .line 4825
    move/from16 v57, v20

    move/from16 v20, v13

    move/from16 v13, v57

    .line 4827
    :cond_16
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/OutputDev;->upsideDown()Z

    move-result v2

    if-eqz v2, :cond_17

    .line 4828
    move/from16 v57, v20

    move/from16 v20, v13

    move/from16 v13, v57

    .line 4830
    :cond_17
    if-eqz v40, :cond_1b

    .line 4831
    sub-float v2, v20, v13

    const/high16 v3, 0x40800000    # 4.0f

    div-float v56, v2, v3

    .line 4832
    .local v56, "xOffset":F
    move/from16 v58, v56

    .line 4834
    .local v58, "yOffset":F
    add-float v19, v21, v56

    .line 4835
    .local v19, "x0Inset":F
    sub-float v12, v22, v56

    .line 4836
    .local v12, "x1Inset":F
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 4837
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v20

    invoke-virtual {v2, v12, v0}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4838
    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    add-float v8, v12, v56

    sub-float v9, v20, v58

    add-float v10, v12, v56

    add-float v11, v13, v58

    invoke-virtual/range {v7 .. v13}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    .line 4839
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v21

    invoke-virtual {v2, v0, v13}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4840
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    sub-float v15, v19, v56

    add-float v16, v13, v58

    sub-float v17, v19, v56

    sub-float v18, v20, v58

    invoke-virtual/range {v14 .. v20}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    .line 4841
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 4842
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v7, 0x0

    invoke-virtual {v2, v3, v7}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 4804
    .end local v12    # "x1Inset":F
    .end local v19    # "x0Inset":F
    .end local v56    # "xOffset":F
    :goto_14
    add-int/lit8 v38, v38, 0x1

    goto/16 :goto_13

    .line 4770
    .end local v13    # "annotY1":F
    .end local v27    # "color":Lcom/cerience/reader/pdf/GfxColor;
    .end local v38    # "i":I
    .end local v41    # "isStrikeOut":Z
    .end local v42    # "isUnderline":Z
    .end local v44    # "numPoints":I
    .end local v46    # "quadPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/PDFRectangle;>;"
    .end local v47    # "quadXMax":F
    .end local v48    # "quadXMin":F
    .end local v49    # "quadYMax":F
    .end local v50    # "quadYMin":F
    .end local v51    # "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    .end local v58    # "yOffset":F
    .restart local v24    # "annotY1":F
    :cond_18
    const/16 v42, 0x1

    goto/16 :goto_10

    .line 4781
    .restart local v41    # "isStrikeOut":Z
    .restart local v42    # "isUnderline":Z
    :cond_19
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->getStrokeColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v2

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxColorSpace;->getMode()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_13

    .line 4782
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokePattern(Lcom/cerience/reader/pdf/GfxPattern;)V

    .line 4783
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    new-instance v3, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;-><init>()V

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColorSpace(Lcom/cerience/reader/pdf/GfxColorSpace;)V

    .line 4784
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColorSpace(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_11

    .line 4798
    .restart local v27    # "color":Lcom/cerience/reader/pdf/GfxColor;
    :cond_1a
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, v27

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setStrokeColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 4799
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateStrokeColor(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_12

    .line 4844
    .end local v24    # "annotY1":F
    .restart local v13    # "annotY1":F
    .restart local v38    # "i":I
    .restart local v44    # "numPoints":I
    .restart local v46    # "quadPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/PDFRectangle;>;"
    .restart local v47    # "quadXMax":F
    .restart local v48    # "quadXMin":F
    .restart local v49    # "quadYMax":F
    .restart local v50    # "quadYMin":F
    .restart local v51    # "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    :cond_1b
    sub-float v2, v13, v20

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v37

    .line 4846
    .local v37, "height":F
    if-eqz v41, :cond_1c

    .line 4847
    const/high16 v2, 0x422c0000    # 43.0f

    mul-float v2, v2, v37

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v58, v2, v3

    .line 4849
    .restart local v58    # "yOffset":F
    :goto_15
    add-float v23, v13, v58

    .line 4850
    .local v23, "annotY":F
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v21

    move/from16 v1, v23

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 4851
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, v22

    move/from16 v1, v23

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 4852
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->stroke(Lcom/cerience/reader/pdf/GfxState;)V

    goto/16 :goto_14

    .line 4848
    .end local v23    # "annotY":F
    .end local v58    # "yOffset":F
    :cond_1c
    const/high16 v2, 0x41500000    # 13.0f

    mul-float v2, v2, v37

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v58, v2, v3

    .restart local v58    # "yOffset":F
    goto :goto_15

    .line 4885
    .end local v37    # "height":F
    .end local v40    # "isHighlight":Z
    .end local v41    # "isStrikeOut":Z
    .end local v42    # "isUnderline":Z
    .end local v44    # "numPoints":I
    .end local v46    # "quadPoints":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/pdf/PDFRectangle;>;"
    .end local v47    # "quadXMax":F
    .end local v48    # "quadXMin":F
    .end local v49    # "quadYMax":F
    .end local v50    # "quadYMin":F
    .end local v51    # "rect":Lcom/cerience/reader/pdf/PDFRectangle;
    .end local v58    # "yOffset":F
    .restart local v29    # "dash":[D
    .restart local v30    # "dash2":[F
    :cond_1d
    move/from16 v0, v55

    float-to-double v2, v0

    aget-wide v7, v29, v38

    mul-double/2addr v2, v7

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v2, v7

    double-to-float v2, v2

    aput v2, v30, v38

    .line 4884
    add-int/lit8 v38, v38, 0x1

    goto/16 :goto_9

    .end local v30    # "dash2":[F
    .end local v38    # "i":I
    :cond_1e
    move/from16 v2, v20

    .line 4892
    goto/16 :goto_a

    :cond_1f
    move/from16 v2, v20

    .line 4893
    goto/16 :goto_b

    :cond_20
    move v2, v13

    .line 4895
    goto/16 :goto_c

    :cond_21
    move v2, v13

    .line 4896
    goto/16 :goto_d

    .end local v13    # "annotY1":F
    .end local v27    # "color":Lcom/cerience/reader/pdf/GfxColor;
    .end local v29    # "dash":[D
    .restart local v24    # "annotY1":F
    :cond_22
    move/from16 v13, v24

    .end local v24    # "annotY1":F
    .restart local v13    # "annotY1":F
    goto/16 :goto_8

    :cond_23
    move/from16 v24, v13

    .end local v13    # "annotY1":F
    .restart local v24    # "annotY1":F
    goto/16 :goto_0
.end method

.method fillPatch(Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;Lcom/cerience/reader/pdf/GfxPatchMeshShading;I)V
    .locals 25
    .param p1, "patch"    # Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    .param p2, "shading"    # Lcom/cerience/reader/pdf/GfxPatchMeshShading;
    .param p3, "depth"    # I

    .prologue
    .line 3213
    const/4 v3, 0x4

    const/16 v4, 0x8

    filled-new-array {v3, v4}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, [[F

    .line 3214
    .local v20, "xx":[[F
    const/4 v3, 0x4

    const/16 v4, 0x8

    filled-new-array {v3, v4}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, [[F

    .line 3218
    .local v22, "yy":[[F
    invoke-virtual/range {p2 .. p2}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getColorSpace()Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v3

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->getNComps()I

    move-result v15

    .line 3219
    .local v15, "nComps":I
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getColor([D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v10

    .line 3220
    .local v10, "c00":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getColor([D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v11

    .line 3221
    .local v11, "c01":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getColor([D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v12

    .line 3222
    .local v12, "c10":Lcom/cerience/reader/pdf/GfxColor;
    move-object/from16 v0, p1

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, p2

    invoke-virtual {v0, v3}, Lcom/cerience/reader/pdf/GfxPatchMeshShading;->getColor([D)Lcom/cerience/reader/pdf/GfxColor;

    move-result-object v13

    .line 3223
    .local v13, "c11":Lcom/cerience/reader/pdf/GfxColor;
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_0
    if-lt v14, v15, :cond_2

    .line 3235
    :cond_0
    if-eq v14, v15, :cond_1

    const/4 v3, 0x5

    move/from16 v0, p3

    if-ne v0, v3, :cond_3

    .line 3236
    :cond_1
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v10}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 3237
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3238
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x0

    aget-object v5, v5, v6

    const/4 v6, 0x0

    aget v5, v5, v6

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3239
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x0

    aget-object v5, v5, v6

    const/4 v6, 0x1

    aget v5, v5, v6

    .line 3240
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x0

    aget-object v6, v6, v7

    const/4 v7, 0x2

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v8, 0x0

    aget-object v7, v7, v8

    const/4 v8, 0x2

    aget v7, v7, v8

    .line 3241
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v9, 0x0

    aget-object v8, v8, v9

    const/4 v9, 0x3

    aget v8, v8, v9

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v24, 0x0

    aget-object v9, v9, v24

    const/16 v24, 0x3

    aget v9, v9, v24

    .line 3239
    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    .line 3242
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x3

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x1

    aget-object v5, v5, v6

    const/4 v6, 0x3

    aget v5, v5, v6

    .line 3243
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x2

    aget-object v6, v6, v7

    const/4 v7, 0x3

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v8, 0x2

    aget-object v7, v7, v8

    const/4 v8, 0x3

    aget v7, v7, v8

    .line 3244
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v9, 0x3

    aget-object v8, v8, v9

    const/4 v9, 0x3

    aget v8, v8, v9

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v24, 0x3

    aget-object v9, v9, v24

    const/16 v24, 0x3

    aget v9, v9, v24

    .line 3242
    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    .line 3245
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v5, 0x3

    aget-object v4, v4, v5

    const/4 v5, 0x2

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x3

    aget-object v5, v5, v6

    const/4 v6, 0x2

    aget v5, v5, v6

    .line 3246
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x3

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v8, 0x3

    aget-object v7, v7, v8

    const/4 v8, 0x1

    aget v7, v7, v8

    .line 3247
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v9, 0x3

    aget-object v8, v8, v9

    const/4 v9, 0x0

    aget v8, v8, v9

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v24, 0x3

    aget-object v9, v9, v24

    const/16 v24, 0x0

    aget v9, v9, v24

    .line 3245
    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    .line 3248
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v5, 0x2

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x2

    aget-object v5, v5, v6

    const/4 v6, 0x0

    aget v5, v5, v6

    .line 3249
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x1

    aget-object v6, v6, v7

    const/4 v7, 0x0

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v8, 0x1

    aget-object v7, v7, v8

    const/4 v8, 0x0

    aget v7, v7, v8

    .line 3250
    move-object/from16 v0, p1

    iget-object v8, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v9, 0x0

    aget-object v8, v8, v9

    const/4 v9, 0x0

    aget v8, v8, v9

    move-object/from16 v0, p1

    iget-object v9, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/16 v24, 0x0

    aget-object v9, v9, v24

    const/16 v24, 0x0

    aget v9, v9, v24

    .line 3248
    invoke-virtual/range {v3 .. v9}, Lcom/cerience/reader/pdf/GfxState;->curveTo(FFFFFF)V

    .line 3251
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3252
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 3253
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 3347
    :goto_1
    return-void

    .line 3224
    :cond_2
    iget-object v3, v10, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v14

    iget-object v4, v11, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v14

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 3225
    sget v4, Lcom/cerience/reader/pdf/Gfx;->patchColorDelta:I

    if-gt v3, v4, :cond_0

    .line 3226
    iget-object v3, v11, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v14

    iget-object v4, v13, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v14

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 3227
    sget v4, Lcom/cerience/reader/pdf/Gfx;->patchColorDelta:I

    if-gt v3, v4, :cond_0

    .line 3228
    iget-object v3, v13, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v14

    iget-object v4, v12, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v14

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 3229
    sget v4, Lcom/cerience/reader/pdf/Gfx;->patchColorDelta:I

    if-gt v3, v4, :cond_0

    .line 3230
    iget-object v3, v12, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v14

    iget-object v4, v10, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v14

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    .line 3231
    sget v4, Lcom/cerience/reader/pdf/Gfx;->patchColorDelta:I

    if-gt v3, v4, :cond_0

    .line 3223
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_0

    .line 3255
    :cond_3
    new-instance v16, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    invoke-direct/range {v16 .. v16}, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;-><init>()V

    .line 3256
    .local v16, "patch00":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    new-instance v17, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    invoke-direct/range {v17 .. v17}, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;-><init>()V

    .line 3257
    .local v17, "patch01":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    new-instance v18, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    invoke-direct/range {v18 .. v18}, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;-><init>()V

    .line 3258
    .local v18, "patch10":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    new-instance v19, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;

    invoke-direct/range {v19 .. v19}, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;-><init>()V

    .line 3259
    .local v19, "patch11":Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;
    const/4 v14, 0x0

    :goto_2
    const/4 v3, 0x4

    if-lt v14, v3, :cond_4

    .line 3277
    const/4 v14, 0x0

    :goto_3
    const/4 v3, 0x4

    if-lt v14, v3, :cond_5

    .line 3297
    const/4 v14, 0x4

    :goto_4
    const/16 v3, 0x8

    if-lt v14, v3, :cond_6

    .line 3319
    const/4 v14, 0x0

    :goto_5
    if-lt v14, v15, :cond_7

    .line 3342
    add-int/lit8 v3, p3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/Gfx;->fillPatch(Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;Lcom/cerience/reader/pdf/GfxPatchMeshShading;I)V

    .line 3343
    add-int/lit8 v3, p3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/Gfx;->fillPatch(Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;Lcom/cerience/reader/pdf/GfxPatchMeshShading;I)V

    .line 3344
    add-int/lit8 v3, p3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/Gfx;->fillPatch(Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;Lcom/cerience/reader/pdf/GfxPatchMeshShading;I)V

    .line 3345
    add-int/lit8 v3, p3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/Gfx;->fillPatch(Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;Lcom/cerience/reader/pdf/GfxPatchMeshShading;I)V

    goto/16 :goto_1

    .line 3260
    :cond_4
    aget-object v3, v20, v14

    const/4 v4, 0x0

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v5, v5, v14

    const/4 v6, 0x0

    aget v5, v5, v6

    aput v5, v3, v4

    .line 3261
    aget-object v3, v22, v14

    const/4 v4, 0x0

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v5, v5, v14

    const/4 v6, 0x0

    aget v5, v5, v6

    aput v5, v3, v4

    .line 3262
    aget-object v3, v20, v14

    const/4 v4, 0x1

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v6, v6, v14

    const/4 v7, 0x0

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v7, v7, v14

    const/4 v8, 0x1

    aget v7, v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3263
    aget-object v3, v22, v14

    const/4 v4, 0x1

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v6, v6, v14

    const/4 v7, 0x0

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v7, v7, v14

    const/4 v8, 0x1

    aget v7, v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3264
    const/high16 v3, 0x3f000000    # 0.5f

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v4, v4, v14

    const/4 v5, 0x1

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v5, v5, v14

    const/4 v6, 0x2

    aget v5, v5, v6

    add-float/2addr v4, v5

    mul-float v21, v3, v4

    .line 3265
    .local v21, "xxm":F
    const/high16 v3, 0x3f000000    # 0.5f

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v4, v4, v14

    const/4 v5, 0x1

    aget v4, v4, v5

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v5, v5, v14

    const/4 v6, 0x2

    aget v5, v5, v6

    add-float/2addr v4, v5

    mul-float v23, v3, v4

    .line 3266
    .local v23, "yym":F
    aget-object v3, v20, v14

    const/4 v4, 0x6

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v6, v6, v14

    const/4 v7, 0x2

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v7, v7, v14

    const/4 v8, 0x3

    aget v7, v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3267
    aget-object v3, v22, v14

    const/4 v4, 0x6

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v6, v6, v14

    const/4 v7, 0x2

    aget v6, v6, v7

    move-object/from16 v0, p1

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v7, v7, v14

    const/4 v8, 0x3

    aget v7, v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3268
    aget-object v3, v20, v14

    const/4 v4, 0x2

    const/high16 v5, 0x3f000000    # 0.5f

    aget-object v6, v20, v14

    const/4 v7, 0x1

    aget v6, v6, v7

    add-float v6, v6, v21

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3269
    aget-object v3, v22, v14

    const/4 v4, 0x2

    const/high16 v5, 0x3f000000    # 0.5f

    aget-object v6, v22, v14

    const/4 v7, 0x1

    aget v6, v6, v7

    add-float v6, v6, v23

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3270
    aget-object v3, v20, v14

    const/4 v4, 0x5

    const/high16 v5, 0x3f000000    # 0.5f

    aget-object v6, v20, v14

    const/4 v7, 0x6

    aget v6, v6, v7

    add-float v6, v6, v21

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3271
    aget-object v3, v22, v14

    const/4 v4, 0x5

    const/high16 v5, 0x3f000000    # 0.5f

    aget-object v6, v22, v14

    const/4 v7, 0x6

    aget v6, v6, v7

    add-float v6, v6, v23

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3272
    aget-object v3, v20, v14

    const/4 v4, 0x3

    aget-object v5, v20, v14

    const/4 v6, 0x4

    const/high16 v7, 0x3f000000    # 0.5f

    aget-object v8, v20, v14

    const/4 v9, 0x2

    aget v8, v8, v9

    aget-object v9, v20, v14

    const/16 v24, 0x5

    aget v9, v9, v24

    add-float/2addr v8, v9

    mul-float/2addr v7, v8

    aput v7, v5, v6

    aput v7, v3, v4

    .line 3273
    aget-object v3, v22, v14

    const/4 v4, 0x3

    aget-object v5, v22, v14

    const/4 v6, 0x4

    const/high16 v7, 0x3f000000    # 0.5f

    aget-object v8, v22, v14

    const/4 v9, 0x2

    aget v8, v8, v9

    aget-object v9, v22, v14

    const/16 v24, 0x5

    aget v9, v9, v24

    add-float/2addr v8, v9

    mul-float/2addr v7, v8

    aput v7, v5, v6

    aput v7, v3, v4

    .line 3274
    aget-object v3, v20, v14

    const/4 v4, 0x7

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    aget-object v5, v5, v14

    const/4 v6, 0x3

    aget v5, v5, v6

    aput v5, v3, v4

    .line 3275
    aget-object v3, v22, v14

    const/4 v4, 0x7

    move-object/from16 v0, p1

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    aget-object v5, v5, v14

    const/4 v6, 0x3

    aget v5, v5, v6

    aput v5, v3, v4

    .line 3259
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_2

    .line 3278
    .end local v21    # "xxm":F
    .end local v23    # "yym":F
    :cond_5
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v4, v20, v4

    aget v4, v4, v14

    aput v4, v3, v14

    .line 3279
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v4, v22, v4

    aget v4, v4, v14

    aput v4, v3, v14

    .line 3280
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    aget-object v5, v20, v5

    aget v5, v5, v14

    const/4 v6, 0x1

    aget-object v6, v20, v6

    aget v6, v6, v14

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3281
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    aget-object v5, v22, v5

    aget v5, v5, v14

    const/4 v6, 0x1

    aget-object v6, v22, v6

    aget v6, v6, v14

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3282
    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x1

    aget-object v4, v20, v4

    aget v4, v4, v14

    const/4 v5, 0x2

    aget-object v5, v20, v5

    aget v5, v5, v14

    add-float/2addr v4, v5

    mul-float v21, v3, v4

    .line 3283
    .restart local v21    # "xxm":F
    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x1

    aget-object v4, v22, v4

    aget v4, v4, v14

    const/4 v5, 0x2

    aget-object v5, v22, v5

    aget v5, v5, v14

    add-float/2addr v4, v5

    mul-float v23, v3, v4

    .line 3284
    .restart local v23    # "yym":F
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x2

    aget-object v5, v20, v5

    aget v5, v5, v14

    const/4 v6, 0x3

    aget-object v6, v20, v6

    aget v6, v6, v14

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3285
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x2

    aget-object v5, v22, v5

    aget v5, v5, v14

    const/4 v6, 0x3

    aget-object v6, v22, v6

    aget v6, v6, v14

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3286
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, v16

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v6, 0x1

    aget-object v5, v5, v6

    aget v5, v5, v14

    add-float v5, v5, v21

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3287
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, v16

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x1

    aget-object v5, v5, v6

    aget v5, v5, v14

    add-float v5, v5, v23

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3288
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v6, 0x2

    aget-object v5, v5, v6

    aget v5, v5, v14

    add-float v5, v5, v21

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3289
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, v18

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x2

    aget-object v5, v5, v6

    aget v5, v5, v14

    add-float v5, v5, v23

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3290
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, v16

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v6, 0x2

    aget-object v5, v5, v6

    aget v5, v5, v14

    move-object/from16 v0, v18

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x1

    aget-object v6, v6, v7

    aget v6, v6, v14

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3291
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    move-object/from16 v0, v16

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x2

    aget-object v5, v5, v6

    aget v5, v5, v14

    move-object/from16 v0, v18

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v7, 0x1

    aget-object v6, v6, v7

    aget v6, v6, v14

    add-float/2addr v5, v6

    mul-float/2addr v4, v5

    aput v4, v3, v14

    .line 3292
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v5, 0x3

    aget-object v4, v4, v5

    aget v4, v4, v14

    aput v4, v3, v14

    .line 3293
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v5, 0x3

    aget-object v4, v4, v5

    aget v4, v4, v14

    aput v4, v3, v14

    .line 3294
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    const/4 v4, 0x3

    aget-object v4, v20, v4

    aget v4, v4, v14

    aput v4, v3, v14

    .line 3295
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    const/4 v4, 0x3

    aget-object v4, v22, v4

    aget v4, v4, v14

    aput v4, v3, v14

    .line 3277
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_3

    .line 3298
    .end local v21    # "xxm":F
    .end local v23    # "yym":F
    :cond_6
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/4 v5, 0x0

    aget-object v5, v20, v5

    aget v5, v5, v14

    aput v5, v3, v4

    .line 3299
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/4 v5, 0x0

    aget-object v5, v22, v5

    aget v5, v5, v14

    aput v5, v3, v4

    .line 3300
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    aget-object v6, v20, v6

    aget v6, v6, v14

    const/4 v7, 0x1

    aget-object v7, v20, v7

    aget v7, v7, v14

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3301
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x0

    aget-object v6, v22, v6

    aget v6, v6, v14

    const/4 v7, 0x1

    aget-object v7, v22, v7

    aget v7, v7, v14

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3302
    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x1

    aget-object v4, v20, v4

    aget v4, v4, v14

    const/4 v5, 0x2

    aget-object v5, v20, v5

    aget v5, v5, v14

    add-float/2addr v4, v5

    mul-float v21, v3, v4

    .line 3303
    .restart local v21    # "xxm":F
    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v4, 0x1

    aget-object v4, v22, v4

    aget v4, v4, v14

    const/4 v5, 0x2

    aget-object v5, v22, v5

    aget v5, v5, v14

    add-float/2addr v4, v5

    mul-float v23, v3, v4

    .line 3304
    .restart local v23    # "yym":F
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x2

    aget-object v6, v20, v6

    aget v6, v6, v14

    const/4 v7, 0x3

    aget-object v7, v20, v7

    aget v7, v7, v14

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3305
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x2

    aget-object v6, v22, v6

    aget v6, v6, v14

    const/4 v7, 0x3

    aget-object v7, v22, v7

    aget v7, v7, v14

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3306
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, v17

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x1

    aget-object v6, v6, v7

    add-int/lit8 v7, v14, -0x4

    aget v6, v6, v7

    add-float v6, v6, v21

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3307
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x2

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, v17

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v7, 0x1

    aget-object v6, v6, v7

    add-int/lit8 v7, v14, -0x4

    aget v6, v6, v7

    add-float v6, v6, v23

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3308
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, v19

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x2

    aget-object v6, v6, v7

    add-int/lit8 v7, v14, -0x4

    aget v6, v6, v7

    add-float v6, v6, v21

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3309
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x1

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, v19

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v7, 0x2

    aget-object v6, v6, v7

    add-int/lit8 v7, v14, -0x4

    aget v6, v6, v7

    add-float v6, v6, v23

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3310
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, v17

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v7, 0x2

    aget-object v6, v6, v7

    add-int/lit8 v7, v14, -0x4

    aget v6, v6, v7

    move-object/from16 v0, v19

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v8, 0x1

    aget-object v7, v7, v8

    add-int/lit8 v8, v14, -0x4

    aget v7, v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3311
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/high16 v5, 0x3f000000    # 0.5f

    move-object/from16 v0, v17

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v7, 0x2

    aget-object v6, v6, v7

    add-int/lit8 v7, v14, -0x4

    aget v6, v6, v7

    move-object/from16 v0, v19

    iget-object v7, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v8, 0x1

    aget-object v7, v7, v8

    add-int/lit8 v8, v14, -0x4

    aget v7, v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    aput v5, v3, v4

    .line 3312
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    move-object/from16 v0, v17

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v6, 0x3

    aget-object v5, v5, v6

    add-int/lit8 v6, v14, -0x4

    aget v5, v5, v6

    aput v5, v3, v4

    .line 3313
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x0

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    move-object/from16 v0, v17

    iget-object v5, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v6, 0x3

    aget-object v5, v5, v6

    add-int/lit8 v6, v14, -0x4

    aget v5, v5, v6

    aput v5, v3, v4

    .line 3314
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->x:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/4 v5, 0x3

    aget-object v5, v20, v5

    aget v5, v5, v14

    aput v5, v3, v4

    .line 3315
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->y:[[F

    const/4 v4, 0x3

    aget-object v3, v3, v4

    add-int/lit8 v4, v14, -0x4

    const/4 v5, 0x3

    aget-object v5, v22, v5

    aget v5, v5, v14

    aput v5, v3, v4

    .line 3297
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_4

    .line 3320
    .end local v21    # "xxm":F
    .end local v23    # "yym":F
    :cond_7
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3321
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    .line 3322
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v7, 0x0

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget-object v6, v6, v7

    aget-wide v6, v6, v14

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 3321
    aput-wide v4, v3, v14

    .line 3323
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3324
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3325
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    .line 3326
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v7, 0x1

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget-object v6, v6, v7

    aget-wide v6, v6, v14

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 3325
    aput-wide v4, v3, v14

    .line 3327
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, v17

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3328
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3329
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    .line 3330
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v7, 0x1

    aget-object v6, v6, v7

    const/4 v7, 0x0

    aget-object v6, v6, v7

    aget-wide v6, v6, v14

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 3329
    aput-wide v4, v3, v14

    .line 3331
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, v19

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3332
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3333
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, p1

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    .line 3334
    move-object/from16 v0, p1

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v7, 0x0

    aget-object v6, v6, v7

    const/4 v7, 0x0

    aget-object v6, v6, v7

    aget-wide v6, v6, v14

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 3333
    aput-wide v4, v3, v14

    .line 3335
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, v18

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x0

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3336
    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x0

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    .line 3337
    move-object/from16 v0, v17

    iget-object v6, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v7, 0x1

    aget-object v6, v6, v7

    const/4 v7, 0x1

    aget-object v6, v6, v7

    aget-wide v6, v6, v14

    add-double/2addr v4, v6

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    .line 3336
    aput-wide v4, v3, v14

    .line 3338
    move-object/from16 v0, v17

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x1

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3339
    move-object/from16 v0, v19

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x0

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3340
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v4, 0x0

    aget-object v3, v3, v4

    const/4 v4, 0x1

    aget-object v3, v3, v4

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxPatchMeshShading$GfxPatch;->color:[[[D

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/4 v5, 0x1

    aget-object v4, v4, v5

    aget-wide v4, v4, v14

    aput-wide v4, v3, v14

    .line 3319
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_5
.end method

.method getState()Lcom/cerience/reader/pdf/GfxState;
    .locals 1

    .prologue
    .line 4933
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    return-object v0
.end method

.method gouraudFillTriangle(FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;II)V
    .locals 28
    .param p1, "x0"    # F
    .param p2, "y0"    # F
    .param p3, "color0"    # Lcom/cerience/reader/pdf/GfxColor;
    .param p4, "x1"    # F
    .param p5, "y1"    # F
    .param p6, "color1"    # Lcom/cerience/reader/pdf/GfxColor;
    .param p7, "x2"    # F
    .param p8, "y2"    # F
    .param p9, "color2"    # Lcom/cerience/reader/pdf/GfxColor;
    .param p10, "nComps"    # I
    .param p11, "depth"    # I

    .prologue
    .line 3133
    const/16 v27, 0x0

    .local v27, "i":I
    :goto_0
    move/from16 v0, v27

    move/from16 v1, p10

    if-lt v0, v1, :cond_2

    .line 3139
    :cond_0
    move/from16 v0, v27

    move/from16 v1, p10

    if-eq v0, v1, :cond_1

    const/4 v2, 0x5

    move/from16 v0, p11

    if-ne v0, v2, :cond_3

    .line 3140
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move-object/from16 v0, p3

    invoke-virtual {v2, v0}, Lcom/cerience/reader/pdf/GfxState;->setFillColor(Lcom/cerience/reader/pdf/GfxColor;)V

    .line 3141
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/OutputDev;->updateFillColor(Lcom/cerience/reader/pdf/GfxState;)V

    .line 3142
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->moveTo(FF)V

    .line 3143
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, p4

    move/from16 v1, p5

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3144
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    move/from16 v0, p7

    move/from16 v1, p8

    invoke-virtual {v2, v0, v1}, Lcom/cerience/reader/pdf/GfxState;->lineTo(FF)V

    .line 3145
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->closePath()V

    .line 3146
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/cerience/reader/pdf/OutputDev;->fill(Lcom/cerience/reader/pdf/GfxState;Z)V

    .line 3147
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxState;->clearPath()V

    .line 3174
    :goto_1
    return-void

    .line 3134
    :cond_2
    move-object/from16 v0, p3

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v2, v2, v27

    move-object/from16 v0, p6

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v27

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    sget v3, Lcom/cerience/reader/pdf/Gfx;->gouraudColorDelta:I

    if-gt v2, v3, :cond_0

    .line 3135
    move-object/from16 v0, p6

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v2, v2, v27

    move-object/from16 v0, p9

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v27

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    sget v3, Lcom/cerience/reader/pdf/Gfx;->gouraudColorDelta:I

    if-gt v2, v3, :cond_0

    .line 3133
    add-int/lit8 v27, v27, 0x1

    goto/16 :goto_0

    .line 3149
    :cond_3
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v3, p1, p4

    mul-float v6, v2, v3

    .line 3150
    .local v6, "x01":F
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v3, p2, p5

    mul-float v7, v2, v3

    .line 3151
    .local v7, "y01":F
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v3, p4, p7

    mul-float v19, v2, v3

    .line 3152
    .local v19, "x12":F
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v3, p5, p8

    mul-float v20, v2, v3

    .line 3153
    .local v20, "y12":F
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v3, p7, p1

    mul-float v9, v2, v3

    .line 3154
    .local v9, "x20":F
    const/high16 v2, 0x3f000000    # 0.5f

    add-float v3, p8, p2

    mul-float v10, v2, v3

    .line 3155
    .local v10, "y20":F
    new-instance v8, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v8}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 3156
    .local v8, "color01":Lcom/cerience/reader/pdf/GfxColor;
    new-instance v21, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct/range {v21 .. v21}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 3157
    .local v21, "color12":Lcom/cerience/reader/pdf/GfxColor;
    new-instance v11, Lcom/cerience/reader/pdf/GfxColor;

    invoke-direct {v11}, Lcom/cerience/reader/pdf/GfxColor;-><init>()V

    .line 3160
    .local v11, "color20":Lcom/cerience/reader/pdf/GfxColor;
    const/16 v27, 0x0

    :goto_2
    move/from16 v0, v27

    move/from16 v1, p10

    if-lt v0, v1, :cond_4

    .line 3166
    add-int/lit8 v13, p11, 0x1

    move-object/from16 v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v12, p10

    .line 3165
    invoke-virtual/range {v2 .. v13}, Lcom/cerience/reader/pdf/Gfx;->gouraudFillTriangle(FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;II)V

    .line 3168
    add-int/lit8 v23, p11, 0x1

    move-object/from16 v12, p0

    move v13, v6

    move v14, v7

    move-object v15, v8

    move/from16 v16, p4

    move/from16 v17, p5

    move-object/from16 v18, p6

    move/from16 v22, p10

    .line 3167
    invoke-virtual/range {v12 .. v23}, Lcom/cerience/reader/pdf/Gfx;->gouraudFillTriangle(FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;II)V

    .line 3170
    add-int/lit8 v26, p11, 0x1

    move-object/from16 v15, p0

    move/from16 v16, v6

    move/from16 v17, v7

    move-object/from16 v18, v8

    move/from16 v22, v9

    move/from16 v23, v10

    move-object/from16 v24, v11

    move/from16 v25, p10

    .line 3169
    invoke-virtual/range {v15 .. v26}, Lcom/cerience/reader/pdf/Gfx;->gouraudFillTriangle(FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;II)V

    .line 3172
    add-int/lit8 v26, p11, 0x1

    move-object/from16 v15, p0

    move/from16 v16, v9

    move/from16 v17, v10

    move-object/from16 v18, v11

    move/from16 v22, p7

    move/from16 v23, p8

    move-object/from16 v24, p9

    move/from16 v25, p10

    .line 3171
    invoke-virtual/range {v15 .. v26}, Lcom/cerience/reader/pdf/Gfx;->gouraudFillTriangle(FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;FFLcom/cerience/reader/pdf/GfxColor;II)V

    goto/16 :goto_1

    .line 3161
    :cond_4
    iget-object v2, v8, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v0, p3

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v27

    move-object/from16 v0, p6

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v27

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    aput v3, v2, v27

    .line 3162
    move-object/from16 v0, v21

    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v0, p6

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v27

    move-object/from16 v0, p9

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v27

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    aput v3, v2, v27

    .line 3163
    iget-object v2, v11, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    move-object/from16 v0, p9

    iget-object v3, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v3, v3, v27

    move-object/from16 v0, p3

    iget-object v4, v0, Lcom/cerience/reader/pdf/GfxColor;->c:[I

    aget v4, v4, v27

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    aput v3, v2, v27

    .line 3160
    add-int/lit8 v27, v27, 0x1

    goto/16 :goto_2
.end method

.method popResources()V
    .locals 1

    .prologue
    .line 4926
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxResources;->getNext()Lcom/cerience/reader/pdf/GfxResources;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    .line 4927
    return-void
.end method

.method pushResources(Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 7
    .param p1, "resDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v5, 0x0

    .line 4922
    new-instance v0, Lcom/cerience/reader/pdf/GfxResources;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->xref:Lcom/cerience/reader/pdf/XRef;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    iget-object v4, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    move-object v2, p1

    move v6, v5

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxResources;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/GfxResources;Lcom/cerience/reader/pdf/OutputDev;II)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->res:Lcom/cerience/reader/pdf/GfxResources;

    .line 4923
    return-void
.end method

.method restoreState()V
    .locals 2

    .prologue
    .line 4917
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->restore()Lcom/cerience/reader/pdf/GfxState;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    .line 4918
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->restoreState(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4919
    return-void
.end method

.method saveState()V
    .locals 2

    .prologue
    .line 4909
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->out:Lcom/cerience/reader/pdf/OutputDev;

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->saveState(Lcom/cerience/reader/pdf/GfxState;)V

    .line 4910
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxState;->save()Lcom/cerience/reader/pdf/GfxState;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx;->state:Lcom/cerience/reader/pdf/GfxState;

    .line 4911
    return-void
.end method
