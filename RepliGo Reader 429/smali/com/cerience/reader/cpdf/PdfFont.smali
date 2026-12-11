.class public Lcom/cerience/reader/cpdf/PdfFont;
.super Ljava/lang/Object;
.source "PdfFont.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;
    }
.end annotation


# instance fields
.field public color:I

.field public fontObj:Lcom/cerience/reader/render/FontObj;

.field protected missingWidth:F

.field protected name:Ljava/lang/String;

.field protected pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field protected shortName:Ljava/lang/String;

.field public size:F


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)V
    .locals 1
    .param p1, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxFont;->getOrigName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->name:Ljava/lang/String;

    .line 66
    iget-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->shortName:Ljava/lang/String;

    .line 67
    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxFont;->getMissingWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    .line 68
    iput p2, p0, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    .line 69
    iput p3, p0, Lcom/cerience/reader/cpdf/PdfFont;->color:I

    .line 70
    iput-object p4, p0, Lcom/cerience/reader/cpdf/PdfFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 71
    invoke-direct {p0, p1}, Lcom/cerience/reader/cpdf/PdfFont;->createFontObj(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 72
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/cerience/reader/cpdf/PdfFont;->shortName:Ljava/lang/String;

    .line 58
    iput p2, p0, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    .line 59
    iput p3, p0, Lcom/cerience/reader/cpdf/PdfFont;->color:I

    .line 60
    iput-object p4, p0, Lcom/cerience/reader/cpdf/PdfFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 61
    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfFont;->createFontObj()V

    .line 62
    return-void
.end method

.method private createFontObj()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFont;->getShortName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/cerience/reader/cpdf/PdfFont;->createType1Dict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v2

    invoke-static {v3, v1, v3, v2}, Lcom/cerience/reader/pdf/GfxFont;->makeFont(Lcom/cerience/reader/pdf/XRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v0

    .line 191
    .local v0, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfFont;->mapBuiltInFont(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 192
    invoke-direct {p0, v0}, Lcom/cerience/reader/cpdf/PdfFont;->createFontObj(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 193
    return-void
.end method

.method private createFontObj(Lcom/cerience/reader/pdf/GfxFont;)V
    .locals 18
    .param p1, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;

    .prologue
    .line 196
    const/16 v9, 0x64

    .line 197
    .local v9, "A":I
    const/16 v16, 0x64

    .line 198
    .local v16, "D":I
    const/16 v17, 0x1

    .line 199
    .local v17, "yInvert":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->size:F

    const v4, 0x40855555

    mul-float/2addr v2, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v2, v4

    float-to-int v3, v2

    .line 200
    .local v3, "fontSize":I
    move-object/from16 v0, p0

    iget v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->color:I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v3, v2}, Lcom/cerience/reader/cpdf/PdfFont;->makeFontHashCode(Lcom/cerience/reader/pdf/GfxFont;II)I

    move-result v15

    .line 201
    .local v15, "hashCode":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual {v2, v15}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCacheGet(I)Lcom/cerience/reader/render/FontObj;

    move-result-object v2

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 202
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    if-nez v2, :cond_0

    .line 203
    new-instance v2, Lcom/cerience/reader/render/FontObj;

    move-object/from16 v0, p0

    iget v4, v0, Lcom/cerience/reader/cpdf/PdfFont;->color:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x64

    const/4 v13, 0x0

    move-object/from16 v14, p1

    invoke-direct/range {v2 .. v15}, Lcom/cerience/reader/render/FontObj;-><init>(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;I)V

    move-object/from16 v0, p0

    iput-object v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 204
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/cerience/reader/cpdf/PdfFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    invoke-virtual {v2, v15, v4}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCachePut(ILcom/cerience/reader/render/FontObj;)V

    .line 206
    :cond_0
    return-void
.end method

.method static createInstance(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/PdfFont;
    .locals 3
    .param p0, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p1, "size"    # F
    .param p2, "color"    # I
    .param p3, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 36
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    invoke-static {v2}, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->getBase14Id(Ljava/lang/String;)I

    move-result v1

    .line 37
    .local v1, "id":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 38
    new-instance v0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;-><init>(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)V

    .line 42
    .local v0, "font":Lcom/cerience/reader/cpdf/PdfFont;
    :goto_0
    return-object v0

    .line 40
    .end local v0    # "font":Lcom/cerience/reader/cpdf/PdfFont;
    :cond_0
    new-instance v0, Lcom/cerience/reader/cpdf/PdfFont;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/cpdf/PdfFont;-><init>(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)V

    .restart local v0    # "font":Lcom/cerience/reader/cpdf/PdfFont;
    goto :goto_0
.end method

.method static createInstance(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/PdfFont;
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "size"    # F
    .param p2, "color"    # I
    .param p3, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 47
    invoke-static {p0}, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->getBase14Id(Ljava/lang/String;)I

    move-result v1

    .line 48
    .local v1, "id":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 49
    new-instance v0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;

    sget-object v2, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortNames:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-direct {v0, v2, p1, p2, p3}, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;-><init>(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)V

    .line 53
    .local v0, "font":Lcom/cerience/reader/cpdf/PdfFont;
    :goto_0
    return-object v0

    .line 51
    .end local v0    # "font":Lcom/cerience/reader/cpdf/PdfFont;
    :cond_0
    new-instance v0, Lcom/cerience/reader/cpdf/PdfFont;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/cerience/reader/cpdf/PdfFont;-><init>(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)V

    .restart local v0    # "font":Lcom/cerience/reader/cpdf/PdfFont;
    goto :goto_0
.end method

.method private createType1Dict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 209
    new-instance v2, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v2, v6}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 211
    .local v2, "fontDict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v3, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v3}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 212
    .local v3, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const/4 v4, 0x5

    iput v4, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 213
    const-string v4, "/Font"

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 214
    const-string v4, "/Type"

    invoke-virtual {v2, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 216
    const-string v4, "/Type1"

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 217
    const-string v4, "/Subtype"

    invoke-virtual {v2, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 220
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFont;->getLongName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 221
    const-string v4, "/BaseFont"

    invoke-virtual {v2, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 223
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFont;->getShortName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 224
    const-string v4, "/Name"

    invoke-virtual {v2, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 226
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFont;->getDifferences()Ljava/lang/String;

    move-result-object v0

    .line 227
    .local v0, "diffs":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 228
    new-instance v1, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v1, v6}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 229
    .local v1, "encodingDict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v4, "/Encoding"

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 230
    const-string v4, "/Type"

    invoke-virtual {v1, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 231
    const/4 v4, 0x7

    iput v4, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 232
    invoke-virtual {p0, v0}, Lcom/cerience/reader/cpdf/PdfFont;->createDiffsArray(Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v4

    iput-object v4, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 233
    const-string v4, "/Differences"

    invoke-virtual {v1, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 234
    const/16 v4, 0x8

    iput v4, v3, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 235
    iput-object v1, v3, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 236
    const-string v4, "/Encoding"

    invoke-virtual {v2, v4, v3}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 238
    .end local v1    # "encodingDict":Lcom/cerience/reader/pdf/PDFDict;
    :cond_0
    return-object v2
.end method

.method private makeFontHashCode(Lcom/cerience/reader/pdf/GfxFont;II)I
    .locals 4
    .param p1, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p2, "size"    # I
    .param p3, "color"    # I

    .prologue
    .line 300
    const/16 v1, 0x11

    .line 303
    .local v1, "result":I
    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/lit16 v1, v2, 0x20f

    .line 304
    mul-int/lit8 v2, v1, 0x1f

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxFont;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    add-int v1, v2, v3

    .line 305
    mul-int/lit8 v2, v1, 0x1f

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxFont;->getType()I

    move-result v3

    add-int v1, v2, v3

    .line 306
    mul-int/lit8 v2, v1, 0x1f

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxFont;->getFontSrc()I

    move-result v3

    add-int v1, v2, v3

    .line 307
    mul-int/lit8 v2, v1, 0x1f

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/GfxFont;->getFlags()I

    move-result v3

    add-int v1, v2, v3

    .line 308
    mul-int/lit8 v2, v1, 0x1f

    add-int v1, v2, p2

    .line 309
    mul-int/lit8 v2, v1, 0x1f

    add-int v1, v2, p3

    .line 310
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFont;->getDifferences()Ljava/lang/String;

    move-result-object v0

    .line 311
    .local v0, "diffs":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 312
    mul-int/lit8 v2, v1, 0x1f

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    add-int v1, v2, v3

    .line 314
    :cond_0
    return v1
.end method

.method static makeGfxFont(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;
    .locals 4
    .param p0, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 88
    const/4 v0, 0x0

    .line 89
    .local v0, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-virtual {p0, p1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v1

    .line 90
    .local v1, "obj":Ljava/lang/Object;
    instance-of v2, v1, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_0

    .line 91
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v1, Lcom/cerience/reader/pdf/PDFDict;

    .end local v1    # "obj":Ljava/lang/Object;
    invoke-static {p0, v2, p1, v1}, Lcom/cerience/reader/pdf/GfxFont;->makeFont(Lcom/cerience/reader/pdf/XRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v0

    .line 92
    invoke-static {v0}, Lcom/cerience/reader/cpdf/PdfFont;->mapBuiltInFont(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 94
    :cond_0
    return-object v0
.end method

.method private static mapBuiltInFont(Lcom/cerience/reader/pdf/GfxFont;)V
    .locals 15
    .param p0, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;

    .prologue
    const/16 v14, 0x100

    const/4 v13, 0x4

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    const/4 v10, 0x3

    .line 243
    invoke-virtual {p0, v13}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 244
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    if-eqz v8, :cond_0

    move-object v8, p0

    .line 246
    check-cast v8, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getEncoding()[Ljava/lang/String;

    move-result-object v3

    .line 247
    .local v3, "encoding":[Ljava/lang/String;
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 248
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iget-object v8, v8, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPaths:[Landroid/graphics/Path;

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 249
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iget-object v8, v8, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPathLoaded:[Z

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    .line 250
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphBoxHeight:F

    iput v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 252
    new-array v8, v14, [I

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 253
    const/4 v2, 0x0

    .line 254
    .local v2, "charName":Ljava/lang/String;
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    check-cast v7, Lcom/cerience/reader/fofi/FoFiTrueType;

    .local v7, "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    move-object v8, p0

    .line 255
    check-cast v8, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getHasDifferences()Z

    move-result v0

    .line 256
    .local v0, "bHasDifferences":Z
    const/4 v1, 0x1

    .line 257
    .local v1, "bUseBaseFont":Z
    const/4 v6, 0x0

    .local v6, "num":I
    :goto_0
    if-lt v6, v14, :cond_2

    .line 274
    if-eqz v1, :cond_7

    .line 275
    const/4 v8, 0x2

    invoke-virtual {p0, v8}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 282
    .end local v0    # "bHasDifferences":Z
    .end local v1    # "bUseBaseFont":Z
    .end local v2    # "charName":Ljava/lang/String;
    .end local v3    # "encoding":[Ljava/lang/String;
    .end local v6    # "num":I
    .end local v7    # "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    :cond_0
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxFont;->getType()I

    move-result v8

    const/4 v9, 0x5

    if-ne v8, v9, :cond_1

    .line 283
    invoke-virtual {p0, v10}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 285
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxFont;->getFontMatrix()[F

    move-result-object v5

    .line 286
    .local v5, "fontMat":[F
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxFont;->getFontBBox()[F

    move-result-object v4

    .line 287
    .local v4, "fontBBox":[F
    aget v8, v4, v10

    const/4 v9, 0x1

    aget v9, v4, v9

    sub-float/2addr v8, v9

    iput v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 288
    iget v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    cmpg-float v8, v8, v11

    if-gtz v8, :cond_1

    .line 289
    aget v8, v5, v10

    cmpl-float v8, v8, v11

    if-lez v8, :cond_8

    .line 290
    aget v8, v5, v10

    div-float v8, v12, v8

    iput v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 296
    .end local v4    # "fontBBox":[F
    .end local v5    # "fontMat":[F
    :cond_1
    :goto_2
    return-void

    .line 258
    .restart local v0    # "bHasDifferences":Z
    .restart local v1    # "bUseBaseFont":Z
    .restart local v2    # "charName":Ljava/lang/String;
    .restart local v3    # "encoding":[Ljava/lang/String;
    .restart local v6    # "num":I
    .restart local v7    # "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    :cond_2
    aget-object v2, v3, v6

    if-eqz v2, :cond_3

    .line 259
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    invoke-virtual {v7, v2}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v9

    aput v9, v8, v6

    .line 260
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    aget v8, v8, v6

    if-nez v8, :cond_3

    .line 262
    const-string v8, "mu"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 263
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    const-string v9, "mu1"

    invoke-virtual {v7, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v9

    aput v9, v8, v6

    .line 257
    :cond_3
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 264
    :cond_4
    const-string v8, "Omega"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 265
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    const-string v9, "Ohm"

    invoke-virtual {v7, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v9

    aput v9, v8, v6

    goto :goto_3

    .line 266
    :cond_5
    const-string v8, ".notdef"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 267
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    const/4 v9, 0x0

    aput v9, v8, v6

    goto :goto_3

    .line 268
    :cond_6
    if-eqz v0, :cond_3

    .line 269
    const/4 v1, 0x0

    goto :goto_3

    .line 277
    :cond_7
    invoke-virtual {p0, v13}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 278
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 279
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    goto/16 :goto_1

    .line 292
    .end local v0    # "bHasDifferences":Z
    .end local v1    # "bUseBaseFont":Z
    .end local v2    # "charName":Ljava/lang/String;
    .end local v3    # "encoding":[Ljava/lang/String;
    .end local v6    # "num":I
    .end local v7    # "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    .restart local v4    # "fontBBox":[F
    .restart local v5    # "fontMat":[F
    :cond_8
    iput v12, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto :goto_2
.end method


# virtual methods
.method createDiffsArray(Ljava/lang/String;)Lcom/cerience/reader/pdf/PDFArray;
    .locals 7
    .param p1, "diffs"    # Ljava/lang/String;

    .prologue
    const/4 v6, -0x1

    const/16 v5, 0x2f

    .line 322
    new-instance v0, Lcom/cerience/reader/pdf/PDFArray;

    const/4 v4, 0x0

    invoke-direct {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 323
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    const/4 v3, -0x1

    .line 324
    .local v3, "nextSpace":I
    invoke-virtual {p1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 325
    .local v1, "curSlash":I
    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 326
    .local v2, "nextSlash":I
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v1, v4, :cond_1

    .line 343
    return-object v0

    .line 327
    :cond_1
    if-ge v1, v3, :cond_3

    .line 328
    if-ge v2, v3, :cond_2

    .line 329
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 331
    :goto_1
    move v1, v2

    .line 332
    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 333
    if-ne v2, v6, :cond_0

    .line 334
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    .line 335
    goto :goto_0

    .line 330
    :cond_2
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    goto :goto_1

    .line 337
    :cond_3
    add-int/lit8 v4, v3, 0x1

    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 338
    const/16 v4, 0x20

    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 339
    if-ne v3, v6, :cond_0

    .line 340
    const v3, 0x7fffffff

    goto :goto_0
.end method

.method getAscent()I
    .locals 3

    .prologue
    .line 102
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxFont;->getAscent()I

    move-result v0

    .line 103
    .local v0, "ascent":I
    if-nez v0, :cond_0

    .line 104
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v2, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxFont;->getFontBBox()[F

    move-result-object v1

    .line 105
    .local v1, "fontBBox":[F
    const/4 v2, 0x3

    aget v2, v1, v2

    float-to-int v0, v2

    .line 106
    if-nez v0, :cond_0

    .line 107
    const/16 v0, 0x3e8

    .line 110
    .end local v1    # "fontBBox":[F
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v2, v2, Lcom/cerience/reader/render/FontObj;->fontSize:I

    mul-int/2addr v2, v0

    add-int/lit16 v2, v2, 0x1f4

    div-int/lit16 v2, v2, 0x3e8

    return v2
.end method

.method getDifferences()Ljava/lang/String;
    .locals 1

    .prologue
    .line 318
    const/4 v0, 0x0

    return-object v0
.end method

.method getFontHeight()I
    .locals 1

    .prologue
    .line 98
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    return v0
.end method

.method getFontObj()Lcom/cerience/reader/render/FontObj;
    .locals 1

    .prologue
    .line 83
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    return-object v0
.end method

.method getGlyphHeight()I
    .locals 1

    .prologue
    .line 163
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    return v0
.end method

.method getGlyphWidths([CII)[F
    .locals 6
    .param p1, "glyphBuf"    # [C
    .param p2, "start"    # I
    .param p3, "length"    # I

    .prologue
    .line 120
    new-array v5, p3, [F

    .line 121
    .local v5, "widths":[F
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v0, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v4, v1, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/pdf/GfxFont;->getGlyphWidths([CIII[F)V

    .line 122
    return-object v5
.end method

.method getLineSpacing(I)I
    .locals 2
    .param p1, "leading"    # I

    .prologue
    .line 114
    if-eqz p1, :cond_0

    .line 115
    int-to-float v0, p1

    const v1, 0x40855555

    mul-float/2addr v0, v1

    const/high16 v1, 0x42480000    # 50.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 116
    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/PdfFont;->getFontHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0xc

    div-int/lit8 v0, v0, 0xa

    goto :goto_0
.end method

.method getLongName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 79
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->shortName:Ljava/lang/String;

    return-object v0
.end method

.method getMissingCharWidth([F)F
    .locals 8
    .param p1, "gfxFontWidths"    # [F

    .prologue
    const/4 v7, 0x0

    .line 126
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_0

    .line 127
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v5, v5, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxFont;->getMissingWidth()I

    move-result v5

    div-int/lit16 v5, v5, 0x3e8

    int-to-float v5, v5

    iput v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    .line 128
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_0

    .line 129
    const/4 v4, 0x0

    .line 130
    .local v4, "sumCharWidth":F
    const/4 v2, 0x0

    .line 133
    .local v2, "maxCharWidth":F
    array-length v3, p1

    .line 134
    .local v3, "numGlyphs":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v3, :cond_1

    .line 139
    int-to-float v5, v3

    div-float v0, v4, v5

    .line 140
    .local v0, "avgCharWidth":F
    add-float v5, v0, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    .line 141
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_0

    .line 144
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v5, v5, Lcom/cerience/reader/render/FontObj;->fontSize:I

    mul-int/lit8 v5, v5, 0x3

    div-int/lit8 v5, v5, 0x5

    int-to-float v5, v5

    iput v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    .line 148
    .end local v0    # "avgCharWidth":F
    .end local v1    # "i":I
    .end local v2    # "maxCharWidth":F
    .end local v3    # "numGlyphs":I
    .end local v4    # "sumCharWidth":F
    :cond_0
    iget v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->missingWidth:F

    return v5

    .line 135
    .restart local v1    # "i":I
    .restart local v2    # "maxCharWidth":F
    .restart local v3    # "numGlyphs":I
    .restart local v4    # "sumCharWidth":F
    :cond_1
    aget v5, p1, v1

    add-float/2addr v4, v5

    .line 136
    aget v5, p1, v1

    cmpg-float v5, v2, v5

    if-gez v5, :cond_2

    .line 137
    aget v2, p1, v1

    .line 134
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method getShortName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont;->shortName:Ljava/lang/String;

    return-object v0
.end method

.method getTextWidth(Ljava/lang/String;)F
    .locals 7
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 152
    const/4 v5, 0x1

    invoke-virtual {p0, p1, v5}, Lcom/cerience/reader/cpdf/PdfFont;->mapToCharCode(Ljava/lang/String;Z)[C

    move-result-object v0

    .line 153
    .local v0, "glyphBuf":[C
    const/4 v5, 0x0

    array-length v6, v0

    invoke-virtual {p0, v0, v5, v6}, Lcom/cerience/reader/cpdf/PdfFont;->getGlyphWidths([CII)[F

    move-result-object v1

    .line 154
    .local v1, "glyphWidths":[F
    const/4 v4, 0x0

    .line 155
    .local v4, "sumCharWidth":F
    array-length v3, v1

    .line 156
    .local v3, "numGlyphs":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-lt v2, v3, :cond_0

    .line 159
    return v4

    .line 157
    :cond_0
    aget v5, v1, v2

    add-float/2addr v4, v5

    .line 156
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method mapToCharCode(C)C
    .locals 2
    .param p1, "ch"    # C

    .prologue
    .line 185
    iget-object v1, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v1, v1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxFont;->getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    .line 186
    .local v0, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToCharCode(I)I

    move-result v1

    int-to-char v1, v1

    return v1
.end method

.method mapToCharCode(Ljava/lang/String;Z)[C
    .locals 7
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "zeroNonmapped"    # Z

    .prologue
    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 168
    .local v1, "chars":[C
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    .line 169
    .local v4, "length":I
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v5, v5, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxFont;->getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v2

    .line 170
    .local v2, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v4, :cond_0

    .line 181
    return-object v1

    .line 171
    :cond_0
    aget-char v5, v1, v3

    const/16 v6, 0xff

    if-le v5, v6, :cond_2

    .line 172
    aget-char v5, v1, v3

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToCharCode(I)I

    move-result v0

    .line 173
    .local v0, "ch":I
    if-nez v0, :cond_1

    if-eqz p2, :cond_3

    .line 174
    :cond_1
    int-to-char v5, v0

    aput-char v5, v1, v3

    .line 170
    .end local v0    # "ch":I
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 177
    .restart local v0    # "ch":I
    :cond_3
    const/16 v5, 0xa4

    aput-char v5, v1, v3

    goto :goto_1
.end method
