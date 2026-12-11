.class Lcom/cerience/reader/cpdf/FontBase14;
.super Lcom/cerience/reader/cpdf/FontType1;
.source "FontBase14.java"


# static fields
.field private static differences:[Ljava/lang/String;

.field private static fontNames:[Ljava/lang/String;

.field public static rsrcNames:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 19
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    .line 20
    const-string v1, "Courier"

    aput-object v1, v0, v3

    .line 21
    const-string v1, "Courier-Bold"

    aput-object v1, v0, v4

    .line 22
    const-string v1, "Courier-Oblique"

    aput-object v1, v0, v5

    .line 23
    const-string v1, "Courier-BoldOblique"

    aput-object v1, v0, v6

    .line 24
    const-string v1, "Helvetica"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    .line 25
    const-string v2, "Helvetica-Bold"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 26
    const-string v2, "Helvetica-Oblique"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 27
    const-string v2, "Helvetica-BoldOblique"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 28
    const-string v2, "Times"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 29
    const-string v2, "Times-Bold"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 30
    const-string v2, "Times-Italic"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 31
    const-string v2, "Times-BoldItalic"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 32
    const-string v2, "Symbol"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 33
    const-string v2, "ZapfDingbats"

    aput-object v2, v0, v1

    .line 19
    sput-object v0, Lcom/cerience/reader/cpdf/FontBase14;->fontNames:[Ljava/lang/String;

    .line 36
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    .line 37
    const-string v1, "Cour"

    aput-object v1, v0, v3

    .line 38
    const-string v1, "CoBl"

    aput-object v1, v0, v4

    .line 39
    const-string v1, "CoOb"

    aput-object v1, v0, v5

    .line 40
    const-string v1, "CoBO"

    aput-object v1, v0, v6

    .line 41
    const-string v1, "Helv"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    .line 42
    const-string v2, "HeBl"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 43
    const-string v2, "HeOb"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 44
    const-string v2, "HeBO"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 45
    const-string v2, "Times"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 46
    const-string v2, "TiBl"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 47
    const-string v2, "TiIt"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 48
    const-string v2, "TiBI"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 49
    const-string v2, "Symb"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 50
    const-string v2, "ZaDb"

    aput-object v2, v0, v1

    .line 36
    sput-object v0, Lcom/cerience/reader/cpdf/FontBase14;->rsrcNames:[Ljava/lang/String;

    .line 53
    const/16 v0, 0x8c

    new-array v0, v0, [Ljava/lang/String;

    .line 54
    const-string v1, "24"

    aput-object v1, v0, v3

    const-string v1, "/breve"

    aput-object v1, v0, v4

    const-string v1, "/caron"

    aput-object v1, v0, v5

    const-string v1, "/circumflex"

    aput-object v1, v0, v6

    const-string v1, "/dotaccent"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "/hungarumlaut"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "/ogonek"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "/ring"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "/tilde"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 55
    const-string v2, "39"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "/quotesingle"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 56
    const-string v2, "96"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "/grave"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 57
    const-string v2, "128"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "/bullet"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "/dagger"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "/daggerdbl"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "/ellipsis"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "/emdash"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "/endash"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "/florin"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "/fraction"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "/guilsinglleft"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "/guilsinglright"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "/minus"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "/perthousand"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "/quotedblbase"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "/quotedblleft"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "/quotedblright"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "/quoteleft"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "/quoteright"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "/quotesinglbase"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "/trademark"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "/fi"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "/fl"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "/Lslash"

    aput-object v2, v0, v1

    const/16 v1, 0x24

    const-string v2, "/OE"

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const-string v2, "/Scaron"

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const-string v2, "/Ydieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x27

    const-string v2, "/Zcaron"

    aput-object v2, v0, v1

    const/16 v1, 0x28

    const-string v2, "/dotlessi"

    aput-object v2, v0, v1

    const/16 v1, 0x29

    const-string v2, "/lslash"

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    const-string v2, "/oe"

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    const-string v2, "/scaron"

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    const-string v2, "/zcaron"

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 58
    const-string v2, "160"

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    const-string v2, "/Euro"

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    .line 59
    const-string v2, "164"

    aput-object v2, v0, v1

    const/16 v1, 0x30

    const-string v2, "/currency"

    aput-object v2, v0, v1

    const/16 v1, 0x31

    .line 60
    const-string v2, "166"

    aput-object v2, v0, v1

    const/16 v1, 0x32

    const-string v2, "/brokenbar"

    aput-object v2, v0, v1

    const/16 v1, 0x33

    .line 61
    const-string v2, "168"

    aput-object v2, v0, v1

    const/16 v1, 0x34

    const-string v2, "/dieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x35

    const-string v2, "/copyright"

    aput-object v2, v0, v1

    const/16 v1, 0x36

    const-string v2, "/ordfeminine"

    aput-object v2, v0, v1

    const/16 v1, 0x37

    .line 62
    const-string v2, "172"

    aput-object v2, v0, v1

    const/16 v1, 0x38

    const-string v2, "/logicalnot"

    aput-object v2, v0, v1

    const/16 v1, 0x39

    const-string v2, "/.notdef"

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    const-string v2, "/registered"

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    const-string v2, "/macron"

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    const-string v2, "/degree"

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    const-string v2, "/plusminus"

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    const-string v2, "/twosuperior"

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    const-string v2, "/threesuperior"

    aput-object v2, v0, v1

    const/16 v1, 0x40

    const-string v2, "/acute"

    aput-object v2, v0, v1

    const/16 v1, 0x41

    const-string v2, "/mu"

    aput-object v2, v0, v1

    const/16 v1, 0x42

    .line 63
    const-string v2, "183"

    aput-object v2, v0, v1

    const/16 v1, 0x43

    const-string v2, "/periodcentered"

    aput-object v2, v0, v1

    const/16 v1, 0x44

    const-string v2, "/cedilla"

    aput-object v2, v0, v1

    const/16 v1, 0x45

    const-string v2, "/onesuperior"

    aput-object v2, v0, v1

    const/16 v1, 0x46

    const-string v2, "/ordmasculine"

    aput-object v2, v0, v1

    const/16 v1, 0x47

    .line 64
    const-string v2, "188"

    aput-object v2, v0, v1

    const/16 v1, 0x48

    const-string v2, "/onequarter"

    aput-object v2, v0, v1

    const/16 v1, 0x49

    const-string v2, "/onehalf"

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    const-string v2, "/threequarters"

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    .line 65
    const-string v2, "192"

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    const-string v2, "/Agrave"

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    const-string v2, "/Aacute"

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    const-string v2, "/Acircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    const-string v2, "/Atilde"

    aput-object v2, v0, v1

    const/16 v1, 0x50

    const-string v2, "/Adieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x51

    const-string v2, "/Aring"

    aput-object v2, v0, v1

    const/16 v1, 0x52

    const-string v2, "/AE"

    aput-object v2, v0, v1

    const/16 v1, 0x53

    const-string v2, "/Ccedilla"

    aput-object v2, v0, v1

    const/16 v1, 0x54

    const-string v2, "/Egrave"

    aput-object v2, v0, v1

    const/16 v1, 0x55

    const-string v2, "/Eacute"

    aput-object v2, v0, v1

    const/16 v1, 0x56

    const-string v2, "/Ecircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x57

    const-string v2, "/Edieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x58

    const-string v2, "/Igrave"

    aput-object v2, v0, v1

    const/16 v1, 0x59

    const-string v2, "/Iacute"

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    const-string v2, "/Icircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    const-string v2, "/Idieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    const-string v2, "/Eth"

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    const-string v2, "/Ntilde"

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    const-string v2, "/Ograve"

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    const-string v2, "/Oacute"

    aput-object v2, v0, v1

    const/16 v1, 0x60

    const-string v2, "/Ocircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x61

    const-string v2, "/Otilde"

    aput-object v2, v0, v1

    const/16 v1, 0x62

    const-string v2, "/Odieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x63

    const-string v2, "/multiply"

    aput-object v2, v0, v1

    const/16 v1, 0x64

    const-string v2, "/Oslash"

    aput-object v2, v0, v1

    const/16 v1, 0x65

    const-string v2, "/Ugrave"

    aput-object v2, v0, v1

    const/16 v1, 0x66

    const-string v2, "/Uacute"

    aput-object v2, v0, v1

    const/16 v1, 0x67

    const-string v2, "/Ucircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x68

    const-string v2, "/Udieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x69

    const-string v2, "/Yacute"

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    const-string v2, "/Thorn"

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    const-string v2, "/germandbls"

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    const-string v2, "/agrave"

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    const-string v2, "/aacute"

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    const-string v2, "/acircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    const-string v2, "/atilde"

    aput-object v2, v0, v1

    const/16 v1, 0x70

    const-string v2, "/adieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x71

    const-string v2, "/aring"

    aput-object v2, v0, v1

    const/16 v1, 0x72

    const-string v2, "/ae"

    aput-object v2, v0, v1

    const/16 v1, 0x73

    const-string v2, "/ccedilla"

    aput-object v2, v0, v1

    const/16 v1, 0x74

    const-string v2, "/egrave"

    aput-object v2, v0, v1

    const/16 v1, 0x75

    const-string v2, "/eacute"

    aput-object v2, v0, v1

    const/16 v1, 0x76

    const-string v2, "/ecircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x77

    const-string v2, "/edieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x78

    const-string v2, "/igrave"

    aput-object v2, v0, v1

    const/16 v1, 0x79

    const-string v2, "/iacute"

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    const-string v2, "/icircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    const-string v2, "/idieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    const-string v2, "/eth"

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    const-string v2, "/ntilde"

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    const-string v2, "/ograve"

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    const-string v2, "/oacute"

    aput-object v2, v0, v1

    const/16 v1, 0x80

    const-string v2, "/ocircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x81

    const-string v2, "/otilde"

    aput-object v2, v0, v1

    const/16 v1, 0x82

    const-string v2, "/odieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x83

    const-string v2, "/divide"

    aput-object v2, v0, v1

    const/16 v1, 0x84

    const-string v2, "/oslash"

    aput-object v2, v0, v1

    const/16 v1, 0x85

    const-string v2, "/ugrave"

    aput-object v2, v0, v1

    const/16 v1, 0x86

    const-string v2, "/uacute"

    aput-object v2, v0, v1

    const/16 v1, 0x87

    const-string v2, "/ucircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x88

    const-string v2, "/udieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x89

    const-string v2, "/yacute"

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    const-string v2, "/thorn"

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    const-string v2, "/ydieresis"

    aput-object v2, v0, v1

    .line 53
    sput-object v0, Lcom/cerience/reader/cpdf/FontBase14;->differences:[Ljava/lang/String;

    .line 65
    return-void
.end method

.method constructor <init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 0
    .param p1, "fontObj"    # Lcom/cerience/reader/render/FontObj;
    .param p2, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 72
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/cpdf/FontType1;-><init>(Lcom/cerience/reader/render/FontObj;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 73
    return-void
.end method

.method constructor <init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V
    .locals 6
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # F
    .param p3, "color"    # I
    .param p4, "encoding"    # Ljava/lang/String;
    .param p5, "pdfRender"    # Lcom/cerience/reader/pdf/CpdfRender;

    .prologue
    .line 68
    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/cerience/reader/cpdf/FontType1;-><init>(Ljava/lang/String;FILjava/lang/String;Lcom/cerience/reader/pdf/CpdfRender;)V

    .line 69
    return-void
.end method

.method private static base14Index(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 80
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xe

    if-lt v0, v1, :cond_1

    .line 84
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 81
    .restart local v0    # "i":I
    :cond_1
    sget-object v1, Lcom/cerience/reader/cpdf/FontBase14;->fontNames:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/cerience/reader/cpdf/FontBase14;->rsrcNames:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 80
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method static isBase14Font(Ljava/lang/String;)Z
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 76
    invoke-static {p0}, Lcom/cerience/reader/cpdf/FontBase14;->base14Index(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method getAssociatedDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 1

    .prologue
    .line 110
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontBase14;->makeEncodingDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    return-object v0
.end method

.method protected getBaseEncoding()Ljava/lang/String;
    .locals 1

    .prologue
    .line 123
    const-string v0, "StandardEncoding"

    return-object v0
.end method

.method getBaseFontName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 96
    sget-object v0, Lcom/cerience/reader/cpdf/FontBase14;->fontNames:[Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/cerience/reader/cpdf/FontBase14;->base14Index(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method getDifferencesArray()Lcom/cerience/reader/pdf/PDFArray;
    .locals 7

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 146
    iget-object v4, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    const-string v5, "Symbol"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    const-string v5, "ZapfDingbats"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_0
    move-object v0, v2

    .line 155
    :cond_1
    return-object v0

    .line 149
    :cond_2
    new-instance v0, Lcom/cerience/reader/pdf/PDFArray;

    invoke-direct {v0, v2}, Lcom/cerience/reader/pdf/PDFArray;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 150
    .local v0, "array":Lcom/cerience/reader/pdf/PDFArray;
    sget-object v4, Lcom/cerience/reader/cpdf/FontBase14;->differences:[Ljava/lang/String;

    array-length v5, v4

    move v2, v3

    :goto_0
    if-ge v2, v5, :cond_1

    aget-object v1, v4, v2

    .line 151
    .local v1, "s":Ljava/lang/String;
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 152
    new-instance v6, Ljava/lang/Integer;

    invoke-direct {v6, v1}, Ljava/lang/Integer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    .line 150
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 153
    :cond_3
    invoke-virtual {v0, v1}, Lcom/cerience/reader/pdf/PDFArray;->add(Ljava/lang/Object;)V

    goto :goto_1
.end method

.method protected getEncodingObject(I)Ljava/lang/Object;
    .locals 3
    .param p1, "objFormat"    # I

    .prologue
    const/4 v2, 0x1

    .line 115
    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    const-string v1, "Symbol"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    const-string v1, "ZapfDingbats"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    :cond_0
    const/4 v0, 0x0

    .line 119
    :goto_0
    return-object v0

    .line 117
    :cond_1
    if-ne p1, v2, :cond_2

    .line 118
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontBase14;->makeEncodingDict()Lcom/cerience/reader/pdf/PDFDict;

    move-result-object v0

    goto :goto_0

    .line 119
    :cond_2
    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontBase14;->refs:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method getGlyphHeight()I
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontBase14;->fontObj:Lcom/cerience/reader/render/FontObj;

    iget v0, v0, Lcom/cerience/reader/render/FontObj;->fontSize:I

    return v0
.end method

.method public getNumRefs()I
    .locals 2

    .prologue
    .line 89
    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    const-string v1, "Symbol"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    const-string v1, "ZapfDingbats"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 90
    :cond_0
    const/4 v0, 0x1

    .line 91
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x2

    goto :goto_0
.end method

.method getRsrcName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 101
    sget-object v0, Lcom/cerience/reader/cpdf/FontBase14;->rsrcNames:[Ljava/lang/String;

    iget-object v1, p0, Lcom/cerience/reader/cpdf/FontBase14;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/cerience/reader/cpdf/FontBase14;->base14Index(Ljava/lang/String;)I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method protected makeEncodingDict()Lcom/cerience/reader/pdf/PDFDict;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 128
    invoke-virtual {p0}, Lcom/cerience/reader/cpdf/FontBase14;->getDifferencesArray()Lcom/cerience/reader/pdf/PDFArray;

    move-result-object v1

    .line 129
    .local v1, "diffs":Lcom/cerience/reader/pdf/PDFArray;
    if-nez v1, :cond_0

    move-object v0, v3

    .line 142
    :goto_0
    return-object v0

    .line 132
    :cond_0
    new-instance v0, Lcom/cerience/reader/pdf/PDFDict;

    invoke-direct {v0, v3}, Lcom/cerience/reader/pdf/PDFDict;-><init>(Lcom/cerience/reader/pdf/XRef;)V

    .line 133
    .local v0, "dict":Lcom/cerience/reader/pdf/PDFDict;
    new-instance v2, Lcom/cerience/reader/pdf/PDFObject;

    invoke-direct {v2}, Lcom/cerience/reader/pdf/PDFObject;-><init>()V

    .line 135
    .local v2, "obj":Lcom/cerience/reader/pdf/PDFObject;
    const-string v3, "/Encoding"

    iput-object v3, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 136
    const-string v3, "/Type"

    invoke-virtual {v0, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 137
    const/4 v3, 0x7

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    .line 138
    iput-object v1, v2, Lcom/cerience/reader/pdf/PDFObject;->obj:Ljava/lang/Object;

    .line 139
    const-string v3, "/Differences"

    invoke-virtual {v0, v3, v2}, Lcom/cerience/reader/pdf/PDFDict;->add(Ljava/lang/String;Lcom/cerience/reader/pdf/PDFObject;)V

    .line 140
    const/16 v3, 0x8

    iput v3, v2, Lcom/cerience/reader/pdf/PDFObject;->type:I

    goto :goto_0
.end method
