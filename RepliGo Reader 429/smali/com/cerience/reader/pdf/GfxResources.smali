.class Lcom/cerience/reader/pdf/GfxResources;
.super Ljava/lang/Object;
.source "GfxResources.java"


# instance fields
.field private bNoImages:Z

.field private colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

.field private deviceCMYKColorSpace:Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

.field private deviceGrayColorSpace:Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

.field private deviceRGBColorSpace:Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

.field private fonts:Lcom/cerience/reader/pdf/GfxFontDict;

.field private gStateDict:Lcom/cerience/reader/pdf/PDFDict;

.field private next:Lcom/cerience/reader/pdf/GfxResources;

.field private patternDict:Lcom/cerience/reader/pdf/PDFDict;

.field private shadingDict:Lcom/cerience/reader/pdf/PDFDict;

.field private xObjDict:Lcom/cerience/reader/pdf/PDFDict;

.field private xref:Lcom/cerience/reader/pdf/XRef;


# direct methods
.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/GfxResources;Lcom/cerience/reader/pdf/OutputDev;II)V
    .locals 9
    .param p1, "xrefA"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "resDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p3, "nextA"    # Lcom/cerience/reader/pdf/GfxResources;
    .param p4, "out"    # Lcom/cerience/reader/pdf/OutputDev;
    .param p5, "startPercent"    # I
    .param p6, "stopPercent"    # I

    .prologue
    const/4 v2, 0x0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    .line 40
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxResources;->fonts:Lcom/cerience/reader/pdf/GfxFontDict;

    .line 41
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 42
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 43
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxResources;->patternDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 44
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxResources;->shadingDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 45
    iput-object v2, p0, Lcom/cerience/reader/pdf/GfxResources;->gStateDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxResources;->bNoImages:Z

    .line 50
    if-eqz p2, :cond_6

    .line 52
    if-eqz p4, :cond_0

    if-lez p6, :cond_0

    .line 53
    const/4 v0, 0x6

    add-int/lit8 v1, p5, 0x3

    invoke-virtual {p4, v0, v1}, Lcom/cerience/reader/pdf/OutputDev;->updateProgress(II)V

    .line 56
    :cond_0
    const-string v0, "/Font"

    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .local v7, "obj1":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_7

    .line 57
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object v0, v7

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v8

    .line 58
    .local v8, "obj2":Ljava/lang/Object;
    instance-of v0, v8, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_1

    .line 59
    new-instance v0, Lcom/cerience/reader/pdf/GfxFontDict;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object v2, v7

    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    move-object v3, v8

    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    add-int/lit8 v4, p5, 0x3

    invoke-static {v4, p6}, Ljava/lang/Math;->min(II)I

    move-result v5

    move-object v4, p4

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxFontDict;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/OutputDev;II)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->fonts:Lcom/cerience/reader/pdf/GfxFontDict;

    .line 66
    .end local v8    # "obj2":Ljava/lang/Object;
    :cond_1
    :goto_0
    const-string v0, "/XObject"

    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_2

    .line 67
    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    .end local v7    # "obj1":Ljava/lang/Object;
    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 69
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/PDFDict;->size()I

    move-result v0

    const/16 v1, 0x32

    if-lt v0, v1, :cond_2

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxResources;->bNoImages:Z

    .line 75
    :cond_2
    const-string v0, "/ColorSpace"

    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj1":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_3

    .line 76
    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    .end local v7    # "obj1":Ljava/lang/Object;
    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 80
    :cond_3
    const-string v0, "/Pattern"

    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj1":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_4

    .line 81
    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    .end local v7    # "obj1":Ljava/lang/Object;
    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxResources;->patternDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 85
    :cond_4
    const-string v0, "/Shading"

    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj1":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_5

    .line 86
    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    .end local v7    # "obj1":Ljava/lang/Object;
    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxResources;->shadingDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 90
    :cond_5
    const-string v0, "/ExtGState"

    invoke-virtual {p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .restart local v7    # "obj1":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_6

    .line 91
    check-cast v7, Lcom/cerience/reader/pdf/PDFDict;

    .end local v7    # "obj1":Ljava/lang/Object;
    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxResources;->gStateDict:Lcom/cerience/reader/pdf/PDFDict;

    .line 94
    :cond_6
    iput-object p3, p0, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    .line 95
    return-void

    .line 61
    .restart local v7    # "obj1":Ljava/lang/Object;
    :cond_7
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v0, :cond_1

    .line 62
    new-instance v0, Lcom/cerience/reader/pdf/GfxFontDict;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    move-object v3, v7

    check-cast v3, Lcom/cerience/reader/pdf/PDFDict;

    add-int/lit8 v4, p5, 0x3

    invoke-static {v4, p6}, Ljava/lang/Math;->min(II)I

    move-result v5

    move-object v4, p4

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/cerience/reader/pdf/GfxFontDict;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/OutputDev;II)V

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->fonts:Lcom/cerience/reader/pdf/GfxFontDict;

    goto :goto_0
.end method


# virtual methods
.method getColorSpaceViaNameCache(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 2
    .param p1, "csObj"    # Ljava/lang/Object;

    .prologue
    .line 207
    invoke-static {p1}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    .line 209
    .local v0, "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    instance-of v1, v0, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    if-eqz v1, :cond_2

    .line 210
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceGrayColorSpace:Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    if-nez v1, :cond_1

    move-object v1, v0

    .line 211
    check-cast v1, Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceGrayColorSpace:Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    .line 228
    :cond_0
    :goto_0
    return-object v0

    .line 213
    :cond_1
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceGrayColorSpace:Lcom/cerience/reader/pdf/GfxDeviceGrayColorSpace;

    .line 215
    goto :goto_0

    :cond_2
    instance-of v1, v0, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    if-eqz v1, :cond_4

    .line 216
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceRGBColorSpace:Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    if-nez v1, :cond_3

    move-object v1, v0

    .line 217
    check-cast v1, Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceRGBColorSpace:Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    goto :goto_0

    .line 219
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceRGBColorSpace:Lcom/cerience/reader/pdf/GfxDeviceRGBColorSpace;

    .line 221
    goto :goto_0

    :cond_4
    instance-of v1, v0, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    if-eqz v1, :cond_0

    .line 222
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceCMYKColorSpace:Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    if-nez v1, :cond_5

    move-object v1, v0

    .line 223
    check-cast v1, Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceCMYKColorSpace:Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    goto :goto_0

    .line 225
    :cond_5
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->deviceCMYKColorSpace:Lcom/cerience/reader/pdf/GfxDeviceCMYKColorSpace;

    goto :goto_0
.end method

.method getColorSpaceViaRefCache(Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/GfxColorSpace;
    .locals 5
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 182
    const/4 v0, 0x0

    .line 184
    .local v0, "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    move-object v2, p0

    .local v2, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v2, :cond_1

    .line 197
    if-nez v0, :cond_0

    .line 199
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    :cond_0
    move-object v1, v0

    .line 201
    .end local v0    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    .local v1, "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    :goto_1
    return-object v1

    .line 185
    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v0    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_1
    iget-object v3, v2, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_3

    .line 186
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    check-cast v0, Lcom/cerience/reader/pdf/GfxColorSpace;

    .restart local v0    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    if-nez v0, :cond_2

    .line 188
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v3, p1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/cerience/reader/pdf/GfxColorSpace;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxColorSpace;

    move-result-object v0

    .line 189
    if-eqz v0, :cond_2

    .line 190
    iget-object v3, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {p1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v4

    invoke-virtual {v3, v4, v0}, Lcom/cerience/reader/pdf/XRef;->objCachePut(ILjava/lang/Object;)V

    .line 193
    :cond_2
    if-eqz v0, :cond_3

    move-object v1, v0

    .line 194
    .end local v0    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    goto :goto_1

    .line 184
    .end local v1    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    .restart local v0    # "cs":Lcom/cerience/reader/pdf/GfxColorSpace;
    :cond_3
    iget-object v2, v2, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method getNext()Lcom/cerience/reader/pdf/GfxResources;
    .locals 1

    .prologue
    .line 288
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    return-object v0
.end method

.method getXObjectDictSize()I
    .locals 3

    .prologue
    .line 294
    const/4 v1, 0x0

    .line 296
    .local v1, "size":I
    move-object v0, p0

    .local v0, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v0, :cond_0

    .line 301
    return v1

    .line 297
    :cond_0
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_1

    .line 298
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFDict;->size()I

    move-result v2

    add-int/2addr v1, v2

    .line 296
    :cond_1
    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupColorSpace(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 155
    move-object v1, p0

    .local v1, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v1, :cond_1

    .line 162
    const/4 v0, 0x0

    :cond_0
    return-object v0

    .line 156
    :cond_1
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_2

    .line 157
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "cs":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 155
    .end local v0    # "cs":Ljava/lang/Object;
    :cond_2
    iget-object v1, v1, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupColorSpaceNF(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 169
    move-object v1, p0

    .local v1, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v1, :cond_1

    .line 176
    const/4 v0, 0x0

    :cond_0
    return-object v0

    .line 170
    :cond_1
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_2

    .line 171
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->colorSpaceDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "cs":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 169
    .end local v0    # "cs":Ljava/lang/Object;
    :cond_2
    iget-object v1, v1, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupFont(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 101
    move-object v1, p0

    .local v1, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v1, :cond_1

    .line 108
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unknown font tag \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 109
    const/4 v0, 0x0

    :cond_0
    return-object v0

    .line 102
    :cond_1
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->fonts:Lcom/cerience/reader/pdf/GfxFontDict;

    if-eqz v2, :cond_2

    .line 103
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->fonts:Lcom/cerience/reader/pdf/GfxFontDict;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/GfxFontDict;->lookup(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v0

    .local v0, "font":Lcom/cerience/reader/pdf/GfxFont;
    if-nez v0, :cond_0

    .line 101
    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    :cond_2
    iget-object v1, v1, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupGState(Ljava/lang/String;)Ljava/lang/Object;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 265
    move-object v3, p0

    .local v3, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v3, :cond_1

    .line 283
    const/4 v4, -0x1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ExtGState \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\' is unknown"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 284
    const/4 v0, 0x0

    :cond_0
    :goto_1
    return-object v0

    .line 266
    :cond_1
    iget-object v4, v3, Lcom/cerience/reader/pdf/GfxResources;->gStateDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_3

    .line 267
    iget-object v4, v3, Lcom/cerience/reader/pdf/GfxResources;->gStateDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v4, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 268
    .local v1, "obj1":Ljava/lang/Object;
    instance-of v4, v1, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_2

    move-object v2, v1

    .line 269
    check-cast v2, Lcom/cerience/reader/pdf/PDFRef;

    .line 270
    .local v2, "r":Lcom/cerience/reader/pdf/PDFRef;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v0

    .local v0, "gState":Ljava/lang/Object;
    if-nez v0, :cond_0

    .line 274
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v4, v2}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v0

    .line 275
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v5

    invoke-virtual {v4, v5, v0}, Lcom/cerience/reader/pdf/XRef;->objCachePut(ILjava/lang/Object;)V

    goto :goto_1

    .end local v0    # "gState":Ljava/lang/Object;
    .end local v2    # "r":Lcom/cerience/reader/pdf/PDFRef;
    :cond_2
    move-object v0, v1

    .line 279
    goto :goto_1

    .line 265
    .end local v1    # "obj1":Ljava/lang/Object;
    :cond_3
    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupPattern(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxPattern;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 235
    move-object v1, p0

    .local v1, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v1, :cond_0

    .line 242
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unknown pattern \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 243
    const/4 v2, 0x0

    :goto_1
    return-object v2

    .line 236
    :cond_0
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->patternDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_1

    .line 237
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->patternDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj":Ljava/lang/Object;
    if-eqz v0, :cond_1

    .line 238
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxPattern;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxPattern;

    move-result-object v2

    goto :goto_1

    .line 235
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_1
    iget-object v1, v1, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupShading(Ljava/lang/String;)Lcom/cerience/reader/pdf/GfxShading;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 250
    move-object v1, p0

    .local v1, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v1, :cond_0

    .line 257
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unknown shading \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 258
    const/4 v2, 0x0

    :goto_1
    return-object v2

    .line 251
    :cond_0
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->shadingDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_1

    .line 252
    iget-object v2, v1, Lcom/cerience/reader/pdf/GfxResources;->shadingDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .local v0, "obj":Ljava/lang/Object;
    if-eqz v0, :cond_1

    .line 253
    invoke-static {v0}, Lcom/cerience/reader/pdf/GfxShading;->parse(Ljava/lang/Object;)Lcom/cerience/reader/pdf/GfxShading;

    move-result-object v2

    goto :goto_1

    .line 250
    .end local v0    # "obj":Ljava/lang/Object;
    :cond_1
    iget-object v1, v1, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupXObject(Ljava/lang/String;)Ljava/lang/Object;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 116
    move-object v2, p0

    .local v2, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v2, :cond_1

    .line 132
    const/4 v4, -0x1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "XObject \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\' is unknown"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 133
    const/4 v3, 0x0

    :cond_0
    :goto_1
    return-object v3

    .line 117
    :cond_1
    iget-object v4, v2, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v4, :cond_2

    .line 118
    iget-object v4, v2, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v4, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 119
    .local v0, "obj1":Ljava/lang/Object;
    instance-of v4, v0, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v4, :cond_2

    move-object v1, v0

    .line 120
    check-cast v1, Lcom/cerience/reader/pdf/PDFRef;

    .line 121
    .local v1, "r":Lcom/cerience/reader/pdf/PDFRef;
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v3

    .local v3, "xObj":Ljava/lang/Object;
    if-nez v3, :cond_0

    .line 125
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v4, v1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v3

    .line 126
    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxResources;->xref:Lcom/cerience/reader/pdf/XRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v5

    invoke-virtual {v4, v5, v3}, Lcom/cerience/reader/pdf/XRef;->objCachePut(ILjava/lang/Object;)V

    goto :goto_1

    .line 116
    .end local v0    # "obj1":Ljava/lang/Object;
    .end local v1    # "r":Lcom/cerience/reader/pdf/PDFRef;
    .end local v3    # "xObj":Ljava/lang/Object;
    :cond_2
    iget-object v2, v2, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method lookupXObjectNF(Ljava/lang/String;)Ljava/lang/Object;
    .locals 5
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    .line 140
    move-object v0, p0

    .local v0, "resPtr":Lcom/cerience/reader/pdf/GfxResources;
    :goto_0
    if-nez v0, :cond_1

    .line 147
    const/4 v2, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "XObject \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' is unknown"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 148
    const/4 v1, 0x0

    :cond_0
    return-object v1

    .line 141
    :cond_1
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v2, :cond_2

    .line 142
    iget-object v2, v0, Lcom/cerience/reader/pdf/GfxResources;->xObjDict:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v2, p1}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .local v1, "xObj":Ljava/lang/Object;
    if-nez v1, :cond_0

    .line 140
    .end local v1    # "xObj":Ljava/lang/Object;
    :cond_2
    iget-object v0, v0, Lcom/cerience/reader/pdf/GfxResources;->next:Lcom/cerience/reader/pdf/GfxResources;

    goto :goto_0
.end method

.method showImages()Z
    .locals 1

    .prologue
    .line 305
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/GfxResources;->bNoImages:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method
