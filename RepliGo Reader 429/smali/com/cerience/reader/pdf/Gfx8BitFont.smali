.class public Lcom/cerience/reader/pdf/Gfx8BitFont;
.super Lcom/cerience/reader/pdf/GfxFont;
.source "Gfx8BitFont.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;
    }
.end annotation


# static fields
.field private static final stdFontMap:[Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;


# instance fields
.field private charProcs:Lcom/cerience/reader/pdf/PDFDict;

.field private enc:[Ljava/lang/String;

.field private hasDifferences:Z

.field private hasEncoding:Z

.field private resources:Lcom/cerience/reader/pdf/PDFDict;

.field private type3FillColor:I

.field private usesMacRomanEnc:Z

.field private widths:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    .line 62
    const/16 v0, 0x33

    new-array v0, v0, [Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const/4 v1, 0x0

    .line 63
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial"

    const-string v4, "Helvetica"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 64
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial,Bold"

    const-string v4, "Helvetica-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 65
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial,BoldItalic"

    const-string v4, "Helvetica-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 66
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial,Italic"

    const-string v4, "Helvetica-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 67
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial-Bold"

    const-string v4, "Helvetica-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 68
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial-BoldItalic"

    const-string v4, "Helvetica-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 69
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial-BoldItalicMT"

    const-string v4, "Helvetica-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 70
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial-BoldMT"

    const-string v4, "Helvetica-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 71
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial-Italic"

    const-string v4, "Helvetica-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 72
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Arial-ItalicMT"

    const-string v4, "Helvetica-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 73
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "ArialMT"

    const-string v4, "Helvetica"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 74
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Courier,Bold"

    const-string v4, "Courier-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 75
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Courier,BoldItalic"

    const-string v4, "Courier-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 76
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Courier,Italic"

    const-string v4, "Courier-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 77
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew"

    const-string v4, "Courier"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 78
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew,Bold"

    const-string v4, "Courier-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 79
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew,BoldItalic"

    const-string v4, "Courier-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 80
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew,Italic"

    const-string v4, "Courier-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 81
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew-Bold"

    const-string v4, "Courier-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 82
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew-BoldItalic"

    const-string v4, "Courier-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 83
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNew-Italic"

    const-string v4, "Courier-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 84
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNewPS-BoldItalicMT"

    const-string v4, "Courier-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 85
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNewPS-BoldMT"

    const-string v4, "Courier-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 86
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNewPS-ItalicMT"

    const-string v4, "Courier-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 87
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "CourierNewPSMT"

    const-string v4, "Courier"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 88
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Helvetica,Bold"

    const-string v4, "Helvetica-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 89
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Helvetica,BoldItalic"

    const-string v4, "Helvetica-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 90
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Helvetica,Italic"

    const-string v4, "Helvetica-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 91
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Helvetica-BoldItalic"

    const-string v4, "Helvetica-BoldOblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 92
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Helvetica-Italic"

    const-string v4, "Helvetica-Oblique"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 93
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Symbol,Bold"

    const-string v4, "Symbol"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 94
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Symbol,BoldItalic"

    const-string v4, "Symbol"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 95
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "Symbol,Italic"

    const-string v4, "Symbol"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21

    .line 96
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman"

    const-string v4, "Times-Roman"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22

    .line 97
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman,Bold"

    const-string v4, "Times-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23

    .line 98
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman,BoldItalic"

    const-string v4, "Times-BoldItalic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 99
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman,Italic"

    const-string v4, "Times-Italic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 100
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman-Bold"

    const-string v4, "Times-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 101
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman-BoldItalic"

    const-string v4, "Times-BoldItalic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 102
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRoman-Italic"

    const-string v4, "Times-Italic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 103
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS"

    const-string v4, "Times-Roman"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29

    .line 104
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS-Bold"

    const-string v4, "Times-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 105
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS-BoldItalic"

    const-string v4, "Times-BoldItalic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    .line 106
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS-BoldItalicMT"

    const-string v4, "Times-BoldItalic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 107
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS-BoldMT"

    const-string v4, "Times-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 108
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS-Italic"

    const-string v4, "Times-Italic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 109
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPS-ItalicMT"

    const-string v4, "Times-Italic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    .line 110
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPSMT"

    const-string v4, "Times-Roman"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 111
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPSMT,Bold"

    const-string v4, "Times-Bold"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31

    .line 112
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPSMT,BoldItalic"

    const-string v4, "Times-BoldItalic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32

    .line 113
    new-instance v2, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    const-string v3, "TimesNewRomanPSMT,Italic"

    const-string v4, "Times-Italic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, v1

    .line 62
    sput-object v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->stdFontMap:[Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    .line 114
    return-void
.end method

.method constructor <init>()V
    .locals 2

    .prologue
    const/16 v1, 0x100

    .line 994
    invoke-direct {p0}, Lcom/cerience/reader/pdf/GfxFont;-><init>()V

    .line 117
    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    .line 124
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    .line 131
    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type3FillColor:I

    .line 994
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;ILcom/cerience/reader/pdf/PDFDict;)V
    .locals 53
    .param p1, "xref"    # Lcom/cerience/reader/pdf/XRef;
    .param p2, "idA"    # Lcom/cerience/reader/pdf/PDFRef;
    .param p3, "nameA"    # Ljava/lang/String;
    .param p4, "typeA"    # I
    .param p5, "fontDict"    # Lcom/cerience/reader/pdf/PDFDict;

    .prologue
    .line 135
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-direct {v0, v1, v2}, Lcom/cerience/reader/pdf/GfxFont;-><init>(Lcom/cerience/reader/pdf/PDFRef;Ljava/lang/String;)V

    .line 117
    const/16 v44, 0x100

    move/from16 v0, v44

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    .line 124
    const/16 v44, 0x100

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    .line 131
    const/high16 v44, -0x1000000

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->type3FillColor:I

    .line 145
    const/16 v44, 0x100

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v40, v0

    .line 147
    .local v40, "toUnicode":[I
    const/16 v44, 0x8

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v41, v0

    .line 154
    .local v41, "uBuf":[I
    move/from16 v0, p4

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    .line 158
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    move-object/from16 v44, v0

    if-eqz v44, :cond_0

    .line 159
    new-instance v32, Ljava/lang/StringBuffer;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    move-object/from16 v44, v0

    move-object/from16 v0, v32

    move-object/from16 v1, v44

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 160
    .local v32, "name2":Ljava/lang/StringBuffer;
    const/16 v23, 0x0

    .line 161
    .local v23, "i":I
    :goto_0
    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuffer;->length()I

    move-result v44

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_1d

    .line 168
    const/4 v4, 0x0

    .line 169
    .local v4, "a":I
    sget-object v44, Lcom/cerience/reader/pdf/Gfx8BitFont;->stdFontMap:[Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    move-object/from16 v0, v44

    array-length v5, v0

    .line 171
    .local v5, "b":I
    :goto_1
    sub-int v44, v5, v4

    const/16 v45, 0x1

    move/from16 v0, v44

    move/from16 v1, v45

    if-gt v0, v1, :cond_1f

    .line 179
    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v44

    sget-object v45, Lcom/cerience/reader/pdf/Gfx8BitFont;->stdFontMap:[Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    aget-object v45, v45, v4

    move-object/from16 v0, v45

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;->altName:Ljava/lang/String;

    move-object/from16 v45, v0

    invoke-virtual/range {v44 .. v45}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v44

    if-eqz v44, :cond_0

    .line 180
    sget-object v44, Lcom/cerience/reader/pdf/Gfx8BitFont;->stdFontMap:[Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    aget-object v44, v44, v4

    move-object/from16 v0, v44

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;->properName:Ljava/lang/String;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    .line 185
    .end local v4    # "a":I
    .end local v5    # "b":I
    .end local v23    # "i":I
    .end local v32    # "name2":Ljava/lang/StringBuffer;
    :cond_0
    const/4 v9, 0x0

    .line 186
    .local v9, "builtinFont":Lcom/cerience/reader/pdf/BuiltinFont;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    move-object/from16 v44, v0

    if-eqz v44, :cond_1

    .line 187
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_2
    const/16 v44, 0xe

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_21

    .line 196
    .end local v23    # "i":I
    :cond_1
    :goto_3
    if-eqz v9, :cond_23

    .line 197
    iget-short v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->ascent:S

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->ascent:I

    .line 198
    iget-short v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->descent:S

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->descent:I

    .line 199
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x0

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 200
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x1

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 201
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x2

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 202
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x3

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 209
    iget v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->flags:I

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    .line 219
    :goto_4
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/Gfx8BitFont;->readFontDescriptor(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/PDFDict;)V

    .line 223
    if-eqz v9, :cond_2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    if-nez v44, :cond_2

    .line 224
    iget-short v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->ascent:S

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->ascent:I

    .line 225
    iget-short v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->descent:S

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->descent:I

    .line 226
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x0

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 227
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x1

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 228
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x2

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 229
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->bbox:[S

    move-object/from16 v46, v0

    const/16 v47, 0x3

    aget-short v46, v46, v47

    move/from16 v0, v46

    int-to-float v0, v0

    move/from16 v46, v0

    aput v46, v44, v45

    .line 239
    :cond_2
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v46, v0

    const/16 v47, 0x3

    const/high16 v48, 0x3f800000    # 1.0f

    aput v48, v46, v47

    aput v48, v44, v45

    .line 240
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v46, v0

    const/16 v47, 0x2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v48, v0

    const/16 v49, 0x4

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v50, v0

    const/16 v51, 0x5

    const/16 v52, 0x0

    aput v52, v50, v51

    aput v52, v48, v49

    aput v52, v46, v47

    aput v52, v44, v45

    .line 241
    const-string v44, "/FontMatrix"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    .local v33, "obj1":Ljava/lang/Object;
    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v44, v0

    if-eqz v44, :cond_3

    .line 242
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_5
    const/16 v44, 0x6

    move/from16 v0, v23

    move/from16 v1, v44

    if-ge v0, v1, :cond_3

    move-object/from16 v44, v33

    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v44

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_24

    .line 250
    .end local v23    # "i":I
    :cond_3
    const/16 v44, 0x0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    .line 251
    const/16 v44, 0x0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    .line 252
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x5

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_8

    .line 253
    const/16 v44, 0x100

    move/from16 v0, v44

    new-array v0, v0, [Lcom/cerience/reader/render/GlyphObj;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    .line 254
    const/16 v44, 0x100

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcType:[I

    .line 255
    const-string v44, "/FontBBox"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v44, v0

    if-eqz v44, :cond_7

    .line 256
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_6
    const/16 v44, 0x4

    move/from16 v0, v23

    move/from16 v1, v44

    if-ge v0, v1, :cond_4

    move-object/from16 v44, v33

    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v44

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_26

    .line 262
    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget v44, v44, v45

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v45, v0

    const/16 v46, 0x0

    aget v45, v45, v46

    cmpg-float v44, v44, v45

    if-gez v44, :cond_5

    .line 263
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    aget v38, v44, v45

    .line 264
    .local v38, "temp0":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v46, v0

    const/16 v47, 0x2

    aget v46, v46, v47

    aput v46, v44, v45

    .line 265
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aput v38, v44, v45

    .line 267
    .end local v38    # "temp0":F
    :cond_5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aget v44, v44, v45

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v45, v0

    const/16 v46, 0x1

    aget v45, v45, v46

    cmpg-float v44, v44, v45

    if-gez v44, :cond_6

    .line 268
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    aget v39, v44, v45

    .line 269
    .local v39, "temp1":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v46, v0

    const/16 v47, 0x3

    aget v46, v46, v47

    aput v46, v44, v45

    .line 270
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aput v39, v44, v45

    .line 273
    .end local v39    # "temp1":F
    :cond_6
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpg-float v44, v44, v45

    if-gtz v44, :cond_7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpg-float v44, v44, v45

    if-gtz v44, :cond_7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget v44, v44, v45

    const/high16 v45, 0x447a0000    # 1000.0f

    cmpl-float v44, v44, v45

    if-nez v44, :cond_7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aget v44, v44, v45

    const/high16 v45, 0x447a0000    # 1000.0f

    cmpl-float v44, v44, v45

    if-nez v44, :cond_7

    .line 274
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpl-float v44, v44, v45

    if-eqz v44, :cond_7

    .line 277
    const/high16 v44, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v45, v0

    const/16 v46, 0x3

    aget v45, v45, v46

    div-float v44, v44, v45

    invoke-static/range {v44 .. v44}, Ljava/lang/Math;->abs(F)F

    move-result v20

    .line 278
    .local v20, "h":F
    const/high16 v44, 0x3f800000    # 1.0f

    cmpl-float v44, v20, v44

    if-lez v44, :cond_28

    .line 279
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    move/from16 v0, v20

    neg-float v0, v0

    move/from16 v46, v0

    const/high16 v47, 0x40400000    # 3.0f

    div-float v46, v46, v47

    aput v46, v44, v45

    .line 280
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aput v20, v44, v45

    .line 281
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aput v20, v44, v45

    .line 291
    .end local v20    # "h":F
    .end local v23    # "i":I
    :cond_7
    :goto_7
    const-string v44, "/CharProcs"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v44, v0

    if-eqz v44, :cond_29

    .line 292
    check-cast v33, Lcom/cerience/reader/pdf/PDFDict;

    .end local v33    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v33

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    .line 297
    :goto_8
    const-string v44, "/Resources"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    .restart local v33    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v44, v0

    if-eqz v44, :cond_8

    move-object/from16 v44, v33

    .line 298
    check-cast v44, Lcom/cerience/reader/pdf/PDFDict;

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    .line 317
    :cond_8
    const/16 v44, 0x0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 318
    const/16 v44, 0x0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    .line 319
    const/4 v6, 0x0

    .line 320
    .local v6, "baseEnc":[Ljava/lang/String;
    const/4 v7, 0x0

    .line 321
    .local v7, "baseEncFromFontFile":Z
    const-string v44, "/Encoding"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    .line 322
    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v44, v0

    if-eqz v44, :cond_2c

    move-object/from16 v44, v33

    .line 323
    check-cast v44, Lcom/cerience/reader/pdf/PDFDict;

    const-string v45, "/BaseEncoding"

    invoke-virtual/range {v44 .. v45}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v34

    .line 324
    .local v34, "obj2":Ljava/lang/Object;
    const-string v44, "/MacRomanEncoding"

    move-object/from16 v0, v34

    move-object/from16 v1, v44

    if-ne v0, v1, :cond_2a

    .line 325
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 326
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    .line 327
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->macRomanEncoding:[Ljava/lang/String;

    .line 350
    .end local v34    # "obj2":Ljava/lang/Object;
    :cond_9
    :goto_9
    const/4 v8, 0x0

    .line 351
    .local v8, "buf":[B
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x2

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_30

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    if-nez v44, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    if-eqz v44, :cond_30

    .line 353
    :cond_a
    const/4 v15, 0x0

    .line 354
    .local v15, "ffT1":Lcom/cerience/reader/fofi/FoFiType1;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    if-eqz v44, :cond_2f

    .line 355
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    invoke-static/range {v44 .. v44}, Lcom/cerience/reader/fofi/FoFiType1;->load(Ljava/lang/String;)Lcom/cerience/reader/fofi/FoFiType1;

    move-result-object v15

    .line 363
    :cond_b
    :goto_a
    if-eqz v15, :cond_d

    .line 364
    invoke-virtual {v15}, Lcom/cerience/reader/fofi/FoFiType1;->getName()Ljava/lang/String;

    move-result-object v44

    if-eqz v44, :cond_c

    iget-object v0, v15, Lcom/cerience/reader/fofi/FoFiType1;->charToGlyphTable:[I

    move-object/from16 v44, v0

    if-eqz v44, :cond_c

    .line 365
    iget-object v0, v15, Lcom/cerience/reader/fofi/FoFiType1;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphPaths:[Landroid/graphics/Path;

    .line 366
    iget-object v0, v15, Lcom/cerience/reader/fofi/FoFiType1;->glyphPathLoaded:[Z

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphPathLoaded:[Z

    .line 367
    iget-object v0, v15, Lcom/cerience/reader/fofi/FoFiType1;->charToGlyphTable:[I

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    array-length v0, v0

    move/from16 v44, v0

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->charToGlyphTable:[I

    .line 368
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charToGlyphTable:[I

    move-object/from16 v44, v0

    const/16 v45, 0x0

    iget-object v0, v15, Lcom/cerience/reader/fofi/FoFiType1;->charToGlyphTable:[I

    move-object/from16 v46, v0

    const/16 v47, 0x0

    iget-object v0, v15, Lcom/cerience/reader/fofi/FoFiType1;->charToGlyphTable:[I

    move-object/from16 v48, v0

    move-object/from16 v0, v48

    array-length v0, v0

    move/from16 v48, v0

    invoke-static/range {v44 .. v48}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 369
    invoke-virtual {v15}, Lcom/cerience/reader/fofi/FoFiType1;->getName()Ljava/lang/String;

    move-result-object v44

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontName:Ljava/lang/String;

    .line 371
    :cond_c
    if-nez v6, :cond_d

    .line 372
    invoke-virtual {v15}, Lcom/cerience/reader/fofi/FoFiType1;->getEncoding()[Ljava/lang/String;

    move-result-object v6

    .line 373
    const/4 v7, 0x1

    .line 376
    :cond_d
    move-object/from16 v0, p0

    iput-object v15, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    .line 407
    .end local v15    # "ffT1":Lcom/cerience/reader/fofi/FoFiType1;
    :cond_e
    :goto_b
    if-nez v6, :cond_f

    .line 408
    if-eqz v9, :cond_36

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    if-nez v44, :cond_36

    .line 409
    iget-object v6, v9, Lcom/cerience/reader/pdf/BuiltinFont;->defaultBaseEnc:[Ljava/lang/String;

    .line 410
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 419
    :cond_f
    :goto_c
    const/16 v23, 0x0

    .restart local v23    # "i":I
    :goto_d
    const/16 v44, 0x100

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_38

    .line 427
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x3

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_11

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    if-nez v44, :cond_10

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    if-eqz v44, :cond_11

    .line 428
    :cond_10
    if-eqz v7, :cond_11

    .line 429
    const/16 v23, 0x0

    :goto_e
    const/16 v44, 0x100

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_39

    .line 437
    :cond_11
    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFDict;

    move/from16 v44, v0

    if-eqz v44, :cond_12

    .line 438
    check-cast v33, Lcom/cerience/reader/pdf/PDFDict;

    .end local v33    # "obj1":Ljava/lang/Object;
    const-string v44, "/Differences"

    move-object/from16 v0, v33

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v34

    .line 439
    .restart local v34    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v34

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v44, v0

    if-eqz v44, :cond_12

    .line 440
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 441
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasDifferences:Z

    .line 442
    const/4 v11, 0x0

    .line 443
    .local v11, "code":I
    const/16 v23, 0x0

    :goto_f
    move-object/from16 v44, v34

    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v44

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_3b

    .line 464
    .end local v11    # "code":I
    .end local v34    # "obj2":Ljava/lang/Object;
    :cond_12
    const/16 v22, 0x0

    .local v22, "hex":Z
    move/from16 v28, v22

    .line 465
    .local v28, "missing":I
    const/4 v11, 0x0

    .end local v28    # "missing":I
    .restart local v11    # "code":I
    :goto_10
    const/16 v44, 0x100

    move/from16 v0, v44

    if-lt v11, v0, :cond_3f

    .line 499
    if-eqz v28, :cond_52

    sget-object v44, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GlobalParams;->getMapNumericCharNames()Z

    move-result v44

    if-eqz v44, :cond_52

    .line 500
    const/4 v11, 0x0

    :goto_11
    const/16 v44, 0x100

    move/from16 v0, v44

    if-lt v11, v0, :cond_4b

    .line 544
    :cond_13
    invoke-static/range {v40 .. v40}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->make8BitToUnicode([I)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v44

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 550
    const/16 v44, 0x8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-object/from16 v45, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move/from16 v2, v44

    move-object/from16 v3, v45

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/Gfx8BitFont;->readToUnicodeCMap(Lcom/cerience/reader/pdf/PDFDict;ILcom/cerience/reader/pdf/CharCodeToUnicode;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 553
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    move-object/from16 v44, v0

    if-eqz v44, :cond_14

    .line 554
    sget-object v44, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    move-object/from16 v45, v0

    invoke-virtual/range {v44 .. v45}, Lcom/cerience/reader/pdf/GlobalParams;->getUnicodeToUnicode(Ljava/lang/String;)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v42

    .local v42, "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    if-eqz v42, :cond_14

    .line 555
    const/16 v44, 0x100

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v40, v0

    .line 556
    const/16 v23, 0x0

    :goto_12
    const/16 v44, 0x100

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_54

    .line 559
    invoke-static/range {v40 .. v40}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->make8BitToUnicode([I)Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-result-object v13

    .line 560
    .local v13, "ctu2":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    const/16 v23, 0x0

    :goto_13
    const/16 v44, 0x100

    move/from16 v0, v23

    move/from16 v1, v44

    if-lt v0, v1, :cond_55

    .line 569
    move-object/from16 v0, p0

    iput-object v13, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 575
    .end local v13    # "ctu2":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .end local v42    # "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_14
    const/4 v11, 0x0

    :goto_14
    const/16 v44, 0x100

    move/from16 v0, v44

    if-lt v11, v0, :cond_57

    .line 580
    const-string v44, "/FirstChar"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    .line 581
    .restart local v33    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v33

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v44, v0

    if-eqz v44, :cond_58

    check-cast v33, Ljava/lang/Integer;

    .end local v33    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v33 .. v33}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .line 582
    .local v17, "firstChar":I
    :goto_15
    if-ltz v17, :cond_15

    const/16 v44, 0xff

    move/from16 v0, v17

    move/from16 v1, v44

    if-le v0, v1, :cond_16

    .line 583
    :cond_15
    const/16 v17, 0x0

    .line 585
    :cond_16
    const-string v44, "/LastChar"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    .line 586
    .restart local v33    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v33

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v44, v0

    if-eqz v44, :cond_59

    check-cast v33, Ljava/lang/Integer;

    .end local v33    # "obj1":Ljava/lang/Object;
    invoke-virtual/range {v33 .. v33}, Ljava/lang/Integer;->intValue()I

    move-result v25

    .line 587
    .local v25, "lastChar":I
    :goto_16
    if-ltz v25, :cond_17

    const/16 v44, 0xff

    move/from16 v0, v25

    move/from16 v1, v44

    if-le v0, v1, :cond_18

    .line 588
    :cond_17
    const/16 v25, 0xff

    .line 590
    :cond_18
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x5

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_5a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    aget v44, v44, v45

    const/high16 v45, 0x447a0000    # 1000.0f

    mul-float v44, v44, v45

    :goto_17
    move/from16 v0, v44

    float-to-double v0, v0

    move-wide/from16 v29, v0

    .line 591
    .local v29, "mul":D
    const-string v44, "/Widths"

    move-object/from16 v0, p5

    move-object/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v33

    .restart local v33    # "obj1":Ljava/lang/Object;
    move-object/from16 v0, v33

    instance-of v0, v0, Lcom/cerience/reader/pdf/PDFArray;

    move/from16 v44, v0

    if-eqz v44, :cond_5d

    .line 592
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    move/from16 v44, v0

    or-int/lit8 v44, v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    move-object/from16 v44, v33

    .line 593
    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v44

    sub-int v45, v25, v17

    add-int/lit8 v45, v45, 0x1

    move/from16 v0, v44

    move/from16 v1, v45

    if-ge v0, v1, :cond_19

    move-object/from16 v44, v33

    .line 594
    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFArray;->getLength()I

    move-result v44

    add-int v44, v44, v17

    add-int/lit8 v25, v44, -0x1

    .line 596
    :cond_19
    move/from16 v11, v17

    :goto_18
    move/from16 v0, v25

    if-le v11, v0, :cond_5b

    .line 650
    :cond_1a
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    if-nez v44, :cond_1b

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x5

    move/from16 v0, v44

    move/from16 v1, v45

    if-eq v0, v1, :cond_1b

    .line 651
    if-eqz v9, :cond_1b

    .line 652
    iget-object v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->baseTrueTypeFont:Lcom/cerience/reader/fofi/FoFiTrueType;

    .line 654
    if-eqz v9, :cond_1b

    .line 655
    iget v0, v9, Lcom/cerience/reader/pdf/BuiltinFont;->flags:I

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    .line 659
    :cond_1b
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x5

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_1c

    .line 661
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpl-float v44, v44, v45

    if-nez v44, :cond_1c

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpl-float v44, v44, v45

    if-nez v44, :cond_1c

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpl-float v44, v44, v45

    if-nez v44, :cond_1c

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpl-float v44, v44, v45

    if-nez v44, :cond_1c

    .line 663
    const/16 v27, 0x0

    .line 664
    .local v27, "maxHeight":F
    const/16 v44, 0x1

    move/from16 v0, v44

    new-array v0, v0, [C

    move-object/from16 v19, v0

    .line 665
    .local v19, "glyphBuf":[C
    const/16 v18, 0x0

    .local v18, "glyph":C
    :goto_19
    const/16 v44, 0x100

    move/from16 v0, v18

    move/from16 v1, v44

    if-lt v0, v1, :cond_67

    .line 683
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    const/high16 v46, 0x3fc00000    # 1.5f

    mul-float v46, v46, v27

    aput v46, v44, v45

    .line 684
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aget v44, v44, v45

    const/16 v45, 0x0

    cmpl-float v44, v44, v45

    if-lez v44, :cond_1c

    .line 685
    const/high16 v44, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v45, v0

    const/16 v46, 0x3

    aget v45, v45, v46

    div-float v21, v44, v45

    .line 686
    .local v21, "height":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aget v44, v44, v45

    cmpl-float v44, v21, v44

    if-lez v44, :cond_1c

    .line 687
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    aput v21, v44, v45

    .line 692
    .end local v18    # "glyph":C
    .end local v19    # "glyphBuf":[C
    .end local v21    # "height":F
    .end local v27    # "maxHeight":F
    :cond_1c
    return-void

    .line 162
    .end local v6    # "baseEnc":[Ljava/lang/String;
    .end local v7    # "baseEncFromFontFile":Z
    .end local v8    # "buf":[B
    .end local v9    # "builtinFont":Lcom/cerience/reader/pdf/BuiltinFont;
    .end local v11    # "code":I
    .end local v17    # "firstChar":I
    .end local v22    # "hex":Z
    .end local v25    # "lastChar":I
    .end local v29    # "mul":D
    .end local v33    # "obj1":Ljava/lang/Object;
    .restart local v32    # "name2":Ljava/lang/StringBuffer;
    :cond_1d
    move-object/from16 v0, v32

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v44

    const/16 v45, 0x20

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_1e

    .line 163
    move-object/from16 v0, v32

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;

    goto/16 :goto_0

    .line 165
    :cond_1e
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_0

    .line 172
    .restart local v4    # "a":I
    .restart local v5    # "b":I
    :cond_1f
    add-int v44, v4, v5

    div-int/lit8 v26, v44, 0x2

    .line 173
    .local v26, "m":I
    invoke-virtual/range {v32 .. v32}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v44

    sget-object v45, Lcom/cerience/reader/pdf/Gfx8BitFont;->stdFontMap:[Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;

    aget-object v45, v45, v26

    move-object/from16 v0, v45

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont$StdFontMapEntry;->altName:Ljava/lang/String;

    move-object/from16 v45, v0

    invoke-virtual/range {v44 .. v45}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v44

    if-ltz v44, :cond_20

    .line 174
    move/from16 v4, v26

    .line 175
    goto/16 :goto_1

    .line 176
    :cond_20
    move/from16 v5, v26

    goto/16 :goto_1

    .line 188
    .end local v4    # "a":I
    .end local v5    # "b":I
    .end local v26    # "m":I
    .end local v32    # "name2":Ljava/lang/StringBuffer;
    .restart local v9    # "builtinFont":Lcom/cerience/reader/pdf/BuiltinFont;
    :cond_21
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->name:Ljava/lang/String;

    move-object/from16 v44, v0

    sget-object v45, Lcom/cerience/reader/pdf/BuiltinFontTables;->obj:Lcom/cerience/reader/pdf/BuiltinFontTables;

    move-object/from16 v0, v45

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/BuiltinFontTables;->getBuiltinFontName(I)Ljava/lang/String;

    move-result-object v45

    invoke-virtual/range {v44 .. v45}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v44

    if-eqz v44, :cond_22

    .line 189
    sget-object v44, Lcom/cerience/reader/pdf/BuiltinFontTables;->obj:Lcom/cerience/reader/pdf/BuiltinFontTables;

    move-object/from16 v0, v44

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/BuiltinFontTables;->getBuiltinFont(I)Lcom/cerience/reader/pdf/BuiltinFont;

    move-result-object v9

    .line 190
    goto/16 :goto_3

    .line 187
    :cond_22
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_2

    .line 211
    .end local v23    # "i":I
    :cond_23
    const/16 v44, 0x3b6

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->ascent:I

    .line 213
    const/16 v44, -0x15e

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->descent:I

    .line 215
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v46, v0

    const/16 v47, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v48, v0

    const/16 v49, 0x2

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v50, v0

    const/16 v51, 0x3

    const/16 v52, 0x0

    aput v52, v50, v51

    aput v52, v48, v49

    aput v52, v46, v47

    aput v52, v44, v45

    goto/16 :goto_4

    .restart local v23    # "i":I
    .restart local v33    # "obj1":Ljava/lang/Object;
    :cond_24
    move-object/from16 v44, v33

    .line 243
    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, v44

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v34

    .restart local v34    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v34

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v44, v0

    if-eqz v44, :cond_25

    .line 244
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontMat:[F

    move-object/from16 v44, v0

    check-cast v34, Ljava/lang/Number;

    .end local v34    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v34 .. v34}, Ljava/lang/Number;->floatValue()F

    move-result v45

    aput v45, v44, v23

    .line 242
    :cond_25
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_5

    :cond_26
    move-object/from16 v44, v33

    .line 257
    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, v44

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v34

    .restart local v34    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v34

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v44, v0

    if-eqz v44, :cond_27

    .line 258
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    check-cast v34, Ljava/lang/Number;

    .end local v34    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v34 .. v34}, Ljava/lang/Number;->floatValue()F

    move-result v45

    aput v45, v44, v23

    .line 256
    :cond_27
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_6

    .line 284
    .restart local v20    # "h":F
    :cond_28
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x1

    const/high16 v46, -0x3dfc0000    # -33.0f

    aput v46, v44, v45

    .line 285
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x2

    const/high16 v46, 0x42c80000    # 100.0f

    aput v46, v44, v45

    .line 286
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontBBox:[F

    move-object/from16 v44, v0

    const/16 v45, 0x3

    const/high16 v46, 0x42c80000    # 100.0f

    aput v46, v44, v45

    goto/16 :goto_7

    .line 294
    .end local v20    # "h":F
    .end local v23    # "i":I
    :cond_29
    const/16 v44, -0x1

    const-string v45, "Missing or invalid CharProcs dictionary in Type 3 font"

    invoke-static/range {v44 .. v45}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto/16 :goto_8

    .line 328
    .restart local v6    # "baseEnc":[Ljava/lang/String;
    .restart local v7    # "baseEncFromFontFile":Z
    .restart local v34    # "obj2":Ljava/lang/Object;
    :cond_2a
    const-string v44, "/MacExpertEncoding"

    move-object/from16 v0, v34

    move-object/from16 v1, v44

    if-ne v0, v1, :cond_2b

    .line 329
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 330
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->macExpertEncoding:[Ljava/lang/String;

    .line 331
    goto/16 :goto_9

    :cond_2b
    const-string v44, "/WinAnsiEncoding"

    move-object/from16 v0, v34

    move-object/from16 v1, v44

    if-ne v0, v1, :cond_9

    .line 332
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 333
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->winAnsiEncoding:[Ljava/lang/String;

    .line 335
    goto/16 :goto_9

    .end local v34    # "obj2":Ljava/lang/Object;
    :cond_2c
    const-string v44, "/MacRomanEncoding"

    move-object/from16 v0, v33

    move-object/from16 v1, v44

    if-ne v0, v1, :cond_2d

    .line 336
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 337
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    .line 338
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->macRomanEncoding:[Ljava/lang/String;

    .line 339
    goto/16 :goto_9

    :cond_2d
    const-string v44, "/MacExpertEncoding"

    move-object/from16 v0, v33

    move-object/from16 v1, v44

    if-ne v0, v1, :cond_2e

    .line 340
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 341
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->macExpertEncoding:[Ljava/lang/String;

    .line 342
    goto/16 :goto_9

    :cond_2e
    const-string v44, "/WinAnsiEncoding"

    move-object/from16 v0, v33

    move-object/from16 v1, v44

    if-ne v0, v1, :cond_9

    .line 343
    const/16 v44, 0x1

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput-boolean v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 344
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->winAnsiEncoding:[Ljava/lang/String;

    goto/16 :goto_9

    .line 358
    .restart local v8    # "buf":[B
    .restart local v15    # "ffT1":Lcom/cerience/reader/fofi/FoFiType1;
    :cond_2f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v44

    move-object/from16 v0, p1

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v15

    .end local v15    # "ffT1":Lcom/cerience/reader/fofi/FoFiType1;
    check-cast v15, Lcom/cerience/reader/fofi/FoFiType1;

    .restart local v15    # "ffT1":Lcom/cerience/reader/fofi/FoFiType1;
    if-nez v15, :cond_b

    .line 359
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v44, v0

    invoke-static/range {v44 .. v44}, Lcom/cerience/reader/fofi/FoFiBase;->readEmbFontFile(Lcom/cerience/reader/pdf/PDFStream;)[B

    move-result-object v8

    .line 360
    array-length v0, v8

    move/from16 v44, v0

    move/from16 v0, v44

    invoke-static {v8, v0}, Lcom/cerience/reader/fofi/FoFiType1;->make([BI)Lcom/cerience/reader/fofi/FoFiType1;

    move-result-object v15

    goto/16 :goto_a

    .line 377
    .end local v15    # "ffT1":Lcom/cerience/reader/fofi/FoFiType1;
    :cond_30
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x3

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_e

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    if-nez v44, :cond_31

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    if-eqz v44, :cond_e

    .line 379
    :cond_31
    const/16 v16, 0x0

    .line 380
    .local v16, "ffT1C":Lcom/cerience/reader/fofi/FoFiType1C;
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    if-eqz v44, :cond_35

    .line 381
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->extFontFile:Ljava/lang/String;

    move-object/from16 v44, v0

    invoke-static/range {v44 .. v44}, Lcom/cerience/reader/fofi/FoFiType1C;->load(Ljava/lang/String;)Lcom/cerience/reader/fofi/FoFiType1C;

    move-result-object v16

    .line 389
    :cond_32
    :goto_1a
    if-eqz v16, :cond_34

    .line 390
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->getName()Ljava/lang/String;

    move-result-object v44

    if-eqz v44, :cond_33

    .line 391
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPaths:[Landroid/graphics/Path;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphPaths:[Landroid/graphics/Path;

    .line 392
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPathLoaded:[Z

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphPathLoaded:[Z

    .line 393
    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1C;->charToGlyphTable:[I

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    array-length v0, v0

    move/from16 v44, v0

    move/from16 v0, v44

    new-array v0, v0, [I

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->charToGlyphTable:[I

    .line 394
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charToGlyphTable:[I

    move-object/from16 v44, v0

    const/16 v45, 0x0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1C;->charToGlyphTable:[I

    move-object/from16 v46, v0

    const/16 v47, 0x0

    move-object/from16 v0, v16

    iget-object v0, v0, Lcom/cerience/reader/fofi/FoFiType1C;->charToGlyphTable:[I

    move-object/from16 v48, v0

    move-object/from16 v0, v48

    array-length v0, v0

    move/from16 v48, v0

    invoke-static/range {v44 .. v48}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 395
    move-object/from16 v0, v16

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiType1C;->glyphBoxHeight:F

    move/from16 v44, v0

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphBoxHeight:F

    .line 396
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->getName()Ljava/lang/String;

    move-result-object v44

    move-object/from16 v0, v44

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontName:Ljava/lang/String;

    .line 398
    :cond_33
    if-nez v6, :cond_34

    .line 399
    invoke-virtual/range {v16 .. v16}, Lcom/cerience/reader/fofi/FoFiType1C;->getEncoding()[Ljava/lang/String;

    move-result-object v6

    .line 400
    const/4 v7, 0x1

    .line 403
    :cond_34
    move-object/from16 v0, v16

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->fontFile:Lcom/cerience/reader/fofi/FoFiBase;

    goto/16 :goto_b

    .line 384
    :cond_35
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontID:Lcom/cerience/reader/pdf/PDFRef;

    move-object/from16 v44, v0

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/PDFRef;->getNum()I

    move-result v44

    move-object/from16 v0, p1

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/XRef;->objCacheGet(I)Ljava/lang/Object;

    move-result-object v16

    .end local v16    # "ffT1C":Lcom/cerience/reader/fofi/FoFiType1C;
    check-cast v16, Lcom/cerience/reader/fofi/FoFiType1C;

    .restart local v16    # "ffT1C":Lcom/cerience/reader/fofi/FoFiType1C;
    if-nez v16, :cond_32

    .line 385
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    move-object/from16 v44, v0

    invoke-static/range {v44 .. v44}, Lcom/cerience/reader/fofi/FoFiBase;->readEmbFontFile(Lcom/cerience/reader/pdf/PDFStream;)[B

    move-result-object v8

    .line 386
    array-length v0, v8

    move/from16 v44, v0

    move/from16 v0, v44

    invoke-static {v8, v0}, Lcom/cerience/reader/fofi/FoFiType1C;->make([BI)Lcom/cerience/reader/fofi/FoFiType1C;

    move-result-object v16

    goto/16 :goto_1a

    .line 411
    .end local v16    # "ffT1C":Lcom/cerience/reader/fofi/FoFiType1C;
    :cond_36
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type:I

    move/from16 v44, v0

    const/16 v45, 0x6

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_37

    .line 412
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->winAnsiEncoding:[Ljava/lang/String;

    .line 413
    goto/16 :goto_c

    .line 414
    :cond_37
    sget-object v6, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    goto/16 :goto_c

    .line 420
    .restart local v23    # "i":I
    :cond_38
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v45, v6, v23

    aput-object v45, v44, v23

    .line 419
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_d

    .line 430
    :cond_39
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v44, v44, v23

    if-nez v44, :cond_3a

    sget-object v44, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    aget-object v44, v44, v23

    if-eqz v44, :cond_3a

    .line 431
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    sget-object v45, Lcom/cerience/reader/pdf/FontEncodingTables;->standardEncoding:[Ljava/lang/String;

    aget-object v45, v45, v23

    aput-object v45, v44, v23

    .line 429
    :cond_3a
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_e

    .end local v33    # "obj1":Ljava/lang/Object;
    .restart local v11    # "code":I
    .restart local v34    # "obj2":Ljava/lang/Object;
    :cond_3b
    move-object/from16 v44, v34

    .line 444
    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    move-object/from16 v0, v44

    move/from16 v1, v23

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v35

    .line 445
    .local v35, "obj3":Ljava/lang/Object;
    move-object/from16 v0, v35

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v44, v0

    if-eqz v44, :cond_3c

    .line 446
    check-cast v35, Ljava/lang/Integer;

    .end local v35    # "obj3":Ljava/lang/Object;
    invoke-virtual/range {v35 .. v35}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 443
    :goto_1b
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_f

    .line 447
    .restart local v35    # "obj3":Ljava/lang/Object;
    :cond_3c
    move-object/from16 v0, v35

    instance-of v0, v0, Ljava/lang/String;

    move/from16 v44, v0

    if-eqz v44, :cond_3e

    move-object/from16 v44, v35

    .line 448
    check-cast v44, Ljava/lang/String;

    const-string v45, "/"

    invoke-virtual/range {v44 .. v45}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v44

    if-eqz v44, :cond_3e

    .line 449
    if-ltz v11, :cond_3d

    const/16 v44, 0x100

    move/from16 v0, v44

    if-ge v11, v0, :cond_3d

    .line 450
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    check-cast v35, Ljava/lang/String;

    .end local v35    # "obj3":Ljava/lang/Object;
    const/16 v45, 0x1

    move-object/from16 v0, v35

    move/from16 v1, v45

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v45

    aput-object v45, v44, v11

    .line 452
    :cond_3d
    add-int/lit8 v11, v11, 0x1

    .line 453
    goto :goto_1b

    .line 454
    .restart local v35    # "obj3":Ljava/lang/Object;
    :cond_3e
    const/16 v44, -0x1

    const-string v45, "Wrong type in font encoding resource differences"

    invoke-static/range {v44 .. v45}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_1b

    .line 466
    .end local v34    # "obj2":Ljava/lang/Object;
    .end local v35    # "obj3":Ljava/lang/Object;
    .restart local v22    # "hex":Z
    :cond_3f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v10, v44, v11

    .local v10, "charName":Ljava/lang/String;
    if-eqz v10, :cond_4a

    .line 468
    sget-object v44, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    move-object/from16 v0, v44

    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/GlobalParams;->mapNameToUnicode(Ljava/lang/String;)I

    move-result v44

    .line 467
    aput v44, v40, v11

    if-nez v44, :cond_49

    .line 469
    const-string v44, ".notdef"

    move-object/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v44

    if-nez v44, :cond_49

    .line 473
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v44

    const/16 v45, 0x3

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_43

    .line 474
    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isalpha(C)Z

    move-result v44

    if-eqz v44, :cond_43

    .line 475
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_43

    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_43

    .line 476
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x61

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_40

    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x66

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 477
    :cond_40
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x41

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_41

    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x46

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 478
    :cond_41
    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x61

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_42

    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x66

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 479
    :cond_42
    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x41

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_43

    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x46

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 480
    :cond_43
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v44

    const/16 v45, 0x2

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_48

    .line 481
    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_48

    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_48

    .line 482
    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x61

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_44

    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x66

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 483
    :cond_44
    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x41

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_45

    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x46

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 484
    :cond_45
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x61

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_46

    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x66

    move/from16 v0, v44

    move/from16 v1, v45

    if-le v0, v1, :cond_47

    .line 485
    :cond_46
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x41

    move/from16 v0, v44

    move/from16 v1, v45

    if-lt v0, v1, :cond_48

    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    const/16 v45, 0x46

    move/from16 v0, v44

    move/from16 v1, v45

    if-gt v0, v1, :cond_48

    .line 486
    :cond_47
    const/16 v22, 0x1

    .line 488
    :cond_48
    const/16 v28, 0x1

    .line 465
    :cond_49
    :goto_1c
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_10

    .line 491
    :cond_4a
    const/16 v44, 0x0

    aput v44, v40, v11

    goto :goto_1c

    .line 501
    .end local v10    # "charName":Ljava/lang/String;
    :cond_4b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v10, v44, v11

    .restart local v10    # "charName":Ljava/lang/String;
    if-eqz v10, :cond_4d

    .line 502
    aget v44, v40, v11

    if-nez v44, :cond_4d

    .line 503
    const-string v44, ".notdef"

    move-object/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v44

    if-nez v44, :cond_4d

    .line 504
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v31

    .line 505
    .local v31, "n":I
    const/4 v12, -0x1

    .line 506
    .local v12, "code2":I
    if-eqz v22, :cond_4e

    const/16 v44, 0x3

    move/from16 v0, v31

    move/from16 v1, v44

    if-ne v0, v1, :cond_4e

    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isalpha(C)Z

    move-result v44

    if-eqz v44, :cond_4e

    .line 507
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_4e

    .line 508
    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_4e

    .line 509
    const/16 v44, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v10, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->parseHexInt(Ljava/lang/String;I)I

    move-result v12

    .line 527
    :cond_4c
    :goto_1d
    if-ltz v12, :cond_4d

    const/16 v44, 0xff

    move/from16 v0, v44

    if-gt v12, v0, :cond_4d

    .line 528
    aput v12, v40, v11

    .line 500
    .end local v12    # "code2":I
    .end local v31    # "n":I
    :cond_4d
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_11

    .line 510
    .restart local v12    # "code2":I
    .restart local v31    # "n":I
    :cond_4e
    if-eqz v22, :cond_4f

    const/16 v44, 0x2

    move/from16 v0, v31

    move/from16 v1, v44

    if-ne v0, v1, :cond_4f

    .line 511
    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_4f

    .line 512
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v44

    if-eqz v44, :cond_4f

    .line 513
    const/16 v44, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v10, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->parseHexInt(Ljava/lang/String;I)I

    move-result v12

    .line 514
    goto :goto_1d

    :cond_4f
    if-nez v22, :cond_50

    const/16 v44, 0x2

    move/from16 v0, v31

    move/from16 v1, v44

    if-lt v0, v1, :cond_50

    const/16 v44, 0x4

    move/from16 v0, v31

    move/from16 v1, v44

    if-gt v0, v1, :cond_50

    .line 515
    const/16 v44, 0x0

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v44

    if-eqz v44, :cond_50

    .line 516
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v44

    if-eqz v44, :cond_50

    .line 517
    const/16 v44, 0x0

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v10, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->parseDecInt(Ljava/lang/String;I)I

    move-result v12

    .line 518
    goto/16 :goto_1d

    :cond_50
    const/16 v44, 0x3

    move/from16 v0, v31

    move/from16 v1, v44

    if-lt v0, v1, :cond_51

    const/16 v44, 0x5

    move/from16 v0, v31

    move/from16 v1, v44

    if-gt v0, v1, :cond_51

    .line 519
    const/16 v44, 0x1

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v44

    if-eqz v44, :cond_51

    .line 520
    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v44

    if-eqz v44, :cond_51

    .line 521
    const/16 v44, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v10, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->parseDecInt(Ljava/lang/String;I)I

    move-result v12

    .line 522
    goto/16 :goto_1d

    :cond_51
    const/16 v44, 0x4

    move/from16 v0, v31

    move/from16 v1, v44

    if-lt v0, v1, :cond_4c

    const/16 v44, 0x6

    move/from16 v0, v31

    move/from16 v1, v44

    if-gt v0, v1, :cond_4c

    .line 523
    const/16 v44, 0x2

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v44

    if-eqz v44, :cond_4c

    .line 524
    const/16 v44, 0x3

    move/from16 v0, v44

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v44

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v44

    if-eqz v44, :cond_4c

    .line 525
    const/16 v44, 0x2

    move-object/from16 v0, p0

    move/from16 v1, v44

    invoke-virtual {v0, v10, v1}, Lcom/cerience/reader/pdf/Gfx8BitFont;->parseDecInt(Ljava/lang/String;I)I

    move-result v12

    goto/16 :goto_1d

    .line 535
    .end local v10    # "charName":Ljava/lang/String;
    .end local v12    # "code2":I
    .end local v31    # "n":I
    :cond_52
    if-eqz v28, :cond_13

    sget-object v44, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    invoke-virtual/range {v44 .. v44}, Lcom/cerience/reader/pdf/GlobalParams;->getMapUnknownCharNames()Z

    move-result v44

    if-eqz v44, :cond_13

    .line 536
    const/4 v11, 0x0

    :goto_1e
    const/16 v44, 0x100

    move/from16 v0, v44

    if-ge v11, v0, :cond_13

    .line 537
    aget v44, v40, v11

    if-nez v44, :cond_53

    .line 538
    aput v11, v40, v11

    .line 536
    :cond_53
    add-int/lit8 v11, v11, 0x1

    goto :goto_1e

    .line 557
    .restart local v42    # "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_54
    const/16 v44, 0x0

    aput v44, v40, v23

    .line 556
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_12

    .line 561
    .restart local v13    # "ctu2":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_55
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    move/from16 v1, v23

    move-object/from16 v2, v41

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v31

    .line 562
    .restart local v31    # "n":I
    const/16 v44, 0x1

    move/from16 v0, v31

    move/from16 v1, v44

    if-lt v0, v1, :cond_56

    .line 563
    const/16 v44, 0x0

    aget v44, v41, v44

    move-object/from16 v0, v42

    move/from16 v1, v44

    move-object/from16 v2, v41

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v31

    .line 564
    const/16 v44, 0x1

    move/from16 v0, v31

    move/from16 v1, v44

    if-lt v0, v1, :cond_56

    .line 565
    move/from16 v0, v23

    move-object/from16 v1, v41

    move/from16 v2, v31

    invoke-virtual {v13, v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->setMapping(I[II)V

    .line 560
    :cond_56
    add-int/lit8 v23, v23, 0x1

    goto/16 :goto_13

    .line 576
    .end local v13    # "ctu2":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    .end local v31    # "n":I
    .end local v42    # "utu":Lcom/cerience/reader/pdf/CharCodeToUnicode;
    :cond_57
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->missingWidth:I

    move/from16 v45, v0

    aput v45, v44, v11

    .line 575
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_14

    .line 581
    .restart local v33    # "obj1":Ljava/lang/Object;
    :cond_58
    const/16 v17, 0x0

    goto/16 :goto_15

    .line 586
    .restart local v17    # "firstChar":I
    :cond_59
    const/16 v25, 0xff

    goto/16 :goto_16

    .line 590
    .end local v33    # "obj1":Ljava/lang/Object;
    .restart local v25    # "lastChar":I
    :cond_5a
    const/high16 v44, 0x3f800000    # 1.0f

    goto/16 :goto_17

    .restart local v29    # "mul":D
    .restart local v33    # "obj1":Ljava/lang/Object;
    :cond_5b
    move-object/from16 v44, v33

    .line 597
    check-cast v44, Lcom/cerience/reader/pdf/PDFArray;

    sub-int v45, v11, v17

    invoke-virtual/range {v44 .. v45}, Lcom/cerience/reader/pdf/PDFArray;->get(I)Ljava/lang/Object;

    move-result-object v34

    .line 598
    .restart local v34    # "obj2":Ljava/lang/Object;
    move-object/from16 v0, v34

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v44, v0

    if-eqz v44, :cond_5c

    .line 599
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    check-cast v34, Ljava/lang/Number;

    .end local v34    # "obj2":Ljava/lang/Object;
    invoke-virtual/range {v34 .. v34}, Ljava/lang/Number;->floatValue()F

    move-result v45

    move/from16 v0, v45

    float-to-double v0, v0

    move-wide/from16 v45, v0

    mul-double v45, v45, v29

    move-wide/from16 v0, v45

    double-to-int v0, v0

    move/from16 v45, v0

    aput v45, v44, v11

    .line 600
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    aget v44, v44, v11

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v45, v0

    aget v45, v45, v17

    move/from16 v0, v44

    move/from16 v1, v45

    if-eq v0, v1, :cond_5c

    .line 601
    move-object/from16 v0, p0

    iget v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    move/from16 v44, v0

    and-int/lit8 v44, v44, -0x2

    move/from16 v0, v44

    move-object/from16 v1, p0

    iput v0, v1, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    .line 596
    :cond_5c
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_18

    .line 607
    :cond_5d
    if-eqz v9, :cond_60

    .line 610
    const-string v44, "space"

    move-object/from16 v0, v44

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/BuiltinFont;->getWidth(Ljava/lang/String;)Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v43

    .local v43, "w":Lcom/cerience/reader/pdf/BuiltinFontWidth;
    if-eqz v43, :cond_5e

    .line 611
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    const/16 v45, 0x20

    move-object/from16 v0, v43

    iget-short v0, v0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->width:S

    move/from16 v46, v0

    aput v46, v44, v45

    .line 613
    :cond_5e
    const/4 v11, 0x0

    :goto_1f
    const/16 v44, 0x100

    move/from16 v0, v44

    if-ge v11, v0, :cond_1a

    .line 614
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v44, v44, v11

    if-eqz v44, :cond_5f

    .line 615
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v44, v44, v11

    move-object/from16 v0, v44

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/BuiltinFont;->getWidth(Ljava/lang/String;)Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v43

    if-eqz v43, :cond_5f

    .line 616
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    move-object/from16 v0, v43

    iget-short v0, v0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->width:S

    move/from16 v45, v0

    aput v45, v44, v11

    .line 613
    :cond_5f
    add-int/lit8 v11, v11, 0x1

    goto :goto_1f

    .line 625
    .end local v43    # "w":Lcom/cerience/reader/pdf/BuiltinFontWidth;
    :cond_60
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isFixedWidth()Z

    move-result v44

    if-eqz v44, :cond_65

    .line 626
    const/16 v23, 0x0

    .line 632
    :goto_20
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isBold()Z

    move-result v44

    if-eqz v44, :cond_61

    .line 633
    add-int/lit8 v23, v23, 0x2

    .line 635
    :cond_61
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isItalic()Z

    move-result v44

    if-eqz v44, :cond_62

    .line 636
    add-int/lit8 v23, v23, 0x1

    .line 638
    :cond_62
    sget-object v44, Lcom/cerience/reader/pdf/BuiltinFontTables;->obj:Lcom/cerience/reader/pdf/BuiltinFontTables;

    sget-object v45, Lcom/cerience/reader/pdf/BuiltinFontTables;->fontSubst:[I

    aget v45, v45, v23

    invoke-virtual/range {v44 .. v45}, Lcom/cerience/reader/pdf/BuiltinFontTables;->getBuiltinFont(I)Lcom/cerience/reader/pdf/BuiltinFont;

    move-result-object v9

    .line 641
    const-string v44, "space"

    move-object/from16 v0, v44

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/BuiltinFont;->getWidth(Ljava/lang/String;)Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v43

    .restart local v43    # "w":Lcom/cerience/reader/pdf/BuiltinFontWidth;
    if-eqz v43, :cond_63

    .line 642
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    const/16 v45, 0x20

    move-object/from16 v0, v43

    iget-short v0, v0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->width:S

    move/from16 v46, v0

    aput v46, v44, v45

    .line 644
    :cond_63
    const/4 v11, 0x0

    :goto_21
    const/16 v44, 0x100

    move/from16 v0, v44

    if-ge v11, v0, :cond_1a

    .line 645
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v44, v44, v11

    if-eqz v44, :cond_64

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    move-object/from16 v44, v0

    aget-object v44, v44, v11

    move-object/from16 v0, v44

    invoke-virtual {v9, v0}, Lcom/cerience/reader/pdf/BuiltinFont;->getWidth(Ljava/lang/String;)Lcom/cerience/reader/pdf/BuiltinFontWidth;

    move-result-object v43

    if-eqz v43, :cond_64

    .line 646
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    move-object/from16 v44, v0

    move-object/from16 v0, v43

    iget-short v0, v0, Lcom/cerience/reader/pdf/BuiltinFontWidth;->width:S

    move/from16 v45, v0

    aput v45, v44, v11

    .line 644
    :cond_64
    add-int/lit8 v11, v11, 0x1

    goto :goto_21

    .line 627
    .end local v43    # "w":Lcom/cerience/reader/pdf/BuiltinFontWidth;
    :cond_65
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isSerif()Z

    move-result v44

    if-eqz v44, :cond_66

    .line 628
    const/16 v23, 0x8

    .line 629
    goto :goto_20

    .line 630
    :cond_66
    const/16 v23, 0x4

    goto :goto_20

    .line 666
    .restart local v18    # "glyph":C
    .restart local v19    # "glyphBuf":[C
    .restart local v27    # "maxHeight":F
    :cond_67
    const/16 v44, 0x0

    aput-char v18, v19, v44

    .line 667
    const/16 v44, 0x1

    const/high16 v45, -0x1000000

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move/from16 v2, v44

    move/from16 v3, v45

    invoke-virtual {v0, v1, v2, v3}, Lcom/cerience/reader/pdf/Gfx8BitFont;->makeType3Bitmaps([CII)V

    .line 668
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcType:[I

    move-object/from16 v44, v0

    aget v44, v44, v18

    const/16 v45, 0x2

    move/from16 v0, v44

    move/from16 v1, v45

    if-ne v0, v1, :cond_69

    .line 669
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    move-object/from16 v44, v0

    aget-object v44, v44, v18

    move-object/from16 v0, v44

    iget-object v0, v0, Lcom/cerience/reader/render/GlyphObj;->renderObjs:Ljava/util/Vector;

    move-object/from16 v37, v0

    .line 670
    .local v37, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v37 .. v37}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v14

    .local v14, "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_68
    :goto_22
    invoke-interface {v14}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v44

    if-nez v44, :cond_6a

    .line 665
    .end local v14    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v37    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_69
    add-int/lit8 v44, v18, 0x1

    move/from16 v0, v44

    int-to-char v0, v0

    move/from16 v18, v0

    goto/16 :goto_19

    .line 671
    .restart local v14    # "en1":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v37    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    :cond_6a
    invoke-interface {v14}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v36

    check-cast v36, Lcom/cerience/reader/render/RenderObj;

    .line 672
    .local v36, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v36

    iget-object v0, v0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v44, v0

    move-object/from16 v0, v44

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v44, v0

    invoke-static/range {v44 .. v44}, Ljava/lang/Math;->abs(I)I

    move-result v44

    move-object/from16 v0, v36

    iget-object v0, v0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v45, v0

    move-object/from16 v0, v45

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->y:I

    move/from16 v45, v0

    move-object/from16 v0, v36

    iget-object v0, v0, Lcom/cerience/reader/render/RenderObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    move-object/from16 v46, v0

    move-object/from16 v0, v46

    iget v0, v0, Lcom/cerience/reader/render/XYRect;->height:I

    move/from16 v46, v0

    add-int v45, v45, v46

    invoke-static/range {v45 .. v45}, Ljava/lang/Math;->abs(I)I

    move-result v45

    invoke-static/range {v44 .. v45}, Ljava/lang/Math;->max(II)I

    move-result v21

    .line 673
    .local v21, "height":I
    move-object/from16 v0, v36

    instance-of v0, v0, Lcom/cerience/reader/render/ImageObj;

    move/from16 v44, v0

    if-eqz v44, :cond_6b

    move-object/from16 v24, v36

    .line 674
    check-cast v24, Lcom/cerience/reader/render/ImageObj;

    .line 675
    .local v24, "imageObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v24

    iget v0, v0, Lcom/cerience/reader/render/ImageObj;->uly:F

    move/from16 v44, v0

    const/high16 v45, 0x3f000000    # 0.5f

    add-float v44, v44, v45

    move/from16 v0, v44

    float-to-int v0, v0

    move/from16 v21, v0

    .line 677
    .end local v24    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    :cond_6b
    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v44, v0

    cmpl-float v44, v44, v27

    if-lez v44, :cond_68

    .line 678
    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v27, v0

    goto :goto_22
.end method


# virtual methods
.method public DrawType3Char(Ljava/lang/Object;)Ljava/util/Vector;
    .locals 7
    .param p1, "charProc"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Vector",
            "<",
            "Lcom/cerience/reader/render/RenderObj;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    const/16 v3, 0xbb8

    const/4 v6, 0x0

    .line 1020
    new-instance v2, Lcom/cerience/reader/pdf/RenderOutputDev;

    invoke-direct {v2, v5}, Lcom/cerience/reader/pdf/RenderOutputDev;-><init>(Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 1023
    .local v2, "out":Lcom/cerience/reader/pdf/RenderOutputDev;
    new-instance v4, Lcom/cerience/reader/pdf/PDFRectangle;

    invoke-direct {v4, v6, v6, v3, v3}, Lcom/cerience/reader/pdf/PDFRectangle;-><init>(IIII)V

    .line 1024
    .local v4, "box":Lcom/cerience/reader/pdf/PDFRectangle;
    const/4 v1, 0x0

    .line 1025
    .local v1, "resXref":Lcom/cerience/reader/pdf/XRef;
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    if-eqz v3, :cond_0

    .line 1026
    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v3}, Lcom/cerience/reader/pdf/PDFDict;->getXRef()Lcom/cerience/reader/pdf/XRef;

    move-result-object v1

    .line 1028
    :cond_0
    new-instance v0, Lcom/cerience/reader/pdf/Gfx;

    iget-object v3, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/pdf/Gfx;-><init>(Lcom/cerience/reader/pdf/XRef;Lcom/cerience/reader/pdf/OutputDev;Lcom/cerience/reader/pdf/PDFDict;Lcom/cerience/reader/pdf/PDFRectangle;Lcom/cerience/reader/pdf/PDFRectangle;)V

    .line 1029
    .local v0, "gfx":Lcom/cerience/reader/pdf/Gfx;
    invoke-virtual {v0}, Lcom/cerience/reader/pdf/Gfx;->getState()Lcom/cerience/reader/pdf/GfxState;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/cerience/reader/pdf/RenderOutputDev;->startSubPage(Lcom/cerience/reader/pdf/GfxState;)V

    .line 1030
    instance-of v3, p1, Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v3, :cond_1

    .line 1031
    invoke-virtual {v0, p1, v6}, Lcom/cerience/reader/pdf/Gfx;->display(Ljava/lang/Object;Z)V

    .line 1035
    :goto_0
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->endSubPage()V

    .line 1036
    invoke-virtual {v2}, Lcom/cerience/reader/pdf/RenderOutputDev;->getObjs()Ljava/util/Vector;

    move-result-object v3

    return-object v3

    .line 1033
    :cond_1
    const/4 v3, -0x1

    const-string v5, "Missing or bad Type3 CharProc entry"

    invoke-static {v3, v5}, Lcom/cerience/reader/pdf/PDFError;->error(ILjava/lang/String;)V

    goto :goto_0
.end method

.method public clone()Ljava/lang/Object;
    .locals 2

    .prologue
    .line 1000
    new-instance v0, Lcom/cerience/reader/pdf/Gfx8BitFont;

    invoke-direct {v0}, Lcom/cerience/reader/pdf/Gfx8BitFont;-><init>()V

    .line 1001
    .local v0, "newObj":Lcom/cerience/reader/pdf/Gfx8BitFont;
    invoke-super {p0, v0}, Lcom/cerience/reader/pdf/GfxFont;->clone(Lcom/cerience/reader/pdf/GfxFont;)V

    .line 1003
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    iput-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    .line 1004
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iput-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    .line 1005
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    .line 1006
    iget-boolean v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    iput-boolean v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    .line 1007
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    iput-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    .line 1008
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    iput-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    .line 1009
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    iput-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    .line 1011
    return-object v0
.end method

.method findSubstFont()Lcom/cerience/reader/pdf/BuiltinFont;
    .locals 3

    .prologue
    .line 695
    const/4 v0, 0x0

    .line 696
    .local v0, "i":I
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isFixedWidth()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 697
    const/4 v0, 0x0

    .line 703
    :goto_0
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isBold()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 704
    add-int/lit8 v0, v0, 0x2

    .line 711
    :cond_0
    :goto_1
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isItalic()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 712
    add-int/lit8 v0, v0, 0x1

    .line 714
    :cond_1
    sget-object v1, Lcom/cerience/reader/pdf/BuiltinFontTables;->obj:Lcom/cerience/reader/pdf/BuiltinFontTables;

    sget-object v2, Lcom/cerience/reader/pdf/BuiltinFontTables;->fontSubst:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/cerience/reader/pdf/BuiltinFontTables;->getBuiltinFont(I)Lcom/cerience/reader/pdf/BuiltinFont;

    move-result-object v1

    return-object v1

    .line 698
    :cond_2
    invoke-virtual {p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isSerif()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 699
    const/16 v0, 0x8

    .line 700
    goto :goto_0

    .line 701
    :cond_3
    const/4 v0, 0x4

    goto :goto_0

    .line 707
    :cond_4
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->origName:Ljava/lang/String;

    const-string v2, "Bold"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 708
    add-int/lit8 v0, v0, 0x2

    goto :goto_1
.end method

.method getCharName(I)Ljava/lang/String;
    .locals 1
    .param p1, "code"    # I

    .prologue
    .line 935
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getCharProc(I)Ljava/lang/Object;
    .locals 3
    .param p1, "code"    # I

    .prologue
    .line 977
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    aget-object v1, v1, p1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    if-nez v1, :cond_1

    .line 978
    :cond_0
    const/4 v1, 0x0

    .line 981
    :goto_0
    return-object v1

    .line 980
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x2f

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 981
    .local v0, "name":Ljava/lang/String;
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    invoke-virtual {v1, v0}, Lcom/cerience/reader/pdf/PDFDict;->lookup(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0
.end method

.method getCharProcs()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 970
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcs:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getCharUnicode(I[I)I
    .locals 2
    .param p1, "code"    # I
    .param p2, "u"    # [I

    .prologue
    .line 802
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    invoke-virtual {v1, p1, p2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v0

    .line 803
    .local v0, "uLen":I
    return v0
.end method

.method getCodeToGIDMap(Lcom/cerience/reader/fofi/FoFiTrueType;)[I
    .locals 16
    .param p1, "ff"    # Lcom/cerience/reader/fofi/FoFiTrueType;

    .prologue
    .line 823
    const/4 v14, 0x1

    new-array v10, v14, [I

    .line 826
    .local v10, "u":[I
    const/16 v14, 0x100

    new-array v8, v14, [I

    .line 827
    .local v8, "map":[I
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    const/16 v14, 0x100

    if-lt v6, v14, :cond_2

    .line 856
    const/4 v9, -0x1

    .local v9, "msSymbolCmap":I
    move v7, v9

    .local v7, "macRomanCmap":I
    move v11, v9

    .line 857
    .local v11, "unicodeCmap":I
    const/4 v6, 0x0

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getNumCmaps()I

    move-result v14

    if-lt v6, v14, :cond_3

    .line 868
    const/4 v2, 0x0

    .line 869
    .local v2, "cmap":I
    const/4 v12, 0x0

    .line 870
    .local v12, "useMacRoman":Z
    const/4 v13, 0x0

    .line 871
    .local v13, "useUnicode":Z
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    if-eqz v14, :cond_d

    .line 872
    move-object/from16 v0, p0

    iget-boolean v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    if-eqz v14, :cond_9

    if-ltz v7, :cond_9

    .line 873
    move v2, v7

    .line 874
    const/4 v12, 0x1

    .line 895
    :cond_0
    :goto_2
    if-eqz v12, :cond_11

    .line 896
    const/4 v6, 0x0

    :goto_3
    const/16 v14, 0x100

    if-lt v6, v14, :cond_f

    .line 922
    :cond_1
    const/4 v6, 0x0

    :goto_4
    const/16 v14, 0x100

    if-lt v6, v14, :cond_17

    .line 928
    return-object v8

    .line 828
    .end local v2    # "cmap":I
    .end local v7    # "macRomanCmap":I
    .end local v9    # "msSymbolCmap":I
    .end local v11    # "unicodeCmap":I
    .end local v12    # "useMacRoman":Z
    .end local v13    # "useUnicode":Z
    :cond_2
    const/4 v14, 0x0

    aput v14, v8, v6

    .line 827
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 858
    .restart local v7    # "macRomanCmap":I
    .restart local v9    # "msSymbolCmap":I
    .restart local v11    # "unicodeCmap":I
    :cond_3
    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Lcom/cerience/reader/fofi/FoFiTrueType;->getCmapPlatform(I)I

    move-result v4

    .line 859
    .local v4, "cmapPlatform":I
    move-object/from16 v0, p1

    invoke-virtual {v0, v6}, Lcom/cerience/reader/fofi/FoFiTrueType;->getCmapEncoding(I)I

    move-result v3

    .line 860
    .local v3, "cmapEncoding":I
    const/4 v14, 0x3

    if-ne v4, v14, :cond_4

    const/4 v14, 0x1

    if-eq v3, v14, :cond_5

    :cond_4
    if-nez v4, :cond_7

    .line 861
    :cond_5
    move v11, v6

    .line 857
    :cond_6
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 862
    :cond_7
    const/4 v14, 0x1

    if-ne v4, v14, :cond_8

    if-nez v3, :cond_8

    .line 863
    move v7, v6

    .line 864
    goto :goto_5

    :cond_8
    const/4 v14, 0x3

    if-ne v4, v14, :cond_6

    if-nez v3, :cond_6

    .line 865
    move v9, v6

    goto :goto_5

    .line 875
    .end local v3    # "cmapEncoding":I
    .end local v4    # "cmapPlatform":I
    .restart local v2    # "cmap":I
    .restart local v12    # "useMacRoman":Z
    .restart local v13    # "useUnicode":Z
    :cond_9
    if-ltz v11, :cond_a

    .line 876
    move v2, v11

    .line 877
    const/4 v13, 0x1

    .line 878
    goto :goto_2

    :cond_a
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    and-int/lit8 v14, v14, 0x4

    if-eqz v14, :cond_b

    if-ltz v9, :cond_b

    .line 879
    move v2, v9

    .line 880
    goto :goto_2

    :cond_b
    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->flags:I

    and-int/lit8 v14, v14, 0x4

    if-eqz v14, :cond_c

    if-ltz v7, :cond_c

    .line 881
    move v2, v7

    .line 882
    goto :goto_2

    :cond_c
    if-ltz v7, :cond_0

    .line 883
    move v2, v7

    .line 884
    const/4 v12, 0x1

    .line 886
    goto :goto_2

    .line 887
    :cond_d
    if-ltz v9, :cond_e

    .line 888
    move v2, v9

    .line 889
    goto :goto_2

    :cond_e
    if-ltz v7, :cond_0

    .line 890
    move v2, v7

    goto :goto_2

    .line 897
    :cond_f
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    aget-object v1, v14, v6

    .local v1, "charName":Ljava/lang/String;
    if-eqz v1, :cond_10

    .line 898
    sget-object v14, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    invoke-virtual {v14, v1}, Lcom/cerience/reader/pdf/GlobalParams;->getMacRomanCharCode(Ljava/lang/String;)I

    move-result v5

    .local v5, "code":I
    if-eqz v5, :cond_10

    .line 899
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v5}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapCodeToGID(II)I

    move-result v14

    aput v14, v8, v6

    .line 896
    .end local v5    # "code":I
    :cond_10
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 905
    .end local v1    # "charName":Ljava/lang/String;
    :cond_11
    if-eqz v13, :cond_15

    .line 906
    const/4 v6, 0x0

    :goto_6
    const/16 v14, 0x100

    if-ge v6, v14, :cond_1

    .line 907
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    aget-object v1, v14, v6

    .restart local v1    # "charName":Ljava/lang/String;
    if-eqz v1, :cond_12

    const/4 v14, 0x0

    sget-object v15, Lcom/cerience/reader/pdf/GlobalParams;->obj:Lcom/cerience/reader/pdf/GlobalParams;

    invoke-virtual {v15, v1}, Lcom/cerience/reader/pdf/GlobalParams;->mapNameToUnicode(Ljava/lang/String;)I

    move-result v15

    aput v15, v10, v14

    if-nez v15, :cond_13

    :cond_12
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    invoke-virtual {v14, v6, v10}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v14

    if-eqz v14, :cond_14

    .line 908
    :cond_13
    const/4 v14, 0x0

    aget v14, v10, v14

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapCodeToGID(II)I

    move-result v14

    aput v14, v8, v6

    .line 906
    :cond_14
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 914
    .end local v1    # "charName":Ljava/lang/String;
    :cond_15
    const/4 v6, 0x0

    :goto_7
    const/16 v14, 0x100

    if-ge v6, v14, :cond_1

    .line 915
    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v6}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapCodeToGID(II)I

    move-result v14

    aput v14, v8, v6

    if-nez v14, :cond_16

    .line 916
    const v14, 0xf000

    add-int/2addr v14, v6

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapCodeToGID(II)I

    move-result v14

    aput v14, v8, v6

    .line 914
    :cond_16
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 923
    :cond_17
    aget v14, v8, v6

    if-nez v14, :cond_18

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    aget-object v1, v14, v6

    .restart local v1    # "charName":Ljava/lang/String;
    if-eqz v1, :cond_18

    .line 924
    move-object/from16 v0, p1

    invoke-virtual {v0, v1}, Lcom/cerience/reader/fofi/FoFiTrueType;->mapNameToGID(Ljava/lang/String;)I

    move-result v14

    aput v14, v8, v6

    .line 922
    .end local v1    # "charName":Ljava/lang/String;
    :cond_18
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_4
.end method

.method public getEncoding()[Ljava/lang/String;
    .locals 1

    .prologue
    .line 810
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->enc:[Ljava/lang/String;

    return-object v0
.end method

.method public getGlyphWidths([CIII[F)V
    .locals 3
    .param p1, "glyphs"    # [C
    .param p2, "start"    # I
    .param p3, "len"    # I
    .param p4, "fontHeight"    # I
    .param p5, "glyphWidths"    # [F

    .prologue
    .line 786
    move v0, p2

    .local v0, "i":I
    :goto_0
    add-int v1, p2, p3

    if-lt v0, v1, :cond_0

    .line 789
    return-void

    .line 787
    :cond_0
    iget-object v1, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    aget-char v2, p1, v0

    aget v1, v1, v2

    int-to-float v1, v1

    int-to-float v2, p4

    mul-float/2addr v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    aput v1, p5, v0

    .line 786
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getHasDifferences()Z
    .locals 1

    .prologue
    .line 949
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasDifferences:Z

    return v0
.end method

.method public getHasEncoding()Z
    .locals 1

    .prologue
    .line 942
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->hasEncoding:Z

    return v0
.end method

.method getNextChar(Lcom/cerience/reader/pdf/GfxFontChar;Ljava/lang/String;II)V
    .locals 3
    .param p1, "ch"    # Lcom/cerience/reader/pdf/GfxFontChar;
    .param p2, "s"    # Ljava/lang/String;
    .param p3, "start"    # I
    .param p4, "len"    # I

    .prologue
    .line 775
    const/4 v0, 0x1

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->n:I

    .line 776
    invoke-virtual {p2, p3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    .line 777
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->ctu:Lcom/cerience/reader/pdf/CharCodeToUnicode;

    iget v1, p1, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    iget-object v2, p1, Lcom/cerience/reader/pdf/GfxFontChar;->u:[I

    invoke-virtual {v0, v1, v2}, Lcom/cerience/reader/pdf/CharCodeToUnicode;->mapToUnicode(I[I)I

    move-result v0

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->uLen:I

    .line 778
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    iget v1, p1, Lcom/cerience/reader/pdf/GfxFontChar;->code:I

    aget v0, v0, v1

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->dx:I

    .line 779
    const/4 v0, 0x0

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->originY:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->originX:I

    iput v0, p1, Lcom/cerience/reader/pdf/GfxFontChar;->dy:I

    .line 780
    return-void
.end method

.method getResources()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 988
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->resources:Lcom/cerience/reader/pdf/PDFDict;

    return-object v0
.end method

.method getUsesMacRomanEnc()Z
    .locals 1

    .prologue
    .line 956
    iget-boolean v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->usesMacRomanEnc:Z

    return v0
.end method

.method getWidth(I)I
    .locals 1
    .param p1, "c"    # I

    .prologue
    .line 963
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    aget v0, v0, p1

    return v0
.end method

.method public getWidthsArray()[I
    .locals 1

    .prologue
    .line 795
    iget-object v0, p0, Lcom/cerience/reader/pdf/Gfx8BitFont;->widths:[I

    return-object v0
.end method

.method isalpha(C)Z
    .locals 1
    .param p1, "c"    # C

    .prologue
    .line 719
    const/16 v0, 0x41

    if-lt p1, v0, :cond_0

    const/16 v0, 0x5a

    if-le p1, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-lt p1, v0, :cond_1

    const/16 v0, 0x7a

    if-le p1, v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method isdigit(C)Z
    .locals 1
    .param p1, "c"    # C

    .prologue
    .line 723
    const/16 v0, 0x30

    if-lt p1, v0, :cond_0

    const/16 v0, 0x39

    if-gt p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method isxdigit(C)Z
    .locals 1
    .param p1, "c"    # C

    .prologue
    .line 727
    const/16 v0, 0x30

    if-lt p1, v0, :cond_0

    const/16 v0, 0x39

    if-le p1, v0, :cond_3

    .line 728
    :cond_0
    const/16 v0, 0x41

    if-lt p1, v0, :cond_1

    const/16 v0, 0x46

    if-le p1, v0, :cond_3

    :cond_1
    const/16 v0, 0x61

    if-lt p1, v0, :cond_2

    const/16 v0, 0x66

    .line 727
    if-le p1, v0, :cond_3

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public makeType3Bitmaps([CII)V
    .locals 23
    .param p1, "glyphBuf"    # [C
    .param p2, "glyphArraySize"    # I
    .param p3, "devColor"    # I

    .prologue
    .line 1040
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    move-object/from16 v22, v0

    monitor-enter v22

    .line 1044
    :try_start_0
    move-object/from16 v0, p0

    iget v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type3FillColor:I

    const/high16 v2, -0x1000000

    or-int v2, v2, p3

    if-eq v1, v2, :cond_0

    .line 1045
    invoke-virtual/range {p0 .. p0}, Lcom/cerience/reader/pdf/Gfx8BitFont;->clearGlyphCache()V

    .line 1046
    const/high16 v1, -0x1000000

    or-int v1, v1, p3

    move-object/from16 v0, p0

    iput v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->type3FillColor:I

    .line 1048
    :cond_0
    const/4 v12, 0x0

    .local v12, "count":I
    :goto_0
    move/from16 v0, p2

    if-lt v12, v0, :cond_1

    .line 1040
    monitor-exit v22

    .line 1095
    return-void

    .line 1049
    :cond_1
    aget-char v11, p1, v12

    .line 1050
    .local v11, "code":I
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcType:[I

    aget v1, v1, v11

    if-nez v1, :cond_2

    .line 1051
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcType:[I

    const/4 v2, 0x1

    aput v2, v1, v11

    .line 1052
    move-object/from16 v0, p0

    invoke-virtual {v0, v11}, Lcom/cerience/reader/pdf/Gfx8BitFont;->getCharProc(I)Ljava/lang/Object;

    move-result-object v10

    .line 1053
    .local v10, "charProc":Ljava/lang/Object;
    if-eqz v10, :cond_2

    .line 1054
    move-object/from16 v0, p0

    invoke-virtual {v0, v10}, Lcom/cerience/reader/pdf/Gfx8BitFont;->DrawType3Char(Ljava/lang/Object;)Ljava/util/Vector;

    move-result-object v20

    .line 1055
    .local v20, "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    invoke-virtual/range {v20 .. v20}, Ljava/util/Vector;->size()I

    move-result v21

    .line 1056
    .local v21, "size":I
    new-instance v18, Ljava/util/Vector;

    const/4 v1, 0x1

    const/4 v2, 0x1

    move-object/from16 v0, v18

    invoke-direct {v0, v1, v2}, Ljava/util/Vector;-><init>(II)V

    .line 1057
    .local v18, "outObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_1
    move/from16 v0, v21

    if-lt v15, v0, :cond_3

    .line 1087
    invoke-virtual/range {v18 .. v18}, Ljava/util/Vector;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 1088
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->charProcType:[I

    const/4 v2, 0x2

    aput v2, v1, v11

    .line 1089
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/cerience/reader/pdf/Gfx8BitFont;->glyphObjs:[Lcom/cerience/reader/render/GlyphObj;

    new-instance v2, Lcom/cerience/reader/render/GlyphObj;

    move-object/from16 v0, v18

    invoke-direct {v2, v0}, Lcom/cerience/reader/render/GlyphObj;-><init>(Ljava/util/Vector;)V

    aput-object v2, v1, v11

    .line 1048
    .end local v10    # "charProc":Ljava/lang/Object;
    .end local v15    # "i":I
    .end local v18    # "outObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v21    # "size":I
    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 1058
    .restart local v10    # "charProc":Ljava/lang/Object;
    .restart local v15    # "i":I
    .restart local v18    # "outObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .restart local v21    # "size":I
    :cond_3
    move-object/from16 v0, v20

    invoke-virtual {v0, v15}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/cerience/reader/render/RenderObj;

    .line 1059
    .local v19, "ro":Lcom/cerience/reader/render/RenderObj;
    move-object/from16 v0, v19

    instance-of v1, v0, Lcom/cerience/reader/render/ImageObj;

    if-eqz v1, :cond_7

    .line 1060
    move-object/from16 v0, v19

    check-cast v0, Lcom/cerience/reader/render/ImageObj;

    move-object/from16 v16, v0

    .line 1061
    .local v16, "imageObj":Lcom/cerience/reader/render/ImageObj;
    move-object/from16 v0, v16

    iget-object v14, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    .line 1062
    .local v14, "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    if-eqz v14, :cond_6

    .line 1063
    if-eqz p3, :cond_4

    .line 1064
    const/16 v17, 0x0

    .line 1065
    .local v17, "maskColors":[I
    const/4 v1, 0x3

    new-array v0, v1, [I

    move-object/from16 v17, v0

    .line 1066
    const/4 v1, 0x0

    shr-int/lit8 v2, p3, 0x10

    and-int/lit16 v2, v2, 0xff

    aput v2, v17, v1

    .line 1067
    const/4 v1, 0x1

    shr-int/lit8 v2, p3, 0x8

    and-int/lit16 v2, v2, 0xff

    aput v2, v17, v1

    .line 1068
    const/4 v1, 0x2

    move/from16 v0, p3

    and-int/lit16 v2, v0, 0xff

    aput v2, v17, v1

    .line 1069
    move-object/from16 v0, v17

    iput-object v0, v14, Lcom/cerience/reader/pdf/EncImageObj;->maskColors:[I

    .line 1071
    .end local v17    # "maskColors":[I
    :cond_4
    invoke-virtual {v14}, Lcom/cerience/reader/pdf/EncImageObj;->getEncodedImage()Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .line 1072
    .local v13, "encImg":Lcom/cerience/reader/render/EncodedImage;
    if-nez v13, :cond_5

    .line 1073
    move-object/from16 v0, v16

    iget-object v1, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    const/4 v2, 0x0

    move-object/from16 v0, v16

    iget-object v3, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v3, v3, Lcom/cerience/reader/render/XYRect;->width:I

    move-object/from16 v0, v16

    iget-object v4, v0, Lcom/cerience/reader/render/ImageObj;->userBBox:Lcom/cerience/reader/render/XYRect;

    iget v4, v4, Lcom/cerience/reader/render/XYRect;->height:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v1 .. v8}, Lcom/cerience/reader/pdf/EncImageObj;->makeEncodedImage(Lcom/cerience/reader/render/PDFObserver;IIIIII)Lcom/cerience/reader/render/EncodedImage;

    move-result-object v13

    .line 1074
    move-object/from16 v0, v16

    iget-object v1, v0, Lcom/cerience/reader/render/ImageObj;->encImgObj:Lcom/cerience/reader/pdf/EncImageObj;

    invoke-virtual {v1, v13}, Lcom/cerience/reader/pdf/EncImageObj;->setEncodedImage(Lcom/cerience/reader/render/EncodedImage;)V

    .line 1076
    :cond_5
    if-eqz v13, :cond_6

    .line 1077
    invoke-virtual {v13}, Lcom/cerience/reader/render/EncodedImage;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v9

    .line 1078
    .local v9, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v9, :cond_6

    .line 1079
    invoke-virtual/range {v18 .. v19}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 1057
    .end local v9    # "bitmap":Landroid/graphics/Bitmap;
    .end local v13    # "encImg":Lcom/cerience/reader/render/EncodedImage;
    .end local v14    # "encImgObj":Lcom/cerience/reader/pdf/EncImageObj;
    .end local v16    # "imageObj":Lcom/cerience/reader/render/ImageObj;
    :cond_6
    :goto_2
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_1

    .line 1083
    :cond_7
    move-object/from16 v0, v19

    instance-of v1, v0, Lcom/cerience/reader/render/PathObj;

    if-eqz v1, :cond_6

    .line 1084
    invoke-virtual/range {v18 .. v19}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1040
    .end local v10    # "charProc":Ljava/lang/Object;
    .end local v11    # "code":I
    .end local v12    # "count":I
    .end local v15    # "i":I
    .end local v18    # "outObjs":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v19    # "ro":Lcom/cerience/reader/render/RenderObj;
    .end local v20    # "ros":Ljava/util/Vector;, "Ljava/util/Vector<Lcom/cerience/reader/render/RenderObj;>;"
    .end local v21    # "size":I
    :catchall_0
    move-exception v1

    monitor-exit v22
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method parseDecInt(Ljava/lang/String;I)I
    .locals 3
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "start"    # I

    .prologue
    .line 738
    move v0, p2

    .local v0, "end":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 744
    :cond_0
    :try_start_0
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 746
    :goto_1
    return v2

    .line 739
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isdigit(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 738
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 745
    :catch_0
    move-exception v1

    .line 746
    .local v1, "exc":Ljava/lang/NumberFormatException;
    const/4 v2, 0x0

    goto :goto_1
.end method

.method parseHexInt(Ljava/lang/String;I)I
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "start"    # I

    .prologue
    .line 757
    move v0, p2

    .local v0, "end":I
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 763
    :cond_0
    :try_start_0
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 765
    :goto_1
    return v2

    .line 758
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v2}, Lcom/cerience/reader/pdf/Gfx8BitFont;->isxdigit(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 757
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 764
    :catch_0
    move-exception v1

    .line 765
    .local v1, "exc":Ljava/lang/NumberFormatException;
    const/4 v2, 0x0

    goto :goto_1
.end method
