.class Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;
.super Lcom/cerience/reader/cpdf/PdfFont;
.source "PdfFont.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/cerience/reader/cpdf/PdfFont;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CPdfBase14"
.end annotation


# static fields
.field private static differences:Ljava/lang/String;

.field private static longNames:[Ljava/lang/String;

.field public static shortNames:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 348
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    .line 349
    const-string v1, "Courier"

    aput-object v1, v0, v3

    .line 350
    const-string v1, "Courier-Bold"

    aput-object v1, v0, v4

    .line 351
    const-string v1, "Courier-Oblique"

    aput-object v1, v0, v5

    .line 352
    const-string v1, "Courier-BoldOblique"

    aput-object v1, v0, v6

    .line 353
    const-string v1, "Helvetica"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    .line 354
    const-string v2, "Helvetica-Bold"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 355
    const-string v2, "Helvetica-Oblique"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 356
    const-string v2, "Helvetica-BoldOblique"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 357
    const-string v2, "Times"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 358
    const-string v2, "Times-Bold"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 359
    const-string v2, "Times-Italic"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 360
    const-string v2, "Times-BoldItalic"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 361
    const-string v2, "Symbol"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 362
    const-string v2, "ZapfDingbats"

    aput-object v2, v0, v1

    .line 348
    sput-object v0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->longNames:[Ljava/lang/String;

    .line 365
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    .line 366
    const-string v1, "Cour"

    aput-object v1, v0, v3

    .line 367
    const-string v1, "CoBl"

    aput-object v1, v0, v4

    .line 368
    const-string v1, "CoOb"

    aput-object v1, v0, v5

    .line 369
    const-string v1, "CoBO"

    aput-object v1, v0, v6

    .line 370
    const-string v1, "Helv"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    .line 371
    const-string v2, "HeBl"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 372
    const-string v2, "HeOb"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 373
    const-string v2, "HeBO"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 374
    const-string v2, "Times"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 375
    const-string v2, "TiBl"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 376
    const-string v2, "TiIt"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 377
    const-string v2, "TiBI"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 378
    const-string v2, "Symb"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 379
    const-string v2, "ZaDb"

    aput-object v2, v0, v1

    .line 365
    sput-object v0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortNames:[Ljava/lang/String;

    .line 383
    const-string v0, "24/breve/caron/circumflex/dotaccent/hungarumlaut/ogonek/ring/tilde 39/quotesingle 96/grave 128/bullet/dagger/daggerdbl/ellipsis/emdash/endash/florin/fraction/guilsinglleft/guilsinglright/minus/perthousand/quotedblbase/quotedblleft/quotedblright/quoteleft/quoteright/quotesinglbase/trademark/fi/fl/Lslash/OE/Scaron/Ydieresis/Zcaron/dotlessi/lslash/oe/scaron/zcaron 160/Euro 164/currency 166/brokenbar 168/dieresis/copyright/ordfeminine 172/logicalnot/.notdef/registered/macron/degree/plusminus/twosuperior/threesuperior/acute/mu 183/periodcentered/cedilla/onesuperior/ordmasculine 188/onequarter/onehalf/threequarters 192/Agrave/Aacute/Acircumflex/Atilde/Adieresis/Aring/AE/Ccedilla/Egrave/Eacute/Ecircumflex/Edieresis/Igrave/Iacute/Icircumflex/Idieresis/Eth/Ntilde/Ograve/Oacute/Ocircumflex/Otilde/Odieresis/multiply/Oslash/Ugrave/Uacute/Ucircumflex/Udieresis/Yacute/Thorn/germandbls/agrave/aacute/acircumflex/atilde/adieresis/aring/ae/ccedilla/egrave/eacute/ecircumflex/edieresis/igrave/iacute/icircumflex/idieresis/eth/ntilde/ograve/oacute/ocircumflex/otilde/odieresis/divide/oslash/ugrave/uacute/ucircumflex/udieresis/yacute/thorn/ydieresis"

    .line 382
    sput-object v0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->differences:Ljava/lang/String;

    .line 389
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "gfxFont"    # Lcom/cerience/reader/pdf/GfxFont;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 431
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cerience/reader/cpdf/PdfFont;-><init>(Lcom/cerience/reader/pdf/GfxFont;FILcom/cerience/reader/pdf/CpdfRender;)V

    .line 432
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 427
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/cerience/reader/cpdf/PdfFont;-><init>(Ljava/lang/String;FILcom/cerience/reader/pdf/CpdfRender;)V

    .line 428
    return-void
.end method

.method static getBase14Id(Ljava/lang/String;)I
    .locals 7
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    .line 408
    const/4 v1, 0x0

    .line 409
    .local v1, "id":I
    sget-object v4, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortNames:[Ljava/lang/String;

    array-length v5, v4

    move v3, v2

    :goto_0
    if-lt v3, v5, :cond_0

    .line 416
    const/4 v1, 0x0

    .line 417
    sget-object v3, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->longNames:[Ljava/lang/String;

    array-length v4, v3

    :goto_1
    if-lt v2, v4, :cond_2

    .line 423
    const/4 v2, -0x1

    :goto_2
    return v2

    .line 409
    :cond_0
    aget-object v0, v4, v3

    .line 410
    .local v0, "fname":Ljava/lang/String;
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    move v2, v1

    .line 411
    goto :goto_2

    .line 413
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 409
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 417
    .end local v0    # "fname":Ljava/lang/String;
    :cond_2
    aget-object v0, v3, v2

    .line 418
    .restart local v0    # "fname":Ljava/lang/String;
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v2, v1

    .line 419
    goto :goto_2

    .line 421
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 417
    add-int/lit8 v2, v2, 0x1

    goto :goto_1
.end method


# virtual methods
.method getDifferences()Ljava/lang/String;
    .locals 2

    .prologue
    .line 447
    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortName:Ljava/lang/String;

    const-string v1, "Symb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortName:Ljava/lang/String;

    const-string v1, "ZaDb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 448
    :cond_0
    const/4 v0, 0x0

    .line 449
    :goto_0
    return-object v0

    :cond_1
    sget-object v0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->differences:Ljava/lang/String;

    goto :goto_0
.end method

.method getLongName()Ljava/lang/String;
    .locals 6

    .prologue
    .line 435
    const/4 v1, 0x0

    .line 436
    .local v1, "id":I
    sget-object v3, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortNames:[Ljava/lang/String;

    array-length v4, v3

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v4, :cond_0

    .line 442
    sget-object v2, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->longNames:[Ljava/lang/String;

    const/4 v3, 0x4

    aget-object v2, v2, v3

    :goto_1
    return-object v2

    .line 436
    :cond_0
    aget-object v0, v3, v2

    .line 437
    .local v0, "fname":Ljava/lang/String;
    iget-object v5, p0, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->shortName:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 438
    sget-object v2, Lcom/cerience/reader/cpdf/PdfFont$CPdfBase14;->longNames:[Ljava/lang/String;

    aget-object v2, v2, v1

    goto :goto_1

    .line 440
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 436
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
