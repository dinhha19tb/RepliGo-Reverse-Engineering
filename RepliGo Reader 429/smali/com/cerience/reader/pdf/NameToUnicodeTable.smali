.class Lcom/cerience/reader/pdf/NameToUnicodeTable;
.super Ljava/lang/Object;
.source "NameToUnicodeTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;
    }
.end annotation


# static fields
.field static final tab:[Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .prologue
    const/16 v9, 0x23

    const/16 v8, 0x22

    const/16 v7, 0xae

    const/16 v6, 0xa9

    const/16 v5, 0x21

    .line 29
    const/16 v0, 0x43b

    new-array v0, v0, [Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/4 v1, 0x0

    .line 30
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "!"

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 31
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "#"

    invoke-direct {v2, v9, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    .line 32
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x24

    const-string v4, "$"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    .line 33
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25

    const-string v4, "%"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x4

    .line 34
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x26

    const-string v4, "&"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x5

    .line 35
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x27

    const-string v4, "\'"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x6

    .line 36
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x28

    const-string v4, "("

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x7

    .line 37
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x29

    const-string v4, ")"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8

    .line 38
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2a

    const-string v4, "*"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9

    .line 39
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2b

    const-string v4, "+"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa

    .line 40
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2c

    const-string v4, ","

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb

    .line 41
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2d

    const-string v4, "-"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc

    .line 42
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2e

    const-string v4, "."

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd

    .line 43
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2f

    const-string v4, "/"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe

    .line 44
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x30

    const-string v4, "0"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf

    .line 45
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x31

    const-string v4, "1"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10

    .line 46
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x32

    const-string v4, "2"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11

    .line 47
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x33

    const-string v4, "3"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12

    .line 48
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x34

    const-string v4, "4"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13

    .line 49
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x35

    const-string v4, "5"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14

    .line 50
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x36

    const-string v4, "6"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15

    .line 51
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x37

    const-string v4, "7"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16

    .line 52
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x38

    const-string v4, "8"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17

    .line 53
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39

    const-string v4, "9"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18

    .line 54
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a

    const-string v4, ":"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19

    .line 55
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b

    const-string v4, ";"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    .line 56
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c

    const-string v4, "<"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    .line 57
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3d

    const-string v4, "="

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    .line 58
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3e

    const-string v4, ">"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    .line 59
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3f

    const-string v4, "?"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    .line 60
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40

    const-string v4, "@"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    .line 61
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41

    const-string v4, "A"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20

    .line 62
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc6

    const-string v4, "AE"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    .line 63
    new-instance v1, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v2, 0x1fc

    const-string v3, "AEacute"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    .line 64
    new-instance v1, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v2, 0xf7e6

    const-string v3, "AEsmall"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    .line 65
    new-instance v1, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v2, 0xc1

    const-string v3, "Aacute"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    const/16 v1, 0x24

    .line 66
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e1

    const-string v4, "Aacutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25

    .line 67
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x102

    const-string v4, "Abreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26

    .line 68
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc2

    const-string v4, "Acircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27

    .line 69
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e2

    const-string v4, "Acircumflexsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28

    .line 70
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c9

    const-string v4, "Acute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29

    .line 71
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7b4

    const-string v4, "Acutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    .line 72
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc4

    const-string v4, "Adieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    .line 73
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e4

    const-string v4, "Adieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    .line 74
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc0

    const-string v4, "Agrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    .line 75
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e0

    const-string v4, "Agravesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    .line 76
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x391

    const-string v4, "Alpha"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    .line 77
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x386

    const-string v4, "Alphatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30

    .line 78
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x100

    const-string v4, "Amacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31

    .line 79
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x104

    const-string v4, "Aogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32

    .line 80
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc5

    const-string v4, "Aring"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33

    .line 81
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1fa

    const-string v4, "Aringacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34

    .line 82
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e5

    const-string v4, "Aringsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35

    .line 83
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf761

    const-string v4, "Asmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36

    .line 84
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc3

    const-string v4, "Atilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37

    .line 85
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e3

    const-string v4, "Atildesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38

    .line 86
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42

    const-string v4, "B"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39

    .line 87
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x392

    const-string v4, "Beta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    .line 88
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f4

    const-string v4, "Brevesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    .line 89
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf762

    const-string v4, "Bsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    .line 90
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43

    const-string v4, "C"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    .line 91
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x106

    const-string v4, "Cacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    .line 92
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ca

    const-string v4, "Caron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    .line 93
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f5

    const-string v4, "Caronsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40

    .line 94
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x10c

    const-string v4, "Ccaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41

    .line 95
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc7

    const-string v4, "Ccedilla"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42

    .line 96
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e7

    const-string v4, "Ccedillasmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x43

    .line 97
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x108

    const-string v4, "Ccircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x44

    .line 98
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x10a

    const-string v4, "Cdotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x45

    .line 99
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7b8

    const-string v4, "Cedillasmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x46

    .line 100
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a7

    const-string v4, "Chi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x47

    .line 101
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f6

    const-string v4, "Circumflexsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x48

    .line 102
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf763

    const-string v4, "Csmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x49

    .line 103
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44

    const-string v4, "D"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    .line 104
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x10e

    const-string v4, "Dcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    .line 105
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x110

    const-string v4, "Dcroat"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    .line 106
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2206

    const-string v4, "Delta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    .line 107
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6cb

    const-string v4, "Dieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    .line 108
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6cc

    const-string v4, "DieresisAcute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    .line 109
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6cd

    const-string v4, "DieresisGrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x50

    .line 110
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7a8

    const-string v4, "Dieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x51

    .line 111
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f7

    const-string v4, "Dotaccentsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x52

    .line 112
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf764

    const-string v4, "Dsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x53

    .line 113
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x45

    const-string v4, "E"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x54

    .line 114
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc9

    const-string v4, "Eacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x55

    .line 115
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e9

    const-string v4, "Eacutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x56

    .line 116
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x114

    const-string v4, "Ebreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x57

    .line 117
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x11a

    const-string v4, "Ecaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x58

    .line 118
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xca

    const-string v4, "Ecircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x59

    .line 119
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7ea

    const-string v4, "Ecircumflexsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    .line 120
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xcb

    const-string v4, "Edieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    .line 121
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7eb

    const-string v4, "Edieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    .line 122
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x116

    const-string v4, "Edotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    .line 123
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xc8

    const-string v4, "Egrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    .line 124
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7e8

    const-string v4, "Egravesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    .line 125
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x112

    const-string v4, "Emacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x60

    .line 126
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x14a

    const-string v4, "Eng"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x61

    .line 127
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x118

    const-string v4, "Eogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x62

    .line 128
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x395

    const-string v4, "Epsilon"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x63

    .line 129
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x388

    const-string v4, "Epsilontonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x64

    .line 130
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf765

    const-string v4, "Esmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x65

    .line 131
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x397

    const-string v4, "Eta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x66

    .line 132
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x389

    const-string v4, "Etatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x67

    .line 133
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd0

    const-string v4, "Eth"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x68

    .line 134
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f0

    const-string v4, "Ethsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x69

    .line 135
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20ac

    const-string v4, "Euro"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    .line 136
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x46

    const-string v4, "F"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    .line 137
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf766

    const-string v4, "Fsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    .line 138
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x47

    const-string v4, "G"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    .line 139
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x393

    const-string v4, "Gamma"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    .line 140
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x11e

    const-string v4, "Gbreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    .line 141
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e6

    const-string v4, "Gcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x70

    .line 142
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x11c

    const-string v4, "Gcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x71

    .line 143
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x122

    const-string v4, "Gcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x72

    .line 144
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x120

    const-string v4, "Gdotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x73

    .line 145
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ce

    const-string v4, "Grave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x74

    .line 146
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf760

    const-string v4, "Gravesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x75

    .line 147
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf767

    const-string v4, "Gsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x76

    .line 148
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x48

    const-string v4, "H"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x77

    .line 149
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25cf

    const-string v4, "H18533"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x78

    .line 150
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25aa

    const-string v4, "H18543"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x79

    .line 151
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25ab

    const-string v4, "H18551"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    .line 152
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25a1

    const-string v4, "H22073"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    .line 153
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x126

    const-string v4, "Hbar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    .line 154
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x124

    const-string v4, "Hcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    .line 155
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf768

    const-string v4, "Hsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    .line 156
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6cf

    const-string v4, "Hungarumlaut"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    .line 157
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f8

    const-string v4, "Hungarumlautsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x80

    .line 158
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x49

    const-string v4, "I"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x81

    .line 159
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x132

    const-string v4, "IJ"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x82

    .line 160
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xcd

    const-string v4, "Iacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x83

    .line 161
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7ed

    const-string v4, "Iacutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x84

    .line 162
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x12c

    const-string v4, "Ibreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x85

    .line 163
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xce

    const-string v4, "Icircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x86

    .line 164
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7ee

    const-string v4, "Icircumflexsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x87

    .line 165
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xcf

    const-string v4, "Idieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x88

    .line 166
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7ef

    const-string v4, "Idieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x89

    .line 167
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x130

    const-string v4, "Idotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    .line 168
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2111

    const-string v4, "Ifraktur"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    .line 169
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xcc

    const-string v4, "Igrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    .line 170
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7ec

    const-string v4, "Igravesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    .line 171
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x12a

    const-string v4, "Imacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    .line 172
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x12e

    const-string v4, "Iogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    .line 173
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x399

    const-string v4, "Iota"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x90

    .line 174
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3aa

    const-string v4, "Iotadieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x91

    .line 175
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x38a

    const-string v4, "Iotatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x92

    .line 176
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf769

    const-string v4, "Ismall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x93

    .line 177
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x128

    const-string v4, "Itilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x94

    .line 178
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4a

    const-string v4, "J"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x95

    .line 179
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x134

    const-string v4, "Jcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x96

    .line 180
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf76a

    const-string v4, "Jsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x97

    .line 181
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4b

    const-string v4, "K"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x98

    .line 182
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39a

    const-string v4, "Kappa"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x99

    .line 183
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x136

    const-string v4, "Kcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    .line 184
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf76b

    const-string v4, "Ksmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    .line 185
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4c

    const-string v4, "L"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    .line 186
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6bf

    const-string v4, "LL"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    .line 187
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x139

    const-string v4, "Lacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    .line 188
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39b

    const-string v4, "Lambda"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    .line 189
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x13d

    const-string v4, "Lcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    .line 190
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x13b

    const-string v4, "Lcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    .line 191
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x13f

    const-string v4, "Ldot"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    .line 192
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x141

    const-string v4, "Lslash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    .line 193
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f9

    const-string v4, "Lslashsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    .line 194
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf76c

    const-string v4, "Lsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    .line 195
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4d

    const-string v4, "M"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    .line 196
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d0

    const-string v4, "Macron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    .line 197
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7af

    const-string v4, "Macronsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    .line 198
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf76d

    const-string v4, "Msmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    .line 199
    new-instance v1, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v2, 0x39c

    const-string v3, "Mu"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    const/16 v1, 0xaa

    .line 200
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4e

    const-string v4, "N"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xab

    .line 201
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x143

    const-string v4, "Nacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xac

    .line 202
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x147

    const-string v4, "Ncaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xad

    .line 203
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x145

    const-string v4, "Ncommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    .line 204
    new-instance v1, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v2, 0xf76e

    const-string v3, "Nsmall"

    invoke-direct {v1, v2, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    const/16 v1, 0xaf

    .line 205
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd1

    const-string v4, "Ntilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    .line 206
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f1

    const-string v4, "Ntildesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    .line 207
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39d

    const-string v4, "Nu"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    .line 208
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4f

    const-string v4, "O"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    .line 209
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x152

    const-string v4, "OE"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    .line 210
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6fa

    const-string v4, "OEsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    .line 211
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd3

    const-string v4, "Oacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    .line 212
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f3

    const-string v4, "Oacutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    .line 213
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x14e

    const-string v4, "Obreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    .line 214
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd4

    const-string v4, "Ocircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    .line 215
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f4

    const-string v4, "Ocircumflexsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xba

    .line 216
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd6

    const-string v4, "Odieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    .line 217
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f6

    const-string v4, "Odieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    .line 218
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6fb

    const-string v4, "Ogoneksmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    .line 219
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd2

    const-string v4, "Ograve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    .line 220
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f2

    const-string v4, "Ogravesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    .line 221
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1a0

    const-string v4, "Ohorn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc0

    .line 222
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x150

    const-string v4, "Ohungarumlaut"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    .line 223
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x14c

    const-string v4, "Omacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    .line 224
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2126

    const-string v4, "Omega"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc3

    .line 225
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x38f

    const-string v4, "Omegatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc4

    .line 226
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39f

    const-string v4, "Omicron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    .line 227
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x38c

    const-string v4, "Omicrontonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    .line 228
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd8

    const-string v4, "Oslash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    .line 229
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1fe

    const-string v4, "Oslashacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    .line 230
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f8

    const-string v4, "Oslashsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    .line 231
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf76f

    const-string v4, "Osmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xca

    .line 232
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd5

    const-string v4, "Otilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xcb

    .line 233
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f5

    const-string v4, "Otildesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xcc

    .line 234
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x50

    const-string v4, "P"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xcd

    .line 235
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a6

    const-string v4, "Phi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xce

    .line 236
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a0

    const-string v4, "Pi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xcf

    .line 237
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a8

    const-string v4, "Psi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    .line 238
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf770

    const-string v4, "Psmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd1

    .line 239
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x51

    const-string v4, "Q"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd2

    .line 240
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf771

    const-string v4, "Qsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd3

    .line 241
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x52

    const-string v4, "R"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd4

    .line 242
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x154

    const-string v4, "Racute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    .line 243
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x158

    const-string v4, "Rcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    .line 244
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x156

    const-string v4, "Rcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    .line 245
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x211c

    const-string v4, "Rfraktur"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    .line 246
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a1

    const-string v4, "Rho"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    .line 247
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6fc

    const-string v4, "Ringsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xda

    .line 248
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf772

    const-string v4, "Rsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xdb

    .line 249
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x53

    const-string v4, "S"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xdc

    .line 250
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x250c

    const-string v4, "SF010000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xdd

    .line 251
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2514

    const-string v4, "SF020000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xde

    .line 252
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2510

    const-string v4, "SF030000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xdf

    .line 253
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2518

    const-string v4, "SF040000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe0

    .line 254
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x253c

    const-string v4, "SF050000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe1

    .line 255
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x252c

    const-string v4, "SF060000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe2

    .line 256
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2534

    const-string v4, "SF070000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe3

    .line 257
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x251c

    const-string v4, "SF080000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe4

    .line 258
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2524

    const-string v4, "SF090000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe5

    .line 259
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2500

    const-string v4, "SF100000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe6

    .line 260
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2502

    const-string v4, "SF110000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe7

    .line 261
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2561

    const-string v4, "SF190000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe8

    .line 262
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2562

    const-string v4, "SF200000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xe9

    .line 263
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2556

    const-string v4, "SF210000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xea

    .line 264
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2555

    const-string v4, "SF220000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xeb

    .line 265
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2563

    const-string v4, "SF230000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xec

    .line 266
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2551

    const-string v4, "SF240000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xed

    .line 267
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2557

    const-string v4, "SF250000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xee

    .line 268
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x255d

    const-string v4, "SF260000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xef

    .line 269
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x255c

    const-string v4, "SF270000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf0

    .line 270
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x255b

    const-string v4, "SF280000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf1

    .line 271
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x255e

    const-string v4, "SF360000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf2

    .line 272
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x255f

    const-string v4, "SF370000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf3

    .line 273
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x255a

    const-string v4, "SF380000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf4

    .line 274
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2554

    const-string v4, "SF390000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf5

    .line 275
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2569

    const-string v4, "SF400000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf6

    .line 276
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2566

    const-string v4, "SF410000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf7

    .line 277
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2560

    const-string v4, "SF420000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf8

    .line 278
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2550

    const-string v4, "SF430000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xf9

    .line 279
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x256c

    const-string v4, "SF440000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xfa

    .line 280
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2567

    const-string v4, "SF450000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xfb

    .line 281
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2568

    const-string v4, "SF460000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xfc

    .line 282
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2564

    const-string v4, "SF470000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xfd

    .line 283
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2565

    const-string v4, "SF480000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xfe

    .line 284
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2559

    const-string v4, "SF490000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0xff

    .line 285
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2558

    const-string v4, "SF500000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x100

    .line 286
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2552

    const-string v4, "SF510000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x101

    .line 287
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2553

    const-string v4, "SF520000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x102

    .line 288
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x256b

    const-string v4, "SF530000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x103

    .line 289
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x256a

    const-string v4, "SF540000"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x104

    .line 290
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x15a

    const-string v4, "Sacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x105

    .line 291
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x160

    const-string v4, "Scaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x106

    .line 292
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6fd

    const-string v4, "Scaronsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x107

    .line 293
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x15e

    const-string v4, "Scedilla"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x108

    .line 294
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x15c

    const-string v4, "Scircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x109

    .line 295
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x218

    const-string v4, "Scommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10a

    .line 296
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a3

    const-string v4, "Sigma"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10b

    .line 297
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf773

    const-string v4, "Ssmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10c

    .line 298
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x54

    const-string v4, "T"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10d

    .line 299
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a4

    const-string v4, "Tau"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10e

    .line 300
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x166

    const-string v4, "Tbar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x10f

    .line 301
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x164

    const-string v4, "Tcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x110

    .line 302
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x162

    const-string v4, "Tcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x111

    .line 303
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x398

    const-string v4, "Theta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x112

    .line 304
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xde

    const-string v4, "Thorn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x113

    .line 305
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7fe

    const-string v4, "Thornsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x114

    .line 306
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6fe

    const-string v4, "Tildesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x115

    .line 307
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf774

    const-string v4, "Tsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x116

    .line 308
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x55

    const-string v4, "U"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x117

    .line 309
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xda

    const-string v4, "Uacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x118

    .line 310
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7fa

    const-string v4, "Uacutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x119

    .line 311
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x16c

    const-string v4, "Ubreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11a

    .line 312
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xdb

    const-string v4, "Ucircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11b

    .line 313
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7fb

    const-string v4, "Ucircumflexsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11c

    .line 314
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xdc

    const-string v4, "Udieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11d

    .line 315
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7fc

    const-string v4, "Udieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11e

    .line 316
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd9

    const-string v4, "Ugrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x11f

    .line 317
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7f9

    const-string v4, "Ugravesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x120

    .line 318
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1af

    const-string v4, "Uhorn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x121

    .line 319
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x170

    const-string v4, "Uhungarumlaut"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x122

    .line 320
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x16a

    const-string v4, "Umacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x123

    .line 321
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x172

    const-string v4, "Uogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x124

    .line 322
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a5

    const-string v4, "Upsilon"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x125

    .line 323
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3d2

    const-string v4, "Upsilon1"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x126

    .line 324
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ab

    const-string v4, "Upsilondieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x127

    .line 325
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x38e

    const-string v4, "Upsilontonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x128

    .line 326
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x16e

    const-string v4, "Uring"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x129

    .line 327
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf775

    const-string v4, "Usmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12a

    .line 328
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x168

    const-string v4, "Utilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12b

    .line 329
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x56

    const-string v4, "V"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12c

    .line 330
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf776

    const-string v4, "Vsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12d

    .line 331
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x57

    const-string v4, "W"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12e

    .line 332
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e82

    const-string v4, "Wacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x12f

    .line 333
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x174

    const-string v4, "Wcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x130

    .line 334
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e84

    const-string v4, "Wdieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x131

    .line 335
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e80

    const-string v4, "Wgrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x132

    .line 336
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf777

    const-string v4, "Wsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x133

    .line 337
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x58

    const-string v4, "X"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x134

    .line 338
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39e

    const-string v4, "Xi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x135

    .line 339
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf778

    const-string v4, "Xsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x136

    .line 340
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x59

    const-string v4, "Y"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x137

    .line 341
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xdd

    const-string v4, "Yacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x138

    .line 342
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7fd

    const-string v4, "Yacutesmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x139

    .line 343
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x176

    const-string v4, "Ycircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13a

    .line 344
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x178

    const-string v4, "Ydieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13b

    .line 345
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7ff

    const-string v4, "Ydieresissmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13c

    .line 346
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1ef2

    const-string v4, "Ygrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13d

    .line 347
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf779

    const-string v4, "Ysmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13e

    .line 348
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5a

    const-string v4, "Z"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x13f

    .line 349
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x179

    const-string v4, "Zacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x140

    .line 350
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x17d

    const-string v4, "Zcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x141

    .line 351
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ff

    const-string v4, "Zcaronsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x142

    .line 352
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x17b

    const-string v4, "Zdotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x143

    .line 353
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x396

    const-string v4, "Zeta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x144

    .line 354
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf77a

    const-string v4, "Zsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x145

    .line 355
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "\""

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x146

    .line 356
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5c

    const-string v4, "\\"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x147

    .line 357
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d

    const-string v4, "]"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x148

    .line 358
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e

    const-string v4, "^"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x149

    .line 359
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5f

    const-string v4, "_"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14a

    .line 360
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x60

    const-string v4, "`"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14b

    .line 361
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x61

    const-string v4, "a"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14c

    .line 362
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe1

    const-string v4, "aacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14d

    .line 363
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x103

    const-string v4, "abreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14e

    .line 364
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe2

    const-string v4, "acircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x14f

    .line 365
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb4

    const-string v4, "acute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x150

    .line 366
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x301

    const-string v4, "acutecomb"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x151

    .line 367
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe4

    const-string v4, "adieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x152

    .line 368
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe6

    const-string v4, "ae"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x153

    .line 369
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1fd

    const-string v4, "aeacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x154

    .line 370
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2015

    const-string v4, "afii00208"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x155

    .line 371
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x410

    const-string v4, "afii10017"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x156

    .line 372
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x411

    const-string v4, "afii10018"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x157

    .line 373
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x412

    const-string v4, "afii10019"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x158

    .line 374
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x413

    const-string v4, "afii10020"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x159

    .line 375
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x414

    const-string v4, "afii10021"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15a

    .line 376
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x415

    const-string v4, "afii10022"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15b

    .line 377
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x401

    const-string v4, "afii10023"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15c

    .line 378
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x416

    const-string v4, "afii10024"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15d

    .line 379
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x417

    const-string v4, "afii10025"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15e

    .line 380
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x418

    const-string v4, "afii10026"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x15f

    .line 381
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x419

    const-string v4, "afii10027"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x160

    .line 382
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41a

    const-string v4, "afii10028"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x161

    .line 383
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41b

    const-string v4, "afii10029"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x162

    .line 384
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41c

    const-string v4, "afii10030"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x163

    .line 385
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41d

    const-string v4, "afii10031"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x164

    .line 386
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41e

    const-string v4, "afii10032"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x165

    .line 387
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x41f

    const-string v4, "afii10033"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x166

    .line 388
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x420

    const-string v4, "afii10034"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x167

    .line 389
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x421

    const-string v4, "afii10035"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x168

    .line 390
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x422

    const-string v4, "afii10036"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x169

    .line 391
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x423

    const-string v4, "afii10037"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16a

    .line 392
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x424

    const-string v4, "afii10038"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16b

    .line 393
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x425

    const-string v4, "afii10039"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16c

    .line 394
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x426

    const-string v4, "afii10040"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16d

    .line 395
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x427

    const-string v4, "afii10041"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16e

    .line 396
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x428

    const-string v4, "afii10042"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x16f

    .line 397
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x429

    const-string v4, "afii10043"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x170

    .line 398
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42a

    const-string v4, "afii10044"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x171

    .line 399
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42b

    const-string v4, "afii10045"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x172

    .line 400
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42c

    const-string v4, "afii10046"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x173

    .line 401
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42d

    const-string v4, "afii10047"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x174

    .line 402
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42e

    const-string v4, "afii10048"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x175

    .line 403
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x42f

    const-string v4, "afii10049"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x176

    .line 404
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x490

    const-string v4, "afii10050"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x177

    .line 405
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x402

    const-string v4, "afii10051"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x178

    .line 406
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x403

    const-string v4, "afii10052"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x179

    .line 407
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x404

    const-string v4, "afii10053"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17a

    .line 408
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x405

    const-string v4, "afii10054"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17b

    .line 409
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x406

    const-string v4, "afii10055"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17c

    .line 410
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x407

    const-string v4, "afii10056"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17d

    .line 411
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x408

    const-string v4, "afii10057"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17e

    .line 412
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x409

    const-string v4, "afii10058"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x17f

    .line 413
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40a

    const-string v4, "afii10059"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x180

    .line 414
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40b

    const-string v4, "afii10060"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x181

    .line 415
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40c

    const-string v4, "afii10061"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x182

    .line 416
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40e

    const-string v4, "afii10062"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x183

    .line 417
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c4

    const-string v4, "afii10063"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x184

    .line 418
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c5

    const-string v4, "afii10064"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x185

    .line 419
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x430

    const-string v4, "afii10065"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x186

    .line 420
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x431

    const-string v4, "afii10066"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x187

    .line 421
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x432

    const-string v4, "afii10067"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x188

    .line 422
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x433

    const-string v4, "afii10068"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x189

    .line 423
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x434

    const-string v4, "afii10069"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18a

    .line 424
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x435

    const-string v4, "afii10070"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18b

    .line 425
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x451

    const-string v4, "afii10071"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18c

    .line 426
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x436

    const-string v4, "afii10072"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18d

    .line 427
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x437

    const-string v4, "afii10073"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18e

    .line 428
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x438

    const-string v4, "afii10074"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x18f

    .line 429
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x439

    const-string v4, "afii10075"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x190

    .line 430
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43a

    const-string v4, "afii10076"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x191

    .line 431
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43b

    const-string v4, "afii10077"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x192

    .line 432
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43c

    const-string v4, "afii10078"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x193

    .line 433
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43d

    const-string v4, "afii10079"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x194

    .line 434
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43e

    const-string v4, "afii10080"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x195

    .line 435
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x43f

    const-string v4, "afii10081"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x196

    .line 436
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x440

    const-string v4, "afii10082"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x197

    .line 437
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x441

    const-string v4, "afii10083"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x198

    .line 438
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x442

    const-string v4, "afii10084"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x199

    .line 439
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x443

    const-string v4, "afii10085"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19a

    .line 440
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x444

    const-string v4, "afii10086"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19b

    .line 441
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x445

    const-string v4, "afii10087"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19c

    .line 442
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x446

    const-string v4, "afii10088"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19d

    .line 443
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x447

    const-string v4, "afii10089"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19e

    .line 444
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x448

    const-string v4, "afii10090"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x19f

    .line 445
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x449

    const-string v4, "afii10091"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a0

    .line 446
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44a

    const-string v4, "afii10092"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a1

    .line 447
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44b

    const-string v4, "afii10093"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a2

    .line 448
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44c

    const-string v4, "afii10094"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a3

    .line 449
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44d

    const-string v4, "afii10095"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a4

    .line 450
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44e

    const-string v4, "afii10096"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a5

    .line 451
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x44f

    const-string v4, "afii10097"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a6

    .line 452
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x491

    const-string v4, "afii10098"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a7

    .line 453
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x452

    const-string v4, "afii10099"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a8

    .line 454
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x453

    const-string v4, "afii10100"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1a9

    .line 455
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x454

    const-string v4, "afii10101"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1aa

    .line 456
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x455

    const-string v4, "afii10102"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ab

    .line 457
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x456

    const-string v4, "afii10103"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ac

    .line 458
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x457

    const-string v4, "afii10104"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ad

    .line 459
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x458

    const-string v4, "afii10105"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ae

    .line 460
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x459

    const-string v4, "afii10106"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1af

    .line 461
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x45a

    const-string v4, "afii10107"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b0

    .line 462
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x45b

    const-string v4, "afii10108"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b1

    .line 463
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x45c

    const-string v4, "afii10109"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b2

    .line 464
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x45e

    const-string v4, "afii10110"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b3

    .line 465
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40f

    const-string v4, "afii10145"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b4

    .line 466
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x462

    const-string v4, "afii10146"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b5

    .line 467
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x472

    const-string v4, "afii10147"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b6

    .line 468
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x474

    const-string v4, "afii10148"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b7

    .line 469
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c6

    const-string v4, "afii10192"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b8

    .line 470
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x45f

    const-string v4, "afii10193"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1b9

    .line 471
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x463

    const-string v4, "afii10194"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ba

    .line 472
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x473

    const-string v4, "afii10195"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1bb

    .line 473
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x475

    const-string v4, "afii10196"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1bc

    .line 474
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c7

    const-string v4, "afii10831"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1bd

    .line 475
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c8

    const-string v4, "afii10832"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1be

    .line 476
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x4d9

    const-string v4, "afii10846"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1bf

    .line 477
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x200e

    const-string v4, "afii299"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c0

    .line 478
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x200f

    const-string v4, "afii300"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c1

    .line 479
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x200d

    const-string v4, "afii301"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c2

    .line 480
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x66a

    const-string v4, "afii57381"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c3

    .line 481
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x60c

    const-string v4, "afii57388"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c4

    .line 482
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x660

    const-string v4, "afii57392"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c5

    .line 483
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x661

    const-string v4, "afii57393"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c6

    .line 484
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x662

    const-string v4, "afii57394"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c7

    .line 485
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x663

    const-string v4, "afii57395"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c8

    .line 486
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x664

    const-string v4, "afii57396"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1c9

    .line 487
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x665

    const-string v4, "afii57397"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ca

    .line 488
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x666

    const-string v4, "afii57398"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1cb

    .line 489
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x667

    const-string v4, "afii57399"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1cc

    .line 490
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x668

    const-string v4, "afii57400"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1cd

    .line 491
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x669

    const-string v4, "afii57401"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ce

    .line 492
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x61b

    const-string v4, "afii57403"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1cf

    .line 493
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x61f

    const-string v4, "afii57407"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d0

    .line 494
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x621

    const-string v4, "afii57409"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d1

    .line 495
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x622

    const-string v4, "afii57410"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d2

    .line 496
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x623

    const-string v4, "afii57411"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d3

    .line 497
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x624

    const-string v4, "afii57412"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d4

    .line 498
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x625

    const-string v4, "afii57413"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d5

    .line 499
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x626

    const-string v4, "afii57414"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d6

    .line 500
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x627

    const-string v4, "afii57415"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d7

    .line 501
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x628

    const-string v4, "afii57416"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d8

    .line 502
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x629

    const-string v4, "afii57417"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1d9

    .line 503
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62a

    const-string v4, "afii57418"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1da

    .line 504
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62b

    const-string v4, "afii57419"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1db

    .line 505
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62c

    const-string v4, "afii57420"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1dc

    .line 506
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62d

    const-string v4, "afii57421"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1dd

    .line 507
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62e

    const-string v4, "afii57422"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1de

    .line 508
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62f

    const-string v4, "afii57423"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1df

    .line 509
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x630

    const-string v4, "afii57424"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e0

    .line 510
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x631

    const-string v4, "afii57425"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e1

    .line 511
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x632

    const-string v4, "afii57426"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e2

    .line 512
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x633

    const-string v4, "afii57427"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e3

    .line 513
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x634

    const-string v4, "afii57428"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e4

    .line 514
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x635

    const-string v4, "afii57429"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e5

    .line 515
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x636

    const-string v4, "afii57430"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e6

    .line 516
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x637

    const-string v4, "afii57431"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e7

    .line 517
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x638

    const-string v4, "afii57432"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e8

    .line 518
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x639

    const-string v4, "afii57433"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1e9

    .line 519
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x63a

    const-string v4, "afii57434"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ea

    .line 520
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x640

    const-string v4, "afii57440"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1eb

    .line 521
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x641

    const-string v4, "afii57441"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ec

    .line 522
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x642

    const-string v4, "afii57442"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ed

    .line 523
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x643

    const-string v4, "afii57443"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ee

    .line 524
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x644

    const-string v4, "afii57444"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ef

    .line 525
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x645

    const-string v4, "afii57445"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f0

    .line 526
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x646

    const-string v4, "afii57446"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f1

    .line 527
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x648

    const-string v4, "afii57448"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f2

    .line 528
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x649

    const-string v4, "afii57449"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f3

    .line 529
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64a

    const-string v4, "afii57450"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f4

    .line 530
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64b

    const-string v4, "afii57451"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f5

    .line 531
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64c

    const-string v4, "afii57452"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f6

    .line 532
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64d

    const-string v4, "afii57453"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f7

    .line 533
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64e

    const-string v4, "afii57454"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f8

    .line 534
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64f

    const-string v4, "afii57455"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1f9

    .line 535
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x650

    const-string v4, "afii57456"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1fa

    .line 536
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x651

    const-string v4, "afii57457"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1fb

    .line 537
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x652

    const-string v4, "afii57458"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1fc

    .line 538
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x647

    const-string v4, "afii57470"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1fd

    .line 539
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6a4

    const-string v4, "afii57505"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1fe

    .line 540
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x67e

    const-string v4, "afii57506"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x1ff

    .line 541
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x686

    const-string v4, "afii57507"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x200

    .line 542
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x698

    const-string v4, "afii57508"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x201

    .line 543
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6af

    const-string v4, "afii57509"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x202

    .line 544
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x679

    const-string v4, "afii57511"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x203

    .line 545
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x688

    const-string v4, "afii57512"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x204

    .line 546
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x691

    const-string v4, "afii57513"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x205

    .line 547
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6ba

    const-string v4, "afii57514"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x206

    .line 548
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6d2

    const-string v4, "afii57519"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x207

    .line 549
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6d5

    const-string v4, "afii57534"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x208

    .line 550
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20aa

    const-string v4, "afii57636"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x209

    .line 551
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5be

    const-string v4, "afii57645"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20a

    .line 552
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5c3

    const-string v4, "afii57658"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20b

    .line 553
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d0

    const-string v4, "afii57664"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20c

    .line 554
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d1

    const-string v4, "afii57665"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20d

    .line 555
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d2

    const-string v4, "afii57666"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20e

    .line 556
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d3

    const-string v4, "afii57667"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x20f

    .line 557
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d4

    const-string v4, "afii57668"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x210

    .line 558
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d5

    const-string v4, "afii57669"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x211

    .line 559
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d6

    const-string v4, "afii57670"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x212

    .line 560
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d7

    const-string v4, "afii57671"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x213

    .line 561
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d8

    const-string v4, "afii57672"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x214

    .line 562
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d9

    const-string v4, "afii57673"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x215

    .line 563
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5da

    const-string v4, "afii57674"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x216

    .line 564
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5db

    const-string v4, "afii57675"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x217

    .line 565
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5dc

    const-string v4, "afii57676"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x218

    .line 566
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5dd

    const-string v4, "afii57677"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x219

    .line 567
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5de

    const-string v4, "afii57678"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21a

    .line 568
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5df

    const-string v4, "afii57679"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21b

    .line 569
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e0

    const-string v4, "afii57680"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21c

    .line 570
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e1

    const-string v4, "afii57681"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21d

    .line 571
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e2

    const-string v4, "afii57682"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21e

    .line 572
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e3

    const-string v4, "afii57683"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x21f

    .line 573
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e4

    const-string v4, "afii57684"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x220

    .line 574
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e5

    const-string v4, "afii57685"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x221

    .line 575
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e6

    const-string v4, "afii57686"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x222

    .line 576
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e7

    const-string v4, "afii57687"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x223

    .line 577
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e8

    const-string v4, "afii57688"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x224

    .line 578
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e9

    const-string v4, "afii57689"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x225

    .line 579
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5ea

    const-string v4, "afii57690"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x226

    .line 580
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb2a

    const-string v4, "afii57694"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x227

    .line 581
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb2b

    const-string v4, "afii57695"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x228

    .line 582
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb4b

    const-string v4, "afii57700"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x229

    .line 583
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb1f

    const-string v4, "afii57705"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22a

    .line 584
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5f0

    const-string v4, "afii57716"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22b

    .line 585
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5f1

    const-string v4, "afii57717"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22c

    .line 586
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5f2

    const-string v4, "afii57718"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22d

    .line 587
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb35

    const-string v4, "afii57723"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22e

    .line 588
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b4

    const-string v4, "afii57793"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x22f

    .line 589
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b5

    const-string v4, "afii57794"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x230

    .line 590
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b6

    const-string v4, "afii57795"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x231

    .line 591
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5bb

    const-string v4, "afii57796"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x232

    .line 592
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b8

    const-string v4, "afii57797"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x233

    .line 593
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b7

    const-string v4, "afii57798"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x234

    .line 594
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b0

    const-string v4, "afii57799"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x235

    .line 595
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b2

    const-string v4, "afii57800"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x236

    .line 596
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b1

    const-string v4, "afii57801"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x237

    .line 597
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b3

    const-string v4, "afii57802"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x238

    .line 598
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5c2

    const-string v4, "afii57803"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x239

    .line 599
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5c1

    const-string v4, "afii57804"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23a

    .line 600
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b9

    const-string v4, "afii57806"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23b

    .line 601
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5bc

    const-string v4, "afii57807"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23c

    .line 602
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5bd

    const-string v4, "afii57839"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23d

    .line 603
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5bf

    const-string v4, "afii57841"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23e

    .line 604
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5c0

    const-string v4, "afii57842"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x23f

    .line 605
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2bc

    const-string v4, "afii57929"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x240

    .line 606
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2105

    const-string v4, "afii61248"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x241

    .line 607
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2113

    const-string v4, "afii61289"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x242

    .line 608
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2116

    const-string v4, "afii61352"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x243

    .line 609
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x202c

    const-string v4, "afii61573"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x244

    .line 610
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x202d

    const-string v4, "afii61574"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x245

    .line 611
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x202e

    const-string v4, "afii61575"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x246

    .line 612
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x200c

    const-string v4, "afii61664"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x247

    .line 613
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x66d

    const-string v4, "afii63167"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x248

    .line 614
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2bd

    const-string v4, "afii64937"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x249

    .line 615
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe0

    const-string v4, "agrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24a

    .line 616
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2135

    const-string v4, "aleph"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24b

    .line 617
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b1

    const-string v4, "alpha"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24c

    .line 618
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ac

    const-string v4, "alphatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24d

    .line 619
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x101

    const-string v4, "amacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24e

    .line 620
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x26

    const-string v4, "ampersand"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x24f

    .line 621
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf726

    const-string v4, "ampersandsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x250

    .line 622
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2220

    const-string v4, "angle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x251

    .line 623
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2329

    const-string v4, "angleleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x252

    .line 624
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x232a

    const-string v4, "angleright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x253

    .line 625
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x387

    const-string v4, "anoteleia"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x254

    .line 626
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x105

    const-string v4, "aogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x255

    .line 627
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2248

    const-string v4, "approxequal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x256

    .line 628
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe5

    const-string v4, "aring"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x257

    .line 629
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1fb

    const-string v4, "aringacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x258

    .line 630
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2194

    const-string v4, "arrowboth"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x259

    .line 631
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21d4

    const-string v4, "arrowdblboth"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25a

    .line 632
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21d3

    const-string v4, "arrowdbldown"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25b

    .line 633
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21d0

    const-string v4, "arrowdblleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25c

    .line 634
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21d2

    const-string v4, "arrowdblright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25d

    .line 635
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21d1

    const-string v4, "arrowdblup"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25e

    .line 636
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2193

    const-string v4, "arrowdown"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x25f

    .line 637
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8e7

    const-string v4, "arrowhorizex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x260

    .line 638
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2190

    const-string v4, "arrowleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x261

    .line 639
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2192

    const-string v4, "arrowright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x262

    .line 640
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2191

    const-string v4, "arrowup"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x263

    .line 641
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2195

    const-string v4, "arrowupdn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x264

    .line 642
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21a8

    const-string v4, "arrowupdnbse"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x265

    .line 643
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8e6

    const-string v4, "arrowvertex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x266

    .line 644
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5e

    const-string v4, "asciicircum"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x267

    .line 645
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7e

    const-string v4, "asciitilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x268

    .line 646
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2a

    const-string v4, "asterisk"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x269

    .line 647
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2217

    const-string v4, "asteriskmath"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26a

    .line 648
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e9

    const-string v4, "asuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26b

    .line 649
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x40

    const-string v4, "at"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26c

    .line 650
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe3

    const-string v4, "atilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26d

    .line 651
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x62

    const-string v4, "b"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26e

    .line 652
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5c

    const-string v4, "backslash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x26f

    .line 653
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7c

    const-string v4, "bar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x270

    .line 654
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b2

    const-string v4, "beta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x271

    .line 655
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2588

    const-string v4, "block"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x272

    .line 656
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f4

    const-string v4, "braceex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x273

    .line 657
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7b

    const-string v4, "braceleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x274

    .line 658
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f3

    const-string v4, "braceleftbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x275

    .line 659
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f2

    const-string v4, "braceleftmid"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x276

    .line 660
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f1

    const-string v4, "bracelefttp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x277

    .line 661
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7d

    const-string v4, "braceright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x278

    .line 662
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8fe

    const-string v4, "bracerightbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x279

    .line 663
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8fd

    const-string v4, "bracerightmid"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27a

    .line 664
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8fc

    const-string v4, "bracerighttp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27b

    .line 665
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5b

    const-string v4, "bracketleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27c

    .line 666
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f0

    const-string v4, "bracketleftbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27d

    .line 667
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8ef

    const-string v4, "bracketleftex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27e

    .line 668
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8ee

    const-string v4, "bracketlefttp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x27f

    .line 669
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5d

    const-string v4, "bracketright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x280

    .line 670
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8fb

    const-string v4, "bracketrightbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x281

    .line 671
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8fa

    const-string v4, "bracketrightex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x282

    .line 672
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f9

    const-string v4, "bracketrighttp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x283

    .line 673
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2d8

    const-string v4, "breve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x284

    .line 674
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa6

    const-string v4, "brokenbar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x285

    .line 675
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ea

    const-string v4, "bsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x286

    .line 676
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2022

    const-string v4, "bullet"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x287

    .line 677
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x63

    const-string v4, "c"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x288

    .line 678
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x107

    const-string v4, "cacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x289

    .line 679
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2c7

    const-string v4, "caron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28a

    .line 680
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x21b5

    const-string v4, "carriagereturn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28b

    .line 681
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x10d

    const-string v4, "ccaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28c

    .line 682
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe7

    const-string v4, "ccedilla"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28d

    .line 683
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x109

    const-string v4, "ccircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28e

    .line 684
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x10b

    const-string v4, "cdotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x28f

    .line 685
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb8

    const-string v4, "cedilla"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x290

    .line 686
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa2

    const-string v4, "cent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x291

    .line 687
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6df

    const-string v4, "centinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x292

    .line 688
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7a2

    const-string v4, "centoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x293

    .line 689
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e0

    const-string v4, "centsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x294

    .line 690
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c7

    const-string v4, "chi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x295

    .line 691
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25cb

    const-string v4, "circle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x296

    .line 692
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2297

    const-string v4, "circlemultiply"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x297

    .line 693
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2295

    const-string v4, "circleplus"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x298

    .line 694
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2c6

    const-string v4, "circumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x299

    .line 695
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2663

    const-string v4, "club"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29a

    .line 696
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3a

    const-string v4, "colon"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29b

    .line 697
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20a1

    const-string v4, "colonmonetary"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29c

    .line 698
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2c

    const-string v4, "comma"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29d

    .line 699
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c3

    const-string v4, "commaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29e

    .line 700
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e1

    const-string v4, "commainferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x29f

    .line 701
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e2

    const-string v4, "commasuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a0

    .line 702
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2245

    const-string v4, "congruent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a1

    .line 703
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "copyright"

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a2

    .line 704
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "copyrightsans"

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a3

    .line 705
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "copyrightserif"

    invoke-direct {v2, v6, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a4

    .line 706
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa4

    const-string v4, "currency"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a5

    .line 707
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d1

    const-string v4, "cyrBreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a6

    .line 708
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d2

    const-string v4, "cyrFlex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a7

    .line 709
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d4

    const-string v4, "cyrbreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a8

    .line 710
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d5

    const-string v4, "cyrflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2a9

    .line 711
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x64

    const-string v4, "d"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2aa

    .line 712
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2020

    const-string v4, "dagger"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ab

    .line 713
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2021

    const-string v4, "daggerdbl"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ac

    .line 714
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d3

    const-string v4, "dblGrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ad

    .line 715
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d6

    const-string v4, "dblgrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ae

    .line 716
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x10f

    const-string v4, "dcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2af

    .line 717
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x111

    const-string v4, "dcroat"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b0

    .line 718
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb0

    const-string v4, "degree"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b1

    .line 719
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b4

    const-string v4, "delta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b2

    .line 720
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2666

    const-string v4, "diamond"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b3

    .line 721
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa8

    const-string v4, "dieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b4

    .line 722
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d7

    const-string v4, "dieresisacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b5

    .line 723
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6d8

    const-string v4, "dieresisgrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b6

    .line 724
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x385

    const-string v4, "dieresistonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b7

    .line 725
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf7

    const-string v4, "divide"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b8

    .line 726
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2593

    const-string v4, "dkshade"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2b9

    .line 727
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2584

    const-string v4, "dnblock"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ba

    .line 728
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x24

    const-string v4, "dollar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2bb

    .line 729
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e3

    const-string v4, "dollarinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2bc

    .line 730
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf724

    const-string v4, "dollaroldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2bd

    .line 731
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e4

    const-string v4, "dollarsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2be

    .line 732
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20ab

    const-string v4, "dong"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2bf

    .line 733
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2d9

    const-string v4, "dotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c0

    .line 734
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x323

    const-string v4, "dotbelowcomb"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c1

    .line 735
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x131

    const-string v4, "dotlessi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c2

    .line 736
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6be

    const-string v4, "dotlessj"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c3

    .line 737
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x22c5

    const-string v4, "dotmath"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c4

    .line 738
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6eb

    const-string v4, "dsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c5

    .line 739
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x65

    const-string v4, "e"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c6

    .line 740
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe9

    const-string v4, "eacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c7

    .line 741
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x115

    const-string v4, "ebreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c8

    .line 742
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x11b

    const-string v4, "ecaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2c9

    .line 743
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xea

    const-string v4, "ecircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ca

    .line 744
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xeb

    const-string v4, "edieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2cb

    .line 745
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x117

    const-string v4, "edotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2cc

    .line 746
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xe8

    const-string v4, "egrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2cd

    .line 747
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x38

    const-string v4, "eight"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ce

    .line 748
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2088

    const-string v4, "eightinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2cf

    .line 749
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf738

    const-string v4, "eightoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d0

    .line 750
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2078

    const-string v4, "eightsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d1

    .line 751
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2208

    const-string v4, "element"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d2

    .line 752
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2026

    const-string v4, "ellipsis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d3

    .line 753
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x113

    const-string v4, "emacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d4

    .line 754
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2014

    const-string v4, "emdash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d5

    .line 755
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2205

    const-string v4, "emptyset"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d6

    .line 756
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2013

    const-string v4, "endash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d7

    .line 757
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x14b

    const-string v4, "eng"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d8

    .line 758
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x119

    const-string v4, "eogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2d9

    .line 759
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b5

    const-string v4, "epsilon"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2da

    .line 760
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ad

    const-string v4, "epsilontonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2db

    .line 761
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3d

    const-string v4, "equal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2dc

    .line 762
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2261

    const-string v4, "equivalence"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2dd

    .line 763
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x212e

    const-string v4, "estimated"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2de

    .line 764
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ec

    const-string v4, "esuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2df

    .line 765
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b7

    const-string v4, "eta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e0

    .line 766
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ae

    const-string v4, "etatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e1

    .line 767
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf0

    const-string v4, "eth"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e2

    .line 768
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "exclam"

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e3

    .line 769
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x203c

    const-string v4, "exclamdbl"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e4

    .line 770
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa1

    const-string v4, "exclamdown"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e5

    .line 771
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7a1

    const-string v4, "exclamdownsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e6

    .line 772
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "exclamleft"

    invoke-direct {v2, v5, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e7

    .line 773
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf721

    const-string v4, "exclamsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e8

    .line 774
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2203

    const-string v4, "existential"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2e9

    .line 775
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x66

    const-string v4, "f"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ea

    .line 776
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2640

    const-string v4, "female"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2eb

    .line 777
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb00

    const-string v4, "ff"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ec

    .line 778
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb03

    const-string v4, "ffi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ed

    .line 779
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb04

    const-string v4, "ffl"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ee

    .line 780
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb01

    const-string v4, "fi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ef

    .line 781
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2012

    const-string v4, "figuredash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f0

    .line 782
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25a0

    const-string v4, "filledbox"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f1

    .line 783
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25ac

    const-string v4, "filledrect"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f2

    .line 784
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x35

    const-string v4, "five"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f3

    .line 785
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x215d

    const-string v4, "fiveeighths"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f4

    .line 786
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2085

    const-string v4, "fiveinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f5

    .line 787
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf735

    const-string v4, "fiveoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f6

    .line 788
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2075

    const-string v4, "fivesuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f7

    .line 789
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xfb02

    const-string v4, "fl"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f8

    .line 790
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x192

    const-string v4, "florin"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2f9

    .line 791
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x34

    const-string v4, "four"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2fa

    .line 792
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2084

    const-string v4, "fourinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2fb

    .line 793
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf734

    const-string v4, "fouroldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2fc

    .line 794
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2074

    const-string v4, "foursuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2fd

    .line 795
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2044

    const-string v4, "fraction"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2fe

    .line 796
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20a3

    const-string v4, "franc"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x2ff

    .line 797
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x67

    const-string v4, "g"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x300

    .line 798
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b3

    const-string v4, "gamma"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x301

    .line 799
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x11f

    const-string v4, "gbreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x302

    .line 800
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e7

    const-string v4, "gcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x303

    .line 801
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x11d

    const-string v4, "gcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x304

    .line 802
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x123

    const-string v4, "gcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x305

    .line 803
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x121

    const-string v4, "gdotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x306

    .line 804
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xdf

    const-string v4, "germandbls"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x307

    .line 805
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2207

    const-string v4, "gradient"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x308

    .line 806
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x60

    const-string v4, "grave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x309

    .line 807
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x300

    const-string v4, "gravecomb"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30a

    .line 808
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3e

    const-string v4, "greater"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30b

    .line 809
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2265

    const-string v4, "greaterequal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30c

    .line 810
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xab

    const-string v4, "guillemotleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30d

    .line 811
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xbb

    const-string v4, "guillemotright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30e

    .line 812
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2039

    const-string v4, "guilsinglleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x30f

    .line 813
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x203a

    const-string v4, "guilsinglright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x310

    .line 814
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x68

    const-string v4, "h"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x311

    .line 815
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x127

    const-string v4, "hbar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x312

    .line 816
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x125

    const-string v4, "hcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x313

    .line 817
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2665

    const-string v4, "heart"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x314

    .line 818
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x309

    const-string v4, "hookabovecomb"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x315

    .line 819
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2302

    const-string v4, "house"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x316

    .line 820
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2dd

    const-string v4, "hungarumlaut"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x317

    .line 821
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2d

    const-string v4, "hyphen"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x318

    .line 822
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e5

    const-string v4, "hypheninferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x319

    .line 823
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e6

    const-string v4, "hyphensuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31a

    .line 824
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x69

    const-string v4, "i"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31b

    .line 825
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xed

    const-string v4, "iacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31c

    .line 826
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x12d

    const-string v4, "ibreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31d

    .line 827
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xee

    const-string v4, "icircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31e

    .line 828
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xef

    const-string v4, "idieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x31f

    .line 829
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xec

    const-string v4, "igrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x320

    .line 830
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x133

    const-string v4, "ij"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x321

    .line 831
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x12b

    const-string v4, "imacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x322

    .line 832
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x221e

    const-string v4, "infinity"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x323

    .line 833
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x222b

    const-string v4, "integral"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x324

    .line 834
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2321

    const-string v4, "integralbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x325

    .line 835
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f5

    const-string v4, "integralex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x326

    .line 836
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2320

    const-string v4, "integraltp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x327

    .line 837
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2229

    const-string v4, "intersection"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x328

    .line 838
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25d8

    const-string v4, "invbullet"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x329

    .line 839
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25d9

    const-string v4, "invcircle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32a

    .line 840
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x263b

    const-string v4, "invsmileface"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32b

    .line 841
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x12f

    const-string v4, "iogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32c

    .line 842
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b9

    const-string v4, "iota"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32d

    .line 843
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ca

    const-string v4, "iotadieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32e

    .line 844
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x390

    const-string v4, "iotadieresistonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x32f

    .line 845
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3af

    const-string v4, "iotatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x330

    .line 846
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ed

    const-string v4, "isuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x331

    .line 847
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x129

    const-string v4, "itilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x332

    .line 848
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6a

    const-string v4, "j"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x333

    .line 849
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x135

    const-string v4, "jcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x334

    .line 850
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6b

    const-string v4, "k"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x335

    .line 851
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ba

    const-string v4, "kappa"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x336

    .line 852
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x137

    const-string v4, "kcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x337

    .line 853
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x138

    const-string v4, "kgreenlandic"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x338

    .line 854
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6c

    const-string v4, "l"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x339

    .line 855
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x13a

    const-string v4, "lacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33a

    .line 856
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3bb

    const-string v4, "lambda"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33b

    .line 857
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x13e

    const-string v4, "lcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33c

    .line 858
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x13c

    const-string v4, "lcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33d

    .line 859
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x140

    const-string v4, "ldot"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33e

    .line 860
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c

    const-string v4, "less"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x33f

    .line 861
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2264

    const-string v4, "lessequal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x340

    .line 862
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x258c

    const-string v4, "lfblock"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x341

    .line 863
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20a4

    const-string v4, "lira"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x342

    .line 864
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6c0

    const-string v4, "ll"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x343

    .line 865
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2227

    const-string v4, "logicaland"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x344

    .line 866
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xac

    const-string v4, "logicalnot"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x345

    .line 867
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2228

    const-string v4, "logicalor"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x346

    .line 868
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x17f

    const-string v4, "longs"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x347

    .line 869
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25ca

    const-string v4, "lozenge"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x348

    .line 870
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x142

    const-string v4, "lslash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x349

    .line 871
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ee

    const-string v4, "lsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34a

    .line 872
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2591

    const-string v4, "ltshade"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34b

    .line 873
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6d

    const-string v4, "m"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34c

    .line 874
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xaf

    const-string v4, "macron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34d

    .line 875
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2642

    const-string v4, "male"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34e

    .line 876
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2212

    const-string v4, "minus"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x34f

    .line 877
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2032

    const-string v4, "minute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x350

    .line 878
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6ef

    const-string v4, "msuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x351

    .line 879
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb5

    const-string v4, "mu"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x352

    .line 880
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xd7

    const-string v4, "multiply"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x353

    .line 881
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x266a

    const-string v4, "musicalnote"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x354

    .line 882
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x266b

    const-string v4, "musicalnotedbl"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x355

    .line 883
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6e

    const-string v4, "n"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x356

    .line 884
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x144

    const-string v4, "nacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x357

    .line 885
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x149

    const-string v4, "napostrophe"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x358

    .line 886
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa0

    const-string v4, "nbspace"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x359

    .line 887
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x148

    const-string v4, "ncaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35a

    .line 888
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x146

    const-string v4, "ncommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35b

    .line 889
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x39

    const-string v4, "nine"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35c

    .line 890
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2089

    const-string v4, "nineinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35d

    .line 891
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf739

    const-string v4, "nineoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35e

    .line 892
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2079

    const-string v4, "ninesuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x35f

    .line 893
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa0

    const-string v4, "nonbreakingspace"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x360

    .line 894
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2209

    const-string v4, "notelement"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x361

    .line 895
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2260

    const-string v4, "notequal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x362

    .line 896
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2284

    const-string v4, "notsubset"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x363

    .line 897
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x207f

    const-string v4, "nsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x364

    .line 898
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf1

    const-string v4, "ntilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x365

    .line 899
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3bd

    const-string v4, "nu"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x366

    .line 900
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "numbersign"

    invoke-direct {v2, v9, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x367

    .line 901
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x6f

    const-string v4, "o"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x368

    .line 902
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf3

    const-string v4, "oacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x369

    .line 903
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x14f

    const-string v4, "obreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36a

    .line 904
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf4

    const-string v4, "ocircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36b

    .line 905
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf6

    const-string v4, "odieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36c

    .line 906
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x153

    const-string v4, "oe"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36d

    .line 907
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2db

    const-string v4, "ogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36e

    .line 908
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf2

    const-string v4, "ograve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x36f

    .line 909
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1a1

    const-string v4, "ohorn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x370

    .line 910
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x151

    const-string v4, "ohungarumlaut"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x371

    .line 911
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x14d

    const-string v4, "omacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x372

    .line 912
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c9

    const-string v4, "omega"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x373

    .line 913
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3d6

    const-string v4, "omega1"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x374

    .line 914
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3ce

    const-string v4, "omegatonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x375

    .line 915
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3bf

    const-string v4, "omicron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x376

    .line 916
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3cc

    const-string v4, "omicrontonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x377

    .line 917
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x31

    const-string v4, "one"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x378

    .line 918
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2024

    const-string v4, "onedotenleader"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x379

    .line 919
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x215b

    const-string v4, "oneeighth"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37a

    .line 920
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6dc

    const-string v4, "onefitted"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37b

    .line 921
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xbd

    const-string v4, "onehalf"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37c

    .line 922
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2081

    const-string v4, "oneinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37d

    .line 923
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf731

    const-string v4, "oneoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37e

    .line 924
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xbc

    const-string v4, "onequarter"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x37f

    .line 925
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb9

    const-string v4, "onesuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x380

    .line 926
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2153

    const-string v4, "onethird"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x381

    .line 927
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25e6

    const-string v4, "openbullet"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x382

    .line 928
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xaa

    const-string v4, "ordfeminine"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x383

    .line 929
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xba

    const-string v4, "ordmasculine"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x384

    .line 930
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x221f

    const-string v4, "orthogonal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x385

    .line 931
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf8

    const-string v4, "oslash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x386

    .line 932
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1ff

    const-string v4, "oslashacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x387

    .line 933
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f0

    const-string v4, "osuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x388

    .line 934
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf5

    const-string v4, "otilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x389

    .line 935
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x70

    const-string v4, "p"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38a

    .line 936
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb6

    const-string v4, "paragraph"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38b

    .line 937
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x28

    const-string v4, "parenleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38c

    .line 938
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8ed

    const-string v4, "parenleftbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38d

    .line 939
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8ec

    const-string v4, "parenleftex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38e

    .line 940
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x208d

    const-string v4, "parenleftinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x38f

    .line 941
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x207d

    const-string v4, "parenleftsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x390

    .line 942
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8eb

    const-string v4, "parenlefttp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x391

    .line 943
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x29

    const-string v4, "parenright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x392

    .line 944
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f8

    const-string v4, "parenrightbt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x393

    .line 945
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f7

    const-string v4, "parenrightex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x394

    .line 946
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x208e

    const-string v4, "parenrightinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x395

    .line 947
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x207e

    const-string v4, "parenrightsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x396

    .line 948
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8f6

    const-string v4, "parenrighttp"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x397

    .line 949
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2202

    const-string v4, "partialdiff"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x398

    .line 950
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25

    const-string v4, "percent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x399

    .line 951
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2e

    const-string v4, "period"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39a

    .line 952
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb7

    const-string v4, "periodcentered"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39b

    .line 953
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e7

    const-string v4, "periodinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39c

    .line 954
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6e8

    const-string v4, "periodsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39d

    .line 955
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x22a5

    const-string v4, "perpendicular"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39e

    .line 956
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2030

    const-string v4, "perthousand"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x39f

    .line 957
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20a7

    const-string v4, "peseta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a0

    .line 958
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c6

    const-string v4, "phi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a1

    .line 959
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3d5

    const-string v4, "phi1"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a2

    .line 960
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c0

    const-string v4, "pi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a3

    .line 961
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2b

    const-string v4, "plus"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a4

    .line 962
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb1

    const-string v4, "plusminus"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a5

    .line 963
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x211e

    const-string v4, "prescription"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a6

    .line 964
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x220f

    const-string v4, "product"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a7

    .line 965
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2282

    const-string v4, "propersubset"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a8

    .line 966
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2283

    const-string v4, "propersuperset"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3a9

    .line 967
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x221d

    const-string v4, "proportional"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3aa

    .line 968
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c8

    const-string v4, "psi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ab

    .line 969
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x71

    const-string v4, "q"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ac

    .line 970
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3f

    const-string v4, "question"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ad

    .line 971
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xbf

    const-string v4, "questiondown"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ae

    .line 972
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf7bf

    const-string v4, "questiondownsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3af

    .line 973
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf73f

    const-string v4, "questionsmall"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b0

    .line 974
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "quotedbl"

    invoke-direct {v2, v8, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b1

    .line 975
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x201e

    const-string v4, "quotedblbase"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b2

    .line 976
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x201c

    const-string v4, "quotedblleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b3

    .line 977
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x201d

    const-string v4, "quotedblright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b4

    .line 978
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2018

    const-string v4, "quoteleft"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b5

    .line 979
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x201b

    const-string v4, "quotereversed"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b6

    .line 980
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2019

    const-string v4, "quoteright"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b7

    .line 981
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x201a

    const-string v4, "quotesinglbase"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b8

    .line 982
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x27

    const-string v4, "quotesingle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3b9

    .line 983
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x72

    const-string v4, "r"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ba

    .line 984
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x155

    const-string v4, "racute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3bb

    .line 985
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x221a

    const-string v4, "radical"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3bc

    .line 986
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf8e5

    const-string v4, "radicalex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3bd

    .line 987
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x159

    const-string v4, "rcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3be

    .line 988
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x157

    const-string v4, "rcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3bf

    .line 989
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2286

    const-string v4, "reflexsubset"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c0

    .line 990
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2287

    const-string v4, "reflexsuperset"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c1

    .line 991
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "registered"

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c2

    .line 992
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "registersans"

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c3

    .line 993
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const-string v3, "registerserif"

    invoke-direct {v2, v7, v3}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c4

    .line 994
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2310

    const-string v4, "revlogicalnot"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c5

    .line 995
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c1

    const-string v4, "rho"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c6

    .line 996
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2da

    const-string v4, "ring"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c7

    .line 997
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f1

    const-string v4, "rsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c8

    .line 998
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2590

    const-string v4, "rtblock"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3c9

    .line 999
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6dd

    const-string v4, "rupiah"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ca

    .line 1000
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x73

    const-string v4, "s"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3cb

    .line 1001
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x15b

    const-string v4, "sacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3cc

    .line 1002
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x161

    const-string v4, "scaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3cd

    .line 1003
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x15f

    const-string v4, "scedilla"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ce

    .line 1004
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x15d

    const-string v4, "scircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3cf

    .line 1005
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x219

    const-string v4, "scommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d0

    .line 1006
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2033

    const-string v4, "second"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d1

    .line 1007
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa7

    const-string v4, "section"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d2

    .line 1008
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b

    const-string v4, "semicolon"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d3

    .line 1009
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x37

    const-string v4, "seven"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d4

    .line 1010
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x215e

    const-string v4, "seveneighths"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d5

    .line 1011
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2087

    const-string v4, "seveninferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d6

    .line 1012
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf737

    const-string v4, "sevenoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d7

    .line 1013
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2077

    const-string v4, "sevensuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d8

    .line 1014
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2592

    const-string v4, "shade"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3d9

    .line 1015
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c3

    const-string v4, "sigma"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3da

    .line 1016
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c2

    const-string v4, "sigma1"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3db

    .line 1017
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x223c

    const-string v4, "similar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3dc

    .line 1018
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x36

    const-string v4, "six"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3dd

    .line 1019
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2086

    const-string v4, "sixinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3de

    .line 1020
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf736

    const-string v4, "sixoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3df

    .line 1021
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2076

    const-string v4, "sixsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e0

    .line 1022
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2f

    const-string v4, "slash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e1

    .line 1023
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x263a

    const-string v4, "smileface"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e2

    .line 1024
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x20

    const-string v4, "space"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e3

    .line 1025
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2660

    const-string v4, "spade"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e4

    .line 1026
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f2

    const-string v4, "ssuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e5

    .line 1027
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa3

    const-string v4, "sterling"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e6

    .line 1028
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x220b

    const-string v4, "suchthat"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e7

    .line 1029
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2211

    const-string v4, "summation"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e8

    .line 1030
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x263c

    const-string v4, "sun"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3e9

    .line 1031
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x74

    const-string v4, "t"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ea

    .line 1032
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c4

    const-string v4, "tau"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3eb

    .line 1033
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x167

    const-string v4, "tbar"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ec

    .line 1034
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x165

    const-string v4, "tcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ed

    .line 1035
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x163

    const-string v4, "tcommaaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ee

    .line 1036
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2234

    const-string v4, "therefore"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ef

    .line 1037
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b8

    const-string v4, "theta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f0

    .line 1038
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3d1

    const-string v4, "theta1"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f1

    .line 1039
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xfe

    const-string v4, "thorn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f2

    .line 1040
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x33

    const-string v4, "three"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f3

    .line 1041
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x215c

    const-string v4, "threeeighths"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f4

    .line 1042
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2083

    const-string v4, "threeinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f5

    .line 1043
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf733

    const-string v4, "threeoldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f6

    .line 1044
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xbe

    const-string v4, "threequarters"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f7

    .line 1045
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6de

    const-string v4, "threequartersemdash"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f8

    .line 1046
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb3

    const-string v4, "threesuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3f9

    .line 1047
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2dc

    const-string v4, "tilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3fa

    .line 1048
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x303

    const-string v4, "tildecomb"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3fb

    .line 1049
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x384

    const-string v4, "tonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3fc

    .line 1050
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2122

    const-string v4, "trademark"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3fd

    .line 1051
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2122

    const-string v4, "trademarksans"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3fe

    .line 1052
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2122

    const-string v4, "trademarkserif"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x3ff

    .line 1053
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25bc

    const-string v4, "triagdn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x400

    .line 1054
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25c4

    const-string v4, "triaglf"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x401

    .line 1055
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25ba

    const-string v4, "triagrt"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x402

    .line 1056
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x25b2

    const-string v4, "triagup"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x403

    .line 1057
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf6f3

    const-string v4, "tsuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x404

    .line 1058
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x32

    const-string v4, "two"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x405

    .line 1059
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2025

    const-string v4, "twodotenleader"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x406

    .line 1060
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2082

    const-string v4, "twoinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x407

    .line 1061
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf732

    const-string v4, "twooldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x408

    .line 1062
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xb2

    const-string v4, "twosuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x409

    .line 1063
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2154

    const-string v4, "twothirds"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40a

    .line 1064
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x75

    const-string v4, "u"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40b

    .line 1065
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xfa

    const-string v4, "uacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40c

    .line 1066
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x16d

    const-string v4, "ubreve"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40d

    .line 1067
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xfb

    const-string v4, "ucircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40e

    .line 1068
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xfc

    const-string v4, "udieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x40f

    .line 1069
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xf9

    const-string v4, "ugrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x410

    .line 1070
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1b0

    const-string v4, "uhorn"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x411

    .line 1071
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x171

    const-string v4, "uhungarumlaut"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x412

    .line 1072
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x16b

    const-string v4, "umacron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x413

    .line 1073
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x5f

    const-string v4, "underscore"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x414

    .line 1074
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2017

    const-string v4, "underscoredbl"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x415

    .line 1075
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x222a

    const-string v4, "union"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x416

    .line 1076
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2200

    const-string v4, "universal"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x417

    .line 1077
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x173

    const-string v4, "uogonek"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x418

    .line 1078
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2580

    const-string v4, "upblock"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x419

    .line 1079
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3c5

    const-string v4, "upsilon"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41a

    .line 1080
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3cb

    const-string v4, "upsilondieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41b

    .line 1081
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b0

    const-string v4, "upsilondieresistonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41c

    .line 1082
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3cd

    const-string v4, "upsilontonos"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41d

    .line 1083
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x16f

    const-string v4, "uring"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41e

    .line 1084
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x169

    const-string v4, "utilde"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x41f

    .line 1085
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x76

    const-string v4, "v"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x420

    .line 1086
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x77

    const-string v4, "w"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x421

    .line 1087
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e83

    const-string v4, "wacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x422

    .line 1088
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x175

    const-string v4, "wcircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x423

    .line 1089
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e85

    const-string v4, "wdieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x424

    .line 1090
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2118

    const-string v4, "weierstrass"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x425

    .line 1091
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1e81

    const-string v4, "wgrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x426

    .line 1092
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x78

    const-string v4, "x"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x427

    .line 1093
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3be

    const-string v4, "xi"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x428

    .line 1094
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x79

    const-string v4, "y"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x429

    .line 1095
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xfd

    const-string v4, "yacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42a

    .line 1096
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x177

    const-string v4, "ycircumflex"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42b

    .line 1097
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xff

    const-string v4, "ydieresis"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42c

    .line 1098
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0xa5

    const-string v4, "yen"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42d

    .line 1099
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x1ef3

    const-string v4, "ygrave"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42e

    .line 1100
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7a

    const-string v4, "z"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x42f

    .line 1101
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x17a

    const-string v4, "zacute"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x430

    .line 1102
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x17e

    const-string v4, "zcaron"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x431

    .line 1103
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x17c

    const-string v4, "zdotaccent"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x432

    .line 1104
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x30

    const-string v4, "zero"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x433

    .line 1105
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2080

    const-string v4, "zeroinferior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x434

    .line 1106
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const v3, 0xf730

    const-string v4, "zerooldstyle"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x435

    .line 1107
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x2070

    const-string v4, "zerosuperior"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x436

    .line 1108
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x3b6

    const-string v4, "zeta"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x437

    .line 1109
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7b

    const-string v4, "{"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x438

    .line 1110
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7c

    const-string v4, "|"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x439

    .line 1111
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7d

    const-string v4, "}"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    const/16 v1, 0x43a

    .line 1112
    new-instance v2, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    const/16 v3, 0x7e

    const-string v4, "~"

    invoke-direct {v2, v3, v4}, Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;-><init>(ILjava/lang/String;)V

    aput-object v2, v0, v1

    .line 29
    sput-object v0, Lcom/cerience/reader/pdf/NameToUnicodeTable;->tab:[Lcom/cerience/reader/pdf/NameToUnicodeTable$NameToUnicodeTableEntry;

    .line 1113
    return-void
.end method

.method constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
