.class public Lcom/cerience/reader/fofi/FoFiTrueType;
.super Lcom/cerience/reader/fofi/FoFiBase;
.source "FoFiTrueType.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;,
        Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;
    }
.end annotation


# static fields
.field private static final macGlyphNames:[Ljava/lang/String;

.field private static final transformScale:I = 0x4000

.field private static final ttcfTag:I = 0x74746366


# instance fields
.field private bPostTableRead:Z

.field private bbox:[I

.field private cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

.field private ffT1C:Lcom/cerience/reader/fofi/FoFiType1C;

.field private glyphLocations:[I

.field private glyphTable:Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

.field private locaFmt:I

.field private nCmaps:I

.field private nTables:I

.field private nameToGID:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private openTypeCFF:Z

.field private tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 66
    const/16 v0, 0x102

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 67
    const-string v2, ".notdef"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "null"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "CR"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "space"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 68
    const-string v2, "exclam"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "quotedbl"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "numbersign"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "dollar"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 69
    const-string v2, "percent"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "ampersand"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "quotesingle"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "parenleft"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 70
    const-string v2, "parenright"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "asterisk"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "plus"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "comma"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 71
    const-string v2, "hyphen"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "period"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "slash"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "zero"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 72
    const-string v2, "one"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "two"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "three"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "four"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 73
    const-string v2, "five"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "six"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "seven"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "eight"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 74
    const-string v2, "nine"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "colon"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "semicolon"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "less"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 75
    const-string v2, "equal"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "greater"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "question"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "at"

    aput-object v2, v0, v1

    const/16 v1, 0x24

    .line 76
    const-string v2, "A"

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const-string v2, "B"

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const-string v2, "C"

    aput-object v2, v0, v1

    const/16 v1, 0x27

    const-string v2, "D"

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 77
    const-string v2, "E"

    aput-object v2, v0, v1

    const/16 v1, 0x29

    const-string v2, "F"

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    const-string v2, "G"

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    const-string v2, "H"

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 78
    const-string v2, "I"

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    const-string v2, "J"

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    const-string v2, "K"

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    const-string v2, "L"

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 79
    const-string v2, "M"

    aput-object v2, v0, v1

    const/16 v1, 0x31

    const-string v2, "N"

    aput-object v2, v0, v1

    const/16 v1, 0x32

    const-string v2, "O"

    aput-object v2, v0, v1

    const/16 v1, 0x33

    const-string v2, "P"

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 80
    const-string v2, "Q"

    aput-object v2, v0, v1

    const/16 v1, 0x35

    const-string v2, "R"

    aput-object v2, v0, v1

    const/16 v1, 0x36

    const-string v2, "S"

    aput-object v2, v0, v1

    const/16 v1, 0x37

    const-string v2, "T"

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 81
    const-string v2, "U"

    aput-object v2, v0, v1

    const/16 v1, 0x39

    const-string v2, "V"

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    const-string v2, "W"

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    const-string v2, "X"

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 82
    const-string v2, "Y"

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    const-string v2, "Z"

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    const-string v2, "bracketleft"

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    const-string v2, "backslash"

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 83
    const-string v2, "bracketright"

    aput-object v2, v0, v1

    const/16 v1, 0x41

    const-string v2, "asciicircum"

    aput-object v2, v0, v1

    const/16 v1, 0x42

    const-string v2, "underscore"

    aput-object v2, v0, v1

    const/16 v1, 0x43

    const-string v2, "grave"

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 84
    const-string v2, "a"

    aput-object v2, v0, v1

    const/16 v1, 0x45

    const-string v2, "b"

    aput-object v2, v0, v1

    const/16 v1, 0x46

    const-string v2, "c"

    aput-object v2, v0, v1

    const/16 v1, 0x47

    const-string v2, "d"

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 85
    const-string v2, "e"

    aput-object v2, v0, v1

    const/16 v1, 0x49

    const-string v2, "f"

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    const-string v2, "g"

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    const-string v2, "h"

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 86
    const-string v2, "i"

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    const-string v2, "j"

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    const-string v2, "k"

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    const-string v2, "l"

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 87
    const-string v2, "m"

    aput-object v2, v0, v1

    const/16 v1, 0x51

    const-string v2, "n"

    aput-object v2, v0, v1

    const/16 v1, 0x52

    const-string v2, "o"

    aput-object v2, v0, v1

    const/16 v1, 0x53

    const-string v2, "p"

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 88
    const-string v2, "q"

    aput-object v2, v0, v1

    const/16 v1, 0x55

    const-string v2, "r"

    aput-object v2, v0, v1

    const/16 v1, 0x56

    const-string v2, "s"

    aput-object v2, v0, v1

    const/16 v1, 0x57

    const-string v2, "t"

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 89
    const-string v2, "u"

    aput-object v2, v0, v1

    const/16 v1, 0x59

    const-string v2, "v"

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    const-string v2, "w"

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    const-string v2, "x"

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 90
    const-string v2, "y"

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    const-string v2, "z"

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    const-string v2, "braceleft"

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    const-string v2, "bar"

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 91
    const-string v2, "braceright"

    aput-object v2, v0, v1

    const/16 v1, 0x61

    const-string v2, "asciitilde"

    aput-object v2, v0, v1

    const/16 v1, 0x62

    const-string v2, "Adieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x63

    const-string v2, "Aring"

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 92
    const-string v2, "Ccedilla"

    aput-object v2, v0, v1

    const/16 v1, 0x65

    const-string v2, "Eacute"

    aput-object v2, v0, v1

    const/16 v1, 0x66

    const-string v2, "Ntilde"

    aput-object v2, v0, v1

    const/16 v1, 0x67

    const-string v2, "Odieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 93
    const-string v2, "Udieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x69

    const-string v2, "aacute"

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    const-string v2, "agrave"

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    const-string v2, "acircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 94
    const-string v2, "adieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    const-string v2, "atilde"

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    const-string v2, "aring"

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    const-string v2, "ccedilla"

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 95
    const-string v2, "eacute"

    aput-object v2, v0, v1

    const/16 v1, 0x71

    const-string v2, "egrave"

    aput-object v2, v0, v1

    const/16 v1, 0x72

    const-string v2, "ecircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x73

    const-string v2, "edieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 96
    const-string v2, "iacute"

    aput-object v2, v0, v1

    const/16 v1, 0x75

    const-string v2, "igrave"

    aput-object v2, v0, v1

    const/16 v1, 0x76

    const-string v2, "icircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x77

    const-string v2, "idieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 97
    const-string v2, "ntilde"

    aput-object v2, v0, v1

    const/16 v1, 0x79

    const-string v2, "oacute"

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    const-string v2, "ograve"

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    const-string v2, "ocircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 98
    const-string v2, "odieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    const-string v2, "otilde"

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    const-string v2, "uacute"

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    const-string v2, "ugrave"

    aput-object v2, v0, v1

    const/16 v1, 0x80

    .line 99
    const-string v2, "ucircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0x81

    const-string v2, "udieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x82

    const-string v2, "dagger"

    aput-object v2, v0, v1

    const/16 v1, 0x83

    const-string v2, "degree"

    aput-object v2, v0, v1

    const/16 v1, 0x84

    .line 100
    const-string v2, "cent"

    aput-object v2, v0, v1

    const/16 v1, 0x85

    const-string v2, "sterling"

    aput-object v2, v0, v1

    const/16 v1, 0x86

    const-string v2, "section"

    aput-object v2, v0, v1

    const/16 v1, 0x87

    const-string v2, "bullet"

    aput-object v2, v0, v1

    const/16 v1, 0x88

    .line 101
    const-string v2, "paragraph"

    aput-object v2, v0, v1

    const/16 v1, 0x89

    const-string v2, "germandbls"

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    const-string v2, "registered"

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    const-string v2, "copyright"

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    .line 102
    const-string v2, "trademark"

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    const-string v2, "acute"

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    const-string v2, "dieresis"

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    const-string v2, "notequal"

    aput-object v2, v0, v1

    const/16 v1, 0x90

    .line 103
    const-string v2, "AE"

    aput-object v2, v0, v1

    const/16 v1, 0x91

    const-string v2, "Oslash"

    aput-object v2, v0, v1

    const/16 v1, 0x92

    const-string v2, "infinity"

    aput-object v2, v0, v1

    const/16 v1, 0x93

    const-string v2, "plusminus"

    aput-object v2, v0, v1

    const/16 v1, 0x94

    .line 104
    const-string v2, "lessequal"

    aput-object v2, v0, v1

    const/16 v1, 0x95

    const-string v2, "greaterequal"

    aput-object v2, v0, v1

    const/16 v1, 0x96

    const-string v2, "yen"

    aput-object v2, v0, v1

    const/16 v1, 0x97

    const-string v2, "mu1"

    aput-object v2, v0, v1

    const/16 v1, 0x98

    .line 105
    const-string v2, "partialdiff"

    aput-object v2, v0, v1

    const/16 v1, 0x99

    const-string v2, "summation"

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    const-string v2, "product"

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    const-string v2, "pi"

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    .line 106
    const-string v2, "integral"

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    const-string v2, "ordfeminine"

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    const-string v2, "ordmasculine"

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    const-string v2, "Ohm"

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    .line 107
    const-string v2, "ae"

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    const-string v2, "oslash"

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    const-string v2, "questiondown"

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    const-string v2, "exclamdown"

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    .line 108
    const-string v2, "logicalnot"

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    const-string v2, "radical"

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    const-string v2, "florin"

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    const-string v2, "approxequal"

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    .line 109
    const-string v2, "increment"

    aput-object v2, v0, v1

    const/16 v1, 0xa9

    const-string v2, "guillemotleft"

    aput-object v2, v0, v1

    const/16 v1, 0xaa

    const-string v2, "guillemotright"

    aput-object v2, v0, v1

    const/16 v1, 0xab

    const-string v2, "ellipsis"

    aput-object v2, v0, v1

    const/16 v1, 0xac

    .line 110
    const-string v2, "nbspace"

    aput-object v2, v0, v1

    const/16 v1, 0xad

    const-string v2, "Agrave"

    aput-object v2, v0, v1

    const/16 v1, 0xae

    const-string v2, "Atilde"

    aput-object v2, v0, v1

    const/16 v1, 0xaf

    const-string v2, "Otilde"

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    .line 111
    const-string v2, "OE"

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    const-string v2, "oe"

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    const-string v2, "endash"

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    const-string v2, "emdash"

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    .line 112
    const-string v2, "quotedblleft"

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    const-string v2, "quotedblright"

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    const-string v2, "quoteleft"

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    const-string v2, "quoteright"

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    .line 113
    const-string v2, "divide"

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    const-string v2, "lozenge"

    aput-object v2, v0, v1

    const/16 v1, 0xba

    const-string v2, "ydieresis"

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    const-string v2, "Ydieresis"

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    .line 114
    const-string v2, "fraction"

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    const-string v2, "currency"

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    const-string v2, "guilsinglleft"

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    const-string v2, "guilsinglright"

    aput-object v2, v0, v1

    const/16 v1, 0xc0

    .line 115
    const-string v2, "fi"

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    const-string v2, "fl"

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    const-string v2, "daggerdbl"

    aput-object v2, v0, v1

    const/16 v1, 0xc3

    const-string v2, "periodcentered"

    aput-object v2, v0, v1

    const/16 v1, 0xc4

    .line 116
    const-string v2, "quotesinglbase"

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    const-string v2, "quotedblbase"

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    const-string v2, "perthousand"

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    const-string v2, "Acircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    .line 117
    const-string v2, "Ecircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    const-string v2, "Aacute"

    aput-object v2, v0, v1

    const/16 v1, 0xca

    const-string v2, "Edieresis"

    aput-object v2, v0, v1

    const/16 v1, 0xcb

    const-string v2, "Egrave"

    aput-object v2, v0, v1

    const/16 v1, 0xcc

    .line 118
    const-string v2, "Iacute"

    aput-object v2, v0, v1

    const/16 v1, 0xcd

    const-string v2, "Icircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0xce

    const-string v2, "Idieresis"

    aput-object v2, v0, v1

    const/16 v1, 0xcf

    const-string v2, "Igrave"

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    .line 119
    const-string v2, "Oacute"

    aput-object v2, v0, v1

    const/16 v1, 0xd1

    const-string v2, "Ocircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0xd2

    const-string v2, "applelogo"

    aput-object v2, v0, v1

    const/16 v1, 0xd3

    const-string v2, "Ograve"

    aput-object v2, v0, v1

    const/16 v1, 0xd4

    .line 120
    const-string v2, "Uacute"

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    const-string v2, "Ucircumflex"

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    const-string v2, "Ugrave"

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    const-string v2, "dotlessi"

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    .line 121
    const-string v2, "circumflex"

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    const-string v2, "tilde"

    aput-object v2, v0, v1

    const/16 v1, 0xda

    const-string v2, "overscore"

    aput-object v2, v0, v1

    const/16 v1, 0xdb

    const-string v2, "breve"

    aput-object v2, v0, v1

    const/16 v1, 0xdc

    .line 122
    const-string v2, "dotaccent"

    aput-object v2, v0, v1

    const/16 v1, 0xdd

    const-string v2, "ring"

    aput-object v2, v0, v1

    const/16 v1, 0xde

    const-string v2, "cedilla"

    aput-object v2, v0, v1

    const/16 v1, 0xdf

    const-string v2, "hungarumlaut"

    aput-object v2, v0, v1

    const/16 v1, 0xe0

    .line 123
    const-string v2, "ogonek"

    aput-object v2, v0, v1

    const/16 v1, 0xe1

    const-string v2, "caron"

    aput-object v2, v0, v1

    const/16 v1, 0xe2

    const-string v2, "Lslash"

    aput-object v2, v0, v1

    const/16 v1, 0xe3

    const-string v2, "lslash"

    aput-object v2, v0, v1

    const/16 v1, 0xe4

    .line 124
    const-string v2, "Scaron"

    aput-object v2, v0, v1

    const/16 v1, 0xe5

    const-string v2, "scaron"

    aput-object v2, v0, v1

    const/16 v1, 0xe6

    const-string v2, "Zcaron"

    aput-object v2, v0, v1

    const/16 v1, 0xe7

    const-string v2, "zcaron"

    aput-object v2, v0, v1

    const/16 v1, 0xe8

    .line 125
    const-string v2, "brokenbar"

    aput-object v2, v0, v1

    const/16 v1, 0xe9

    const-string v2, "Eth"

    aput-object v2, v0, v1

    const/16 v1, 0xea

    const-string v2, "eth"

    aput-object v2, v0, v1

    const/16 v1, 0xeb

    const-string v2, "Yacute"

    aput-object v2, v0, v1

    const/16 v1, 0xec

    .line 126
    const-string v2, "yacute"

    aput-object v2, v0, v1

    const/16 v1, 0xed

    const-string v2, "Thorn"

    aput-object v2, v0, v1

    const/16 v1, 0xee

    const-string v2, "thorn"

    aput-object v2, v0, v1

    const/16 v1, 0xef

    const-string v2, "minus"

    aput-object v2, v0, v1

    const/16 v1, 0xf0

    .line 127
    const-string v2, "multiply"

    aput-object v2, v0, v1

    const/16 v1, 0xf1

    const-string v2, "onesuperior"

    aput-object v2, v0, v1

    const/16 v1, 0xf2

    const-string v2, "twosuperior"

    aput-object v2, v0, v1

    const/16 v1, 0xf3

    const-string v2, "threesuperior"

    aput-object v2, v0, v1

    const/16 v1, 0xf4

    .line 128
    const-string v2, "onehalf"

    aput-object v2, v0, v1

    const/16 v1, 0xf5

    const-string v2, "onequarter"

    aput-object v2, v0, v1

    const/16 v1, 0xf6

    const-string v2, "threequarters"

    aput-object v2, v0, v1

    const/16 v1, 0xf7

    const-string v2, "franc"

    aput-object v2, v0, v1

    const/16 v1, 0xf8

    .line 129
    const-string v2, "Gbreve"

    aput-object v2, v0, v1

    const/16 v1, 0xf9

    const-string v2, "gbreve"

    aput-object v2, v0, v1

    const/16 v1, 0xfa

    const-string v2, "Idot"

    aput-object v2, v0, v1

    const/16 v1, 0xfb

    const-string v2, "Scedilla"

    aput-object v2, v0, v1

    const/16 v1, 0xfc

    .line 130
    const-string v2, "scedilla"

    aput-object v2, v0, v1

    const/16 v1, 0xfd

    const-string v2, "Cacute"

    aput-object v2, v0, v1

    const/16 v1, 0xfe

    const-string v2, "cacute"

    aput-object v2, v0, v1

    const/16 v1, 0xff

    const-string v2, "Ccaron"

    aput-object v2, v0, v1

    const/16 v1, 0x100

    .line 131
    const-string v2, "ccaron"

    aput-object v2, v0, v1

    const/16 v1, 0x101

    const-string v2, "dmacron"

    aput-object v2, v0, v1

    .line 66
    sput-object v0, Lcom/cerience/reader/fofi/FoFiTrueType;->macGlyphNames:[Ljava/lang/String;

    .line 132
    return-void
.end method

.method public constructor <init>(Lcom/cerience/reader/pdf/PDFStream;)V
    .locals 3
    .param p1, "embFontStr"    # Lcom/cerience/reader/pdf/PDFStream;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 201
    invoke-direct {p0, p1}, Lcom/cerience/reader/fofi/FoFiBase;-><init>(Lcom/cerience/reader/pdf/PDFStream;)V

    .line 141
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bbox:[I

    .line 147
    iput-boolean v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bPostTableRead:Z

    .line 202
    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    .line 203
    iput v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nTables:I

    .line 204
    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    .line 205
    iput v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    .line 206
    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    .line 207
    return-void
.end method

.method private constructor <init>([BI)V
    .locals 3
    .param p1, "bufA"    # [B
    .param p2, "lenA"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 190
    invoke-direct {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiBase;-><init>([BI)V

    .line 141
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bbox:[I

    .line 147
    iput-boolean v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bPostTableRead:Z

    .line 191
    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    .line 192
    iput v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nTables:I

    .line 193
    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    .line 194
    iput v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    .line 195
    iput-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    .line 196
    array-length v0, p1

    iput v0, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->uncompressedFontSize:I

    .line 197
    invoke-virtual {p0}, Lcom/cerience/reader/fofi/FoFiTrueType;->parse()V

    .line 198
    return-void
.end method

.method private cvtGlyphToPath(Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;[II)Landroid/graphics/Path;
    .locals 13
    .param p1, "glyphTable"    # Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;
    .param p2, "glyphLocations"    # [I
    .param p3, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 504
    const/4 v7, 0x0

    .line 505
    .local v7, "path":Landroid/graphics/Path;
    iget v11, p1, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    aget v12, p2, p3

    add-int v8, v11, v12

    .line 506
    .local v8, "pos":I
    add-int/lit8 v11, p3, 0x1

    aget v11, p2, v11

    aget v12, p2, p3

    sub-int v5, v11, v12

    .line 507
    .local v5, "glyphLength":I
    if-lez v5, :cond_1

    .line 508
    new-instance v7, Landroid/graphics/Path;

    .end local v7    # "path":Landroid/graphics/Path;
    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 510
    .restart local v7    # "path":Landroid/graphics/Path;
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v6

    .line 511
    .local v6, "numberOfContours":I
    add-int/lit8 v8, v8, 0xa

    .line 512
    if-lez v6, :cond_2

    .line 514
    const/4 v11, 0x0

    invoke-virtual {p0, v8, v6, v7, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->addSimpleGlyphToPath(IILandroid/graphics/Path;[I)V

    .line 581
    :cond_0
    invoke-virtual {v7}, Landroid/graphics/Path;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 582
    const/4 v7, 0x0

    .line 585
    .end local v6    # "numberOfContours":I
    :cond_1
    return-object v7

    .line 516
    .restart local v6    # "numberOfContours":I
    :cond_2
    const/4 v11, -0x1

    if-ne v6, v11, :cond_0

    .line 518
    const/4 v11, 0x6

    new-array v10, v11, [I

    .line 519
    .local v10, "transform":[I
    const/4 v2, 0x1

    .line 520
    .local v2, "bMoreComponents":Z
    :cond_3
    :goto_0
    if-eqz v2, :cond_0

    .line 521
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v3

    .line 522
    .local v3, "flags":I
    add-int/lit8 v8, v8, 0x2

    .line 523
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v4

    .line 524
    .local v4, "glyphIndex":I
    add-int/lit8 v8, v8, 0x2

    .line 525
    and-int/lit8 v11, v3, 0x20

    if-nez v11, :cond_4

    .line 526
    const/4 v2, 0x0

    .line 530
    :cond_4
    and-int/lit8 v11, v3, 0x1

    if-eqz v11, :cond_6

    .line 531
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v0

    .line 532
    .local v0, "arg1":I
    add-int/lit8 v8, v8, 0x2

    .line 533
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v1

    .line 534
    .local v1, "arg2":I
    add-int/lit8 v8, v8, 0x2

    .line 541
    :goto_1
    const/4 v11, 0x0

    const/16 v12, 0x4000

    aput v12, v10, v11

    .line 542
    const/4 v11, 0x1

    const/4 v12, 0x0

    aput v12, v10, v11

    .line 543
    const/4 v11, 0x2

    const/4 v12, 0x0

    aput v12, v10, v11

    .line 544
    const/4 v11, 0x3

    const/16 v12, 0x4000

    aput v12, v10, v11

    .line 545
    const/4 v11, 0x4

    aput v0, v10, v11

    .line 546
    const/4 v11, 0x5

    aput v1, v10, v11

    .line 547
    and-int/lit8 v11, v3, 0x8

    if-eqz v11, :cond_7

    .line 548
    const/4 v11, 0x0

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 549
    add-int/lit8 v8, v8, 0x2

    .line 550
    const/4 v11, 0x3

    const/4 v12, 0x0

    aget v12, v10, v12

    aput v12, v10, v11

    .line 567
    :cond_5
    :goto_2
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    if-ge v4, v11, :cond_3

    .line 568
    iget v11, p1, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    aget v12, p2, v4

    add-int v9, v11, v12

    .line 569
    .local v9, "pos2":I
    add-int/lit8 v11, v4, 0x1

    aget v11, p2, v11

    aget v12, p2, v4

    sub-int v5, v11, v12

    .line 570
    if-lez v5, :cond_3

    .line 571
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v6

    .line 572
    add-int/lit8 v9, v9, 0xa

    .line 573
    if-lez v6, :cond_3

    .line 575
    invoke-virtual {p0, v9, v6, v7, v10}, Lcom/cerience/reader/fofi/FoFiTrueType;->addSimpleGlyphToPath(IILandroid/graphics/Path;[I)V

    goto :goto_0

    .line 536
    .end local v0    # "arg1":I
    .end local v1    # "arg2":I
    .end local v9    # "pos2":I
    :cond_6
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS8(I)I

    move-result v0

    .line 537
    .restart local v0    # "arg1":I
    add-int/lit8 v8, v8, 0x1

    .line 538
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS8(I)I

    move-result v1

    .line 539
    .restart local v1    # "arg2":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 551
    :cond_7
    and-int/lit8 v11, v3, 0x40

    if-eqz v11, :cond_8

    .line 552
    const/4 v11, 0x0

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 553
    add-int/lit8 v8, v8, 0x2

    .line 554
    const/4 v11, 0x3

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 555
    add-int/lit8 v8, v8, 0x2

    .line 556
    goto :goto_2

    :cond_8
    and-int/lit16 v11, v3, 0x80

    if-eqz v11, :cond_5

    .line 557
    const/4 v11, 0x0

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 558
    add-int/lit8 v8, v8, 0x2

    .line 559
    const/4 v11, 0x1

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 560
    add-int/lit8 v8, v8, 0x2

    .line 561
    const/4 v11, 0x2

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 562
    add-int/lit8 v8, v8, 0x2

    .line 563
    const/4 v11, 0x3

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v12

    aput v12, v10, v11

    .line 564
    add-int/lit8 v8, v8, 0x2

    goto :goto_2
.end method

.method public static load(Ljava/lang/String;)Lcom/cerience/reader/fofi/FoFiTrueType;
    .locals 5
    .param p0, "fileName"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 175
    invoke-static {p0}, Lcom/cerience/reader/fofi/FoFiBase;->readFile(Ljava/lang/String;)[B

    move-result-object v2

    .local v2, "fileA":[B
    if-nez v2, :cond_0

    move-object v1, v3

    .line 184
    :goto_0
    return-object v1

    .line 179
    :cond_0
    :try_start_0
    new-instance v1, Lcom/cerience/reader/fofi/FoFiTrueType;

    array-length v4, v2

    invoke-direct {v1, v2, v4}, Lcom/cerience/reader/fofi/FoFiTrueType;-><init>([BI)V
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "ff":Lcom/cerience/reader/fofi/FoFiTrueType;
    goto :goto_0

    .line 181
    .end local v1    # "ff":Lcom/cerience/reader/fofi/FoFiTrueType;
    :catch_0
    move-exception v0

    .local v0, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    move-object v1, v3

    .line 182
    goto :goto_0
.end method

.method public static make([BI)Lcom/cerience/reader/fofi/FoFiTrueType;
    .locals 2
    .param p0, "fileA"    # [B
    .param p1, "lenA"    # I

    .prologue
    .line 159
    :try_start_0
    new-instance v1, Lcom/cerience/reader/fofi/FoFiTrueType;

    invoke-direct {v1, p0, p1}, Lcom/cerience/reader/fofi/FoFiTrueType;-><init>([BI)V
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 164
    :goto_0
    return-object v1

    .line 161
    :catch_0
    move-exception v0

    .line 162
    .local v0, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method addSimpleGlyphToPath(IILandroid/graphics/Path;[I)V
    .locals 31
    .param p1, "pos"    # I
    .param p2, "numberOfContours"    # I
    .param p3, "path"    # Landroid/graphics/Path;
    .param p4, "transform"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 688
    move/from16 v0, p2

    new-array v9, v0, [I

    .line 689
    .local v9, "endPtsOfContours":[I
    const/4 v12, 0x0

    .local v12, "k":I
    :goto_0
    move/from16 v0, p2

    if-lt v12, v0, :cond_1

    .line 694
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v27

    add-int/lit8 v27, v27, 0x2

    add-int p1, p1, v27

    .line 696
    add-int/lit8 v27, p2, -0x1

    aget v27, v9, v27

    add-int/lit8 v15, v27, 0x1

    .line 697
    .local v15, "numberOfPoints":I
    new-array v11, v15, [B

    .line 698
    .local v11, "flags":[B
    const/4 v12, 0x0

    :goto_1
    if-lt v12, v15, :cond_2

    .line 711
    new-array v0, v15, [I

    move-object/from16 v22, v0

    .line 712
    .local v22, "xOffsets":[I
    const/4 v12, 0x0

    :goto_2
    if-lt v12, v15, :cond_5

    .line 737
    new-array v0, v15, [I

    move-object/from16 v26, v0

    .line 738
    .local v26, "yOffsets":[I
    const/4 v12, 0x0

    :goto_3
    if-lt v12, v15, :cond_9

    .line 758
    const/16 v17, 0x0

    .line 759
    .local v17, "pointNumber":I
    const/16 v19, 0x0

    .line 760
    .local v19, "xLoc":I
    const/16 v23, 0x0

    .line 761
    .local v23, "yLoc":I
    move/from16 v21, v19

    .line 762
    .local v21, "xLocStart":I
    move/from16 v25, v23

    .line 763
    .local v25, "yLocStart":I
    if-nez p4, :cond_17

    .line 764
    const/4 v12, 0x0

    :goto_4
    move/from16 v0, p2

    if-lt v12, v0, :cond_d

    .line 902
    :cond_0
    return-void

    .line 690
    .end local v11    # "flags":[B
    .end local v15    # "numberOfPoints":I
    .end local v17    # "pointNumber":I
    .end local v19    # "xLoc":I
    .end local v21    # "xLocStart":I
    .end local v22    # "xOffsets":[I
    .end local v23    # "yLoc":I
    .end local v25    # "yLocStart":I
    .end local v26    # "yOffsets":[I
    :cond_1
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v27

    aput v27, v9, v12

    .line 691
    add-int/lit8 p1, p1, 0x2

    .line 689
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 699
    .restart local v11    # "flags":[B
    .restart local v15    # "numberOfPoints":I
    :cond_2
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v27

    move/from16 v0, v27

    int-to-byte v0, v0

    move/from16 v27, v0

    aput-byte v27, v11, v12

    .line 700
    add-int/lit8 p1, p1, 0x1

    .line 701
    aget-byte v27, v11, v12

    and-int/lit8 v27, v27, 0x8

    if-eqz v27, :cond_3

    .line 702
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v18

    .line 703
    .local v18, "repeat":I
    add-int/lit8 p1, p1, 0x1

    .line 704
    :goto_5
    if-gtz v18, :cond_4

    .line 698
    .end local v18    # "repeat":I
    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 705
    .restart local v18    # "repeat":I
    :cond_4
    add-int/lit8 v12, v12, 0x1

    .line 706
    add-int/lit8 v27, v12, -0x1

    aget-byte v27, v11, v27

    aput-byte v27, v11, v12

    .line 704
    add-int/lit8 v18, v18, -0x1

    goto :goto_5

    .line 713
    .end local v18    # "repeat":I
    .restart local v22    # "xOffsets":[I
    :cond_5
    aget-byte v10, v11, v12

    .line 719
    .local v10, "flag":I
    and-int/lit8 v27, v10, 0x2

    if-eqz v27, :cond_7

    .line 721
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v27

    aput v27, v22, v12

    .line 722
    add-int/lit8 p1, p1, 0x1

    .line 723
    and-int/lit8 v27, v10, 0x10

    if-nez v27, :cond_6

    .line 724
    aget v27, v22, v12

    move/from16 v0, v27

    neg-int v0, v0

    move/from16 v27, v0

    aput v27, v22, v12

    .line 712
    :cond_6
    :goto_6
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    .line 728
    :cond_7
    and-int/lit8 v27, v10, 0x10

    if-eqz v27, :cond_8

    .line 729
    const/16 v27, 0x0

    aput v27, v22, v12

    goto :goto_6

    .line 731
    :cond_8
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v27

    aput v27, v22, v12

    .line 732
    add-int/lit8 p1, p1, 0x2

    goto :goto_6

    .line 739
    .end local v10    # "flag":I
    .restart local v26    # "yOffsets":[I
    :cond_9
    aget-byte v10, v11, v12

    .line 740
    .restart local v10    # "flag":I
    and-int/lit8 v27, v10, 0x4

    if-eqz v27, :cond_b

    .line 742
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v27

    aput v27, v26, v12

    .line 743
    add-int/lit8 p1, p1, 0x1

    .line 744
    and-int/lit8 v27, v10, 0x20

    if-nez v27, :cond_a

    .line 745
    aget v27, v26, v12

    move/from16 v0, v27

    neg-int v0, v0

    move/from16 v27, v0

    aput v27, v26, v12

    .line 738
    :cond_a
    :goto_7
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_3

    .line 749
    :cond_b
    and-int/lit8 v27, v10, 0x20

    if-eqz v27, :cond_c

    .line 750
    const/16 v27, 0x0

    aput v27, v26, v12

    goto :goto_7

    .line 752
    :cond_c
    invoke-virtual/range {p0 .. p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v27

    aput v27, v26, v12

    .line 753
    add-int/lit8 p1, p1, 0x2

    goto :goto_7

    .line 765
    .end local v10    # "flag":I
    .restart local v17    # "pointNumber":I
    .restart local v19    # "xLoc":I
    .restart local v21    # "xLocStart":I
    .restart local v23    # "yLoc":I
    .restart local v25    # "yLocStart":I
    :cond_d
    aget v8, v9, v12

    .line 766
    .local v8, "endPtOfContour":I
    add-int/lit8 v27, v8, -0x1

    move/from16 v0, v17

    move/from16 v1, v27

    if-ge v0, v1, :cond_16

    .line 767
    aget-byte v27, v11, v17

    and-int/lit8 v27, v27, 0x1

    if-nez v27, :cond_10

    .line 770
    move/from16 v20, v19

    .line 771
    .local v20, "xLoc2":I
    move/from16 v24, v23

    .line 773
    .local v24, "yLoc2":I
    move/from16 v16, v17

    .local v16, "pn":I
    :goto_8
    move/from16 v0, v16

    if-le v0, v8, :cond_f

    .line 777
    move/from16 v21, v20

    .line 778
    move/from16 v25, v24

    .line 779
    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v24

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 788
    .end local v16    # "pn":I
    .end local v20    # "xLoc2":I
    .end local v24    # "yLoc2":I
    :cond_e
    :goto_9
    move/from16 v0, v17

    if-le v0, v8, :cond_11

    .line 764
    :goto_a
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_4

    .line 774
    .restart local v16    # "pn":I
    .restart local v20    # "xLoc2":I
    .restart local v24    # "yLoc2":I
    :cond_f
    aget v27, v22, v16

    add-int v20, v20, v27

    .line 775
    aget v27, v26, v16

    add-int v24, v24, v27

    .line 773
    add-int/lit8 v16, v16, 0x1

    goto :goto_8

    .line 781
    .end local v16    # "pn":I
    .end local v20    # "xLoc2":I
    .end local v24    # "yLoc2":I
    :cond_10
    aget v27, v22, v17

    add-int v19, v19, v27

    .line 782
    aget v27, v26, v17

    add-int v23, v23, v27

    .line 783
    move/from16 v21, v19

    .line 784
    move/from16 v25, v23

    .line 785
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 786
    add-int/lit8 v17, v17, 0x1

    .line 788
    goto :goto_9

    .line 789
    :cond_11
    aget v27, v22, v17

    add-int v19, v19, v27

    .line 790
    aget v27, v26, v17

    add-int v23, v23, v27

    .line 791
    aget-byte v27, v11, v17

    and-int/lit8 v27, v27, 0x1

    if-eqz v27, :cond_12

    const/4 v5, 0x1

    .line 792
    .local v5, "bOnCurve":Z
    :goto_b
    add-int/lit8 v17, v17, 0x1

    .line 793
    if-eqz v5, :cond_13

    .line 795
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 796
    move/from16 v0, v17

    if-le v0, v8, :cond_e

    .line 797
    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_9

    .line 791
    .end local v5    # "bOnCurve":Z
    :cond_12
    const/4 v5, 0x0

    goto :goto_b

    .line 803
    .restart local v5    # "bOnCurve":Z
    :cond_13
    move/from16 v0, v17

    if-gt v0, v8, :cond_15

    .line 804
    aget v27, v22, v17

    add-int v13, v19, v27

    .line 805
    .local v13, "nextXLoc":I
    aget v27, v26, v17

    add-int v14, v23, v27

    .line 806
    .local v14, "nextYLoc":I
    aget-byte v27, v11, v17

    and-int/lit8 v27, v27, 0x1

    if-eqz v27, :cond_14

    .line 808
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    int-to-float v0, v13

    move/from16 v29, v0

    int-to-float v0, v14

    move/from16 v30, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 809
    move/from16 v19, v13

    .line 810
    move/from16 v23, v14

    .line 811
    add-int/lit8 v17, v17, 0x1

    .line 812
    move/from16 v0, v17

    if-le v0, v8, :cond_e

    .line 813
    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_9

    .line 817
    :cond_14
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    add-int v29, v19, v13

    div-int/lit8 v29, v29, 0x2

    move/from16 v0, v29

    int-to-float v0, v0

    move/from16 v29, v0

    add-int v30, v23, v14

    div-int/lit8 v30, v30, 0x2

    move/from16 v0, v30

    int-to-float v0, v0

    move/from16 v30, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    goto/16 :goto_9

    .line 821
    .end local v13    # "nextXLoc":I
    .end local v14    # "nextYLoc":I
    :cond_15
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v29, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v30, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    goto/16 :goto_9

    .line 829
    .end local v5    # "bOnCurve":Z
    :cond_16
    aget v27, v22, v17

    add-int v19, v19, v27

    .line 830
    aget v27, v26, v17

    add-int v23, v23, v27

    .line 831
    add-int/lit8 v17, v17, 0x1

    .line 828
    move/from16 v0, v17

    if-le v0, v8, :cond_16

    goto/16 :goto_a

    .line 837
    .end local v8    # "endPtOfContour":I
    :cond_17
    const/16 v27, 0x4

    aget v27, p4, v27

    add-int v19, v19, v27

    .line 838
    const/16 v27, 0x5

    aget v27, p4, v27

    add-int v23, v23, v27

    .line 839
    const/4 v12, 0x0

    :goto_c
    move/from16 v0, p2

    if-ge v12, v0, :cond_0

    .line 840
    aget v8, v9, v12

    .line 841
    .restart local v8    # "endPtOfContour":I
    add-int/lit8 v27, v8, -0x1

    move/from16 v0, v17

    move/from16 v1, v27

    if-ge v0, v1, :cond_1e

    .line 842
    aget v6, v22, v17

    .line 843
    .local v6, "deltaX":I
    aget v7, v26, v17

    .line 844
    .local v7, "deltaY":I
    const/16 v27, 0x0

    aget v27, p4, v27

    mul-int v27, v27, v6

    const/16 v28, 0x2

    aget v28, p4, v28

    mul-int v28, v28, v7

    add-int v27, v27, v28

    move/from16 v0, v27

    div-int/lit16 v0, v0, 0x4000

    move/from16 v27, v0

    add-int v19, v19, v27

    .line 845
    const/16 v27, 0x1

    aget v27, p4, v27

    mul-int v27, v27, v6

    const/16 v28, 0x3

    aget v28, p4, v28

    mul-int v28, v28, v7

    add-int v27, v27, v28

    move/from16 v0, v27

    div-int/lit16 v0, v0, 0x4000

    move/from16 v27, v0

    add-int v23, v23, v27

    .line 846
    move/from16 v21, v19

    .line 847
    move/from16 v25, v23

    .line 848
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 849
    add-int/lit8 v17, v17, 0x1

    .line 850
    :cond_18
    :goto_d
    move/from16 v0, v17

    if-le v0, v8, :cond_19

    .line 839
    .end local v6    # "deltaX":I
    .end local v7    # "deltaY":I
    :goto_e
    add-int/lit8 v12, v12, 0x1

    goto :goto_c

    .line 851
    .restart local v6    # "deltaX":I
    .restart local v7    # "deltaY":I
    :cond_19
    aget v6, v22, v17

    .line 852
    aget v7, v26, v17

    .line 853
    const/16 v27, 0x0

    aget v27, p4, v27

    mul-int v27, v27, v6

    const/16 v28, 0x2

    aget v28, p4, v28

    mul-int v28, v28, v7

    add-int v27, v27, v28

    move/from16 v0, v27

    div-int/lit16 v0, v0, 0x4000

    move/from16 v27, v0

    add-int v19, v19, v27

    .line 854
    const/16 v27, 0x1

    aget v27, p4, v27

    mul-int v27, v27, v6

    const/16 v28, 0x3

    aget v28, p4, v28

    mul-int v28, v28, v7

    add-int v27, v27, v28

    move/from16 v0, v27

    div-int/lit16 v0, v0, 0x4000

    move/from16 v27, v0

    add-int v23, v23, v27

    .line 855
    aget-byte v27, v11, v17

    and-int/lit8 v27, v27, 0x1

    if-eqz v27, :cond_1a

    const/4 v5, 0x1

    .line 856
    .restart local v5    # "bOnCurve":Z
    :goto_f
    add-int/lit8 v17, v17, 0x1

    .line 857
    if-eqz v5, :cond_1b

    .line 859
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 860
    move/from16 v0, v17

    if-le v0, v8, :cond_18

    .line 861
    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_d

    .line 855
    .end local v5    # "bOnCurve":Z
    :cond_1a
    const/4 v5, 0x0

    goto :goto_f

    .line 867
    .restart local v5    # "bOnCurve":Z
    :cond_1b
    move/from16 v0, v17

    if-gt v0, v8, :cond_1d

    .line 868
    aget v6, v22, v17

    .line 869
    aget v7, v26, v17

    .line 870
    const/16 v27, 0x0

    aget v27, p4, v27

    mul-int v27, v27, v6

    const/16 v28, 0x2

    aget v28, p4, v28

    mul-int v28, v28, v7

    add-int v27, v27, v28

    move/from16 v0, v27

    div-int/lit16 v0, v0, 0x4000

    move/from16 v27, v0

    add-int v13, v19, v27

    .line 871
    .restart local v13    # "nextXLoc":I
    const/16 v27, 0x1

    aget v27, p4, v27

    mul-int v27, v27, v6

    const/16 v28, 0x3

    aget v28, p4, v28

    mul-int v28, v28, v7

    add-int v27, v27, v28

    move/from16 v0, v27

    div-int/lit16 v0, v0, 0x4000

    move/from16 v27, v0

    add-int v14, v23, v27

    .line 872
    .restart local v14    # "nextYLoc":I
    aget-byte v27, v11, v17

    and-int/lit8 v27, v27, 0x1

    if-eqz v27, :cond_1c

    .line 874
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    int-to-float v0, v13

    move/from16 v29, v0

    int-to-float v0, v14

    move/from16 v30, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 875
    move/from16 v19, v13

    .line 876
    move/from16 v23, v14

    .line 877
    add-int/lit8 v17, v17, 0x1

    .line 878
    move/from16 v0, v17

    if-le v0, v8, :cond_18

    .line 879
    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v28, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_d

    .line 883
    :cond_1c
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    add-int v29, v19, v13

    div-int/lit8 v29, v29, 0x2

    move/from16 v0, v29

    int-to-float v0, v0

    move/from16 v29, v0

    add-int v30, v23, v14

    div-int/lit8 v30, v30, 0x2

    move/from16 v0, v30

    int-to-float v0, v0

    move/from16 v30, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    goto/16 :goto_d

    .line 887
    .end local v13    # "nextXLoc":I
    .end local v14    # "nextYLoc":I
    :cond_1d
    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v27, v0

    move/from16 v0, v23

    int-to-float v0, v0

    move/from16 v28, v0

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v29, v0

    move/from16 v0, v25

    int-to-float v0, v0

    move/from16 v30, v0

    move-object/from16 v0, p3

    move/from16 v1, v27

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    goto/16 :goto_d

    .line 895
    .end local v5    # "bOnCurve":Z
    .end local v6    # "deltaX":I
    .end local v7    # "deltaY":I
    :cond_1e
    aget v27, v22, v17

    add-int v19, v19, v27

    .line 896
    aget v27, v26, v17

    add-int v23, v23, v27

    .line 897
    add-int/lit8 v17, v17, 0x1

    .line 894
    move/from16 v0, v17

    if-le v0, v8, :cond_1e

    goto/16 :goto_e
.end method

.method public getCmapEncoding(I)I
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 271
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v0, v0, p1

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->encoding:I

    return v0
.end method

.method public getCmapPlatform(I)I
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 263
    iget-object v0, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v0, v0, p1

    iget v0, v0, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->platform:I

    return v0
.end method

.method public getNumCmaps()I
    .locals 1

    .prologue
    .line 255
    iget v0, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    return v0
.end method

.method public init()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 214
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    if-eqz v2, :cond_0

    .line 215
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->embFontStr:Lcom/cerience/reader/pdf/PDFStream;

    invoke-virtual {p0, v2}, Lcom/cerience/reader/fofi/FoFiTrueType;->bufferEmbFontFile(Lcom/cerience/reader/pdf/PDFStream;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 217
    :try_start_0
    invoke-virtual {p0}, Lcom/cerience/reader/fofi/FoFiTrueType;->parse()V
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 227
    const/4 v1, 0x1

    :cond_0
    :goto_0
    return v1

    .line 218
    :catch_0
    move-exception v0

    .line 219
    .local v0, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    goto :goto_0
.end method

.method public loadGlyphPath(I)V
    .locals 3
    .param p1, "glyphIndex"    # I

    .prologue
    .line 234
    iget v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    if-ge p1, v1, :cond_0

    .line 235
    iget-boolean v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->openTypeCFF:Z

    if-nez v1, :cond_1

    .line 236
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphTable:Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    if-eqz v1, :cond_0

    .line 238
    :try_start_0
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphTable:Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphLocations:[I

    invoke-direct {p0, v1, v2, p1}, Lcom/cerience/reader/fofi/FoFiTrueType;->cvtGlyphToPath(Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;[II)Landroid/graphics/Path;

    move-result-object v0

    .line 239
    .local v0, "path":Landroid/graphics/Path;
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPaths:[Landroid/graphics/Path;

    aput-object v0, v1, p1

    .line 240
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPathLoaded:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, p1
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 248
    .end local v0    # "path":Landroid/graphics/Path;
    :cond_0
    :goto_0
    return-void

    .line 245
    :cond_1
    iget-object v1, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->ffT1C:Lcom/cerience/reader/fofi/FoFiType1C;

    invoke-virtual {v1, p1}, Lcom/cerience/reader/fofi/FoFiType1C;->loadGlyphPath(I)V

    goto :goto_0

    .line 241
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method makeString(II)Ljava/lang/String;
    .locals 3
    .param p1, "start"    # I
    .param p2, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 673
    invoke-virtual {p0, p1, p2}, Lcom/cerience/reader/fofi/FoFiTrueType;->checkRegion(II)V

    .line 677
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p2}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 678
    .local v0, "buf":Ljava/lang/StringBuffer;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, p2, :cond_0

    .line 681
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 679
    :cond_0
    add-int v2, p1, v1

    invoke-virtual {p0, v2}, Lcom/cerience/reader/fofi/FoFiTrueType;->getChar(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 678
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public mapCodeToGID(II)I
    .locals 16
    .param p1, "i"    # I
    .param p2, "c"    # I

    .prologue
    .line 284
    if-ltz p1, :cond_0

    move-object/from16 v0, p0

    iget v14, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    move/from16 v0, p1

    if-lt v0, v14, :cond_2

    .line 285
    :cond_0
    const/4 v6, 0x0

    .line 348
    :cond_1
    :goto_0
    return v6

    .line 287
    :cond_2
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v14, v14, p1

    iget v8, v14, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->offset:I

    .line 289
    .local v8, "pos":I
    :try_start_0
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v14, v14, p1

    iget v14, v14, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->fmt:I

    sparse-switch v14, :sswitch_data_0

    .line 341
    const/4 v6, 0x0

    goto :goto_0

    .line 291
    :sswitch_0
    if-ltz p2, :cond_3

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v14, v14, p1

    iget v14, v14, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->len:I

    add-int/lit8 v14, v14, -0x6

    move/from16 v0, p2

    if-lt v0, v14, :cond_4

    .line 292
    :cond_3
    const/4 v6, 0x0

    goto :goto_0

    .line 294
    :cond_4
    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v14, v14, p1

    iget v14, v14, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->offset:I

    add-int/lit8 v14, v14, 0x6

    add-int v14, v14, p2

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v6

    .line 295
    .local v6, "gid":I
    goto :goto_0

    .line 297
    .end local v6    # "gid":I
    :sswitch_1
    add-int/lit8 v14, v8, 0x6

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v14

    div-int/lit8 v9, v14, 0x2

    .line 298
    .local v9, "segCnt":I
    const/4 v1, -0x1

    .line 299
    .local v1, "a":I
    add-int/lit8 v2, v9, -0x1

    .line 300
    .local v2, "b":I
    add-int/lit8 v14, v8, 0xe

    mul-int/lit8 v15, v2, 0x2

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v11

    .line 301
    .local v11, "segEnd":I
    move/from16 v0, p2

    if-le v0, v11, :cond_6

    .line 304
    const/4 v6, 0x0

    goto :goto_0

    .line 308
    :cond_5
    add-int v14, v1, v2

    div-int/lit8 v7, v14, 0x2

    .line 309
    .local v7, "m":I
    add-int/lit8 v14, v8, 0xe

    mul-int/lit8 v15, v7, 0x2

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v11

    .line 310
    move/from16 v0, p2

    if-ge v11, v0, :cond_7

    .line 311
    move v1, v7

    .line 307
    .end local v7    # "m":I
    :cond_6
    :goto_1
    sub-int v14, v2, v1

    const/4 v15, 0x1

    if-gt v14, v15, :cond_5

    .line 316
    add-int/lit8 v14, v8, 0x10

    mul-int/lit8 v15, v9, 0x2

    add-int/2addr v14, v15

    mul-int/lit8 v15, v2, 0x2

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v13

    .line 317
    .local v13, "segStart":I
    add-int/lit8 v14, v8, 0x10

    mul-int/lit8 v15, v9, 0x4

    add-int/2addr v14, v15

    mul-int/lit8 v15, v2, 0x2

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v10

    .line 318
    .local v10, "segDelta":I
    add-int/lit8 v14, v8, 0x10

    mul-int/lit8 v15, v9, 0x6

    add-int/2addr v14, v15

    mul-int/lit8 v15, v2, 0x2

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v12

    .line 319
    .local v12, "segOffset":I
    move/from16 v0, p2

    if-ge v0, v13, :cond_8

    .line 320
    const/4 v6, 0x0

    goto/16 :goto_0

    .line 313
    .end local v10    # "segDelta":I
    .end local v12    # "segOffset":I
    .end local v13    # "segStart":I
    .restart local v7    # "m":I
    :cond_7
    move v2, v7

    goto :goto_1

    .line 322
    .end local v7    # "m":I
    .restart local v10    # "segDelta":I
    .restart local v12    # "segOffset":I
    .restart local v13    # "segStart":I
    :cond_8
    if-nez v12, :cond_9

    .line 323
    add-int v14, p2, v10

    const v15, 0xffff

    and-int v6, v14, v15

    .line 324
    .restart local v6    # "gid":I
    goto/16 :goto_0

    .line 325
    .end local v6    # "gid":I
    :cond_9
    add-int/lit8 v14, v8, 0x10

    mul-int/lit8 v15, v9, 0x6

    add-int/2addr v14, v15

    mul-int/lit8 v15, v2, 0x2

    add-int/2addr v14, v15

    .line 326
    add-int/2addr v14, v12

    sub-int v15, p2, v13

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v14, v15

    .line 325
    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v6

    .line 327
    .restart local v6    # "gid":I
    if-eqz v6, :cond_1

    .line 328
    add-int v14, v6, v10

    const v15, 0xffff

    and-int v6, v14, v15

    .line 331
    goto/16 :goto_0

    .line 333
    .end local v1    # "a":I
    .end local v2    # "b":I
    .end local v6    # "gid":I
    .end local v9    # "segCnt":I
    .end local v10    # "segDelta":I
    .end local v11    # "segEnd":I
    .end local v12    # "segOffset":I
    .end local v13    # "segStart":I
    :sswitch_2
    add-int/lit8 v14, v8, 0x6

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v3

    .line 334
    .local v3, "cmapFirst":I
    add-int/lit8 v14, v8, 0x8

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v4

    .line 335
    .local v4, "cmapLen":I
    move/from16 v0, p2

    if-lt v0, v3, :cond_a

    add-int v14, v3, v4

    move/from16 v0, p2

    if-lt v0, v14, :cond_b

    .line 336
    :cond_a
    const/4 v6, 0x0

    goto/16 :goto_0

    .line 338
    :cond_b
    add-int/lit8 v14, v8, 0xa

    sub-int v15, p2, v3

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v14, v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v6

    .line 339
    .restart local v6    # "gid":I
    goto/16 :goto_0

    .line 344
    .end local v3    # "cmapFirst":I
    .end local v4    # "cmapLen":I
    .end local v6    # "gid":I
    :catch_0
    move-exception v5

    .line 346
    .local v5, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    const/4 v6, 0x0

    goto/16 :goto_0

    .line 289
    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x4 -> :sswitch_1
        0x6 -> :sswitch_2
    .end sparse-switch
.end method

.method public mapNameToGID(Ljava/lang/String;)I
    .locals 3
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x0

    .line 360
    iget-boolean v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bPostTableRead:Z

    if-nez v2, :cond_0

    .line 362
    invoke-virtual {p0}, Lcom/cerience/reader/fofi/FoFiTrueType;->readPostTable()V

    .line 363
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bPostTableRead:Z

    .line 366
    :cond_0
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    if-nez v2, :cond_2

    .line 373
    :cond_1
    :goto_0
    return v1

    .line 369
    :cond_2
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    invoke-virtual {v2, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 370
    .local v0, "i":Ljava/lang/Integer;
    if-eqz v0, :cond_1

    .line 373
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0
.end method

.method parse()V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/cerience/reader/fofi/FoFiBoundsException;
        }
    .end annotation

    .prologue
    .line 383
    const/4 v11, 0x0

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v9

    .line 384
    .local v9, "topTag":I
    const v11, 0x74746366

    if-ne v9, v11, :cond_3

    .line 385
    const/16 v11, 0xc

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v8

    .line 391
    .local v8, "pos":I
    :goto_0
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v10

    .line 392
    .local v10, "ver":I
    const v11, 0x4f54544f    # 3.562295E9f

    if-ne v10, v11, :cond_4

    const/4 v11, 0x1

    :goto_1
    iput-boolean v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->openTypeCFF:Z

    .line 395
    const/4 v11, 0x0

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nTables:I

    .line 396
    add-int/lit8 v11, v8, 0x4

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v5

    .line 397
    .local v5, "nTablesInHeader":I
    new-array v11, v5, [Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    .line 398
    add-int/lit8 v8, v8, 0xc

    .line 399
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    if-lt v1, v5, :cond_5

    .line 414
    const-string v11, "head"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_2

    const-string v11, "hhea"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_2

    const-string v11, "maxp"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_2

    const-string v11, "hmtx"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_2

    .line 415
    iget-boolean v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->openTypeCFF:Z

    if-nez v11, :cond_0

    const-string v11, "loca"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_2

    :cond_0
    iget-boolean v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->openTypeCFF:Z

    if-nez v11, :cond_1

    const-string v11, "glyf"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_2

    :cond_1
    iget-boolean v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->openTypeCFF:Z

    if-eqz v11, :cond_7

    const-string v11, "CFF "

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v11

    if-gez v11, :cond_7

    .line 417
    :cond_2
    new-instance v11, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v11

    .line 387
    .end local v1    # "i":I
    .end local v5    # "nTablesInHeader":I
    .end local v8    # "pos":I
    .end local v10    # "ver":I
    :cond_3
    const/4 v8, 0x0

    .restart local v8    # "pos":I
    goto :goto_0

    .line 392
    .restart local v10    # "ver":I
    :cond_4
    const/4 v11, 0x0

    goto :goto_1

    .line 400
    .restart local v1    # "i":I
    .restart local v5    # "nTablesInHeader":I
    :cond_5
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    new-instance v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    const/4 v13, 0x0

    invoke-direct {v12, v13}, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;-><init>(Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;)V

    aput-object v12, v11, v1

    .line 401
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->tag:I

    .line 402
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    add-int/lit8 v12, v8, 0x4

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->checksum:I

    .line 403
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    add-int/lit8 v12, v8, 0x8

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    .line 404
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    add-int/lit8 v12, v8, 0xc

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    .line 405
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v12, v12, v1

    iget v12, v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    add-int/2addr v11, v12

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v12, v12, v1

    iget v12, v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    if-lt v11, v12, :cond_6

    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v12, v12, v1

    iget v12, v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    add-int/2addr v11, v12

    iget v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->uncompressedFontSize:I

    if-gt v11, v12, :cond_6

    .line 407
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nTables:I

    add-int/lit8 v11, v11, 0x1

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nTables:I

    .line 409
    :cond_6
    add-int/lit8 v8, v8, 0x10

    .line 399
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 421
    :cond_7
    const-string v11, "maxp"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v1

    .line 422
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v11, v11, 0x4

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v11

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    .line 425
    const-string v11, "head"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v1

    .line 426
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bbox:[I

    const/4 v12, 0x0

    iget-object v13, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v13, v13, v1

    iget v13, v13, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v13, v13, 0x24

    invoke-virtual {p0, v13}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v13

    aput v13, v11, v12

    .line 427
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bbox:[I

    const/4 v12, 0x1

    iget-object v13, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v13, v13, v1

    iget v13, v13, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v13, v13, 0x26

    invoke-virtual {p0, v13}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v13

    aput v13, v11, v12

    .line 428
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bbox:[I

    const/4 v12, 0x2

    iget-object v13, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v13, v13, v1

    iget v13, v13, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v13, v13, 0x28

    invoke-virtual {p0, v13}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v13

    aput v13, v11, v12

    .line 429
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->bbox:[I

    const/4 v12, 0x3

    iget-object v13, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v13, v13, v1

    iget v13, v13, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v13, v13, 0x2a

    invoke-virtual {p0, v13}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v13

    aput v13, v11, v12

    .line 430
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v11, v11, 0x32

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getS16BE(I)I

    move-result v11

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->locaFmt:I

    .line 431
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v11, v11, 0x12

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v11

    int-to-float v11, v11

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphBoxHeight:F

    .line 433
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v11, v11, 0x18

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v11

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->creationDate:I

    .line 434
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v11, v11, 0x20

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v11

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->modifiedDate:I

    .line 437
    iget-boolean v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->openTypeCFF:Z

    if-nez v11, :cond_10

    .line 443
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    const-string v12, "loca"

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v12

    aget-object v4, v11, v12

    .line 444
    .local v4, "locationsTable":Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;
    iget v11, v4, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    if-gez v11, :cond_8

    .line 445
    new-instance v11, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v11

    .line 447
    :cond_8
    iget v12, v4, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    add-int/lit8 v13, v11, 0x1

    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->locaFmt:I

    if-eqz v11, :cond_a

    const/4 v11, 0x4

    :goto_3
    mul-int/2addr v11, v13

    if-ge v12, v11, :cond_9

    .line 448
    iget v12, v4, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->locaFmt:I

    if-eqz v11, :cond_b

    const/4 v11, 0x4

    :goto_4
    div-int v11, v12, v11

    add-int/lit8 v11, v11, -0x1

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    .line 450
    :cond_9
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    add-int/lit8 v11, v11, 0x1

    new-array v11, v11, [I

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphLocations:[I

    .line 451
    const/4 v2, 0x0

    .local v2, "j":I
    :goto_5
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    if-le v2, v11, :cond_c

    .line 464
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    const-string v12, "glyf"

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v12

    aget-object v11, v11, v12

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphTable:Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    .line 465
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    new-array v11, v11, [Landroid/graphics/Path;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPaths:[Landroid/graphics/Path;

    .line 466
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    new-array v11, v11, [Z

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPathLoaded:[Z

    .line 482
    .end local v2    # "j":I
    .end local v4    # "locationsTable":Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;
    :goto_6
    const-string v11, "cmap"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_13

    .line 483
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v11, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v8, v11, 0x2

    .line 484
    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v11

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    .line 485
    add-int/lit8 v8, v8, 0x2

    .line 486
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    new-array v11, v11, [Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    .line 487
    const/4 v2, 0x0

    .restart local v2    # "j":I
    :goto_7
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    if-lt v2, v11, :cond_12

    .line 499
    .end local v2    # "j":I
    :goto_8
    return-void

    .line 447
    .restart local v4    # "locationsTable":Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;
    :cond_a
    const/4 v11, 0x2

    goto :goto_3

    .line 448
    :cond_b
    const/4 v11, 0x2

    goto :goto_4

    .line 452
    .restart local v2    # "j":I
    :cond_c
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->locaFmt:I

    if-eqz v11, :cond_e

    .line 453
    iget v11, v4, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    mul-int/lit8 v12, v2, 0x4

    add-int/2addr v11, v12

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v8

    .line 458
    :goto_9
    if-ltz v8, :cond_d

    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->uncompressedFontSize:I

    if-lt v8, v11, :cond_f

    .line 459
    :cond_d
    new-instance v11, Lcom/cerience/reader/fofi/FoFiBoundsException;

    invoke-direct {v11}, Lcom/cerience/reader/fofi/FoFiBoundsException;-><init>()V

    throw v11

    .line 455
    :cond_e
    iget v11, v4, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    mul-int/lit8 v12, v2, 0x2

    add-int/2addr v11, v12

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v8

    .line 456
    mul-int/lit8 v8, v8, 0x2

    goto :goto_9

    .line 461
    :cond_f
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphLocations:[I

    aput v8, v11, v2

    .line 451
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 469
    .end local v2    # "j":I
    .end local v4    # "locationsTable":Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;
    :cond_10
    const-string v11, "CFF "

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v1

    .line 470
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v6, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    .line 471
    .local v6, "offset":I
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v3, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->len:I

    .line 472
    .local v3, "len":I
    new-array v0, v3, [B

    .line 473
    .local v0, "buf2":[B
    const/4 v1, 0x0

    move v7, v6

    .end local v6    # "offset":I
    .local v7, "offset":I
    :goto_a
    if-lt v1, v3, :cond_11

    .line 476
    invoke-static {v0, v3}, Lcom/cerience/reader/fofi/FoFiType1C;->make([BI)Lcom/cerience/reader/fofi/FoFiType1C;

    move-result-object v11

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->ffT1C:Lcom/cerience/reader/fofi/FoFiType1C;

    .line 477
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->ffT1C:Lcom/cerience/reader/fofi/FoFiType1C;

    iget-object v11, v11, Lcom/cerience/reader/fofi/FoFiType1C;->glyphPaths:[Landroid/graphics/Path;

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPaths:[Landroid/graphics/Path;

    .line 478
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    new-array v11, v11, [Z

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->glyphPathLoaded:[Z

    goto :goto_6

    .line 474
    :cond_11
    add-int/lit8 v6, v7, 0x1

    .end local v7    # "offset":I
    .restart local v6    # "offset":I
    invoke-virtual {p0, v7}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v11

    int-to-byte v11, v11

    aput-byte v11, v0, v1

    .line 473
    add-int/lit8 v1, v1, 0x1

    move v7, v6

    .end local v6    # "offset":I
    .restart local v7    # "offset":I
    goto :goto_a

    .line 488
    .end local v0    # "buf2":[B
    .end local v3    # "len":I
    .end local v7    # "offset":I
    .restart local v2    # "j":I
    :cond_12
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    new-instance v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    const/4 v13, 0x0

    invoke-direct {v12, v13}, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;-><init>(Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;)V

    aput-object v12, v11, v2

    .line 489
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v11, v11, v2

    invoke-virtual {p0, v8}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->platform:I

    .line 490
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v11, v11, v2

    add-int/lit8 v12, v8, 0x2

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->encoding:I

    .line 491
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v11, v11, v2

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v12, v12, v1

    iget v12, v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    add-int/lit8 v13, v8, 0x4

    invoke-virtual {p0, v13}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v13

    add-int/2addr v12, v13

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->offset:I

    .line 492
    add-int/lit8 v8, v8, 0x8

    .line 493
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v11, v11, v2

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v12, v12, v2

    iget v12, v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->offset:I

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->fmt:I

    .line 494
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v11, v11, v2

    iget-object v12, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->cmaps:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;

    aget-object v12, v12, v2

    iget v12, v12, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->offset:I

    add-int/lit8 v12, v12, 0x2

    invoke-virtual {p0, v12}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v12

    iput v12, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeCmap;->len:I

    .line 487
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 497
    .end local v2    # "j":I
    :cond_13
    const/4 v11, 0x0

    iput v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nCmaps:I

    goto/16 :goto_8
.end method

.method readPostTable()V
    .locals 15

    .prologue
    const/16 v14, 0x102

    .line 595
    :try_start_0
    const-string v11, "post"

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->seekTable(Ljava/lang/String;)I

    move-result v1

    .local v1, "i":I
    if-gez v1, :cond_1

    .line 648
    .end local v1    # "i":I
    :cond_0
    :goto_0
    return-void

    .line 598
    .restart local v1    # "i":I
    :cond_1
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v11, v11, v1

    iget v10, v11, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->offset:I

    .line 599
    .local v10, "tablePos":I
    invoke-virtual {p0, v10}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU32BE(I)I

    move-result v7

    .line 600
    .local v7, "postFmt":I
    const/high16 v11, 0x10000

    if-ne v7, v11, :cond_2

    .line 601
    new-instance v11, Ljava/util/Hashtable;

    invoke-direct {v11}, Ljava/util/Hashtable;-><init>()V

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    .line 602
    const/4 v1, 0x0

    :goto_1
    if-ge v1, v14, :cond_0

    .line 603
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    sget-object v12, Lcom/cerience/reader/fofi/FoFiTrueType;->macGlyphNames:[Ljava/lang/String;

    aget-object v12, v12, v1

    new-instance v13, Ljava/lang/Integer;

    invoke-direct {v13, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v11, v12, v13}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 602
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 605
    :cond_2
    const/high16 v11, 0x20000

    if-ne v7, v11, :cond_8

    .line 606
    new-instance v11, Ljava/util/Hashtable;

    invoke-direct {v11}, Ljava/util/Hashtable;-><init>()V

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    .line 607
    add-int/lit8 v11, v10, 0x20

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v5

    .line 608
    .local v5, "n":I
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    if-le v5, v11, :cond_3

    .line 609
    iget v5, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    .line 612
    :cond_3
    new-array v2, v5, [I

    .line 613
    .local v2, "index":[I
    const/4 v1, 0x0

    :goto_2
    if-lt v1, v5, :cond_4

    .line 616
    const/4 v8, 0x0

    .line 617
    .local v8, "stringIdx":I
    add-int/lit8 v11, v10, 0x22

    mul-int/lit8 v12, v5, 0x2

    add-int v9, v11, v12

    .line 618
    .local v9, "stringPos":I
    const/4 v1, 0x0

    :goto_3
    if-ge v1, v5, :cond_0

    .line 619
    aget v3, v2, v1

    .line 620
    .local v3, "j":I
    if-ge v3, v14, :cond_5

    .line 621
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    sget-object v12, Lcom/cerience/reader/fofi/FoFiTrueType;->macGlyphNames:[Ljava/lang/String;

    aget-object v12, v12, v3

    new-instance v13, Ljava/lang/Integer;

    invoke-direct {v13, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v11, v12, v13}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 618
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 614
    .end local v3    # "j":I
    .end local v8    # "stringIdx":I
    .end local v9    # "stringPos":I
    :cond_4
    add-int/lit8 v11, v10, 0x22

    mul-int/lit8 v12, v1, 0x2

    add-int/2addr v11, v12

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU16BE(I)I

    move-result v11

    aput v11, v2, v1

    .line 613
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 623
    .restart local v3    # "j":I
    .restart local v8    # "stringIdx":I
    .restart local v9    # "stringPos":I
    :cond_5
    add-int/lit16 v3, v3, -0x102

    .line 624
    if-eq v3, v8, :cond_6

    .line 625
    const/4 v8, 0x0

    add-int/lit8 v11, v10, 0x22

    mul-int/lit8 v12, v5, 0x2

    add-int v9, v11, v12

    :goto_5
    if-lt v8, v3, :cond_7

    .line 628
    :cond_6
    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v4

    .line 629
    .local v4, "m":I
    add-int/lit8 v11, v9, 0x1

    invoke-virtual {p0, v11, v4}, Lcom/cerience/reader/fofi/FoFiTrueType;->makeString(II)Ljava/lang/String;

    move-result-object v6

    .line 630
    .local v6, "name":Ljava/lang/String;
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    new-instance v12, Ljava/lang/Integer;

    invoke-direct {v12, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v11, v6, v12}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    add-int/lit8 v8, v8, 0x1

    .line 632
    add-int/lit8 v11, v4, 0x1

    add-int/2addr v9, v11

    goto :goto_4

    .line 626
    .end local v4    # "m":I
    .end local v6    # "name":Ljava/lang/String;
    :cond_7
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {p0, v9}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    add-int/2addr v9, v11

    goto :goto_5

    .line 635
    .end local v2    # "index":[I
    .end local v3    # "j":I
    .end local v5    # "n":I
    .end local v8    # "stringIdx":I
    .end local v9    # "stringPos":I
    :cond_8
    const v11, 0x28000

    if-ne v7, v11, :cond_0

    .line 636
    new-instance v11, Ljava/util/Hashtable;

    invoke-direct {v11}, Ljava/util/Hashtable;-><init>()V

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    .line 637
    const/4 v1, 0x0

    :goto_6
    iget v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nGlyphs:I

    if-ge v1, v11, :cond_0

    .line 638
    add-int/lit8 v11, v10, 0x20

    add-int/2addr v11, v1

    invoke-virtual {p0, v11}, Lcom/cerience/reader/fofi/FoFiTrueType;->getU8(I)I

    move-result v3

    .line 639
    .restart local v3    # "j":I
    if-ge v3, v14, :cond_9

    .line 640
    iget-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    sget-object v12, Lcom/cerience/reader/fofi/FoFiTrueType;->macGlyphNames:[Ljava/lang/String;

    aget-object v12, v12, v3

    new-instance v13, Ljava/lang/Integer;

    invoke-direct {v13, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v11, v12, v13}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lcom/cerience/reader/fofi/FoFiBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 637
    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 645
    .end local v1    # "i":I
    .end local v3    # "j":I
    .end local v7    # "postFmt":I
    .end local v10    # "tablePos":I
    :catch_0
    move-exception v0

    .line 646
    .local v0, "exc":Lcom/cerience/reader/fofi/FoFiBoundsException;
    const/4 v11, 0x0

    iput-object v11, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nameToGID:Ljava/util/Hashtable;

    goto/16 :goto_0
.end method

.method seekTable(Ljava/lang/String;)I
    .locals 4
    .param p1, "tag"    # Ljava/lang/String;

    .prologue
    .line 655
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    .line 656
    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    .line 655
    or-int/2addr v2, v3

    .line 657
    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    .line 655
    or-int/2addr v2, v3

    .line 658
    const/4 v3, 0x3

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    and-int/lit16 v3, v3, 0xff

    .line 655
    or-int v1, v2, v3

    .line 659
    .local v1, "tagI":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->nTables:I

    if-lt v0, v2, :cond_1

    .line 664
    const/4 v0, -0x1

    .end local v0    # "i":I
    :cond_0
    return v0

    .line 660
    .restart local v0    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/cerience/reader/fofi/FoFiTrueType;->tables:[Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;

    aget-object v2, v2, v0

    iget v2, v2, Lcom/cerience/reader/fofi/FoFiTrueType$TrueTypeTable;->tag:I

    if-eq v2, v1, :cond_0

    .line 659
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
