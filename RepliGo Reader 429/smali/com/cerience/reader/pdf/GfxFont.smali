.class public abstract Lcom/cerience/reader/pdf/GfxFont;
.super Ljava/lang/Object;
.source "GfxFont.java"

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final CHARPROC_EMPTY:I = 0x1

.field public static final CHARPROC_UNKNOWN:I = 0x0

.field public static final CHARPROC_VALID:I = 0x2

.field public static final FONTSRC_BASE14:I = 0x2

.field public static final FONTSRC_EMBEDDED:I = 0x1

.field public static final FONTSRC_SYSTEM:I = 0x4

.field public static final FONTSRC_TYPE3:I = 0x3

.field public static final fontBold:I = 0x40000

.field public static final fontCIDType0:I = 0x8

.field public static final fontCIDType0C:I = 0x9

.field public static final fontCIDType0COT:I = 0xa

.field public static final fontCIDType2:I = 0xb

.field public static final fontCIDType2OT:I = 0xc

.field public static final fontFixedWidth:I = 0x1

.field public static final fontItalic:I = 0x40

.field public static final fontSerif:I = 0x2

.field public static final fontSymbolic:I = 0x4

.field public static final fontTrueType:I = 0x6

.field public static final fontTrueTypeOT:I = 0x7

.field public static final fontType1:I = 0x2

.field public static final fontType1C:I = 0x3

.field public static final fontType1COT:I = 0x4

.field public static final fontType3:I = 0x5

.field public static final fontUnknownType:I = 0x1

.field private static final ttExts:[Ljava/lang/String;

.field private static final type1Exts:[Ljava/lang/String;


# instance fields
.field protected ascent:I

.field public bHintedFont:Z

.field public baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

.field public charProcType:[I

.field public charToGlyphTable:[I

.field protected ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

.field protected descent:I

.field protected embFontID:Lcom/cerience/reader/pdf/PDFRef;

.field protected embFontName:Ljava/lang/String;

.field protected embFontStr:Lcom/cerience/reader/pdf/PDFStream;

.field protected extFontFile:Ljava/lang/String;

.field protected flags:I

.field protected fontBBox:[F

.field public fontFile:Lcom/cerience/reader/fofi/FoFiBase;

.field protected fontMat:[F

.field protected fontSrc:I

.field public glyphBoxHeight:F

.field public glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

.field public glyphPathLoaded:[Z

.field public glyphPaths:[Landroid/graphics/Path;

.field protected id:Lcom/cerience/reader/pdf/PDFRef;

.field protected missingWidth:I

.field protected name:Ljava/lang/String;

.field protected origName:Ljava/lang/String;

.field public rsrcName:Ljava/lang/String;

.field protected type:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 62
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    .line 63
    const-string v1, ".pfa"

    aput-object v1, v0, v3

    const-string v1, ".pfb"

    aput-object v1, v0, v4

    const/4 v1, 0x2

    const-string v2, ".ps"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, ""

    aput-object v2, v0, v1

    .line 62
    sput-object v0, Lcom/cerience/reader/pdf/GfxFont;->type1Exts:[Ljava/lang/String;

    .line 66
    new-array v0, v4, [Ljava/lang/String;

    .line 67
    const-string v1, ".ttf"

    aput-object v1, v0, v3

    .line 66
    sput-object v0, Lcom/cerience/reader/pdf/GfxFont;->ttExts:[Ljava/lang/String;

    .line 68
    return-void
.end method

.method constructor <init>()V
    .locals 1

    .prologue
    .line 587
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    const/4 v0, 0x6

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    .line 110
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxFont;->bHintedFont:Z

    .line 587
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;)V
    .locals 2
    .param p1, "idA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p2, "nameA"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    const/4 v0, 0x6

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    .line 110
    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/cerience/reader/pdf/GfxFont;->bHintedFont:Z

    .line 179
    iput-object p1, p0, Lcom/cerience/reader/pdf/GfxFont;->id:Lcom/cerience/reader/pdf/PDFRef;

    .line 180
    iput-object p2, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    .line 181
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->origName:Ljava/lang/String;

    .line 182
    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontName:Ljava/lang/String;

    .line 183
    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 184
    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 185
    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    .line 186
    iput-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 187
    return-void
.end method

.method public static makeFont(Lcom/cerience/reader/pdf/XRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;Lcom/cerience/reader/pdf/PDFDict;)Lcom/cerience/reader/pdf/GfxFont;
    .locals 10
    .param p0, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p1, "tagA"    # Ljava/lang/String;
    .param p2, "idA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "fontDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    const/4 v4, -0x1

    const/4 v9, 0x1

    .line 142
    const/4 v3, 0x0

    .line 143
    .local v3, "nameA":Ljava/lang/String;
    const-string v1, "/BaseFont"

    invoke-virtual {p3, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .local v8, "obj1":Ljava/lang/Object;
    instance-of v1, v8, Ljava/lang/String;

    if-eqz v1, :cond_0

    move-object v1, v8

    .line 144
    check-cast v1, Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 145
    check-cast v8, Ljava/lang/String;

    .end local v8    # "obj1":Ljava/lang/Object;
    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 149
    :cond_0
    const/4 v0, 0x0

    .line 150
    .local v0, "font":Lcom/cerience/reader/pdf/GfxFont;
    const-string v1, "/Subtype"

    invoke-virtual {p3, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 151
    .restart local v8    # "obj1":Ljava/lang/Object;
    const-string v1, "/Type1"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "/MMType1"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 152
    :cond_1
    new-instance v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    const/4 v4, 0x2

    move-object v1, p0

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/Gfx8BitFont;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;ILcom/cerience/reader/pdf/PDFDict;)V

    .line 173
    .end local v8    # "obj1":Ljava/lang/Object;
    .restart local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    :goto_0
    invoke-virtual {p1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/cerience/reader/pdf/GfxFont;->rsrcName:Ljava/lang/String;

    move-object v1, v0

    .line 175
    :goto_1
    return-object v1

    .line 153
    .restart local v8    # "obj1":Ljava/lang/Object;
    :cond_2
    const-string v1, "/Type1C"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 154
    new-instance v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    const/4 v4, 0x3

    move-object v1, p0

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/Gfx8BitFont;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;ILcom/cerience/reader/pdf/PDFDict;)V

    .line 155
    .restart local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    goto :goto_0

    :cond_3
    const-string v1, "/Type3"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 156
    new-instance v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    const/4 v4, 0x5

    move-object v1, p0

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/Gfx8BitFont;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;ILcom/cerience/reader/pdf/PDFDict;)V

    .line 157
    .restart local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    goto :goto_0

    :cond_4
    const-string v1, "/TrueType"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 158
    new-instance v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    const/4 v4, 0x6

    move-object v1, p0

    move-object v2, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/Gfx8BitFont;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;ILcom/cerience/reader/pdf/PDFDict;)V

    .line 159
    .restart local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    goto :goto_0

    :cond_5
    const-string v1, "/Type0"

    invoke-virtual {v8, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 161
    :try_start_0
    new-instance v7, Lcom/cerience/reader/pdf/GfxCIDFont;

    invoke-direct {v7, p0, p2, v3, p3}, Lcom/cerience/reader/pdf/GfxCIDFont;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;Lcom/cerience/reader/pdf/PDFDict;)V
    :try_end_0
    .catch Lcom/cerience/reader/pdf/SyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    .local v7, "font":Lcom/cerience/reader/pdf/GfxFont;
    move-object v0, v7

    .line 162
    .end local v7    # "font":Lcom/cerience/reader/pdf/GfxFont;
    .restart local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    goto :goto_0

    :catch_0
    move-exception v6

    .line 163
    .local v6, "exc":Lcom/cerience/reader/pdf/SyntaxException;
    invoke-virtual {v6}, Lcom/cerience/reader/pdf/SyntaxException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 164
    const/4 v1, 0x0

    goto :goto_1

    .line 167
    .end local v6    # "exc":Lcom/cerience/reader/pdf/SyntaxException;
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown font type: \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    instance-of v2, v8, Ljava/lang/String;

    if-eqz v2, :cond_7

    check-cast v8, Ljava/lang/String;

    .end local v8    # "obj1":Ljava/lang/Object;
    :goto_2
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 169
    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 167
    invoke-static {v4, v1}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 170
    new-instance v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    .end local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    move-object v1, p0

    move-object v2, p2

    move v4, v9

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/Gfx8BitFont;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;ILcom/cerience/reader/pdf/PDFDict;)V

    .restart local v0    # "font":Lcom/cerience/reader/pdf/GfxFont;
    goto :goto_0

    .line 168
    .restart local v8    # "obj1":Ljava/lang/Object;
    :cond_7
    const-string v8, "???"

    goto :goto_2
.end method


# virtual methods
.method public clearGlyphCache()V
    .locals 4

    .prologue
    .line 619
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    if-eqz v1, :cond_0

    .line 620
    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    monitor-enter v2

    .line 621
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0x100

    if-lt v0, v1, :cond_1

    .line 620
    :try_start_0
    monitor-exit v2

    .line 627
    .end local v0    # "i":I
    :cond_0
    return-void

    .line 622
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    const/4 v3, 0x0

    aput-object v3, v1, v0

    .line 623
    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->charProcType:[I

    const/4 v3, 0x0

    aput v3, v1, v0

    .line 621
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 620
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 581
    const/4 v0, 0x0

    return-object v0
.end method

.method protected clone(Lcom/cerience/reader/pdf/GfxFont;)V
    .locals 3
    .param p1, "newObj"    # Lcom/cerience/reader/pdf/GfxFont;

    .prologue
    .line 593
    new-instance v0, Lcom/cerience/reader/pdf/PDFRef;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->id:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFont;->id:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->id:Lcom/cerience/reader/pdf/PDFRef;

    .line 594
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 595
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    .line 597
    :cond_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->origName:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 598
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->origName:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->origName:Ljava/lang/String;

    .line 600
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFont;->type:I

    .line 601
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    .line 602
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontName:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 603
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontName:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->embFontName:Ljava/lang/String;

    .line 605
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v0, :cond_3

    .line 606
    new-instance v0, Lcom/cerience/reader/pdf/PDFRef;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v1}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v1

    iget-object v2, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {v2}, Lcom/cerience/reader/pdf/PDFRef;->getGen()S

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/PDFRef;-><init>(II)V

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 608
    :cond_3
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 609
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    .line 611
    :cond_4
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    .line 612
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p1, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    .line 613
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->missingWidth:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFont;->missingWidth:I

    .line 614
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->ascent:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFont;->ascent:I

    .line 615
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    .line 616
    return-void
.end method

.method protected findExtFontFile()V
    .locals 3

    .prologue
    .line 392
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 393
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 394
    sget-object v0, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    sget-object v2, Lcom/cerience/reader/pdf/GfxFont;->type1Exts:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GlobalParams;->findFontFile(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    .line 399
    :cond_0
    :goto_0
    return-void

    .line 395
    :cond_1
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 396
    sget-object v0, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    iget-object v1, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    sget-object v2, Lcom/cerience/reader/pdf/GfxFont;->ttExts:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/GlobalParams;->findFontFile(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    goto :goto_0
.end method

.method public getAscent()I
    .locals 1

    .prologue
    .line 523
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->ascent:I

    return v0
.end method

.method public getDescent()I
    .locals 1

    .prologue
    .line 527
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    return v0
.end method

.method getEmbeddedFontID()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 457
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method getEmbeddedFontName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 473
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontName:Ljava/lang/String;

    return-object v0
.end method

.method getEmbeddedFontStream()Lcom/cerience/reader/pdf/PDFStream;
    .locals 1

    .prologue
    .line 465
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    return-object v0
.end method

.method getExtFontFile()Ljava/lang/String;
    .locals 1

    .prologue
    .line 481
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    return-object v0
.end method

.method public getFlags()I
    .locals 1

    .prologue
    .line 485
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    return v0
.end method

.method public getFontBBox()[F
    .locals 1

    .prologue
    .line 519
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    return-object v0
.end method

.method public getFontMatrix()[F
    .locals 1

    .prologue
    .line 512
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontMat:[F

    return-object v0
.end method

.method public getFontSrc()I
    .locals 1

    .prologue
    .line 434
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    return v0
.end method

.method public abstract getGlyphWidths([CIII[F)V
.end method

.method public getID()Lcom/cerience/reader/pdf/PDFRef;
    .locals 1

    .prologue
    .line 405
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->id:Lcom/cerience/reader/pdf/PDFRef;

    return-object v0
.end method

.method public getMissingWidth()I
    .locals 1

    .prologue
    .line 575
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->missingWidth:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 412
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->name:Ljava/lang/String;

    return-object v0
.end method

.method abstract getNextChar(Lcom/cerience/reader/pdf/GfxFontChar;Ljava/lang/String;II)V
.end method

.method public getOrigName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 420
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->origName:Ljava/lang/String;

    return-object v0
.end method

.method public getToUnicode()Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 1

    .prologue
    .line 449
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    return-object v0
.end method

.method public getType()I
    .locals 1

    .prologue
    .line 427
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    return v0
.end method

.method public getWMode()I
    .locals 1

    .prologue
    .line 534
    const/4 v0, 0x0

    return v0
.end method

.method public isBold()Z
    .locals 2

    .prologue
    .line 505
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    const/high16 v1, 0x40000

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCIDFont()Z
    .locals 1

    .prologue
    .line 442
    const/4 v0, 0x0

    return v0
.end method

.method public isFixedWidth()Z
    .locals 1

    .prologue
    .line 489
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isItalic()Z
    .locals 1

    .prologue
    .line 501
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSerif()Z
    .locals 1

    .prologue
    .line 493
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSymbolic()Z
    .locals 1

    .prologue
    .line 497
    iget v0, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadGlyphPath(I)V
    .locals 1
    .param p1, "glyphIndex"    # I

    .prologue
    .line 190
    iget-object v0, p0, Lcom/cerience/reader/pdf/GfxFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    invoke-virtual {v0, p1}, Lcom/cerience/reader/fofi/FoFiBase;->loadGlyphPath(I)V

    .line 191
    return-void
.end method

.method readExtFontFile()[B
    .locals 7

    .prologue
    const/4 v3, 0x0

    const/4 v6, -0x1

    .line 545
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    iget-object v4, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    const-string v5, "r"

    invoke-direct {v2, v4, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 552
    .local v2, "f":Ljava/io/RandomAccessFile;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    long-to-int v4, v4

    new-array v0, v4, [B

    .line 553
    .local v0, "buf":[B
    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 554
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 560
    .end local v0    # "buf":[B
    .end local v2    # "f":Ljava/io/RandomAccessFile;
    :goto_0
    return-object v0

    .line 546
    :catch_0
    move-exception v1

    .line 547
    .local v1, "exc":Ljava/io/FileNotFoundException;
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "External font file \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 548
    const-string v5, "\' vanished"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 547
    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v0, v3

    .line 549
    goto :goto_0

    .line 555
    .end local v1    # "exc":Ljava/io/FileNotFoundException;
    .restart local v2    # "f":Ljava/io/RandomAccessFile;
    :catch_1
    move-exception v1

    .line 556
    .local v1, "exc":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error reading external font file \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 557
    iget-object v5, p0, Lcom/cerience/reader/pdf/GfxFont;->extFontFile:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 556
    invoke-static {v6, v4}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    move-object v0, v3

    .line 558
    goto :goto_0
.end method

.method protected readFontDescriptor(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;)V
    .locals 10
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "fontDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 202
    const/4 v7, 0x0

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->missingWidth:I

    .line 204
    const-string v7, "/FontDescriptor"

    invoke-virtual {p2, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .local v2, "obj1":Ljava/lang/Object;
    instance-of v7, v2, Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v7, :cond_a

    move-object v0, v2

    .line 205
    check-cast v0, Lcom/cerience/reader/pdf/PDFDict;

    .line 208
    .local v0, "dict1":Lcom/cerience/reader/pdf/PDFDict;
    const-string v7, "/Flags"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .local v3, "obj2":Ljava/lang/Object;
    instance-of v7, v3, Ljava/lang/Integer;

    if-eqz v7, :cond_0

    .line 209
    check-cast v3, Ljava/lang/Integer;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->flags:I

    .line 213
    :cond_0
    const-string v7, "/FontName"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v7, v3, Ljava/lang/String;

    if-eqz v7, :cond_1

    move-object v7, v3

    .line 214
    check-cast v7, Ljava/lang/String;

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 215
    check-cast v3, Ljava/lang/String;

    .end local v3    # "obj2":Ljava/lang/Object;
    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontName:Ljava/lang/String;

    .line 219
    :cond_1
    const-string v7, "/FontFile"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v7, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_2

    move-object v7, v3

    .line 220
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 221
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_2

    .line 222
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 224
    const/4 v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    .line 227
    :cond_2
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    if-nez v7, :cond_3

    .line 228
    const-string v7, "/FontFile2"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v7, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_3

    move-object v7, v3

    .line 229
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 230
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x6

    if-eq v7, v8, :cond_3

    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/16 v8, 0xb

    if-eq v7, v8, :cond_3

    .line 231
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 233
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/16 v8, 0x8

    if-ne v7, v8, :cond_b

    const/16 v7, 0xb

    :goto_0
    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    .line 236
    :cond_3
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    if-nez v7, :cond_4

    .line 237
    const-string v7, "/FontFile3"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v7, v3, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_4

    move-object v7, v3

    .line 238
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {p1, v7}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj3":Ljava/lang/Object;
    instance-of v7, v4, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v7, :cond_4

    .line 239
    check-cast v4, Lcom/cerience/reader/pdf/PDFStream;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/cerience/reader/pdf/PDFStream;->getDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v7

    const-string v8, "/Subtype"

    invoke-virtual {v7, v8}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 240
    .local v5, "obj4":Ljava/lang/Object;
    const-string v7, "/Type1"

    if-ne v5, v7, :cond_c

    move-object v7, v3

    .line 241
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 242
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_4

    .line 243
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 245
    const/4 v7, 0x2

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    .line 291
    .end local v5    # "obj4":Ljava/lang/Object;
    :cond_4
    :goto_1
    const-string v7, "/MissingWidth"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v7, v3, Ljava/lang/Number;

    if-eqz v7, :cond_5

    .line 292
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v7

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->missingWidth:I

    .line 296
    :cond_5
    const-string v7, "/Ascent"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v7, v3, Ljava/lang/Number;

    if-eqz v7, :cond_6

    .line 297
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 299
    .local v6, "t":I
    if-eqz v6, :cond_6

    .line 300
    iput v6, p0, Lcom/cerience/reader/pdf/GfxFont;->ascent:I

    .line 303
    .end local v6    # "t":I
    :cond_6
    const-string v7, "/Descent"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v7, v3, Ljava/lang/Number;

    if-eqz v7, :cond_8

    .line 304
    check-cast v3, Ljava/lang/Number;

    .end local v3    # "obj2":Ljava/lang/Object;
    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 306
    .restart local v6    # "t":I
    if-eqz v6, :cond_7

    .line 307
    iput v6, p0, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    .line 310
    :cond_7
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    if-lez v7, :cond_8

    .line 311
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    neg-int v7, v7

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->descent:I

    .line 316
    .end local v6    # "t":I
    :cond_8
    const-string v7, "/FontBBox"

    invoke-virtual {v0, v7}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "obj2":Ljava/lang/Object;
    instance-of v7, v3, Lcom/cerience/reader/pdf/PDFArray;

    if-eqz v7, :cond_9

    .line 317
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    const/4 v7, 0x4

    if-ge v1, v7, :cond_9

    move-object v7, v3

    check-cast v7, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v7

    if-lt v1, v7, :cond_18

    .line 324
    .end local v1    # "i":I
    :cond_9
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v7, :cond_a

    .line 325
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    invoke-virtual {p1, v7}, Lcom/cerience/reader/pdf/XRef;->fetch(Lcom/cerience/reader/pdf/PDFRef;)Ljava/lang/Object;

    move-result-object v3

    instance-of v7, v3, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v7, :cond_1a

    .line 326
    check-cast v3, Lcom/cerience/reader/pdf/PDFStream;

    .end local v3    # "obj2":Ljava/lang/Object;
    iput-object v3, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    .line 333
    .end local v0    # "dict1":Lcom/cerience/reader/pdf/PDFDict;
    :cond_a
    :goto_3
    return-void

    .line 233
    .restart local v0    # "dict1":Lcom/cerience/reader/pdf/PDFDict;
    .restart local v3    # "obj2":Ljava/lang/Object;
    :cond_b
    const/4 v7, 0x6

    goto/16 :goto_0

    .line 247
    .restart local v5    # "obj4":Ljava/lang/Object;
    :cond_c
    const-string v7, "/Type1C"

    if-ne v5, v7, :cond_e

    move-object v7, v3

    .line 248
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 249
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_d

    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x3

    if-eq v7, v8, :cond_d

    .line 250
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 253
    :cond_d
    const/4 v7, 0x3

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 254
    :cond_e
    const-string v7, "/TrueType"

    if-ne v5, v7, :cond_f

    move-object v7, v3

    .line 255
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 256
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x6

    if-eq v7, v8, :cond_4

    .line 257
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 259
    const/4 v7, 0x6

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 261
    :cond_f
    const-string v7, "/CIDFontType0C"

    if-ne v5, v7, :cond_11

    move-object v7, v3

    .line 262
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 263
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/16 v8, 0x8

    if-eq v7, v8, :cond_10

    .line 264
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 267
    :cond_10
    const/16 v7, 0x9

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 268
    :cond_11
    const-string v7, "/OpenType"

    if-ne v5, v7, :cond_16

    move-object v7, v3

    .line 269
    check-cast v7, Lcom/cerience/reader/pdf/PDFRef;

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    .line 270
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x6

    if-ne v7, v8, :cond_12

    .line 271
    const/4 v7, 0x7

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 272
    :cond_12
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/4 v8, 0x2

    if-ne v7, v8, :cond_13

    .line 273
    const/4 v7, 0x4

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 274
    :cond_13
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/16 v8, 0x8

    if-ne v7, v8, :cond_14

    .line 275
    const/16 v7, 0xa

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 276
    :cond_14
    iget v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    const/16 v8, 0xb

    if-ne v7, v8, :cond_15

    .line 277
    const/16 v7, 0xc

    iput v7, p0, Lcom/cerience/reader/pdf/GfxFont;->type:I

    goto/16 :goto_1

    .line 279
    :cond_15
    const/4 v7, -0x1

    const-string v8, "Mismatch between font type and embedded font file"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 283
    :cond_16
    const/4 v7, -0x1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Unknown embedded font type \'"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 284
    instance-of v9, v5, Ljava/lang/String;

    if-eqz v9, :cond_17

    check-cast v5, Ljava/lang/String;

    .end local v5    # "obj4":Ljava/lang/Object;
    :goto_4
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 285
    const-string v9, "\'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 283
    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 284
    .restart local v5    # "obj4":Ljava/lang/Object;
    :cond_17
    const-string v5, "???"

    goto :goto_4

    .end local v5    # "obj4":Ljava/lang/Object;
    .restart local v1    # "i":I
    :cond_18
    move-object v7, v3

    .line 318
    check-cast v7, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual {v7, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj3":Ljava/lang/Object;
    instance-of v7, v4, Ljava/lang/Number;

    if-eqz v7, :cond_19

    .line 319
    iget-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->fontBBox:[F

    check-cast v4, Ljava/lang/Number;

    .end local v4    # "obj3":Ljava/lang/Object;
    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v8

    aput v8, v7, v1

    .line 317
    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 328
    .end local v1    # "i":I
    :cond_1a
    const/4 v7, -0x1

    const-string v8, "Embedded font file is not a stream"

    invoke-static {v7, v8}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    .line 329
    const/4 v7, 0x0

    iput-object v7, p0, Lcom/cerience/reader/pdf/GfxFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    goto/16 :goto_3
.end method

.method protected readToUnicodeCMap(Lcom/cerience/reader/pdf/PDFDict;ILcom/cerience/reader/pdf/CharCodeToUnicode;)Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .locals 12
    .param p1, "fontDict"    # Lcom/cerience/reader/pdf/PDFDict;
    .param p2, "nBits"    # I
    .param p3, "ctu"    # Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .prologue
    .line 339
    const/4 v5, 0x0

    .line 342
    .local v5, "ref":Lcom/cerience/reader/pdf/PDFRef;
    if-nez p3, :cond_0

    const-string v10, "/ToUnicode"

    invoke-virtual {p1, v10}, Lcom/cerience/reader/pdf/PDFDict;->lookupNF(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .local v4, "obj1":Ljava/lang/Object;
    instance-of v10, v4, Lcom/cerience/reader/pdf/PDFRef;

    if-eqz v10, :cond_0

    move-object v5, v4

    .line 344
    check-cast v5, Lcom/cerience/reader/pdf/PDFRef;

    .line 345
    sget-object v10, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    const/4 v11, 0x0

    invoke-virtual {v10, v11, v5}, Lcom/cerience/reader/pdf/GlobalParams;->getCIDToUnicode(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFRef;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object p3

    .line 346
    if-eqz p3, :cond_0

    move-object v10, p3

    .line 388
    :goto_0
    return-object v10

    .line 350
    .end local v4    # "obj1":Ljava/lang/Object;
    :cond_0
    const-string v10, "/ToUnicode"

    invoke-virtual {p1, v10}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .restart local v4    # "obj1":Ljava/lang/Object;
    instance-of v10, v4, Lcom/cerience/reader/pdf/PDFStream;

    if-nez v10, :cond_1

    .line 351
    const/4 v10, 0x0

    goto :goto_0

    :cond_1
    move-object v7, v4

    .line 353
    check-cast v7, Lcom/cerience/reader/pdf/PDFStream;

    .line 354
    .local v7, "stream":Lcom/cerience/reader/pdf/PDFStream;
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->reset()V

    .line 357
    const/4 v0, 0x0

    .line 358
    .local v0, "buf":[B
    const/4 v9, 0x0

    .line 360
    .local v9, "totalSizeRead":I
    const/16 v1, 0x800

    .line 361
    .local v1, "bufSize":I
    :try_start_0
    new-array v0, v1, [B

    .line 362
    move v6, v1

    .line 364
    .local v6, "sizeToRead":I
    :goto_1
    invoke-virtual {v7, v0, v9, v6}, Lcom/cerience/reader/pdf/PDFStream;->read([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v8

    .line 365
    .local v8, "temp":I
    if-lez v8, :cond_2

    add-int/2addr v9, v8

    .line 366
    :cond_2
    if-ge v8, v6, :cond_3

    .line 379
    .end local v6    # "sizeToRead":I
    .end local v8    # "temp":I
    :goto_2
    new-array v2, v9, [B

    .line 380
    .local v2, "cmapBuf":[B
    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v0, v10, v2, v11, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 381
    invoke-virtual {v7}, Lcom/cerience/reader/pdf/PDFStream;->close()V

    .line 382
    if-eqz p3, :cond_4

    .line 383
    invoke-virtual {p3, v2, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mergeCMap([BI)V

    :goto_3
    move-object v10, p3

    .line 388
    goto :goto_0

    .line 370
    .end local v2    # "cmapBuf":[B
    .restart local v6    # "sizeToRead":I
    .restart local v8    # "temp":I
    :cond_3
    move v6, v1

    .line 371
    add-int/2addr v1, v6

    .line 372
    :try_start_1
    new-array v3, v1, [B

    .line 373
    .local v3, "newBuf":[B
    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v0, v10, v3, v11, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 374
    move-object v0, v3

    .line 363
    goto :goto_1

    .line 385
    .end local v3    # "newBuf":[B
    .end local v6    # "sizeToRead":I
    .end local v8    # "temp":I
    .restart local v2    # "cmapBuf":[B
    :cond_4
    invoke-static {v5, v2, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->parseCMap(Lcom/cerience/reader/pdf/PDFRef;[BI)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object p3

    .line 386
    sget-object v10, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    invoke-virtual {v10, p3}, Lcom/cerience/reader/pdf/GlobalParams;->addToCache(Lcom/cerience/reader/pdf/CharCodeToUnicode;)V

    goto :goto_3

    .line 376
    .end local v2    # "cmapBuf":[B
    :catch_0
    move-exception v10

    goto :goto_2
.end method

.method public setFontSrc(I)V
    .locals 0
    .param p1, "fontSrcA"    # I

    .prologue
    .line 438
    iput p1, p0, Lcom/cerience/reader/pdf/GfxFont;->fontSrc:I

    .line 439
    return-void
.end method
