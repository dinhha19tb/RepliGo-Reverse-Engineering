.class Lcom/cerience/reader/pdf/BuiltinFontTables;
.super Ljava/lang/Object;
.source "BuiltinFontTables.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/BuiltinFontTables$courierBoldObliqueWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$courierBoldWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$courierObliqueWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$courierWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaBoldObliqueWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaBoldWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaObliqueWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$symbolWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$timesBoldItalicWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$timesBoldWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$timesItalicWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$timesRomanWidths;,
        Lcom/cerience/reader/pdf/BuiltinFontTables$zapfDingbatsWidths;
    }
.end annotation


# static fields
.field private static final FoFICourBFont:I = 0x1

.field private static final FoFICourBIFont:I = 0x2

.field private static final FoFICourFont:I = 0x0

.field private static final FoFICourIFont:I = 0x3

.field private static final FoFIDingFont:I = 0xd

.field private static final FoFIHelvBFont:I = 0x5

.field private static final FoFIHelvBIFont:I = 0x6

.field private static final FoFIHelvFont:I = 0x4

.field private static final FoFIHelvIFont:I = 0x7

.field private static final FoFISymbFont:I = 0xc

.field private static final FoFITimeBFont:I = 0x9

.field private static final FoFITimeBIFont:I = 0xa

.field private static final FoFITimeFont:I = 0x8

.field private static final FoFITimeIFont:I = 0xb

.field public static final NumberBuiltinFonts:I = 0xe

.field static final fontNames:[Ljava/lang/String;

.field static final fontSubst:[I

.field static obj:Lcom/cerience/reader/pdf/BuiltinFontTables;


# instance fields
.field private fonts:[Lcom/cerience/reader/pdf/BuiltinFont;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 37
    const/4 v0, 0x0

    sput-object v0, Lcom/cerience/reader/pdf/BuiltinFontTables;->obj:Lcom/cerience/reader/pdf/BuiltinFontTables;

    .line 4305
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 4306
    const-string v2, "Courier"

    aput-object v2, v0, v1

    const-string v1, "Courier-Bold"

    aput-object v1, v0, v3

    const-string v1, "Courier-BoldOblique"

    aput-object v1, v0, v4

    const-string v1, "Courier-Oblique"

    aput-object v1, v0, v5

    const-string v1, "Helvetica"

    aput-object v1, v0, v6

    const-string v1, "Helvetica-Bold"

    aput-object v1, v0, v7

    const/4 v1, 0x6

    const-string v2, "Helvetica-BoldOblique"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 4307
    const-string v2, "Helvetica-Oblique"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Times-Roman"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Times-Bold"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Times-BoldItalic"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Times-Italic"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Symbol"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "ZapfDingbats"

    aput-object v2, v0, v1

    .line 4305
    sput-object v0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fontNames:[Ljava/lang/String;

    .line 4311
    const/16 v0, 0xc

    new-array v0, v0, [I

    aput v5, v0, v3

    aput v3, v0, v4

    aput v4, v0, v5

    aput v6, v0, v6

    const/4 v1, 0x7

    aput v1, v0, v7

    const/4 v1, 0x6

    aput v7, v0, v1

    const/4 v1, 0x7

    const/4 v2, 0x6

    aput v2, v0, v1

    const/16 v1, 0x8

    const/16 v2, 0x8

    aput v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0xb

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x9

    aput v2, v0, v1

    const/16 v1, 0xb

    const/16 v2, 0xa

    aput v2, v0, v1

    sput-object v0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fontSubst:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/16 v2, 0xe

    .line 4377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4286
    iput-object v3, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    .line 4378
    new-array v1, v2, [Lcom/cerience/reader/pdf/BuiltinFont;

    iput-object v1, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    .line 4379
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, v2, :cond_0

    .line 4382
    return-void

    .line 4380
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    aput-object v3, v1, v0

    .line 4379
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static init()V
    .locals 1

    .prologue
    .line 4374
    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFontTables;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/BuiltinFontTables;-><init>()V

    sput-object v0, Lcom/cerience/reader/pdf/BuiltinFontTables;->obj:Lcom/cerience/reader/pdf/BuiltinFontTables;

    .line 4375
    return-void
.end method


# virtual methods
.method getBuiltinFont(I)Lcom/cerience/reader/pdf/BuiltinFont;
    .locals 13
    .param p1, "index"    # I

    .prologue
    .line 4318
    iget-object v0, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    .line 4320
    packed-switch p1, :pswitch_data_0

    .line 4365
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    aget-object v0, v0, p1

    return-object v0

    .line 4322
    :pswitch_0
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Courier"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x275

    const/16 v4, -0x9d

    const/16 v5, -0x17

    const/16 v6, -0xfa

    const/16 v7, 0x2cb

    const/16 v8, 0x325

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$courierWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/4 v10, 0x3

    new-instance v11, Lcom/cerience/reader/fofi/FoFiCour;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiCour;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto :goto_0

    .line 4325
    :pswitch_1
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Courier-Bold"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x275

    const/16 v4, -0x9d

    const/16 v5, -0x71

    const/16 v6, -0xfa

    const/16 v7, 0x2ed

    const/16 v8, 0x321

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$courierBoldWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const v10, 0x40003

    new-instance v11, Lcom/cerience/reader/fofi/FoFiCourB;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiCourB;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto :goto_0

    .line 4328
    :pswitch_2
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Courier-BoldOblique"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x275

    const/16 v4, -0x9d

    const/16 v5, -0x39

    const/16 v6, -0xfa

    const/16 v7, 0x365

    const/16 v8, 0x321

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$courierBoldObliqueWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const v10, 0x40043

    new-instance v11, Lcom/cerience/reader/fofi/FoFiCourBI;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiCourBI;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto :goto_0

    .line 4331
    :pswitch_3
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Courier-Oblique"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x275

    const/16 v4, -0x9d

    const/16 v5, -0x1b

    const/16 v6, -0xfa

    const/16 v7, 0x351

    const/16 v8, 0x325

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$courierObliqueWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/16 v10, 0x43

    new-instance v11, Lcom/cerience/reader/fofi/FoFiCourI;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiCourI;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4334
    :pswitch_4
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Helvetica"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ce

    const/16 v4, -0xcf

    const/16 v5, -0xa6

    const/16 v6, -0xe1

    const/16 v7, 0x3e8

    const/16 v8, 0x3a3

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/4 v10, 0x0

    new-instance v11, Lcom/cerience/reader/fofi/FoFiHelv;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiHelv;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4337
    :pswitch_5
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Helvetica-Bold"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ce

    const/16 v4, -0xcf

    const/16 v5, -0xaa

    const/16 v6, -0xe4

    const/16 v7, 0x3eb

    const/16 v8, 0x3c2

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaBoldWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/high16 v10, 0x40000

    new-instance v11, Lcom/cerience/reader/fofi/FoFiHelvB;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiHelvB;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4340
    :pswitch_6
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Helvetica-BoldOblique"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ce

    const/16 v4, -0xcf

    const/16 v5, -0xae

    const/16 v6, -0xe4

    const/16 v7, 0x45a

    const/16 v8, 0x3c2

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaBoldObliqueWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const v10, 0x40040

    new-instance v11, Lcom/cerience/reader/fofi/FoFiHelvBI;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiHelvBI;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4343
    :pswitch_7
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Helvetica-Oblique"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ce

    const/16 v4, -0xcf

    const/16 v5, -0xaa

    const/16 v6, -0xe1

    const/16 v7, 0x45c

    const/16 v8, 0x3a3

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$helveticaObliqueWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/16 v10, 0x40

    new-instance v11, Lcom/cerience/reader/fofi/FoFiHelvI;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiHelvI;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4346
    :pswitch_8
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Times-Roman"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ab

    const/16 v4, -0xd9

    const/16 v5, -0xa8

    const/16 v6, -0xda

    const/16 v7, 0x3e8

    const/16 v8, 0x382

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$timesRomanWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/4 v10, 0x2

    new-instance v11, Lcom/cerience/reader/fofi/FoFiTime;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiTime;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4349
    :pswitch_9
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Times-Bold"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ab

    const/16 v4, -0xd9

    const/16 v5, -0xa8

    const/16 v6, -0xda

    const/16 v7, 0x3e8

    const/16 v8, 0x3a7

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$timesBoldWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const v10, 0x40002

    new-instance v11, Lcom/cerience/reader/fofi/FoFiTimeB;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiTimeB;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4352
    :pswitch_a
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Times-BoldItalic"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ab

    const/16 v4, -0xd9

    const/16 v5, -0xc8

    const/16 v6, -0xda

    const/16 v7, 0x3e4

    const/16 v8, 0x399

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$timesBoldItalicWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const v10, 0x40042

    new-instance v11, Lcom/cerience/reader/fofi/FoFiTimeBI;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiTimeBI;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4355
    :pswitch_b
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Times-Italic"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ab

    const/16 v4, -0xd9

    const/16 v5, -0xa9

    const/16 v6, -0xd9

    const/16 v7, 0x3f2

    const/16 v8, 0x373

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$timesItalicWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/16 v10, 0x42

    new-instance v11, Lcom/cerience/reader/fofi/FoFiTimeI;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiTimeI;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4358
    :pswitch_c
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "Symbol"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->symbolEncoding:[Ljava/lang/String;

    const/16 v3, 0x3f2

    const/16 v4, -0x125

    const/16 v5, -0xb4

    const/16 v6, -0x125

    const/16 v7, 0x442

    const/16 v8, 0x3f2

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$symbolWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/4 v10, 0x4

    new-instance v11, Lcom/cerience/reader/fofi/FoFiSymb;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiSymb;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4361
    :pswitch_d
    iget-object v12, p0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fonts:[Lcom/cerience/reader/pdf/BuiltinFont;

    new-instance v0, Lcom/cerience/reader/pdf/BuiltinFont;

    const-string v1, "ZapfDingbats"

    sget-object v2, Lcom/cerience/reader/pdf/FontEncodingTables;->zapfDingbatsEncoding:[Ljava/lang/String;

    const/16 v3, 0x2ee

    const/16 v4, -0x8f

    const/4 v5, -0x1

    const/16 v6, -0x8f

    const/16 v7, 0x3d5

    const/16 v8, 0x334

    invoke-static {}, Lcom/cerience/reader/pdf/BuiltinFontTables$zapfDingbatsWidths;->access$0()[Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v9

    const/4 v10, 0x4

    new-instance v11, Lcom/cerience/reader/fofi/FoFiDing;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiDing;-><init>()V

    invoke-direct/range {v0 .. v11}, Lcom/cerience/reader/pdf/BuiltinFont;-><init>(Ljava/lang/String;[Ljava/lang/String;IIIIII[Lcom/cerience/reader/pdf/BuiltinFontWidth;ILcom/cerience/reader/fofi/FoFiFontArray;)V

    aput-object v0, v12, p1

    goto/16 :goto_0

    .line 4320
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
    .end packed-switch
.end method

.method getBuiltinFontName(I)Ljava/lang/String;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 4369
    sget-object v0, Lcom/cerience/reader/pdf/BuiltinFontTables;->fontNames:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method
