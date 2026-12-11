.class public abstract Lcom/cerience/reader/cpdf/BaseFont;
.super Ljava/lang/Object;
.source "BaseFont.java"


# static fields
.field protected static final FONT_UNITS:I = 0x3e8

.field protected static final SOURCE_FILE:I = 0x1

.field protected static final SOURCE_NONE:I = 0x0

.field protected static final SOURCE_USER:I = 0x2

.field protected static final USE_DIRECT_OBJS:I = 0x1

.field protected static final USE_INDIRECT_OBJS:I = 0x2

.field protected static fontCache:Lcom/cerience/reader/cpdf/FontCache;


# instance fields
.field protected dirty:Z

.field protected encoding:Ljava/lang/String;

.field protected fontObj:Lcom/cerience/reader/render/FontObj;

.field protected missingWidth:F

.field protected name:Ljava/lang/String;

.field protected pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

.field protected refs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/cerience/reader/pdf/PDFRef;",
            ">;"
        }
    .end annotation
.end field

.field protected size:F

.field protected source:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 40
    new-instance v0, Lcom/cerience/reader/cpdf/FontCache;

    invoke-direct {v0}, Lcom/cerience/reader/cpdf/FontCache;-><init>()V

    sput-object v0, Lcom/cerience/reader/cpdf/BaseFont;->fontCache:Lcom/cerience/reader/cpdf/FontCache;

    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 2
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    .line 125
    iget-object v0, p1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->getOrigName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->name:Ljava/lang/String;

    .line 126
    iget v0, p1, Lcom/cerience/reader/render/FontObj;->fontSize:I

    invoke-static {v0}, Lcom/cerience/reader/cpdf/BaseFont;->convertDevToUserFontSize(I)F

    move-result v0

    iput v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->size:F

    .line 127
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    iget-object v1, p1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    iput-object p2, p0, Lcom/cerience/reader/cpdf/BaseFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 129
    iput-object p1, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 130
    const/4 v0, 0x1

    iput v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->source:I

    .line 131
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "encoding"    # Ljava/lang/String;
    .param p5, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    .line 114
    iput-object p1, p0, Lcom/cerience/reader/cpdf/BaseFont;->name:Ljava/lang/String;

    .line 115
    iput p2, p0, Lcom/cerience/reader/cpdf/BaseFont;->size:F

    .line 116
    iput-object p5, p0, Lcom/cerience/reader/cpdf/BaseFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    .line 117
    iput-object p4, p0, Lcom/cerience/reader/cpdf/BaseFont;->encoding:Ljava/lang/String;

    .line 118
    invoke-virtual {p0, p2, p3}, Lcom/cerience/reader/cpdf/BaseFont;->makeFontObj(FI)Lcom/cerience/reader/render/FontObj;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    .line 119
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v0, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v0}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v1, v1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxFont;->getID()Lcom/cerience/reader/pdf/PDFRef;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    :cond_0
    return-void
.end method

.method static clearFontCache()V
    .locals 1

    .prologue
    .line 110
    sget-object v0, Lcom/cerience/reader/cpdf/BaseFont;->fontCache:Lcom/cerience/reader/cpdf/FontCache;

    invoke-virtual {v0}, Lcom/cerience/reader/cpdf/FontCache;->clear()V

    .line 111
    return-void
.end method

.method static convertDevToUserFontSize(I)F
    .locals 4
    .param p0, "devSize"    # I

    .prologue
    .line 136
    int-to-float v2, p0

    const v3, 0x3e75c28f    # 0.24f

    mul-float v1, v2, v3

    .line 137
    .local v1, "userSize":F
    float-to-int v2, v1

    int-to-float v2, v2

    sub-float v0, v1, v2

    .line 138
    .local v0, "decimal":F
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_0

    const/high16 v2, 0x3e800000    # 0.25f

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_0

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v0, v2

    if-eqz v2, :cond_0

    const/high16 v2, 0x3f400000    # 0.75f

    cmpl-float v2, v0, v2

    if-nez v2, :cond_1

    .line 140
    .end local v1    # "userSize":F
    :cond_0
    :goto_0
    return v1

    .restart local v1    # "userSize":F
    :cond_1
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v1, v2

    goto :goto_0
.end method

.method static convertUserToDevFontSize(F)I
    .locals 3
    .param p0, "size"    # F

    .prologue
    .line 144
    const v1, 0x40855555

    mul-float/2addr v1, p0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v0, v1

    .line 145
    .local v0, "devSize":I
    return v0
.end method

.method private static findFont(Ljava/lang/String;FIILcom/cerience/reader/pdf/CpdfRender;)Ljava/lang/Object;
    .locals 10
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "size"    # F
    .param p2, "color"    # I
    .param p3, "pageNum"    # I
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 304
    const v8, 0xffffff

    and-int v1, p2, v8

    .line 306
    .local v1, "fontColor":I
    invoke-virtual {p4}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCacheGetAll()Ljava/util/Vector;

    move-result-object v3

    .line 307
    .local v3, "fontObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/FontObj;>;"
    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_2

    .line 317
    invoke-virtual {p4, p3}, Lcom/cerience/reader/pdf/CpdfRender;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v6

    .line 318
    .local v6, "page":Lcom/cerience/reader/pdf/Page;
    invoke-virtual {v6}, Lcom/cerience/reader/pdf/Page;->getResourceDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    .line 319
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    const-string v8, "/Font"

    invoke-virtual {v0, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 320
    .local v5, "obj":Ljava/lang/Object;
    instance-of v8, v5, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v8, :cond_3

    .line 321
    check-cast v5, Lcom/cerience/reader/pdf/PDFDict;

    .end local v5    # "obj":Ljava/lang/Object;
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 322
    .restart local v5    # "obj":Ljava/lang/Object;
    instance-of v8, v5, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v8, :cond_3

    .line 323
    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    .end local v5    # "obj":Ljava/lang/Object;
    move-object v2, v5

    .line 326
    .end local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .end local v6    # "page":Lcom/cerience/reader/pdf/Page;
    :cond_1
    :goto_0
    return-object v2

    .line 307
    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/cerience/reader/render/FontObj;

    .line 308
    .local v2, "fontObj":Lcom/cerience/reader/render/FontObj;
    iget v9, v2, Lcom/cerience/reader/render/FontObj;->fontSize:I

    invoke-static {v9}, Lcom/cerience/reader/cpdf/BaseFont;->convertDevToUserFontSize(I)F

    move-result v7

    .line 309
    .local v7, "userSize":F
    iget v9, v2, Lcom/cerience/reader/render/FontObj;->color:I

    if-ne v9, v1, :cond_0

    cmpl-float v9, v7, p1

    if-nez v9, :cond_0

    .line 310
    iget-object v4, v2, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    .line 311
    .local v4, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/GfxFont;->getOrigName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    iget-object v9, v4, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_0

    .line 326
    .end local v2    # "fontObj":Lcom/cerience/reader/render/FontObj;
    .end local v4    # "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    .end local v7    # "userSize":F
    .restart local v0    # "dict":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v5    # "obj":Ljava/lang/Object;
    .restart local v6    # "page":Lcom/cerience/reader/pdf/Page;
    :cond_3
    const/4 v2, 0x0

    goto :goto_0
.end method

.method static getInstance(Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;FIILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 5
    .param p0, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "pageNum"    # I
    .param p5, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 66
    const/4 v0, 0x0

    .line 67
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    const v4, 0xffffff

    and-int v1, p3, v4

    .line 68
    .local v1, "fontColor":I
    invoke-virtual {p5, p4}, Lcom/cerience/reader/pdf/CpdfRender;->getPage(I)Lcom/cerience/reader/pdf/Page;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/Page;->getResourceDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v4

    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v3

    .line 69
    .local v3, "xref":Lcom/cerience/reader/pdf/XRef;
    invoke-static {v3, p0, p1, p2, v1}, Lcom/cerience/reader/cpdf/BaseFont;->makeFontObj(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;FI)Lcom/cerience/reader/render/FontObj;

    move-result-object v2

    .line 70
    .local v2, "fontObj":Lcom/cerience/reader/render/FontObj;
    invoke-static {v2, p5}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v0

    .line 71
    return-object v0
.end method

.method static getInstance(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 3
    .param p0, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p1, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 93
    sget-object v2, Lcom/cerience/reader/cpdf/BaseFont;->fontCache:Lcom/cerience/reader/cpdf/FontCache;

    invoke-virtual {v2, p0}, Lcom/cerience/reader/cpdf/FontCache;->find(Lcom/cerience/reader/render/FontObj;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v0

    .line 94
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    if-eqz v0, :cond_0

    move-object v1, v0

    .line 105
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .local v1, "font":Lcom/cerience/reader/cpdf/BaseFont;
    :goto_0
    return-object v1

    .line 97
    .end local v1    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-object v2, v2, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    invoke-static {v2}, Lcom/cerience/reader/cpdf/FontBase14;->isBase14Font(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 98
    new-instance v0, Lcom/cerience/reader/cpdf/FontBase14;

    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/cpdf/FontBase14;-><init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 104
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :goto_1
    sget-object v2, Lcom/cerience/reader/cpdf/BaseFont;->fontCache:Lcom/cerience/reader/cpdf/FontCache;

    invoke-virtual {v2, v0}, Lcom/cerience/reader/cpdf/FontCache;->add(Lcom/cerience/reader/cpdf/BaseFont;)V

    move-object v1, v0

    .line 105
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v1    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_0

    .line 99
    .end local v1    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/GfxFont;->isCIDFont()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 100
    new-instance v0, Lcom/cerience/reader/cpdf/FontType0;

    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/cpdf/FontType0;-><init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 101
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_1

    .line 102
    :cond_2
    new-instance v0, Lcom/cerience/reader/cpdf/FontType1;

    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-direct {v0, p0, p1}, Lcom/cerience/reader/cpdf/FontType1;-><init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V

    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_1
.end method

.method static getInstance(Ljava/lang/String;FIILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 8
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "size"    # F
    .param p2, "color"    # I
    .param p3, "pageNum"    # I
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 53
    const/4 v6, 0x0

    .line 54
    .local v6, "font":Lcom/cerience/reader/cpdf/BaseFont;
    invoke-static {p0, p1, p2, p3, p4}, Lcom/cerience/reader/cpdf/BaseFont;->findFont(Ljava/lang/String;FIILcom/cerience/reader/pdf/CpdfRender;)Ljava/lang/Object;

    move-result-object v7

    .line 55
    .local v7, "obj":Ljava/lang/Object;
    instance-of v0, v7, Lcom/cerience/reader/render/FontObj;

    if-eqz v0, :cond_0

    .line 56
    check-cast v7, Lcom/cerience/reader/render/FontObj;

    .end local v7    # "obj":Ljava/lang/Object;
    invoke-static {v7, p4}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v6

    :goto_0
    move-object v0, v6

    .line 62
    :goto_1
    return-object v0

    .line 57
    .restart local v7    # "obj":Ljava/lang/Object;
    :cond_0
    instance-of v0, v7, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_1

    move-object v0, v7

    .line 58
    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;FIILcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v0

    goto :goto_1

    .line 60
    :cond_1
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p4}, Lcom/cerience/reader/cpdf/BaseFont;->getInstance(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v6

    goto :goto_0
.end method

.method static getInstance(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)Lcom/cerience/reader/cpdf/BaseFont;
    .locals 7
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "size"    # F
    .param p2, "color"    # I
    .param p3, "encoding"    # Ljava/lang/String;
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 75
    const v1, 0xffffff

    and-int v3, p2, v1

    .line 76
    .local v3, "fontColor":I
    sget-object v1, Lcom/cerience/reader/cpdf/BaseFont;->fontCache:Lcom/cerience/reader/cpdf/FontCache;

    invoke-virtual {v1, p0, p1, v3, p3}, Lcom/cerience/reader/cpdf/FontCache;->find(Ljava/lang/String;FILjava/lang/String;)Lcom/cerience/reader/cpdf/BaseFont;

    move-result-object v0

    .line 77
    .local v0, "font":Lcom/cerience/reader/cpdf/BaseFont;
    if-eqz v0, :cond_0

    move-object v6, v0

    .line 89
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .local v6, "font":Lcom/cerience/reader/cpdf/BaseFont;
    :goto_0
    return-object v6

    .line 80
    .end local v6    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :cond_0
    invoke-static {p0}, Lcom/cerience/reader/cpdf/FontBase14;->isBase14Font(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    new-instance v0, Lcom/cerience/reader/cpdf/FontBase14;

    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    move-object v1, p0

    move v2, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/cpdf/FontBase14;-><init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 88
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :goto_1
    sget-object v1, Lcom/cerience/reader/cpdf/BaseFont;->fontCache:Lcom/cerience/reader/cpdf/FontCache;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/cpdf/FontCache;->add(Lcom/cerience/reader/cpdf/BaseFont;)V

    move-object v6, v0

    .line 89
    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v6    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_0

    .line 82
    .end local v6    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    :cond_1
    if-nez p3, :cond_2

    .line 84
    new-instance v0, Lcom/cerience/reader/cpdf/FontType1;

    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    move-object v1, p0

    move v2, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/cpdf/FontType1;-><init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 85
    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_1

    .line 86
    :cond_2
    new-instance v0, Lcom/cerience/reader/cpdf/FontType0;

    .end local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    move-object v1, p0

    move v2, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/cpdf/FontType0;-><init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V

    .restart local v0    # "font":Lcom/cerience/reader/cpdf/BaseFont;
    goto :goto_1
.end method

.method protected static makeFontObj(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;FI)Lcom/cerience/reader/render/FontObj;
    .locals 30
    .param p0, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "size"    # F
    .param p4, "color"    # I

    .prologue
    .line 330
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Lcom/cerience/reader/pdf/PDFDict;

    .line 331
    .local v29, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p2

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v29

    invoke-static {v0, v4, v1, v2}, Lcom/cerience/reader/pdf/GfxFont;->makeFont(Lcom/cerience/reader/pdf/XRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v14

    .line 332
    .local v14, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-static {v14}, Lcom/cerience/reader/cpdf/BaseFont;->mapBuiltInFont(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 333
    invoke-static/range {p3 .. p3}, Lcom/cerience/reader/cpdf/BaseFont;->convertUserToDevFontSize(F)I

    move-result v3

    .line 334
    .local v3, "devSize":I
    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x64

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x64

    const/4 v13, 0x0

    move/from16 v4, p4

    invoke-static/range {v3 .. v14}, Lcom/cerience/reader/render/FontObj;->makeHashCode(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;)I

    move-result v28

    .line 335
    .local v28, "hashCode":I
    new-instance v15, Lcom/cerience/reader/render/FontObj;

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x64

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x64

    const/16 v26, 0x0

    move/from16 v16, v3

    move/from16 v17, p4

    move-object/from16 v27, v14

    invoke-direct/range {v15 .. v28}, Lcom/cerience/reader/render/FontObj;-><init>(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;I)V

    return-object v15
.end method

.method private static mapBuiltInFont(Lcom/cerience/reader/pdf/GfxFont;)V
    .locals 14
    .param p0, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;

    .prologue
    const/4 v13, 0x0

    const/16 v12, 0x100

    const/4 v11, 0x4

    const/4 v10, 0x3

    .line 402
    invoke-virtual {p0, v11}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 403
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    if-eqz v8, :cond_0

    move-object v8, p0

    .line 405
    check-cast v8, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getEncoding()[Ljava/lang/String;

    move-result-object v3

    .line 406
    .local v3, "encoding":[Ljava/lang/String;
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 407
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iget-object v8, v8, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPaths:[Landroid/graphics/Path;

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphPaths:[Landroid/graphics/Path;

    .line 408
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iget-object v8, v8, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPathLoaded:[Z

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphPathLoaded:[Z

    .line 409
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    iget v8, v8, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphBoxHeight:F

    iput v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 411
    new-array v8, v12, [I

    iput-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 412
    const/4 v2, 0x0

    .line 413
    .local v2, "charName":Ljava/lang/String;
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    check-cast v7, Lcom/cerience/reader/fofi/FoFiTrueType;

    .local v7, "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    move-object v8, p0

    .line 414
    check-cast v8, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-virtual {v8}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getHasDifferences()Z

    move-result v0

    .line 415
    .local v0, "bHasDifferences":Z
    const/4 v1, 0x1

    .line 416
    .local v1, "bUseBaseFont":Z
    const/4 v6, 0x0

    .local v6, "num":I
    :goto_0
    if-lt v6, v12, :cond_2

    .line 433
    if-eqz v1, :cond_7

    .line 434
    const/4 v8, 0x2

    invoke-virtual {p0, v8}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 441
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

    .line 442
    invoke-virtual {p0, v10}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 444
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxFont;->getFontMatrix()[F

    move-result-object v5

    .line 445
    .local v5, "fontMat":[F
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/GfxFont;->getFontBBox()[F

    move-result-object v4

    .line 446
    .local v4, "fontBBox":[F
    aget v8, v5, v10

    const/4 v9, 0x0

    cmpl-float v8, v8, v9

    if-lez v8, :cond_8

    .line 447
    const/high16 v8, 0x3f800000    # 1.0f

    aget v9, v5, v10

    div-float/2addr v8, v9

    iput v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    .line 452
    .end local v4    # "fontBBox":[F
    .end local v5    # "fontMat":[F
    :cond_1
    :goto_2
    return-void

    .line 417
    .restart local v0    # "bHasDifferences":Z
    .restart local v1    # "bUseBaseFont":Z
    .restart local v2    # "charName":Ljava/lang/String;
    .restart local v3    # "encoding":[Ljava/lang/String;
    .restart local v6    # "num":I
    .restart local v7    # "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    :cond_2
    aget-object v2, v3, v6

    if-eqz v2, :cond_3

    .line 418
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    invoke-virtual {v7, v2}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v9

    aput v9, v8, v6

    .line 419
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    aget v8, v8, v6

    if-nez v8, :cond_3

    .line 421
    const-string v8, "mu"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 422
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    const-string v9, "mu1"

    invoke-virtual {v7, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v9

    aput v9, v8, v6

    .line 416
    :cond_3
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 423
    :cond_4
    const-string v8, "Omega"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 424
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    const-string v9, "Ohm"

    invoke-virtual {v7, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v9

    aput v9, v8, v6

    goto :goto_3

    .line 425
    :cond_5
    const-string v8, ".notdef"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 426
    iget-object v8, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    const/4 v9, 0x0

    aput v9, v8, v6

    goto :goto_3

    .line 427
    :cond_6
    if-eqz v0, :cond_3

    .line 428
    const/4 v1, 0x0

    goto :goto_3

    .line 436
    :cond_7
    invoke-virtual {p0, v11}, Lcom/cerience/reader/pdf/GfxFont;->setFontSrc(I)V

    .line 437
    iput-object v13, p0, Lcom/cerience/reader/pdf/GfxFont;->charToGlyphTable:[I

    .line 438
    iput-object v13, p0, Lcom/cerience/reader/pdf/GfxFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    goto :goto_1

    .line 449
    .end local v0    # "bHasDifferences":Z
    .end local v1    # "bUseBaseFont":Z
    .end local v2    # "charName":Ljava/lang/String;
    .end local v3    # "encoding":[Ljava/lang/String;
    .end local v6    # "num":I
    .end local v7    # "ttFont":Lcom/cerience/reader/fofi/FoFiTrueType;
    .restart local v4    # "fontBBox":[F
    .restart local v5    # "fontMat":[F
    :cond_8
    aget v8, v4, v10

    const/4 v9, 0x1

    aget v9, v4, v9

    sub-float/2addr v8, v9

    iput v8, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphBoxHeight:F

    goto :goto_2
.end method


# virtual methods
.method addRef(Lcom/cerience/reader/pdf/PDFRef;)V
    .locals 1
    .param p1, "ref"    # Lcom/cerience/reader/pdf/PDFRef;

    .prologue
    .line 161
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    return-void
.end method

.method protected appendToDict(Lcom/cerience/reader/pdf/PDFDict;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2
    .param p1, "dict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "object"    # Ljava/lang/Object;

    .prologue
    .line 386
    new-instance v0, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 387
    .local v0, "obj":Lcom/cerience/reader/pdf/PDFObject;
    iput-object p3, v0, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 388
    instance-of v1, p3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v1, :cond_1

    .line 389
    const/16 v1, 0xa

    iput v1, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 397
    :cond_0
    :goto_0
    invoke-virtual {p1, p2, v0}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 398
    return-void

    .line 390
    :cond_1
    instance-of v1, p3, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v1, :cond_2

    .line 391
    const/16 v1, 0x8

    iput v1, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    goto :goto_0

    .line 392
    :cond_2
    instance-of v1, p3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v1, :cond_3

    .line 393
    const/4 v1, 0x7

    iput v1, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    goto :goto_0

    .line 394
    :cond_3
    instance-of v1, p3, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 395
    const/4 v1, 0x5

    iput v1, v0, Lcom/cerience/reader/pdf/PDFObject;->type:I

    goto :goto_0
.end method

.method clearRefs()V
    .locals 1

    .prologue
    .line 165
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 166
    return-void
.end method

.method getAscent()I
    .locals 7

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x0

    .line 222
    iget-object v3, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v3, v3, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxFont;->getFontBBox()[F

    move-result-object v1

    .line 223
    .local v1, "fontBBox":[F
    aget v3, v1, v6

    const/4 v4, 0x1

    aget v4, v1, v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v2, v3

    .line 224
    .local v2, "height":F
    cmpl-float v3, v2, v5

    if-nez v3, :cond_0

    .line 225
    const/high16 v2, 0x447a0000    # 1000.0f

    .line 226
    :cond_0
    aget v0, v1, v6

    .line 227
    .local v0, "ascent":F
    cmpl-float v3, v0, v5

    if-nez v3, :cond_1

    .line 228
    iget-object v3, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v3, v3, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/GfxFont;->getAscent()I

    move-result v3

    int-to-float v0, v3

    .line 229
    cmpl-float v3, v0, v5

    if-nez v3, :cond_1

    .line 230
    const/high16 v0, 0x447a0000    # 1000.0f

    .line 233
    :cond_1
    iget-object v3, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v3, v3, Lcom/cerience/reader/render/FontObj;->fontSize:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    div-float/2addr v3, v2

    float-to-int v3, v3

    return v3
.end method

.method protected getBaseEncoding()Ljava/lang/String;
    .locals 1

    .prologue
    .line 275
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method getBaseFontName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 179
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->name:Ljava/lang/String;

    return-object v0
.end method

.method getFontHeight()I
    .locals 1

    .prologue
    .line 207
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    return v0
.end method

.method getFontObj()Lcom/cerience/reader/render/FontObj;
    .locals 1

    .prologue
    .line 169
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    return-object v0
.end method

.method getGlyphWidths([CII)[F
    .locals 6
    .param p1, "chars"    # [C
    .param p2, "start"    # I
    .param p3, "length"    # I

    .prologue
    .line 243
    new-array v5, p3, [F

    .line 244
    .local v5, "widths":[F
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v0, v0, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v4, v1, Lcom/cerience/reader/render/FontObj;->fontSize:I

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/cerience/reader/pdf/GfxFont;->getGlyphWidths([CIII[F)V

    .line 245
    return-object v5
.end method

.method getLineSpacing(I)I
    .locals 2
    .param p1, "leading"    # I

    .prologue
    .line 237
    if-eqz p1, :cond_0

    .line 238
    int-to-float v0, p1

    const v1, 0x40855555

    mul-float/2addr v0, v1

    const/high16 v1, 0x42480000    # 50.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    .line 239
    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/BaseFont;->getFontHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0xc

    div-int/lit8 v0, v0, 0xa

    goto :goto_0
.end method

.method getMissingWidth([F)F
    .locals 8
    .param p1, "fontWidths"    # [F

    .prologue
    const/4 v7, 0x0

    .line 249
    iget v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_0

    .line 250
    iget-object v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v5, v5, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxFont;->getMissingWidth()I

    move-result v5

    div-int/lit16 v5, v5, 0x3e8

    int-to-float v5, v5

    iput v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    .line 251
    iget v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_0

    if-eqz p1, :cond_0

    .line 252
    const/4 v4, 0x0

    .line 253
    .local v4, "sumWidths":F
    const/4 v2, 0x0

    .line 256
    .local v2, "maxWidth":F
    array-length v3, p1

    .line 257
    .local v3, "numWidths":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, v3, :cond_2

    .line 262
    int-to-float v5, v3

    div-float v0, v4, v5

    .line 263
    .local v0, "avgWidth":F
    add-float v5, v0, v2

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    iput v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    .line 266
    .end local v0    # "avgWidth":F
    .end local v1    # "i":I
    .end local v2    # "maxWidth":F
    .end local v3    # "numWidths":I
    .end local v4    # "sumWidths":F
    :cond_0
    iget v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    cmpl-float v5, v5, v7

    if-nez v5, :cond_1

    .line 269
    iget-object v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v5, v5, Lcom/cerience/reader/render/FontObj;->fontSize:I

    mul-int/lit8 v5, v5, 0x3

    div-int/lit8 v5, v5, 0x5

    int-to-float v5, v5

    iput v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    .line 271
    :cond_1
    iget v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->missingWidth:F

    return v5

    .line 258
    .restart local v1    # "i":I
    .restart local v2    # "maxWidth":F
    .restart local v3    # "numWidths":I
    .restart local v4    # "sumWidths":F
    :cond_2
    aget v5, p1, v1

    add-float/2addr v4, v5

    .line 259
    aget v5, p1, v1

    cmpg-float v5, v2, v5

    if-gez v5, :cond_3

    .line 260
    aget v2, p1, v1

    .line 257
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public abstract getNumRefs()I
.end method

.method getRef()Lcom/cerience/reader/pdf/PDFRef;
    .locals 2

    .prologue
    .line 149
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    const/4 v0, 0x0

    .line 151
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    goto :goto_0
.end method

.method public getRef(I)Lcom/cerience/reader/pdf/PDFRef;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 155
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->refs:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/cerience/reader/pdf/PDFRef;

    .line 157
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method getRsrcName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 183
    iget-object v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->name:Ljava/lang/String;

    return-object v0
.end method

.method getSize()F
    .locals 1

    .prologue
    .line 203
    iget v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->size:F

    return v0
.end method

.method getSource()I
    .locals 1

    .prologue
    .line 187
    iget v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->source:I

    return v0
.end method

.method protected getSubtype()Ljava/lang/String;
    .locals 1

    .prologue
    .line 175
    const-string v0, "Type1"

    return-object v0
.end method

.method public isDirty()Z
    .locals 1

    .prologue
    .line 195
    iget-boolean v0, p0, Lcom/cerience/reader/cpdf/BaseFont;->dirty:Z

    return v0
.end method

.method protected abstract makeFontDict(I)Lcom/cerience/reader/pdf/PDFDict;
.end method

.method protected makeFontObj(FI)Lcom/cerience/reader/render/FontObj;
    .locals 31
    .param p1, "size"    # F
    .param p2, "color"    # I

    .prologue
    .line 342
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/cerience/reader/cpdf/BaseFont;->pdfRender:Lcom/cerience/reader/pdf/CpdfRender;

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/cerience/reader/pdf/CpdfRender;->fontObjCacheGet(Ljava/lang/String;)Lcom/cerience/reader/render/FontObj;

    move-result-object v30

    .line 343
    .local v30, "cachedFontObj":Lcom/cerience/reader/render/FontObj;
    move-object/from16 v0, p0

    move-object/from16 v1, v30

    move/from16 v2, p1

    move/from16 v3, p2

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/cpdf/BaseFont;->matches(Lcom/cerience/reader/render/FontObj;FI)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 344
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/cpdf/BaseFont;->source:I

    .line 345
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/cpdf/BaseFont;->dirty:Z

    .line 354
    .end local v30    # "cachedFontObj":Lcom/cerience/reader/render/FontObj;
    :goto_0
    return-object v30

    .line 348
    .restart local v30    # "cachedFontObj":Lcom/cerience/reader/render/FontObj;
    :cond_0
    const/4 v5, 0x2

    move-object/from16 v0, p0

    iput v5, v0, Lcom/cerience/reader/cpdf/BaseFont;->source:I

    .line 349
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/cerience/reader/cpdf/BaseFont;->dirty:Z

    .line 350
    const/4 v5, 0x0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Lcom/cerience/reader/cpdf/BaseFont;->makeFontDict(I)Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v8

    invoke-static {v5, v6, v7, v8}, Lcom/cerience/reader/pdf/GfxFont;->makeFont(Lcom/cerience/reader/pdf/XRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFont;

    move-result-object v15

    .line 351
    .local v15, "gfxFont":Lcom/cerience/reader/pdf/GfxFont;
    invoke-static {v15}, Lcom/cerience/reader/cpdf/BaseFont;->mapBuiltInFont(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 352
    invoke-static/range {p1 .. p1}, Lcom/cerience/reader/cpdf/BaseFont;->convertUserToDevFontSize(F)I

    move-result v4

    .line 353
    .local v4, "devSize":I
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x64

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x64

    const/4 v14, 0x0

    move/from16 v5, p2

    invoke-static/range {v4 .. v15}, Lcom/cerience/reader/render/FontObj;->makeHashCode(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;)I

    move-result v29

    .line 354
    .local v29, "hashCode":I
    new-instance v16, Lcom/cerience/reader/render/FontObj;

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x64

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x64

    const/16 v27, 0x0

    move/from16 v17, v4

    move/from16 v18, p2

    move-object/from16 v28, v15

    invoke-direct/range {v16 .. v29}, Lcom/cerience/reader/render/FontObj;-><init>(IIZZIFIIIIILcom/cerience/reader/pdf/GfxFont;I)V

    move-object/from16 v30, v16

    goto :goto_0
.end method

.method mapToCharCode(C)C
    .locals 2
    .param p1, "ch"    # C

    .prologue
    .line 299
    iget-object v1, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v1, v1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/GfxFont;->getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v0

    .line 300
    .local v0, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    invoke-virtual {v0, p1}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToCharCode(I)I

    move-result v1

    int-to-char v1, v1

    return v1
.end method

.method mapToCharCode(Ljava/lang/String;Z)[C
    .locals 7
    .param p1, "unicode"    # Ljava/lang/String;
    .param p2, "zeroNonmapped"    # Z

    .prologue
    .line 279
    iget-object v5, p0, Lcom/cerience/reader/cpdf/BaseFont;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget-object v5, v5, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    invoke-virtual {v5}, Lcom/cerience/reader/pdf/GfxFont;->getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v2

    .line 280
    .local v2, "ctu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 281
    .local v1, "chars":[C
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    .line 282
    .local v4, "length":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-lt v3, v4, :cond_0

    .line 294
    return-object v1

    .line 283
    :cond_0
    aget-char v5, v1, v3

    const/16 v6, 0xff

    if-le v5, v6, :cond_2

    .line 284
    aget-char v5, v1, v3

    invoke-virtual {v2, v5}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToCharCode(I)I

    move-result v0

    .line 285
    .local v0, "ch":I
    if-nez v0, :cond_1

    if-eqz p2, :cond_3

    .line 286
    :cond_1
    int-to-char v5, v0

    aput-char v5, v1, v3

    .line 282
    .end local v0    # "ch":I
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 290
    .restart local v0    # "ch":I
    :cond_3
    const/16 v5, 0xa4

    aput-char v5, v1, v3

    goto :goto_1
.end method

.method matches(Lcom/cerience/reader/render/FontObj;FI)Z
    .locals 4
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "size"    # F
    .param p3, "color"    # I

    .prologue
    const/4 v1, 0x0

    .line 359
    if-nez p1, :cond_1

    .line 365
    :cond_0
    :goto_0
    return v1

    .line 361
    :cond_1
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/BaseFont;->getRsrcName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/cerience/reader/render/FontObj;->gfxFont:Lcom/cerience/reader/pdf/GfxFont;

    iget-object v3, v3, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 364
    iget v2, p1, Lcom/cerience/reader/render/FontObj;->fontSize:I

    invoke-static {v2}, Lcom/cerience/reader/cpdf/BaseFont;->convertDevToUserFontSize(I)F

    move-result v0

    .line 365
    .local v0, "userSize":F
    cmpl-float v2, v0, p2

    if-nez v2, :cond_0

    iget v2, p1, Lcom/cerience/reader/render/FontObj;->color:I

    if-ne v2, p3, :cond_0

    const/4 v1, 0x1

    goto :goto_0
.end method

.method public renderToBytes(I)[B
    .locals 4
    .param p1, "index"    # I

    .prologue
    .line 371
    const/4 v2, 0x0

    .line 372
    .local v2, "result":[B
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 373
    .local v0, "baos":Ljava/io/ByteArrayOutputStream;
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 375
    .local v1, "dos":Ljava/io/DataOutputStream;
    :try_start_0
    invoke-virtual {p0, p1, v1}, Lcom/cerience/reader/cpdf/BaseFont;->renderToStream(ILjava/io/DataOutputStream;)V

    .line 376
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->flush()V

    .line 377
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 379
    :goto_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 380
    return-object v2

    .line 378
    :catch_0
    move-exception v3

    goto :goto_0
.end method

.method protected abstract renderToStream(ILjava/io/DataOutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public setDirty(Z)V
    .locals 0
    .param p1, "dirty"    # Z

    .prologue
    .line 199
    iput-boolean p1, p0, Lcom/cerience/reader/cpdf/BaseFont;->dirty:Z

    .line 200
    return-void
.end method

.method setSource(I)V
    .locals 0
    .param p1, "source"    # I

    .prologue
    .line 191
    iput p1, p0, Lcom/cerience/reader/cpdf/BaseFont;->source:I

    .line 192
    return-void
.end method
